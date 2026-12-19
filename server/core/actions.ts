// Server actions for the Cloudflare + Turso deployment. Same names,
// arguments and responses as the Muse version, rewritten as plain SQL over
// the Turso HTTP API (./sql.ts). Each handler keeps to a few round trips:
// writes are grouped into one batch, because free Workers allow at most
// 50 subrequests and 10 ms of CPU per request.

import { z } from "zod";
import { synthesize, type AiBinding, type Speaker } from "./media";
import { iso, num, numOrNull, str, strOrNull, type Row, type Sql, type Stmt } from "./sql";

export interface Ctx {
  db: Sql;
  ai?: AiBinding;
}

const causeEnum = z.enum(["time", "trap", "concept", "vocab", "misread", "careless", "unknown"]);
const gradeEnum = z.enum(["stable", "shaky", "guess", "wrong"]);
type Cause = z.infer<typeof causeEnum>;
type Grade = z.infer<typeof gradeEnum>;

const SETTING_KEYS = ["targetScore", "examDate", "dailyMinutes", "onboarded", "seenListeningIntro", "goalNudgeAt"] as const;

/** History sent to the client. The mastery engine replays it; ~12,000
 *  answers is about a year of daily practice and keeps the response within
 *  the free plan's CPU budget. */
const EVENT_LIMIT = 12000;

const bool = (v: unknown) => v === 1 || v === "1";
const boolOrNull = (v: unknown) => (v === null || v === undefined ? null : v === 1 || v === "1");
const oneOf = <T extends string>(v: unknown, allowed: readonly T[]): T | null =>
  typeof v === "string" && (allowed as readonly string[]).includes(v) ? (v as T) : null;

/* ---------------- media ---------------- */

export interface MediaInfo {
  groupId: string;
  kind: "audio" | "image";
  fileName: string;
  status: "pending" | "ready" | "failed";
  url: string | null;
  error: string | null;
}

function serializeMedia(r: Row, override?: Partial<MediaInfo>): MediaInfo {
  const kind = str(r.kind) === "image" ? "image" : "audio";
  // Photos are shown straight from their original address.
  if (kind === "image") {
    const src = strOrNull(r.source_url);
    return {
      groupId: str(r.group_id),
      kind,
      fileName: str(r.file_name),
      status: src ? "ready" : "failed",
      url: src,
      error: src ? null : "這張照片沒有來源網址",
      ...override,
    };
  }
  const status = oneOf(r.status, ["pending", "ready", "failed"] as const) ?? "pending";
  const key = strOrNull(r.blob_key);
  return {
    groupId: str(r.group_id),
    kind,
    fileName: str(r.file_name),
    status: status === "ready" && key ? "ready" : status === "ready" ? "pending" : status,
    url: status === "ready" && key ? `/media/${key.split("/").map(encodeURIComponent).join("/")}` : null,
    error: strOrNull(r.error),
    ...override,
  };
}

const MEDIA_COLS = "id, group_id, kind, file_name, blob_key, source_url, speakers_json, status, error";

async function generateAudio(ctx: Ctx, row: Row): Promise<MediaInfo> {
  if (!ctx.ai) {
    return serializeMedia(row, { status: "failed", error: "沒有設定語音服務" });
  }
  const groupRes = await ctx.db.execute("SELECT stimulus FROM question_groups WHERE id = ?", [str(row.group_id)]);
  const transcript = str(groupRes.rows[0]?.stimulus);
  let speakers: Speaker[] = [];
  try {
    speakers = JSON.parse(str(row.speakers_json) || "[]") as Speaker[];
  } catch {
    speakers = [];
  }
  if (speakers.length === 0) speakers = [{ label: "Narrator", voice: "" }];
  try {
    const bytes = await synthesize(ctx.ai, transcript, speakers);
    const key = `audio/${str(row.file_name) || str(row.group_id)}`;
    const now = Date.now();
    await ctx.db.batch([
      {
        sql: "INSERT INTO media_blobs (key, content_type, data, created_at) VALUES (?, 'audio/mpeg', ?, ?) ON CONFLICT(key) DO UPDATE SET data = excluded.data, content_type = excluded.content_type",
        args: [key, bytes, now],
      },
      {
        sql: "UPDATE media_assets SET blob_key = ?, content_type = 'audio/mpeg', byte_size = ?, status = 'ready', error = NULL, updated_at = ? WHERE id = ?",
        args: [key, bytes.length, now, str(row.id)],
      },
    ]);
    return serializeMedia({ ...row, blob_key: key, status: "ready", error: null });
  } catch (e) {
    const msg = e instanceof Error ? e.message : String(e);
    if (msg.startsWith("QUOTA:")) {
      // Not saved: the clip is generated normally once the allowance resets.
      return serializeMedia(row, { status: "failed", error: msg.slice(6).trim() });
    }
    await ctx.db
      .execute("UPDATE media_assets SET status = 'failed', error = ?, updated_at = ? WHERE id = ?", [
        msg.slice(0, 300),
        Date.now(),
        str(row.id),
      ])
      .catch(() => undefined);
    return serializeMedia(row, { status: "failed", error: msg.slice(0, 300) });
  }
}

