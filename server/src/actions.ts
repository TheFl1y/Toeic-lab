import {
  defineAction,
  z,
  type ActionsModule,
  type Ctx,
} from "@hatch/space-sdk";
import { and, asc, desc, eq, gt, inArray, ne, sql } from "drizzle-orm";
import { mediaPrivileged } from "@space/privileged";
import * as schema from "./schema";

const statSchema = z.object({
  questionId: z.string(),
  seen: z.number(),
  correct: z.number(),
  wrong: z.number(),
  favorite: z.boolean(),
  inWrongBook: z.boolean(),
  lastCorrect: z.boolean().nullable(),
  flagged: z.boolean(),
  updatedAt: z.string(),
});

const sessionSchema = z.object({
  id: z.number(),
  mode: z.string(),
  category: z.string(),
  total: z.number(),
  correct: z.number(),
  durationSec: z.number(),
  createdAt: z.string(),
});

const causeEnum = z.enum(["time", "trap", "concept", "vocab", "misread", "careless", "unknown"]);

const eventSchema = z.object({
  id: z.number(),
  questionId: z.string(),
  correct: z.boolean(),
  mode: z.string(),
  responseMs: z.number().nullable(),
  difficultyB100: z.number().nullable(),
  answerChanges: z.number().nullable(),
  audioPlays: z.number().nullable(),
  firstActionMs: z.number().nullable(),
  firstChoiceCorrect: z.boolean().nullable(),
  chosenOption: z.number().nullable(),
  guessed: z.boolean().nullable(),
  explainMs: z.number().nullable(),
  grade: z.enum(["stable", "shaky", "guess", "wrong"]).nullable(),
  substituteFor: z.string().nullable(),
  cause: causeEnum.nullable(),
  causeConfidence: z.enum(["high", "low"]).nullable(),
  causeOverride: causeEnum.nullable(),
  createdAt: z.string(),
});

const settingsSchema = z.object({
  targetScore: z.number().nullable(),
  examDate: z.string().nullable(),
  dailyMinutes: z.number().nullable(),
  onboarded: z.boolean(),
  seenListeningIntro: z.boolean(),
  /** When the user last answered a daily-goal adjustment suggestion. */
  goalNudgeAt: z.string().nullable(),
});

const SETTING_KEYS = [
  "targetScore",
  "examDate",
  "dailyMinutes",
  "onboarded",
  "seenListeningIntro",
  "goalNudgeAt",
] as const;

const gradeEnum = z.enum(["stable", "shaky", "guess", "wrong"]);
const toBool = (v: number | null) => (v === null ? null : v === 1);

const cardSchema = z.object({
  id: z.number(),
  cardKey: z.string(),
  questionId: z.string(),
  kind: z.enum(["vocab", "phrase", "grammar"]),
  front: z.string(),
  back: z.string(),
  example: z.string(),
  ease: z.number(),
  intervalDays: z.number(),
  reps: z.number(),
  lapses: z.number(),
  dueAt: z.string(),
  lastGrade: z.number().nullable(),
  lastReviewedAt: z.string().nullable(),
  createdAt: z.string(),
});

type CardRow = typeof schema.reviewCards.$inferSelect;

function serializeCard(c: CardRow) {
  return {
    id: c.id,
    cardKey: c.cardKey,
    questionId: c.questionId,
    kind: c.kind,
    front: c.front,
    back: c.back,
    example: c.example,
    ease: c.ease,
    intervalDays: c.intervalDays,
    reps: c.reps,
    lapses: c.lapses,
    dueAt: c.dueAt.toISOString(),
    lastGrade: c.lastGrade ?? null,
    lastReviewedAt: c.lastReviewedAt ? c.lastReviewedAt.toISOString() : null,
    createdAt: c.createdAt.toISOString(),
  };
}

/* ------------------------------------------------------------------ */
/* Question bank (database-backed).                                    */
/* ------------------------------------------------------------------ */

const bankGroupSchema = z.object({
  id: z.string(),
  part: z.number(),
  category: z.enum(["listening", "reading"]),
  title: z.string(),
  stimulus: z.string(),
  stimulusTitle: z.string(),
  graphic: z.string().nullable(),
  graphicTitle: z.string().nullable(),
  scene: z.string(),
});

