// Mastery engine: turns the raw answer history into a schedule for every
// question, and builds the daily sets from it.
//
// Why: right/wrong alone misleads. A 50-second struggle that ends correct,
// a lucky guess, and an instant confident answer all look the same as
// "correct". Each answer is graded (adaptive.ts gradeAnswer):
//   stable / shaky / guess / wrong
// and each question then carries its own spaced-repetition state:
//   - wrong or guess  -> back tomorrow (sooner if the explanation was skipped)
//   - shaky           -> back in 1-4 days, ideally as a same-topic sibling
//   - stable          -> interval grows; first-sight stable = mastered,
//                        a once-missed item needs two spaced stable answers
//   - mastered        -> out of rotation; an occasional spot check only
// A same-session "stable" right after seeing the explanation earns no
// credit (it is memory of the answer, not skill), so items cannot
// graduate the same day they were missed.
//
// Topic-level mastery (Beta posterior over graded evidence) drives weak-
// topic focus and topic graduation; distractor analysis finds recurring
// traps; per-set pace/accuracy drift finds the user's fatigue point, which
// sets the recommended set length.

import {
  LISTENING_QUESTIONS,
  PART5_QUESTIONS,
  QUESTION_BY_ID,
  READING_QUESTIONS,
  familyForWord,
  questionGroups,
  sceneOf,
  type Category,
  type Question,
} from "./bank";
import {
  CATEGORY_WEIGHTS,
  difficultyOf,
  gradeOfEvent,
  levelForB,
  paceBudgetSec,
  pickNext,
  type Estimate,
  type EventLike,
  type Grade,
  type SelectionContext,
  type StatLike,
} from "./adaptive";

const DAY = 86400000;

/* ------------------------------------------------------------------ */
/* Per-question state                                                   */
/* ------------------------------------------------------------------ */

export interface QState {
  id: string;
  seen: number;
  lastGrade: Grade | null;
  lastAt: number;
  /** Spaced stable answers in a row. */
  stableStreak: number;
  /** Wrong + guess count. */
  lapses: number;
  everMissed: boolean;
  intervalDays: number;
  dueAt: number;
  mastered: boolean;
  /** Seconds taken on the last answer (null when untimed). */
  lastSec: number | null;
  lastExplainMs: number | null;
}

function emptyState(id: string): QState {
  return {
    id,
    seen: 0,
    lastGrade: null,
    lastAt: 0,
    stableStreak: 0,
    lapses: 0,
    everMissed: false,
    intervalDays: 0,
    dueAt: 0,
    mastered: false,
    lastSec: null,
    lastExplainMs: null,
  };
}

/** Applies one graded answer to a question's schedule. */
export function applyGrade(
  st: QState,
  grade: Grade,
  at: number,
  opts: { explainMs?: number | null; viaSibling?: boolean } = {},
): void {
  const firstSight = st.seen === 0;
  const sinceLastDays = firstSight ? Infinity : (at - st.lastAt) / DAY;
  // Same-day re-answers mostly measure memory of the explanation.
  const spaced = sinceLastDays >= 0.5;
  st.seen += opts.viaSibling ? 0 : 1;
  if (grade === "wrong" || grade === "guess") {
    st.lapses += opts.viaSibling ? 0 : 1;
    st.everMissed = st.everMissed || !opts.viaSibling;
    st.stableStreak = 0;
    st.mastered = false;
    // Skipping the explanation after a miss: bring it back the same day.
    st.intervalDays =
      opts.explainMs !== null && opts.explainMs !== undefined && opts.explainMs < 4000
        ? 0.25
        : 1;
  } else if (grade === "shaky") {
    st.stableStreak = 0;
    st.mastered = false;
    st.intervalDays = Math.min(4, Math.max(firstSight ? 2 : 1, st.intervalDays * 1.3));
  } else if (firstSight && !opts.viaSibling) {
    // Confident and correct on first sight: no need to drill it.
    st.stableStreak = 1;
    st.mastered = true;
    st.intervalDays = 45;
  } else if (!spaced) {
    st.intervalDays = Math.max(1, Math.min(st.intervalDays, 3));
  } else {
    st.stableStreak += 1;
    const needed = st.everMissed ? 2 : 1;
    if (st.stableStreak >= needed) {
      st.mastered = true;
      st.intervalDays = st.stableStreak >= 3 ? 90 : 45;
    } else {
      st.intervalDays = st.stableStreak === 1 ? 4 : 10;
    }
  }
  st.dueAt = at + st.intervalDays * DAY;
  st.lastGrade = grade;
  st.lastAt = at;
}