/* ---------------- request schemas ---------------- */

const recordSchema = z.object({
  mode: z.enum(["practice", "exam"]),
  category: z.string().min(1).max(30),
  durationSec: z.number().int().min(0).max(86400),
  results: z
    .array(
      z.object({
        questionId: z.string().min(1).max(10),
        correct: z.boolean(),
        responseMs: z.number().int().min(0).max(1800000).nullable().optional(),
        difficultyB100: z.number().int().min(-500).max(500).nullable().optional(),
        answerChanges: z.number().int().min(0).max(50).optional(),
        audioPlays: z.number().int().min(0).max(50).optional(),
        firstActionMs: z.number().int().min(0).max(1800000).nullable().optional(),
        firstChoiceCorrect: z.boolean().nullable().optional(),
        chosenOption: z.number().int().min(0).max(3).nullable().optional(),
        guessed: z.boolean().optional(),
        explainMs: z.number().int().min(0).max(1800000).nullable().optional(),
        grade: gradeEnum.optional(),
        substituteFor: z.string().min(1).max(10).nullable().optional(),
        inWrongBook: z.boolean().optional(),
        cause: causeEnum.optional(),
        causeConfidence: z.enum(["high", "low"]).optional(),
      }),
    )
    .min(1)
    .max(200),
  wrongBookUpdates: z
    .array(z.object({ questionId: z.string().min(1).max(10), inWrongBook: z.boolean() }))
    .max(200)
    .optional(),
  lookups: z
    .array(z.object({ word: z.string().min(1).max(40), questionId: z.string().min(1).max(10).nullable() }))
    .max(200)
    .optional(),
});

const cardInput = z.object({
  cardKey: z.string().min(1).max(80),
  questionId: z.string().min(1).max(10),
  kind: z.enum(["vocab", "phrase", "grammar"]),
  front: z.string().trim().min(1).max(600),
  back: z.string().trim().min(1).max(2500),
  example: z.string().max(1200),
});

const toBit = (b: boolean | null | undefined) => (b === null || b === undefined ? null : b ? 1 : 0);

/* ---------------- actions ---------------- */

function action<S extends z.ZodTypeAny, R>(request: S, handler: (ctx: Ctx, args: z.infer<S>) => Promise<R>) {
  return { request, handler };
}