const bankQuestionSchema = z.object({
  id: z.string(),
  groupId: z.string().nullable(),
  category: z.enum(["vocab", "phrase", "grammar", "listening", "reading"]),
  topic: z.string(),
  stem: z.string(),
  options: z.array(z.string()),
  glosses: z.array(z.string()),
  answer: z.number(),
  translation: z.string(),
  why: z.string(),
  keyPoint: z.string(),
  part: z.number(),
  groupLabel: z.string().nullable(),
  blankIndex: z.number().nullable(),
  level: z.number().nullable(),
  scene: z.string(),
});

const wordFormSchema = z.object({
  word: z.string(),
  pos: z.string(),
  gloss: z.string(),
});

const bankFamilySchema = z.object({
  base: z.string(),
  basePos: z.string(),
  baseGloss: z.string(),
  forms: z.array(wordFormSchema),
  related: z.array(wordFormSchema),
  collocations: z.array(z.string()),
});

const bankMediaSchema = z.object({
  groupId: z.string(),
  kind: z.enum(["audio", "image"]),
  fileName: z.string(),
  status: z.enum(["pending", "ready", "failed"]),
  url: z.string().nullable(),
  error: z.string().nullable(),
});

type MediaRow = typeof schema.mediaAssets.$inferSelect;

async function mediaUrl(
  ctx: Ctx,
  row: MediaRow,
): Promise<string | null> {
  if (row.status !== "ready" || !row.blobKey) return null;
  try {
    return await ctx.blobs.getUrl(row.blobKey);
  } catch {
    return null;
  }
}

async function serializeMedia(ctx: Ctx, row: MediaRow) {
  return {
    groupId: row.groupId,
    kind: row.kind,
    fileName: row.fileName,
    status: row.status,
    url: await mediaUrl(ctx, row),
    error: row.error,
  };
}

/**
 * Makes sure one media asset's bytes exist in blob storage, generating
 * them from the database record when they don't: audio is synthesized
 * from the group transcript + stored speaker voices, photos are
 * fetched from their recorded source URL. Returns the updated row.
 */
async function ensureMedia(ctx: Ctx, row: MediaRow): Promise<MediaRow> {
  if (row.status === "ready" && row.blobKey) {
    const head = await ctx.blobs.head(row.blobKey).catch(() => null);
    if (head) return row;
  }
  const db = ctx.db<typeof schema>();
  try {
    let base64: string;
    let contentType: string;
    let bytes: number;
    if (row.kind === "audio") {
      const groups = await db
        .select()
        .from(schema.questionGroups)
        .where(eq(schema.questionGroups.id, row.groupId))
        .limit(1);
      const group = groups[0];
      if (!group) throw new Error(`找不到題組 ${row.groupId} 的逐字稿。`);
      const speakers = JSON.parse(row.speakersJson ?? "[]") as {
        label: string;
        voice: string;
      }[];
      if (speakers.length === 0) throw new Error("這組聽力沒有語音設定。");
      const out = await ctx.executePrivileged(
        mediaPrivileged.synthesizeAudio,
        {
          part: group.part,
          transcript: group.stimulus,
          speakers,
          speed: row.speed ?? 105,
          gapMs: row.gapMs ?? 0,
          firstGapMs: row.firstGapMs ?? 0,
        },
      );
      base64 = out.base64;
      contentType = out.contentType;
      bytes = out.bytes;
    } else {
      if (!row.sourceUrl) throw new Error("這張照片沒有來源網址。");
      const out = await ctx.executePrivileged(mediaPrivileged.fetchPhoto, {
        url: row.sourceUrl,
      });
      base64 = out.base64;
      contentType = out.contentType;
      bytes = out.bytes;
    }
    const blobKey = `bank/${row.kind}/${row.fileName}`;
    await ctx.blobs.put(blobKey, Buffer.from(base64, "base64"), {
      contentType,
    });
    const updated: MediaRow = {
      ...row,
      blobKey,
      contentType,
      byteSize: bytes,
      status: "ready",
      error: null,
      updatedAt: new Date(),
    };
    await db
      .update(schema.mediaAssets)
      .set({
        blobKey,
        contentType,
        byteSize: bytes,
        status: "ready",
        error: null,
        updatedAt: updated.updatedAt,
      })
      .where(eq(schema.mediaAssets.id, row.id));
    return updated;
  } catch (e) {
    const message = e instanceof Error ? e.message : String(e);
    // Speech-service rate limiting is transient: keep the asset pending
    // so the client waits and retries instead of showing a failure.
    const rateLimited = /rate limited|HTTP 429/i.test(message);
    const updated: MediaRow = {
      ...row,
      status: rateLimited ? "pending" : "failed",
      error: message.slice(0, 300),
      updatedAt: new Date(),
    };
    await db
      .update(schema.mediaAssets)
      .set({ status: updated.status, error: updated.error, updatedAt: updated.updatedAt })
      .where(eq(schema.mediaAssets.id, row.id))
      .catch(() => undefined);
    return updated;
  }
}