/** Replays the full history into per-question states. */
export function replayStates(
  events: EventLike[],
  stats: StatLike[],
): Map<string, QState> {
  const states = new Map<string, QState>();
  const get = (id: string) => {
    let st = states.get(id);
    if (!st) {
      st = emptyState(id);
      states.set(id, st);
    }
    return st;
  };
  for (const e of events) {
    const q = QUESTION_BY_ID.get(e.questionId);
    if (!q) continue;
    const at = new Date(e.createdAt).getTime();
    const grade = gradeOfEvent(q, e);
    const st = get(q.id);
    applyGrade(st, grade, at, { explainMs: e.explainMs ?? null });
    st.lastSec = e.responseMs !== null ? Math.round(e.responseMs / 1000) : null;
    st.lastExplainMs = e.explainMs ?? null;
    if (e.substituteFor && QUESTION_BY_ID.has(e.substituteFor)) {
      // A same-topic sibling answered in place of a due question counts
      // as evidence for the original too.
      applyGrade(get(e.substituteFor), grade, at, { viaSibling: true });
    }
  }
  // Answers recorded before event tracking: approximate from aggregates.
  for (const s of stats) {
    if (s.seen === 0 || states.has(s.questionId)) continue;
    if (!QUESTION_BY_ID.has(s.questionId)) continue;
    const st = get(s.questionId);
    const at = new Date(s.updatedAt).getTime();
    st.seen = s.seen;
    st.lapses = s.wrong;
    st.everMissed = s.wrong > 0;
    st.lastAt = at;
    if (s.lastCorrect && !s.inWrongBook) {
      st.lastGrade = "shaky"; // unknown confidence: re-check once
      st.intervalDays = 7;
    } else {
      st.lastGrade = "wrong";
      st.intervalDays = 1;
    }
    st.dueAt = at + st.intervalDays * DAY;
  }
  return states;
}

/** Wrong-book membership: missed (or guessed) at some point and not yet
 *  re-proven by spaced stable answers. */
export function belongsInWrongBook(st: QState | undefined): boolean {
  return !!st && st.everMissed && !st.mastered;
}

export type MasteryStatus = "new" | "learning" | "mastered";
export function statusOf(st: QState | undefined): MasteryStatus {
  if (!st || st.seen === 0) return "new";
  return st.mastered ? "mastered" : "learning";
}

/* ------------------------------------------------------------------ */
/* Topic mastery                                                        */
/* ------------------------------------------------------------------ */

export interface TopicMastery {
  key: string;
  category: Category;
  topic: string;
  n: number;
  /** 0..1 posterior mean of "answers this topic solidly". */
  mastery: number;
}

export function topicMastery(events: EventLike[], now: Date): Map<string, TopicMastery> {
  const acc = new Map<string, { category: Category; topic: string; s: number; f: number; n: number }>();
  for (const e of events) {
    const q = QUESTION_BY_ID.get(e.questionId);
    if (!q) continue;
    const key = `${q.category}:${q.topic}`;
    const a = acc.get(key) ?? { category: q.category, topic: q.topic, s: 0, f: 0, n: 0 };
    const age = Math.max(0, (now.getTime() - new Date(e.createdAt).getTime()) / DAY);
    const w = Math.max(0.3, Math.pow(0.5, age / 60));
    const g = gradeOfEvent(q, e);
    if (g === "stable") a.s += w;
    else if (g === "shaky") {
      a.s += 0.5 * w;
      a.f += 0.25 * w;
    } else a.f += w;
    a.n += 1;
    acc.set(key, a);
  }
  const out = new Map<string, TopicMastery>();
  for (const [key, a] of acc) {
    out.set(key, {
      key,
      category: a.category,
      topic: a.topic,
      n: a.n,
      mastery: (a.s + 1) / (a.s + a.f + 2),
    });
  }
  return out;
}

export function graduatedTopics(topics: Map<string, TopicMastery>): Set<string> {
  return new Set(
    [...topics.values()].filter((t) => t.n >= 8 && t.mastery >= 0.85).map((t) => t.key),
  );
}

export function weakTopicList(topics: Map<string, TopicMastery>): TopicMastery[] {
  return [...topics.values()]
    .filter((t) => t.n >= 5 && t.mastery < 0.6)
    .sort((a, b) => a.mastery - b.mastery);
}

/* ------------------------------------------------------------------ */
/* Distractor traps                                                     */
/* ------------------------------------------------------------------ */

export type TrapType = "wordForm" | "lookalike" | "function" | "verbForm" | "meaning";

export const TRAP_LABELS: Record<TrapType, string> = {
  wordForm: "詞性／詞形陷阱",
  lookalike: "形近字陷阱",
  function: "介系詞／連接詞混淆",
  verbForm: "時態／語態陷阱",
  meaning: "語意相近陷阱",
};

const FUNCTION_TOPICS = new Set(["介系詞", "介系詞片語", "連接詞"]);
const VERB_TOPICS = new Set(["時態", "被動語態", "主謂一致", "假設語氣", "條件句", "分詞", "分詞構句", "不定詞", "動名詞"]);