export const actions = {
  listMedia: action(z.object({}), async (ctx): Promise<{ media: MediaInfo[] }> => {
    const r = await ctx.db.execute(`SELECT ${MEDIA_COLS} FROM media_assets ORDER BY id`);
    return { media: r.rows.map((row) => serializeMedia(row)) };
  }),

  getMedia: action(
    z.object({ groupIds: z.array(z.string().min(1).max(20)).min(1).max(30) }),
    async (ctx, args): Promise<{ media: MediaInfo[] }> => {
      const marks = args.groupIds.map(() => "?").join(",");
      const r = await ctx.db.execute(`SELECT ${MEDIA_COLS} FROM media_assets WHERE group_id IN (${marks})`, args.groupIds);
      const out: MediaInfo[] = [];
      let generated = 0;
      for (const row of r.rows) {
        const info = serializeMedia(row);
        // Generate at most one clip per request to stay inside the free
        // plan's per-request limits; the client asks per group anyway.
        if (info.kind === "audio" && info.status !== "ready" && generated === 0) {
          generated++;
          out.push(await generateAudio(ctx, row));
        } else {
          out.push(info);
        }
      }
      return { media: out };
    },
  ),

  getProgress: action(z.object({}), async (ctx) => {
    const [stats, sessions, events, cards, settings, lookups] = await ctx.db.batch([
      { sql: "SELECT * FROM question_stats" },
      { sql: "SELECT * FROM sessions ORDER BY id DESC LIMIT 400" },
      { sql: `SELECT * FROM (SELECT * FROM answer_events ORDER BY id DESC LIMIT ${EVENT_LIMIT}) ORDER BY id` },
      { sql: "SELECT * FROM review_cards ORDER BY due_at" },
      { sql: "SELECT key, value FROM settings" },
      { sql: "SELECT word, question_id, created_at FROM (SELECT * FROM word_lookups ORDER BY id DESC LIMIT 3000) ORDER BY id" },
    ]);
    const kv = new Map((settings?.rows ?? []).map((r) => [str(r.key), str(r.value)]));
    const n = (k: string) => {
      const v = kv.get(k);
      const x = v === undefined ? NaN : Number(v);
      return Number.isFinite(x) ? x : null;
    };
    return {
      stats: (stats?.rows ?? []).map((s) => ({
        questionId: str(s.question_id),
        seen: num(s.seen),
        correct: num(s.correct),
        wrong: num(s.wrong),
        favorite: bool(s.favorite),
        inWrongBook: bool(s.in_wrong_book),
        lastCorrect: boolOrNull(s.last_correct),
        flagged: bool(s.flagged),
        updatedAt: iso(s.updated_at),
      })),
      sessions: (sessions?.rows ?? []).map((s) => ({
        id: num(s.id),
        mode: str(s.mode),
        category: str(s.category),
        total: num(s.total),
        correct: num(s.correct),
        durationSec: num(s.duration_sec),
        createdAt: iso(s.created_at),
      })),
      events: (events?.rows ?? []).map((e) => ({
        id: num(e.id),
        questionId: str(e.question_id),
        correct: bool(e.correct),
        mode: str(e.mode),
        responseMs: numOrNull(e.response_ms),
        difficultyB100: numOrNull(e.difficulty_b100),
        answerChanges: numOrNull(e.answer_changes),
        audioPlays: numOrNull(e.audio_plays),
        firstActionMs: numOrNull(e.first_action_ms),
        firstChoiceCorrect: boolOrNull(e.first_choice_correct),
        chosenOption: numOrNull(e.chosen_option),
        guessed: boolOrNull(e.guessed),
        explainMs: numOrNull(e.explain_ms),
        grade: oneOf(e.grade, gradeEnum.options) as Grade | null,
        substituteFor: strOrNull(e.substitute_for),
        cause: oneOf(e.cause, causeEnum.options) as Cause | null,
        causeConfidence: oneOf(e.cause_confidence, ["high", "low"] as const),
        causeOverride: oneOf(e.cause_override, causeEnum.options) as Cause | null,
        createdAt: iso(e.created_at),
      })),
      cards: (cards?.rows ?? []).map((c) => ({
        id: num(c.id),
        cardKey: str(c.card_key),
        questionId: str(c.question_id),
        kind: (oneOf(c.kind, ["vocab", "phrase", "grammar"] as const) ?? "vocab") as "vocab" | "phrase" | "grammar",
        front: str(c.front),
        back: str(c.back),
        example: str(c.example),
        ease: num(c.ease),
        intervalDays: num(c.interval_days),
        reps: num(c.reps),
        lapses: num(c.lapses),
        dueAt: iso(c.due_at),
        lastGrade: numOrNull(c.last_grade),
        lastReviewedAt: c.last_reviewed_at === null || c.last_reviewed_at === undefined ? null : iso(c.last_reviewed_at),
        createdAt: iso(c.created_at),
        updatedAt: iso(c.updated_at ?? c.created_at),
      })),
      settings: {
        targetScore: n("targetScore"),
        examDate: kv.get("examDate") || null,
        dailyMinutes: n("dailyMinutes"),
        onboarded: kv.get("onboarded") === "1",
        seenListeningIntro: kv.get("seenListeningIntro") === "1",
        goalNudgeAt: kv.get("goalNudgeAt") || null,
      },
      lookups: (lookups?.rows ?? []).map((l) => ({
        word: str(l.word),
        questionId: strOrNull(l.question_id),
        createdAt: iso(l.created_at),
      })),
    };
  }),

  recordSession: action(recordSchema, async (ctx, args): Promise<{ ok: boolean; correctCount: number; eventIds: number[] }> => {
    const now = Date.now();
    const stmts: Stmt[] = [];
    const eventIdx: number[] = [];
    for (const r of args.results) {
      const wrongBook = (r.inWrongBook ?? !r.correct) ? 1 : 0;
      stmts.push({
        sql: `INSERT INTO question_stats (question_id, seen, correct, wrong, favorite, in_wrong_book, last_correct, flagged, updated_at)
              VALUES (?, 1, ?, ?, 0, ?, ?, 0, ?)
              ON CONFLICT(question_id) DO UPDATE SET
                seen = seen + 1,
                correct = correct + excluded.correct,
                wrong = wrong + excluded.wrong,
                in_wrong_book = excluded.in_wrong_book,
                last_correct = excluded.last_correct,
                updated_at = excluded.updated_at`,
        args: [r.questionId, r.correct ? 1 : 0, r.correct ? 0 : 1, wrongBook, r.correct ? 1 : 0, now],
      });
      eventIdx.push(stmts.length);
      stmts.push({
        sql: `INSERT INTO answer_events (question_id, correct, mode, response_ms, difficulty_b100, answer_changes, audio_plays,
                first_action_ms, first_choice_correct, chosen_option, guessed, explain_ms, grade, substitute_for, cause, cause_confidence, created_at)
              VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) RETURNING id`,
        args: [
          r.questionId,
          r.correct ? 1 : 0,
          args.mode,
          r.responseMs ?? null,
          r.difficultyB100 ?? null,
          r.answerChanges ?? null,
          r.audioPlays ?? null,
          r.firstActionMs ?? null,
          toBit(r.firstChoiceCorrect),
          r.chosenOption ?? null,
          r.guessed === undefined ? null : r.guessed ? 1 : 0,
          r.explainMs ?? null,
          r.grade ?? null,
          r.substituteFor ?? null,
          r.cause ?? null,
          r.causeConfidence ?? null,
          now,
        ],
      });
      // A miss, guess or hesitant answer makes this question's review card
      // due now, so the card and the question reinforce each other.
      if (r.grade && r.grade !== "stable") {
        stmts.push({ sql: "UPDATE review_cards SET due_at = ? WHERE question_id = ? AND due_at > ?", args: [now, r.questionId, now] });
      }
    }
    for (const u of args.wrongBookUpdates ?? []) {
      stmts.push({ sql: "UPDATE question_stats SET in_wrong_book = ? WHERE question_id = ?", args: [u.inWrongBook ? 1 : 0, u.questionId] });
    }
    for (const l of args.lookups ?? []) {
      stmts.push({ sql: "INSERT INTO word_lookups (word, question_id, created_at) VALUES (?, ?, ?)", args: [l.word.toLowerCase(), l.questionId, now] });
    }
    const correctCount = args.results.filter((r) => r.correct).length;
    stmts.push({
      sql: "INSERT INTO sessions (mode, category, total, correct, duration_sec, created_at) VALUES (?, ?, ?, ?, ?, ?)",
      args: [args.mode, args.category, args.results.length, correctCount, args.durationSec, now],
    });
    const results = await ctx.db.batch(stmts);
    const eventIds = eventIdx.map((i) => num(results[i]?.rows[0]?.id));
    return { ok: true, correctCount, eventIds };
  }),

  setCause: action(z.object({ eventId: z.number().int().positive(), cause: causeEnum.nullable() }), async (ctx, args) => {
    await ctx.db.execute("UPDATE answer_events SET cause_override = ? WHERE id = ?", [args.cause, args.eventId]);
    return { ok: true };
  }),

  toggleFavorite: action(z.object({ questionId: z.string().min(1).max(10), favorite: z.boolean() }), async (ctx, args) => {
    const fav = args.favorite ? 1 : 0;
    await ctx.db.execute(
      `INSERT INTO question_stats (question_id, seen, correct, wrong, favorite, in_wrong_book, last_correct, flagged, updated_at)
       VALUES (?, 0, 0, 0, ?, 0, NULL, 0, ?)
       ON CONFLICT(question_id) DO UPDATE SET favorite = excluded.favorite, updated_at = excluded.updated_at`,
      [args.questionId, fav, Date.now()],
    );
    return { ok: true };
  }),

  toggleFlag: action(z.object({ questionId: z.string().min(1).max(10), flagged: z.boolean() }), async (ctx, args) => {
    // updated_at is left alone on conflict: it drives review cooldowns.
    await ctx.db.execute(
      `INSERT INTO question_stats (question_id, seen, correct, wrong, favorite, in_wrong_book, last_correct, flagged, updated_at)
       VALUES (?, 0, 0, 0, 0, 0, NULL, ?, ?)
       ON CONFLICT(question_id) DO UPDATE SET flagged = excluded.flagged`,
      [args.questionId, args.flagged ? 1 : 0, Date.now()],
    );
    return { ok: true };
  }),

  saveSettings: action(
    z.object({
      targetScore: z.number().int().min(10).max(990).nullable().optional(),
      examDate: z.string().regex(/^\d{4}-\d{2}-\d{2}$/).nullable().optional(),
      dailyMinutes: z.number().int().min(5).max(240).nullable().optional(),
      onboarded: z.boolean().optional(),
      seenListeningIntro: z.boolean().optional(),
      goalNudgeAt: z.string().max(40).nullable().optional(),
    }),
    async (ctx, args) => {
      const now = Date.now();
      const stmts: Stmt[] = [];
      for (const key of SETTING_KEYS) {
        const v = args[key];
        if (v === undefined) continue;
        if (v === null) {
          stmts.push({ sql: "DELETE FROM settings WHERE key = ?", args: [key] });
          continue;
        }
        const value = typeof v === "boolean" ? (v ? "1" : "0") : String(v);
        stmts.push({
          sql: "INSERT INTO settings (key, value, updated_at) VALUES (?, ?, ?) ON CONFLICT(key) DO UPDATE SET value = excluded.value, updated_at = excluded.updated_at",
          args: [key, value, now],
        });
      }
      await ctx.db.batch(stmts);
      return { ok: true };
    },
  ),

  clearWrongBook: action(z.object({}), async (ctx) => {
    await ctx.db.execute("UPDATE question_stats SET in_wrong_book = 0, updated_at = ? WHERE in_wrong_book = 1", [Date.now()]);
    return { ok: true };
  }),

  addCards: action(z.object({ cards: z.array(cardInput).min(1).max(60) }), async (ctx, args) => {
    const now = Date.now();
    const results = await ctx.db.batch(
      args.cards.map((c) => ({
        sql: `INSERT INTO review_cards (card_key, question_id, kind, front, back, example, ease, interval_days, reps, lapses, due_at, created_at, updated_at)
              VALUES (?, ?, ?, ?, ?, ?, 2.5, 0, 0, 0, ?, ?, ?) ON CONFLICT(card_key) DO UPDATE SET updated_at = excluded.updated_at
              RETURNING created_at`,
        args: [c.cardKey, c.questionId, c.kind, c.front, c.back, c.example, now, now, now],
      })),
    );
    // Existing cards only get a new updated_at (when they were last missed); count new ones.
    const added = new Set<number>();
    results.forEach((r, i) => {
      if (r.rows.some((row) => num(row.created_at) === now)) added.add(i);
    });
    const firstOfKey = new Set(args.cards.map((c) => args.cards.findIndex((x) => x.cardKey === c.cardKey)));
    return { ok: true, added: [...added].filter((i) => firstOfKey.has(i)).length };
  }),

  /** 我的生字: a card per word (look:<word>) plus a record of where it was seen. */
  saveWords: action(
    z.object({
      words: z
        .array(
          z.object({
            word: z.string().trim().min(1).max(40),
            questionId: z.string().min(1).max(10),
            zh: z.string().trim().min(1).max(200),
            sentence: z.string().max(1200),
          }),
        )
        .min(1)
        .max(40),
    }),
    async (ctx, args) => {
      const now = Date.now();
      await ctx.db.batch(
        args.words.flatMap((w) => [
          {
            sql: `INSERT INTO review_cards (card_key, question_id, kind, front, back, example, ease, interval_days, reps, lapses, due_at, created_at, updated_at)
                  VALUES (?, ?, 'vocab', ?, ?, ?, 2.5, 0, 0, 0, ?, ?, ?) ON CONFLICT(card_key) DO UPDATE SET updated_at = excluded.updated_at`,
            args: [`look:${w.word.toLowerCase()}`, w.questionId, w.word, w.zh, w.sentence, now, now, now],
          },
          { sql: "INSERT INTO word_lookups (word, question_id, created_at) VALUES (?, ?, ?)", args: [w.word.toLowerCase(), w.questionId, now] },
        ]),
      );
      return { ok: true };
    },
  ),

  removeWords: action(z.object({ words: z.array(z.string().trim().min(1).max(40)).min(1).max(40) }), async (ctx, args) => {
    await ctx.db.batch(
      args.words.flatMap((w) => [
        { sql: "DELETE FROM review_cards WHERE card_key = ?", args: [`look:${w.toLowerCase()}`] },
        { sql: "DELETE FROM word_lookups WHERE word = ?", args: [w.toLowerCase()] },
      ]),
    );
    return { ok: true };
  }),

  gradeCard: action(
    z.object({ id: z.number().int().positive(), grade: z.union([z.literal(0), z.literal(1), z.literal(2)]) }),
    async (ctx, args) => {
      const r = await ctx.db.execute("SELECT ease, interval_days, reps, lapses FROM review_cards WHERE id = ?", [args.id]);
      const card = r.rows[0];
      if (!card) throw new Error("找不到這張複習卡，可能已被刪除。");
      const now = Date.now();
      let ease = num(card.ease);
      let reps = num(card.reps);
      let lapses = num(card.lapses);
      const prevInterval = num(card.interval_days);
      let intervalDays: number;
      if (args.grade === 0) {
        // Forgot: relearn in 10 minutes, ease drops.
        ease = Math.max(1.3, ease - 0.2);
        intervalDays = 10 / (60 * 24);
        reps = 0;
        lapses += 1;
      } else if (args.grade === 1) {
        // Fuzzy: short step forward, ease dips slightly.
        ease = Math.max(1.3, ease - 0.05);
        intervalDays = Math.max(1, prevInterval * 1.2);
        reps += 1;
      } else {
        // Remembered: 1 day, then 3 days, then interval × ease.
        ease = Math.min(2.8, ease + 0.05);
        intervalDays = reps === 0 ? 1 : reps === 1 ? 3 : Math.max(3, prevInterval * ease);
        reps += 1;
      }
      intervalDays = Math.min(intervalDays, 180);
      const dueAt = now + intervalDays * 86400000;
      await ctx.db.execute(
        "UPDATE review_cards SET ease = ?, interval_days = ?, reps = ?, lapses = ?, due_at = ?, last_grade = ?, last_reviewed_at = ?, updated_at = ? WHERE id = ?",
        [ease, intervalDays, reps, lapses, Math.round(dueAt), args.grade, now, now, args.id],
      );
      return { ok: true, dueAt: new Date(dueAt).toISOString(), intervalDays };
    },
  ),

  deleteCard: action(z.object({ id: z.number().int().positive() }), async (ctx, args) => {
    await ctx.db.execute("DELETE FROM review_cards WHERE id = ?", [args.id]);
    return { ok: true };
  }),

  /* ---------------- 學習區（單字） ---------------- */

  getVocab: action(z.object({}), async (ctx) => {
    const [words, lessons] = await ctx.db.batch([
      { sql: "SELECT word, box, due_at, reps, lapses, learned_at, updated_at FROM vocab_progress" },
      { sql: "SELECT id, completed_at, best_score, attempts FROM vocab_lessons" },
    ]);
    return {
      words: (words?.rows ?? []).map((r) => ({
        word: str(r.word),
        box: num(r.box),
        dueAt: num(r.due_at),
        reps: num(r.reps),
        lapses: num(r.lapses),
        learnedAt: numOrNull(r.learned_at),
        updatedAt: num(r.updated_at),
      })),
      lessons: (lessons?.rows ?? []).map((r) => ({
        id: str(r.id),
        completedAt: num(r.completed_at),
        bestScore: num(r.best_score),
        attempts: num(r.attempts),
      })),
    };
  }),

  saveVocab: action(
    z.object({
      words: z
        .array(
          z.object({
            word: z.string().min(1).max(60),
            box: z.number().int().min(0).max(10),
            dueAt: z.number().int().nonnegative(),
            reps: z.number().int().nonnegative(),
            lapses: z.number().int().nonnegative(),
            learnedAt: z.number().int().nonnegative().nullable(),
          }),
        )
        .max(80),
      lesson: z.object({ id: z.string().min(1).max(40), score: z.number().int().min(0).max(100) }).optional(),
    }),
    async (ctx, args) => {
      const now = Date.now();
      const stmts: Stmt[] = args.words.map((w) => ({
        sql: "INSERT INTO vocab_progress (word, box, due_at, reps, lapses, learned_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?) ON CONFLICT(word) DO UPDATE SET box = excluded.box, due_at = excluded.due_at, reps = excluded.reps, lapses = excluded.lapses, learned_at = COALESCE(vocab_progress.learned_at, excluded.learned_at), updated_at = excluded.updated_at",
        args: [w.word, w.box, w.dueAt, w.reps, w.lapses, w.learnedAt, now],
      }));
      if (args.lesson) {
        stmts.push({
          sql: "INSERT INTO vocab_lessons (id, completed_at, best_score, attempts) VALUES (?, ?, ?, 1) ON CONFLICT(id) DO UPDATE SET completed_at = excluded.completed_at, best_score = MAX(vocab_lessons.best_score, excluded.best_score), attempts = vocab_lessons.attempts + 1",
          args: [args.lesson.id, now, args.lesson.score],
        });
      }
      if (stmts.length > 0) await ctx.db.batch(stmts);
      return { ok: true };
    },
  ),

  /* ---------------- 複習（知識點） ---------------- */

  getKnowledge: action(z.object({}), async (ctx) => {
    const r = await ctx.db.execute(
      "SELECT item_id, box, due_at, reps, lapses, streak, status, added_at, updated_at FROM knowledge_progress",
    );
    return {
      items: r.rows.map((x) => ({
        id: str(x.item_id),
        box: num(x.box),
        dueAt: num(x.due_at),
        reps: num(x.reps),
        lapses: num(x.lapses),
        streak: num(x.streak),
        status: (oneOf(x.status, ["active", "graduated", "dismissed"] as const) ?? "active") as
          | "active"
          | "graduated"
          | "dismissed",
        addedAt: num(x.added_at),
        updatedAt: num(x.updated_at),
      })),
    };
  }),

  saveKnowledge: action(
    z.object({
      items: z
        .array(
          z.object({
            id: z.string().min(3).max(200),
            box: z.number().int().min(0).max(10),
            dueAt: z.number().int().nonnegative(),
            reps: z.number().int().nonnegative(),
            lapses: z.number().int().nonnegative(),
            streak: z.number().int().nonnegative(),
            status: z.enum(["active", "graduated", "dismissed"]),
          }),
        )
        .min(1)
        .max(80),
    }),
    async (ctx, args) => {
      const now = Date.now();
      await ctx.db.batch(
        args.items.map((it) => ({
          sql: "INSERT INTO knowledge_progress (item_id, box, due_at, reps, lapses, streak, status, added_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?) ON CONFLICT(item_id) DO UPDATE SET box = excluded.box, due_at = excluded.due_at, reps = excluded.reps, lapses = excluded.lapses, streak = excluded.streak, status = excluded.status, updated_at = excluded.updated_at",
          args: [it.id, it.box, it.dueAt, it.reps, it.lapses, it.streak, it.status, now, now],
        })),
      );
      return { ok: true };
    },
  ),

  resetProgress: action(z.object({}), async (ctx) => {
    await ctx.db.batch([
      { sql: "DELETE FROM question_stats" },
      { sql: "DELETE FROM sessions" },
      { sql: "DELETE FROM answer_events" },
      { sql: "DELETE FROM review_cards" },
      { sql: "DELETE FROM knowledge_progress" },
      { sql: "DELETE FROM word_lookups" },
    ]);
    return { ok: true };
  }),
};

export type Actions = typeof actions;
export type ActionName = keyof Actions;