function isRateLimited(row: MediaRow): boolean {
  return row.status === "pending" && /rate limited|HTTP 429/i.test(row.error ?? "");
}

/**
 * Runs ensureMedia over rows in small waves. Speech synthesis is rate
 * limited, so concurrency stays low and a batch stops as soon as the
 * service asks us to slow down; the rest stays pending for a later pass.
 */
async function ensureMediaBatch(
  ctx: Ctx,
  rows: MediaRow[],
  concurrency: number,
): Promise<MediaRow[]> {
  const out: MediaRow[] = [];
  for (let start = 0; start < rows.length; start += concurrency) {
    const wave = rows.slice(start, start + concurrency);
    const done = await Promise.all(wave.map((row) => ensureMedia(ctx, row)));
    out.push(...done);
    if (done.some(isRateLimited)) break;
  }
  return out;
}

export const Actions = {
  getQuestionBank: defineAction({
    description:
      "Returns the whole question bank from the database: groups (transcripts/passages), questions with options and explanations, word families, and media asset status/URLs.",
    request: z.object({}),
    response: z.object({
      groups: z.array(bankGroupSchema),
      questions: z.array(bankQuestionSchema),
      families: z.array(bankFamilySchema),
      media: z.array(bankMediaSchema),
    }),
    async handler(ctx) {
      const db = ctx.db<typeof schema>();
      const [groupRows, questionRows, optionRows, familyRows, entryRows, mediaRows] =
        await Promise.all([
          db.select().from(schema.questionGroups).orderBy(asc(schema.questionGroups.sortOrder)),
          db.select().from(schema.questions).orderBy(asc(schema.questions.sortOrder)),
          db.select().from(schema.questionOptions).orderBy(asc(schema.questionOptions.questionId), asc(schema.questionOptions.idx)),
          db.select().from(schema.wordFamilies).orderBy(asc(schema.wordFamilies.sortOrder)),
          db.select().from(schema.wordFamilyEntries).orderBy(asc(schema.wordFamilyEntries.base), asc(schema.wordFamilyEntries.kind), asc(schema.wordFamilyEntries.sortOrder)),
          db.select().from(schema.mediaAssets).orderBy(asc(schema.mediaAssets.id)),
        ]);
      const optionsByQuestion = new Map<string, { options: string[]; glosses: string[] }>();
      for (const o of optionRows) {
        const entry = optionsByQuestion.get(o.questionId) ?? { options: [], glosses: [] };
        entry.options[o.idx] = o.text;
        entry.glosses[o.idx] = o.gloss;
        optionsByQuestion.set(o.questionId, entry);
      }
      const entriesByBase = new Map<string, typeof entryRows>();
      for (const e of entryRows) {
        const arr = entriesByBase.get(e.base) ?? [];
        arr.push(e);
        entriesByBase.set(e.base, arr);
      }
      return {
        groups: groupRows.map((g) => ({
          id: g.id,
          part: g.part,
          category: g.category,
          title: g.title,
          stimulus: g.stimulus,
          stimulusTitle: g.stimulusTitle,
          graphic: g.graphic,
          graphicTitle: g.graphicTitle,
          scene: g.scene,
        })),
        questions: questionRows.map((q) => ({
          id: q.id,
          groupId: q.groupId,
          category: q.category,
          topic: q.topic,
          stem: q.stem,
          options: optionsByQuestion.get(q.id)?.options ?? [],
          glosses: optionsByQuestion.get(q.id)?.glosses ?? [],
          answer: q.answer,
          translation: q.translation,
          why: q.why,
          keyPoint: q.keyPoint,
          part: q.part,
          groupLabel: q.groupLabel,
          blankIndex: q.blankIndex,
          level: q.level,
          scene: q.scene,
        })),
        families: familyRows.map((f) => {
          const entries = entriesByBase.get(f.base) ?? [];
          const pick = (kind: string) =>
            entries
              .filter((e) => e.kind === kind)
              .map((e) => ({ word: e.word, pos: e.pos, gloss: e.gloss }));
          return {
            base: f.base,
            basePos: f.basePos,
            baseGloss: f.baseGloss,
            forms: pick("form"),
            related: pick("related"),
            collocations: entries
              .filter((e) => e.kind === "collocation")
              .map((e) => e.word),
          };
        }),
        media: await Promise.all(mediaRows.map((row) => serializeMedia(ctx, row))),
      };
    },
  }),

  getMedia: defineAction({
    description:
      "Returns playable audio/photo URLs for the given question groups, generating and storing any missing media from the database transcript/settings first.",
    request: z.object({
      groupIds: z.array(z.string().min(1).max(20)).min(1).max(30),
    }),
    response: z.object({ media: z.array(bankMediaSchema) }),
    privileged: [mediaPrivileged.synthesizeAudio, mediaPrivileged.fetchPhoto],
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      const rows = await db
        .select()
        .from(schema.mediaAssets)
        .where(inArray(schema.mediaAssets.groupId, args.groupIds));
      const ensured = await ensureMediaBatch(ctx, rows, 2);
      return {
        media: await Promise.all(ensured.map((row) => serializeMedia(ctx, row))),
      };
    },
  }),

  seedMedia: defineAction({
    description:
      "Generates and stores up to `limit` not-yet-ready listening audio clips and Part 1 photos from the database transcripts/settings; safe to call repeatedly.",
    request: z.object({
      limit: z.number().int().min(1).max(250).default(24),
    }),
    response: z.object({
      generated: z.number(),
      failed: z.number(),
      remaining: z.number(),
    }),
    privileged: [mediaPrivileged.synthesizeAudio, mediaPrivileged.fetchPhoto],
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      const pending = await db
        .select()
        .from(schema.mediaAssets)
        .where(ne(schema.mediaAssets.status, "ready"))
        .orderBy(asc(schema.mediaAssets.id))
        .limit(args.limit);
      const ensured = await ensureMediaBatch(ctx, pending, 2);
      const generated = ensured.filter((r) => r.status === "ready").length;
      const failed = ensured.length - generated;
      const rest = await db
        .select({ id: schema.mediaAssets.id })
        .from(schema.mediaAssets)
        .where(ne(schema.mediaAssets.status, "ready"));
      ctx.invalidateQueries();
      return { generated, failed, remaining: rest.length };
    },
  }),

  getProgress: defineAction({
    description:
      "Returns per-question stats, recent sessions, the full timestamped answer-event history (the mastery engine replays it to schedule every question), spaced-repetition review cards, and study settings.",
    request: z.object({}),
    response: z.object({
      stats: z.array(statSchema),
      sessions: z.array(sessionSchema),
      events: z.array(eventSchema),
      cards: z.array(cardSchema),
      settings: settingsSchema,
      lookups: z.array(z.object({ word: z.string(), questionId: z.string().nullable(), createdAt: z.string() })),
    }),
    async handler(ctx) {
      const db = ctx.db<typeof schema>();
      const stats = await db.select().from(schema.questionStats);
      const sessions = await db
        .select()
        .from(schema.sessions)
        .orderBy(desc(schema.sessions.id))
        .limit(400);
      const events = await db
        .select()
        .from(schema.answerEvents)
        .orderBy(desc(schema.answerEvents.id))
        .limit(30000);
      const cards = await db
        .select()
        .from(schema.reviewCards)
        .orderBy(schema.reviewCards.dueAt);
      const settingRows = await db.select().from(schema.settings);
      const lookupRows = await db
        .select()
        .from(schema.wordLookups)
        .orderBy(desc(schema.wordLookups.id))
        .limit(3000);
      const kv = new Map<string, string>(
        settingRows.map((r: { key: string; value: string }) => [r.key, r.value]),
      );
      const num = (k: string) => {
        const v = kv.get(k);
        const n = v === undefined ? NaN : Number(v);
        return Number.isFinite(n) ? n : null;
      };
      return {
        stats: stats.map((s) => ({
          questionId: s.questionId,
          seen: s.seen,
          correct: s.correct,
          wrong: s.wrong,
          favorite: s.favorite === 1,
          inWrongBook: s.inWrongBook === 1,
          lastCorrect: s.lastCorrect === null ? null : s.lastCorrect === 1,
          flagged: s.flagged === 1,
          updatedAt: s.updatedAt.toISOString(),
        })),
        sessions: sessions.map((s) => ({
          id: s.id,
          mode: s.mode,
          category: s.category,
          total: s.total,
          correct: s.correct,
          durationSec: s.durationSec,
          createdAt: s.createdAt.toISOString(),
        })),
        // Oldest first so the client model can read them chronologically.
        events: events.reverse().map((e) => ({
          id: e.id,
          questionId: e.questionId,
          correct: e.correct === 1,
          mode: e.mode,
          responseMs: e.responseMs,
          difficultyB100: e.difficultyB100,
          answerChanges: e.answerChanges,
          audioPlays: e.audioPlays,
          firstActionMs: e.firstActionMs ?? null,
          firstChoiceCorrect: toBool(e.firstChoiceCorrect ?? null),
          chosenOption: e.chosenOption ?? null,
          guessed: toBool(e.guessed ?? null),
          explainMs: e.explainMs ?? null,
          grade: gradeEnum.safeParse(e.grade).success ? e.grade : null,
          substituteFor: e.substituteFor ?? null,
          cause: causeEnum.safeParse(e.cause).success ? e.cause : null,
          causeConfidence: e.causeConfidence === "high" || e.causeConfidence === "low" ? e.causeConfidence : null,
          causeOverride: causeEnum.safeParse(e.causeOverride).success ? e.causeOverride : null,
          createdAt: e.createdAt.toISOString(),
        })),
        cards: cards.map(serializeCard),
        settings: {
          targetScore: num("targetScore"),
          examDate: kv.get("examDate") || null,
          dailyMinutes: num("dailyMinutes"),
          onboarded: kv.get("onboarded") === "1",
          seenListeningIntro: kv.get("seenListeningIntro") === "1",
          goalNudgeAt: kv.get("goalNudgeAt") || null,
        },
        lookups: lookupRows.reverse().map((l: { word: string; questionId: string | null; createdAt: Date }) => ({
          word: l.word,
          questionId: l.questionId,
          createdAt: l.createdAt.toISOString(),
        })),
      };
    },
  }),

  recordSession: defineAction({
    description:
      "Records a finished quiz session with per-question answer events (active timing, first-choice timing, change direction, chosen option, guess flag, explanation time, grade), updates question stats, and sets wrong-book membership as decided by the client mastery engine (a lucky guess or a hesitant first fix stays in; only repeated stable answers graduate).",
    request: z.object({
      mode: z.enum(["practice", "exam"]),
      category: z.string().min(1).max(30),
      durationSec: z.number().int().min(0).max(86400),
      results: z
        .array(
          z.object({
            questionId: z.string().min(1).max(10),
            correct: z.boolean(),
            responseMs: z.number().int().min(0).max(1800000).nullable().optional(),
            difficultyB100: z.number().int().min(-400).max(400).optional(),
            answerChanges: z.number().int().min(0).max(50).optional(),
            audioPlays: z.number().int().min(0).max(50).optional(),
            firstActionMs: z.number().int().min(0).max(1800000).nullable().optional(),
            firstChoiceCorrect: z.boolean().nullable().optional(),
            chosenOption: z.number().int().min(0).max(3).nullable().optional(),
            guessed: z.boolean().optional(),
            explainMs: z.number().int().min(0).max(1800000).nullable().optional(),
            grade: gradeEnum.optional(),
            substituteFor: z.string().min(1).max(10).nullable().optional(),
            // Wrong-book membership after this answer (mastery engine).
            inWrongBook: z.boolean().optional(),
            // Engine's guess at why a miss happened.
            cause: causeEnum.optional(),
            causeConfidence: z.enum(["high", "low"]).optional(),
          }),
        )
        .min(1)
        .max(200),
      // Wrong-book changes for questions not answered in this set (a due
      // question whose same-topic sibling was answered in its place).
      wrongBookUpdates: z
        .array(z.object({ questionId: z.string().min(1).max(10), inWrongBook: z.boolean() }))
        .max(200)
        .optional(),
      // Words looked up in passages during this set.
      lookups: z
        .array(z.object({ word: z.string().min(1).max(40), questionId: z.string().min(1).max(10).nullable() }))
        .max(200)
        .optional(),
    }),
    response: z.object({ ok: z.boolean(), correctCount: z.number(), eventIds: z.array(z.number()) }),
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      const now = new Date();
      const correctCount = args.results.filter((r) => r.correct).length;
      const eventIds: number[] = [];
      for (const r of args.results) {
        const wrongBook = (r.inWrongBook ?? !r.correct) ? 1 : 0;
        await db
          .insert(schema.questionStats)
          .values({
            questionId: r.questionId,
            seen: 1,
            correct: r.correct ? 1 : 0,
            wrong: r.correct ? 0 : 1,
            favorite: 0,
            inWrongBook: wrongBook,
            lastCorrect: r.correct ? 1 : 0,
            updatedAt: now,
          })
          .onConflictDoUpdate({
            target: schema.questionStats.questionId,
            set: {
              seen: sql`${schema.questionStats.seen} + 1`,
              correct: sql`${schema.questionStats.correct} + ${r.correct ? 1 : 0}`,
              wrong: sql`${schema.questionStats.wrong} + ${r.correct ? 0 : 1}`,
              inWrongBook: wrongBook,
              lastCorrect: r.correct ? 1 : 0,
              updatedAt: now,
            },
          });
        const inserted = await db.insert(schema.answerEvents).values({
          questionId: r.questionId,
          correct: r.correct ? 1 : 0,
          mode: args.mode,
          responseMs: r.responseMs ?? null,
          difficultyB100: r.difficultyB100 ?? null,
          answerChanges: r.answerChanges ?? null,
          audioPlays: r.audioPlays ?? null,
          firstActionMs: r.firstActionMs ?? null,
          firstChoiceCorrect:
            r.firstChoiceCorrect === undefined || r.firstChoiceCorrect === null
              ? null
              : r.firstChoiceCorrect
                ? 1
                : 0,
          chosenOption: r.chosenOption ?? null,
          guessed: r.guessed === undefined ? null : r.guessed ? 1 : 0,
          explainMs: r.explainMs ?? null,
          grade: r.grade ?? null,
          substituteFor: r.substituteFor ?? null,
          cause: r.cause ?? null,
          causeConfidence: r.causeConfidence ?? null,
          createdAt: now,
        }).returning({ id: schema.answerEvents.id });
        eventIds.push(inserted[0]?.id ?? 0);
        // A miss, guess or hesitant answer makes this question's review
        // card due now, so the card and the question reinforce each other.
        if (r.grade && r.grade !== "stable") {
          await db
            .update(schema.reviewCards)
            .set({ dueAt: now })
            .where(and(eq(schema.reviewCards.questionId, r.questionId), gt(schema.reviewCards.dueAt, now)));
        }
      }
      for (const l of args.lookups ?? []) {
        await db.insert(schema.wordLookups).values({
          word: l.word.toLowerCase(),
          questionId: l.questionId,
          createdAt: now,
        });
      }
      for (const u of args.wrongBookUpdates ?? []) {
        await db
          .update(schema.questionStats)
          .set({ inWrongBook: u.inWrongBook ? 1 : 0 })
          .where(eq(schema.questionStats.questionId, u.questionId));
      }
      await db.insert(schema.sessions).values({
        mode: args.mode,
        category: args.category,
        total: args.results.length,
        correct: correctCount,
        durationSec: args.durationSec,
        createdAt: now,
      });
      ctx.invalidateQueries();
      return { ok: true, correctCount, eventIds };
    },
  }),

  toggleFavorite: defineAction({
    description: "Marks or unmarks a question as a favorite.",
    request: z.object({
      questionId: z.string().min(1).max(10),
      favorite: z.boolean(),
    }),
    response: z.object({ ok: z.boolean() }),
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      const now = new Date();
      await db
        .insert(schema.questionStats)
        .values({
          questionId: args.questionId,
          seen: 0,
          correct: 0,
          wrong: 0,
          favorite: args.favorite ? 1 : 0,
          inWrongBook: 0,
          lastCorrect: null,
          updatedAt: now,
        })
        .onConflictDoUpdate({
          target: schema.questionStats.questionId,
          set: { favorite: args.favorite ? 1 : 0, updatedAt: now },
        });
      ctx.invalidateQueries();
      return { ok: true };
    },
  }),

  setCause: defineAction({
    description:
      "Records the user's correction of why a missed answer happened (or clears it with null); the engine learns from these corrections.",
    request: z.object({ eventId: z.number().int().positive(), cause: causeEnum.nullable() }),
    response: z.object({ ok: z.boolean() }),
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      await db
        .update(schema.answerEvents)
        .set({ causeOverride: args.cause })
        .where(eq(schema.answerEvents.id, args.eventId));
      ctx.invalidateQueries();
      return { ok: true };
    },
  }),

  toggleFlag: defineAction({
    description: "Marks or unmarks a question as suspicious (wrong key / unclear explanation).",
    request: z.object({
      questionId: z.string().min(1).max(10),
      flagged: z.boolean(),
    }),
    response: z.object({ ok: z.boolean() }),
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      const now = new Date();
      await db
        .insert(schema.questionStats)
        .values({
          questionId: args.questionId,
          seen: 0,
          correct: 0,
          wrong: 0,
          favorite: 0,
          inWrongBook: 0,
          lastCorrect: null,
          flagged: args.flagged ? 1 : 0,
          updatedAt: now,
        })
        .onConflictDoUpdate({
          target: schema.questionStats.questionId,
          // updatedAt is left alone: it drives review cooldowns.
          set: { flagged: args.flagged ? 1 : 0 },
        });
      ctx.invalidateQueries();
      return { ok: true };
    },
  }),

  saveSettings: defineAction({
    description:
      "Saves study settings: target score, exam date (YYYY-MM-DD), daily minutes, and onboarding / intro flags.",
    request: z.object({
      targetScore: z.number().int().min(10).max(990).nullable().optional(),
      examDate: z
        .string()
        .regex(/^\d{4}-\d{2}-\d{2}$/)
        .nullable()
        .optional(),
      dailyMinutes: z.number().int().min(5).max(240).nullable().optional(),
      onboarded: z.boolean().optional(),
      seenListeningIntro: z.boolean().optional(),
      goalNudgeAt: z.string().max(40).nullable().optional(),
    }),
    response: z.object({ ok: z.boolean() }),
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      const now = new Date();
      for (const key of SETTING_KEYS) {
        const v = args[key];
        if (v === undefined) continue;
        if (v === null) {
          await db.delete(schema.settings).where(eq(schema.settings.key, key));
          continue;
        }
        const value = typeof v === "boolean" ? (v ? "1" : "0") : String(v);
        await db
          .insert(schema.settings)
          .values({ key, value, updatedAt: now })
          .onConflictDoUpdate({
            target: schema.settings.key,
            set: { value, updatedAt: now },
          });
      }
      ctx.invalidateQueries();
      return { ok: true };
    },
  }),

  clearWrongBook: defineAction({
    description: "Empties the wrong-question book without deleting answer history.",
    request: z.object({}),
    response: z.object({ ok: z.boolean() }),
    async handler(ctx) {
      const db = ctx.db<typeof schema>();
      await db
        .update(schema.questionStats)
        .set({ inWrongBook: 0, updatedAt: new Date() })
        .where(eq(schema.questionStats.inWrongBook, 1));
      ctx.invalidateQueries();
      return { ok: true };
    },
  }),

  addCards: defineAction({
    description:
      "Adds vocabulary/phrase/grammar review cards (from question explanations) to the spaced-repetition deck; cards already in the deck keep their schedule.",
    request: z.object({
      cards: z
        .array(
          z.object({
            cardKey: z.string().min(1).max(80),
            questionId: z.string().min(1).max(10),
            kind: z.enum(["vocab", "phrase", "grammar"]),
            front: z.string().trim().min(1).max(600),
            back: z.string().trim().min(1).max(2500),
            example: z.string().max(1200),
          }),
        )
        .min(1)
        .max(60),
    }),
    response: z.object({ ok: z.boolean(), added: z.number() }),
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      const now = new Date();
      let added = 0;
      for (const c of args.cards) {
        const inserted = await db
          .insert(schema.reviewCards)
          .values({
            cardKey: c.cardKey,
            questionId: c.questionId,
            kind: c.kind,
            front: c.front,
            back: c.back,
            example: c.example,
            ease: 2.5,
            intervalDays: 0,
            reps: 0,
            lapses: 0,
            dueAt: now,
            createdAt: now,
            updatedAt: now,
          })
          .onConflictDoNothing({ target: schema.reviewCards.cardKey })
          .returning({ id: schema.reviewCards.id });
        added += inserted.length;
      }
      ctx.invalidateQueries();
      return { ok: true, added };
    },
  }),

  gradeCard: defineAction({
    description:
      "Grades a review card (0=forgot, 1=fuzzy, 2=remembered) and reschedules it with SM-2-lite spaced repetition.",
    request: z.object({
      id: z.number().int().positive(),
      grade: z.union([z.literal(0), z.literal(1), z.literal(2)]),
    }),
    response: z.object({
      ok: z.boolean(),
      dueAt: z.string(),
      intervalDays: z.number(),
    }),
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      const rows = await db
        .select()
        .from(schema.reviewCards)
        .where(eq(schema.reviewCards.id, args.id))
        .limit(1);
      const card = rows[0];
      if (!card) throw new Error("找不到這張複習卡，可能已被刪除。");
      const now = new Date();
      let ease = card.ease;
      let intervalDays: number;
      let reps = card.reps;
      let lapses = card.lapses;
      if (args.grade === 0) {
        // Forgot: relearn in 10 minutes, ease drops.
        ease = Math.max(1.3, ease - 0.2);
        intervalDays = 10 / (60 * 24);
        reps = 0;
        lapses += 1;
      } else if (args.grade === 1) {
        // Fuzzy: short step forward, ease dips slightly.
        ease = Math.max(1.3, ease - 0.05);
        intervalDays = Math.max(1, card.intervalDays * 1.2);
        reps += 1;
      } else {
        // Remembered: 1 day, then 3 days, then interval × ease.
        ease = Math.min(2.8, ease + 0.05);
        intervalDays =
          card.reps === 0 ? 1 : card.reps === 1 ? 3 : Math.max(3, card.intervalDays * ease);
        reps += 1;
      }
      intervalDays = Math.min(intervalDays, 180);
      const dueAt = new Date(now.getTime() + intervalDays * 24 * 60 * 60 * 1000);
      await db
        .update(schema.reviewCards)
        .set({ ease, intervalDays, reps, lapses, dueAt, lastGrade: args.grade, lastReviewedAt: now, updatedAt: now })
        .where(eq(schema.reviewCards.id, args.id));
      ctx.invalidateQueries();
      return { ok: true, dueAt: dueAt.toISOString(), intervalDays };
    },
  }),

  deleteCard: defineAction({
    description: "Deletes one review card from the deck.",
    request: z.object({ id: z.number().int().positive() }),
    response: z.object({ ok: z.boolean() }),
    async handler(ctx, args) {
      const db = ctx.db<typeof schema>();
      await db.delete(schema.reviewCards).where(eq(schema.reviewCards.id, args.id));
      ctx.invalidateQueries();
      return { ok: true };
    },
  }),

  resetProgress: defineAction({
    description:
      "Deletes all learning progress: question stats, favorites, wrong book, session history, answer events, and review cards. Study settings (goal, exam date) are kept.",
    request: z.object({}),
    response: z.object({ ok: z.boolean() }),
    async handler(ctx) {
      const db = ctx.db<typeof schema>();
      await db.delete(schema.questionStats);
      await db.delete(schema.sessions);
      await db.delete(schema.answerEvents);
      await db.delete(schema.reviewCards);
      await db.delete(schema.wordLookups);
      ctx.invalidateQueries();
      return { ok: true };
    },
  }),
} satisfies ActionsModule;