function editDistance(a: string, b: string): number {
  const x = a.toLowerCase();
  const y = b.toLowerCase();
  const dp = Array.from({ length: y.length + 1 }, (_, j) => j);
  for (let i = 1; i <= x.length; i++) {
    let prev = dp[0] ?? 0;
    dp[0] = i;
    for (let j = 1; j <= y.length; j++) {
      const tmp = dp[j] ?? 0;
      dp[j] = Math.min(
        (dp[j] ?? 0) + 1,
        (dp[j - 1] ?? 0) + 1,
        prev + (x[i - 1] === y[j - 1] ? 0 : 1),
      );
      prev = tmp;
    }
  }
  return dp[y.length] ?? 0;
}

function sharedPrefix(a: string, b: string): number {
  const x = a.toLowerCase();
  const y = b.toLowerCase();
  let i = 0;
  while (i < x.length && i < y.length && x[i] === y[i]) i++;
  return i;
}

const isWord = (s: string) => /^[A-Za-z][A-Za-z-]*$/.test(s.trim());

function sameFamily(a: string, b: string): boolean {
  if (!isWord(a) || !isWord(b)) return false;
  const fa = familyForWord(a);
  if (fa && fa === familyForWord(b)) return true;
  return sharedPrefix(a, b) >= 4;
}

/** What kind of trap caught the user when they chose `chosen`. */
export function trapTypeOf(q: Question, chosen: number): TrapType | null {
  if ((q.part ?? 5) !== 5 || chosen === q.answer) return null;
  const ans = q.options[q.answer] ?? "";
  const ch = q.options[chosen] ?? "";
  if (sameFamily(ans, ch)) return "wordForm";
  if (isWord(ans) && isWord(ch) && Math.min(ans.length, ch.length) >= 5 && editDistance(ans, ch) <= 2) {
    return "lookalike";
  }
  if (FUNCTION_TOPICS.has(q.topic)) return "function";
  if (VERB_TOPICS.has(q.topic) || q.category === "grammar") return "verbForm";
  return "meaning";
}

/** Whether a question exercises a given trap (for drills). */
export function hasTrap(q: Question, type: TrapType): boolean {
  if ((q.part ?? 5) !== 5) return false;
  const ans = q.options[q.answer] ?? "";
  const others = q.options.filter((_, i) => i !== q.answer);
  switch (type) {
    case "wordForm":
      return others.filter((o) => sameFamily(ans, o)).length >= 2;
    case "lookalike":
      return others.some(
        (o) => isWord(ans) && isWord(o) && Math.min(ans.length, o.length) >= 5 && editDistance(ans, o) <= 2,
      );
    case "function":
      return FUNCTION_TOPICS.has(q.topic);
    case "verbForm":
      return VERB_TOPICS.has(q.topic);
    case "meaning":
      return q.category === "vocab" && !others.some((o) => sameFamily(ans, o));
  }
}

export interface TrapStat {
  type: TrapType;
  misses: number;
  /** Misses in the last 30 days, net of solid answers on such items. */
  pressure: number;
  active: boolean;
}

export function trapStats(events: EventLike[], now: Date): TrapStat[] {
  const since = now.getTime() - 30 * DAY;
  const misses = new Map<TrapType, number>();
  const solids = new Map<TrapType, number>();
  const lastMiss = new Map<TrapType, number>();
  for (const e of events) {
    const at = new Date(e.createdAt).getTime();
    if (at < since) continue;
    const q = QUESTION_BY_ID.get(e.questionId);
    if (!q || (q.part ?? 5) !== 5) continue;
    if (!e.correct && e.chosenOption !== null && e.chosenOption !== undefined) {
      const t = trapTypeOf(q, e.chosenOption);
      if (t) {
        misses.set(t, (misses.get(t) ?? 0) + 1);
        lastMiss.set(t, Math.max(lastMiss.get(t) ?? 0, at));
      }
    } else if (e.correct && gradeOfEvent(q, e) === "stable") {
      for (const t of Object.keys(TRAP_LABELS) as TrapType[]) {
        if (hasTrap(q, t)) solids.set(t, (solids.get(t) ?? 0) + 1);
      }
    }
  }
  return (Object.keys(TRAP_LABELS) as TrapType[])
    .map((type) => {
      const m = misses.get(type) ?? 0;
      const pressure = m - 0.5 * (solids.get(type) ?? 0);
      const recent = (lastMiss.get(type) ?? 0) >= now.getTime() - 14 * DAY;
      return { type, misses: m, pressure, active: m >= 3 && pressure >= 2 && recent };
    })
    .filter((t) => t.misses > 0)
    .sort((a, b) => b.pressure - a.pressure);
}

/* ------------------------------------------------------------------ */
/* Fatigue, set length, time of day, change direction, weekly trend     */
/* ------------------------------------------------------------------ */

/** Events written by one finished set share a timestamp. */
function batches(events: EventLike[]): EventLike[][] {
  const map = new Map<string, EventLike[]>();
  for (const e of events) {
    const arr = map.get(e.createdAt) ?? [];
    arr.push(e);
    map.set(e.createdAt, arr);
  }
  return [...map.values()];
}

function med(values: number[]): number | null {
  if (values.length === 0) return null;
  const s = [...values].sort((a, b) => a - b);
  const m = Math.floor(s.length / 2);
  return s.length % 2 ? (s[m] ?? null) : ((s[m - 1] ?? 0) + (s[m] ?? 0)) / 2;
}

export interface SetLengthAdvice {
  length: number;
  basis: "default" | "fatigue" | "stamina";
  fatigueSets: number;
  analysedSets: number;
}

export function recommendedSetLength(events: EventLike[]): SetLengthAdvice {
  const onsets: number[] = [];
  const cleanLengths: number[] = [];
  let analysed = 0;
  for (const b of batches(events).slice(-15)) {
    const rows = b
      .map((e) => ({ e, q: QUESTION_BY_ID.get(e.questionId) }))
      .filter((r): r is { e: EventLike; q: Question } => !!r.q && r.e.responseMs !== null);
    if (rows.length < 12) continue;
    analysed++;
    const ratio = (r: { e: EventLike; q: Question }) =>
      Math.min(3, (r.e.responseMs ?? 0) / 1000 / paceBudgetSec(r.q));
    const half = Math.floor(rows.length / 2);
    const lastThird = rows.slice(Math.floor((rows.length * 2) / 3));
    const first = rows.slice(0, half);
    const accA = first.filter((r) => r.e.correct).length / first.length;
    const accB = lastThird.filter((r) => r.e.correct).length / lastThird.length;
    const rA = med(first.map(ratio)) ?? 1;
    const rB = med(lastThird.map(ratio)) ?? 1;
    if (accA - accB >= 0.15 || rB - rA >= 0.35) onsets.push(Math.round(rows.length * 0.6));
    else cleanLengths.push(rows.length);
  }
  if (onsets.length >= 2) {
    return {
      length: Math.max(10, Math.min(30, Math.round(med(onsets) ?? 20))),
      basis: "fatigue",
      fatigueSets: onsets.length,
      analysedSets: analysed,
    };
  }
  if (cleanLengths.length >= 3) {
    return {
      length: Math.max(15, Math.min(35, Math.max(...cleanLengths) + 5)),
      basis: "stamina",
      fatigueSets: onsets.length,
      analysedSets: analysed,
    };
  }
  return { length: 20, basis: "default", fatigueSets: onsets.length, analysedSets: analysed };
}

export interface TimeOfDayRow {
  label: string;
  n: number;
  accuracy: number | null;
}

export function timeOfDay(events: EventLike[]): TimeOfDayRow[] {
  const buckets: { label: string; from: number; to: number }[] = [
    { label: "早上（5–12 點）", from: 5, to: 12 },
    { label: "下午（12–18 點）", from: 12, to: 18 },
    { label: "晚上（18–24 點）", from: 18, to: 24 },
    { label: "深夜（0–5 點）", from: 0, to: 5 },
  ];
  return buckets.map((b) => {
    const rows = events.filter((e) => {
      const h = new Date(e.createdAt).getHours();
      return h >= b.from && h < b.to;
    });
    return {
      label: b.label,
      n: rows.length,
      accuracy: rows.length >= 15 ? rows.filter((e) => e.correct).length / rows.length : null,
    };
  });
}

export interface ChangeStats {
  tracked: number;
  wrongToRight: number;
  rightToWrong: number;
}

export function changeStats(events: EventLike[]): ChangeStats {
  let tracked = 0;
  let w2r = 0;
  let r2w = 0;
  for (const e of events) {
    if (e.firstChoiceCorrect === null || e.firstChoiceCorrect === undefined) continue;
    if ((e.answerChanges ?? 0) < 1) continue;
    tracked++;
    if (!e.firstChoiceCorrect && e.correct) w2r++;
    if (e.firstChoiceCorrect && !e.correct) r2w++;
  }
  return { tracked, wrongToRight: w2r, rightToWrong: r2w };
}

export interface WeeklyRow {
  category: Category;
  thisWeek: number | null;
  lastWeek: number | null;
  nThis: number;
  nLast: number;
}

const solidScore = (g: Grade) => (g === "stable" ? 1 : g === "shaky" ? 0.5 : 0);

export function weeklyTrend(events: EventLike[], now: Date): WeeklyRow[] {
  const t = now.getTime();
  return (Object.keys(CATEGORY_WEIGHTS) as Category[]).map((category) => {
    let sThis = 0;
    let nThis = 0;
    let sLast = 0;
    let nLast = 0;
    for (const e of events) {
      const q = QUESTION_BY_ID.get(e.questionId);
      if (!q || q.category !== category) continue;
      const age = (t - new Date(e.createdAt).getTime()) / DAY;
      const v = solidScore(gradeOfEvent(q, e));
      if (age < 7) {
        sThis += v;
        nThis++;
      } else if (age < 14) {
        sLast += v;
        nLast++;
      }
    }
    return {
      category,
      thisWeek: nThis >= 5 ? sThis / nThis : null,
      lastWeek: nLast >= 5 ? sLast / nLast : null,
      nThis,
      nLast,
    };
  });
}

/* ------------------------------------------------------------------ */
/* Engine context                                                       */
/* ------------------------------------------------------------------ */

export interface Engine {
  now: Date;
  states: Map<string, QState>;
  topics: Map<string, TopicMastery>;
  graduated: Set<string>;
  traps: TrapStat[];
  setLength: SetLengthAdvice;
  estimate: Estimate;
  statsById: Map<string, StatLike & { flagged?: boolean }>;
}

export function buildEngine(
  events: EventLike[],
  stats: (StatLike & { flagged?: boolean })[],
  estimate: Estimate,
  now: Date = new Date(),
): Engine {
  const topics = topicMastery(events, now);
  return {
    now,
    states: replayStates(events, stats),
    topics,
    graduated: graduatedTopics(topics),
    traps: trapStats(events, now),
    setLength: recommendedSetLength(events),
    estimate,
    statsById: new Map(stats.map((s) => [s.questionId, s])),
  };
}

export function selectionContext(engine: Engine): SelectionContext {
  return {
    estimate: engine.estimate,
    statsById: engine.statsById,
    strategyOffset: 0,
    now: engine.now,
    states: engine.states,
    graduatedTopics: engine.graduated,
  };
}

export interface MasteryCounts {
  mastered: number;
  learning: number;
  due: number;
  fresh: number;
}

export function masteryCounts(engine: Engine): MasteryCounts {
  let mastered = 0;
  let learning = 0;
  let due = 0;
  const t = engine.now.getTime();
  for (const st of engine.states.values()) {
    if (st.seen === 0) continue;
    if (st.mastered) mastered++;
    else {
      learning++;
      if (st.dueAt <= t) due++;
    }
  }
  const total = PART5_QUESTIONS.length + LISTENING_QUESTIONS.length + READING_QUESTIONS.length;
  return { mastered, learning, due, fresh: Math.max(0, total - mastered - learning) };
}

/* ------------------------------------------------------------------ */
/* Why a question was picked                                           */
/* ------------------------------------------------------------------ */

function agoLabel(at: number, now: number): string {
  const days = Math.floor((now - at) / DAY);
  if (days <= 0) return "今天";
  if (days === 1) return "昨天";
  return `${days} 天前`;
}

export function reasonForDue(st: QState, now: number): string {
  const when = agoLabel(st.lastAt, now);
  switch (st.lastGrade) {
    case "wrong":
      return `${when}答錯，排定今天複習`;
    case "guess":
      return `${when}是猜的，確認是否真的會`;
    case "shaky":
      return st.lastSec !== null
        ? `${when}猶豫了 ${st.lastSec} 秒，再練到熟`
        : `${when}答得不太穩，再練到熟`;
    default:
      return `${when}做過，到了複習時間`;
  }
}

/* ------------------------------------------------------------------ */
/* Set building                                                         */
/* ------------------------------------------------------------------ */

export interface PlannedItem {
  q: Question;
  reason: string;
  /** A due question this sibling stands in for. */
  substituteFor?: string;
}

function shuffled<T>(arr: T[]): T[] {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    const tmp = a[i] as T;
    a[i] = a[j] as T;
    a[j] = tmp;
  }
  return a;
}

/** Orders groups so a set spreads real-life scenes instead of stacking
 *  business groups; earlier rank (fresher) still comes first overall. */
export function orderGroupsByScene(groups: Question[][]): Question[][] {
  const remaining = groups.map((g, rank) => ({ g, rank }));
  const ordered: Question[][] = [];
  const sceneUse = new Map<string, number>();
  let businessGroups = 0;
  while (remaining.length > 0) {
    let bestIdx = 0;
    let bestScore = -Infinity;
    remaining.forEach(({ g, rank }, i) => {
      const scene = g[0] ? sceneOf(g[0]) : "business";
      const same = sceneUse.get(scene) ?? 0;
      let score = -rank * 0.15 - same * 2 + (same === 0 ? 0.5 : 0);
      if (scene === "business" && ordered.length > 0 && businessGroups / ordered.length >= 0.34) {
        score -= 3;
      }
      if (score > bestScore) {
        bestScore = score;
        bestIdx = i;
      }
    });
    const picked = remaining.splice(bestIdx, 1)[0];
    if (!picked) break;
    ordered.push(picked.g);
    const scene = picked.g[0] ? sceneOf(picked.g[0]) : "business";
    sceneUse.set(scene, (sceneUse.get(scene) ?? 0) + 1);
    if (scene === "business") businessGroups++;
  }
  return ordered;
}

const isFlagged = (engine: Engine, id: string) => !!engine.statsById.get(id)?.flagged;

/** An unseen same-topic question to stand in for a due one, so a
 *  repeated item is not answered from memory of its options. */
export function siblingFor(
  engine: Engine,
  q: Question,
  exclude: Set<string>,
): Question | null {
  if ((q.part ?? 5) !== 5) return null;
  const b = difficultyOf(q).b;
  const pool = PART5_QUESTIONS.filter(
    (c) =>
      c.id !== q.id &&
      c.category === q.category &&
      c.topic === q.topic &&
      !exclude.has(c.id) &&
      !isFlagged(engine, c.id) &&
      (engine.states.get(c.id)?.seen ?? 0) === 0,
  ).sort((x, y) => Math.abs(difficultyOf(x).b - b) - Math.abs(difficultyOf(y).b - b));
  return pool[0] ?? null;
}

/** Category mix for new material: the estimate's weakness-adjusted mix,
 *  nudged toward categories that did not improve this week. */
export function planMix(engine: Engine, weekly: WeeklyRow[]): Record<Category, number> {
  const raw = { ...engine.estimate.desiredMix };
  for (const w of weekly) {
    if (w.thisWeek !== null && w.lastWeek !== null && w.thisWeek - w.lastWeek <= 0) {
      raw[w.category] *= 1.15;
    }
  }
  const sum = Object.values(raw).reduce((a, b) => a + b, 0) || 1;
  return Object.fromEntries(
    (Object.keys(raw) as Category[]).map((c) => [c, raw[c] / sum]),
  ) as Record<Category, number>;
}

export interface SmartSetOptions {
  size: number;
  /** Which material may appear. */
  scope: "all" | "part5" | Category;
  events: EventLike[];
}

/**
 * Builds one practice set: due reviews first (up to ~40%), a trap drill
 * when a trap keeps catching the user, a few spot checks of mastered
 * items, then new material at the target difficulty, weighted toward
 * weak topics/categories. Every item carries the reason it was picked.
 */
export function buildSmartSet(engine: Engine, opts: SmartSetOptions): PlannedItem[] {
  const now = engine.now.getTime();
  const size = Math.max(1, opts.size);
  const items: PlannedItem[] = [];
  const used = new Set<string>();
  const inScope = (q: Question) => {
    if (opts.scope === "all") return true;
    if (opts.scope === "part5") return (q.part ?? 5) === 5;
    return q.category === opts.scope;
  };
  const allowPart5 = opts.scope === "all" || opts.scope === "part5" ||
    opts.scope === "vocab" || opts.scope === "phrase" || opts.scope === "grammar";
  const allowListening = opts.scope === "all" || opts.scope === "listening";
  const allowReading = opts.scope === "all" || opts.scope === "reading";
  const count = () => items.length;
  const addGroup = (group: Question[], reason: string) => {
    for (const q of group) {
      if (used.has(q.id)) continue;
      used.add(q.id);
      items.push({ q, reason });
    }
  };

  // 1. Due reviews.
  const priority = (st: QState) =>
    (st.lastGrade === "wrong" || st.lastGrade === "guess" ? 2 : st.lastGrade === "shaky" ? 1 : 0) +
    Math.min(1, (now - st.dueAt) / (7 * DAY));
  const due = [...engine.states.values()]
    .filter((st) => !st.mastered && st.seen > 0 && st.dueAt <= now)
    .map((st) => ({ st, q: QUESTION_BY_ID.get(st.id) }))
    .filter((r): r is { st: QState; q: Question } => !!r.q && inScope(r.q) && !isFlagged(engine, r.q.id))
    .sort((a, b) => priority(b.st) - priority(a.st));
  const dueCap = Math.ceil(size * 0.4);
  for (const { st, q } of due) {
    if (count() >= dueCap || used.has(q.id)) continue;
    if ((q.part ?? 5) === 5) {
      // Seen twice already: swap in an unseen same-topic sibling.
      const sib = st.seen >= 2 ? siblingFor(engine, q, used) : null;
      if (sib) {
        used.add(sib.id);
        used.add(q.id);
        items.push({
          q: sib,
          substituteFor: q.id,
          reason: `換一題同考點（${q.topic}）確認：${reasonForDue(st, now)}`,
        });
      } else {
        used.add(q.id);
        items.push({ q, reason: reasonForDue(st, now) });
      }
    } else if (q.groupId) {
      const group = (q.category === "listening" ? LISTENING_QUESTIONS : READING_QUESTIONS).filter(
        (x) => x.groupId === q.groupId,
      );
      if (count() + group.length > dueCap + 2) continue;
      addGroup(group, reasonForDue(st, now));
    }
  }

  // 2. Trap drill.
  const trap = allowPart5 && size >= 10 ? engine.traps.find((t) => t.active) : undefined;
  if (trap) {
    const target = engine.estimate.targetB;
    const pool = PART5_QUESTIONS.filter(
      (q) =>
        inScope(q) &&
        !used.has(q.id) &&
        !isFlagged(engine, q.id) &&
        hasTrap(q, trap.type) &&
        !engine.states.get(q.id)?.mastered,
    ).sort((a, b) => {
      const fa = (engine.states.get(a.id)?.seen ?? 0) - (engine.states.get(b.id)?.seen ?? 0);
      return fa || Math.abs(difficultyOf(a).b - target) - Math.abs(difficultyOf(b).b - target);
    });
    for (const q of shuffled(pool.slice(0, 12)).slice(0, 4)) {
      used.add(q.id);
      items.push({ q, reason: `${TRAP_LABELS[trap.type]}最近錯了 ${trap.misses} 次・特訓` });
    }
  }

  // 3. Spot checks of mastered items.
  const checks = [...engine.states.values()]
    .filter((st) => st.mastered && st.dueAt <= now)
    .map((st) => ({ st, q: QUESTION_BY_ID.get(st.id) }))
    .filter((r): r is { st: QState; q: Question } =>
      !!r.q && (r.q.part ?? 5) === 5 && inScope(r.q) && !used.has(r.q.id))
    .sort((a, b) => a.st.dueAt - b.st.dueAt)
    .slice(0, Math.max(1, Math.floor(size * 0.1)));
  for (const { st, q } of checks) {
    if (count() >= size) break;
    used.add(q.id);
    items.push({ q, reason: `抽查：${agoLabel(st.lastAt, now)}已掌握，確認還記得` });
  }

  // 4. New material.
  const remaining = size - count();
  if (remaining > 0) {
    const mix = planMix(engine, weeklyTrend(opts.events, engine.now));
    let lShare = allowListening ? mix.listening : 0;
    let rShare = allowReading ? mix.reading : 0;
    let pShare = allowPart5 ? mix.vocab + mix.phrase + mix.grammar : 0;
    const tot = lShare + rShare + pShare || 1;
    lShare /= tot;
    rShare /= tot;
    pShare /= tot;
    let lTarget = Math.round(remaining * lShare);
    let rTarget = Math.round(remaining * rShare);
    // A grouped share smaller than one group still gets one group when the
    // set is long enough to hold it.
    if (allowListening && lTarget === 0 && remaining >= 12 && lShare > 0) lTarget = 3;
    if (allowReading && rTarget === 0 && remaining >= 15 && rShare > 0) rTarget = 4;
    if (!allowPart5) {
      if (allowListening && !allowReading) lTarget = remaining;
      if (allowReading && !allowListening) rTarget = remaining;
    }

    const targetLevel = levelForB(engine.estimate.targetB);
    const fillGroups = (pool: Question[], target: number) => {
      if (target <= 0) return;
      const groups = questionGroups(pool.filter((q) => inScope(q) && !isFlagged(engine, q.id)))
        .filter((g) => g.every((q) => !used.has(q.id)))
        .filter((g) =>
          g.every((q) => {
            const st = engine.states.get(q.id);
            return !st || st.seen === 0 || (!st.mastered && st.dueAt <= now);
          }),
        );
      const fresh = (g: Question[]) => g.every((q) => (engine.states.get(q.id)?.seen ?? 0) === 0);
      const levelGap = (g: Question[]) =>
        Math.abs(g.reduce((n, q) => n + difficultyOf(q).level, 0) / g.length - targetLevel);
      const ranked = shuffled(groups).sort(
        (a, b) => Number(fresh(b)) - Number(fresh(a)) || levelGap(a) - levelGap(b),
      );
      let added = 0;
      for (const g of orderGroupsByScene(ranked)) {
        if (added >= target) break;
        const unit = g.length > 1 ? "題組" : "題";
        addGroup(g, fresh(g) ? `新${unit}` : `上次沒做穩的${unit}`);
        added += g.length;
      }
    };
    fillGroups(LISTENING_QUESTIONS, lTarget);
    fillGroups(READING_QUESTIONS, rTarget);

    if (allowPart5) {
      const ctx = selectionContext(engine);
      const pool = PART5_QUESTIONS.filter(
        (q) => inScope(q) && !used.has(q.id) && !isFlagged(engine, q.id),
      );
      const counts: Record<Category, number> = { vocab: 0, phrase: 0, grammar: 0, listening: 0, reading: 0 };
      const picked: Question[] = items.map((i) => i.q).filter((q) => (q.part ?? 5) === 5);
      for (const q of picked) counts[q.category]++;
      const slotOffsets = [0, -0.35, 0.35, -0.15, 0.6, -0.5, 0.15, -0.25];
      while (count() < size) {
        const rest = pool.filter((q) => !used.has(q.id));
        const offset = slotOffsets[count() % slotOffsets.length] ?? 0;
        const next = pickNext(rest, ctx, engine.estimate.targetB + offset, counts, picked.length, picked);
        if (!next) break;
        used.add(next.id);
        picked.push(next);
        counts[next.category]++;
        const weak = engine.topics.get(`${next.category}:${next.topic}`);
        const st = engine.states.get(next.id);
        const reason =
          st && st.seen > 0
            ? st.mastered
              ? `抽查：${agoLabel(st.lastAt, now)}已掌握`
              : reasonForDue(st, now)
            : weak && weak.n >= 5 && weak.mastery < 0.6
              ? `新題・弱點考點：${next.topic}`
              : "新題";
        items.push({ q: next, reason });
      }
    }
  }

  // Order: Part 5 first (shuffled so reviews are not clustered), then
  // listening groups, then reading groups — like the real test.
  const part5 = shuffled(items.filter((i) => (i.q.part ?? 5) === 5));
  const listening = items.filter((i) => i.q.category === "listening");
  const reading = items.filter((i) => i.q.category === "reading");
  return [...listening, ...part5, ...reading];
}

/** Retry set after a session: missed Part 5 items come back as unseen
 *  same-topic siblings (the original options are fresh in memory); groups
 *  come back as they were. */
export function buildRetrySet(
  engine: Engine,
  missed: Question[],
  exclude: Set<string> = new Set(),
): PlannedItem[] {
  const used = new Set([...exclude, ...missed.map((q) => q.id)]);
  const out: PlannedItem[] = [];
  const doneGroups = new Set<string>();
  for (const q of missed) {
    if ((q.part ?? 5) === 5) {
      const sib = siblingFor(engine, q, used);
      if (sib) {
        used.add(sib.id);
        out.push({ q: sib, substituteFor: q.id, reason: `同考點（${q.topic}）換一題再練` });
      } else {
        out.push({ q, reason: "剛剛沒答穩，再做一次" });
      }
    } else if (q.groupId && !doneGroups.has(q.groupId)) {
      doneGroups.add(q.groupId);
      const pool = q.category === "listening" ? LISTENING_QUESTIONS : READING_QUESTIONS;
      const group = pool.filter((x) => x.groupId === q.groupId);
      const reason = group.length > 1 ? "剛剛沒答穩的題組" : "剛剛沒答穩，再做一次";
      for (const g of group) out.push({ q: g, reason });
    }
  }
  return out;
}

/* ------------------------------------------------------------------ */
/* Daily plan                                                           */
/* ------------------------------------------------------------------ */

export interface DailyPlan {
  targetQuestions: number;
  doneToday: number;
  remaining: number;
  nextSetSize: number;
  complete: boolean;
  daysLeft: number | null;
}

const dayKey = (d: Date) => `${d.getFullYear()}-${d.getMonth()}-${d.getDate()}`;

export function dailyPlan(
  engine: Engine,
  events: EventLike[],
  settings: { dailyMinutes: number | null; examDate: string | null },
): DailyPlan {
  const minutes = settings.dailyMinutes ?? 20;
  // ~45 s per question including reading the explanation.
  const targetQuestions = Math.max(8, Math.round((minutes * 60) / 45));
  const today = dayKey(engine.now);
  const doneToday = events.filter((e) => dayKey(new Date(e.createdAt)) === today).length;
  const remaining = Math.max(0, targetQuestions - doneToday);
  const setLen = engine.setLength.length;
  let daysLeft: number | null = null;
  if (settings.examDate) {
    const [y, m, d] = settings.examDate.split("-").map(Number);
    if (y && m && d) {
      const exam = new Date(y, m - 1, d).getTime();
      const start = new Date(
        engine.now.getFullYear(),
        engine.now.getMonth(),
        engine.now.getDate(),
      ).getTime();
      daysLeft = Math.round((exam - start) / DAY);
    }
  }
  return {
    targetQuestions,
    doneToday,
    remaining,
    nextSetSize: remaining > 0 ? Math.min(setLen, Math.max(8, remaining)) : setLen,
    complete: remaining === 0,
    daysLeft,
  };
}
