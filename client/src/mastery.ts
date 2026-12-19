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
import { hasMisconception, misconceptionOf } from "./misconception";
import type { ConceptBook } from "./concepts";
import {
  CATEGORY_WEIGHTS,
  difficultyOf,
  eventBudgetSec,
  gradeOfEvent,
  markGroupStarts,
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
export interface CardLike {
  questionId: string;
  lastGrade?: number | null;
  lastReviewedAt?: string | null;
}

export function replayStates(
  events: EventLike[],
  stats: StatLike[],
  cards: CardLike[] = [],
): Map<string, QState> {
  markGroupStarts(events);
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
  // A review card marked "forgot" after the question was last answered
  // pulls the question forward (a mastered one gets an early spot check).
  for (const c of cards) {
    if (c.lastGrade !== 0 || !c.lastReviewedAt) continue;
    const st = states.get(c.questionId);
    const at = new Date(c.lastReviewedAt).getTime();
    if (st && at > st.lastAt) st.dueAt = Math.min(st.dueAt, at);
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

export type TrapType = "wordForm" | "lookalike" | "function" | "structure" | "verbForm" | "meaning";

export const TRAP_LABELS: Record<TrapType, string> = {
  wordForm: "詞性／詞形陷阱",
  lookalike: "形近字陷阱",
  function: "介系詞／連接詞混淆",
  structure: "代名詞／關係詞／比較級",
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
  const key = misconceptionOf(q, chosen)?.key ?? "";
  if (/^(rel|pron|cmp):/.test(key)) return "structure";
  if (key.startsWith("link:")) return "function";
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
    case "structure":
      return q.options.some((_, i) => i !== q.answer && /^(rel|pron|cmp):/.test(misconceptionOf(q, i)?.key ?? ""));
    case "verbForm":
      return VERB_TOPICS.has(q.topic);
    case "meaning":
      return q.category === "vocab" && !others.some((o) => sameFamily(ans, o));
  }
}

export interface TrapDetail {
  key: string;
  label: string;
  misses: number;
}

export interface TrapStat {
  type: TrapType;
  misses: number;
  /** The specific mistakes behind these misses, most frequent first. */
  details: TrapDetail[];
  /** Misses in the last 30 days, net of solid answers on such items. */
  pressure: number;
  active: boolean;
}

export function trapStats(events: EventLike[], now: Date): TrapStat[] {
  const since = now.getTime() - 30 * DAY;
  const misses = new Map<TrapType, number>();
  const solids = new Map<TrapType, number>();
  const lastMiss = new Map<TrapType, number>();
  const details = new Map<TrapType, Map<string, TrapDetail>>();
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
        const m = misconceptionOf(q, e.chosenOption);
        if (m) {
          const byKey = details.get(t) ?? new Map<string, TrapDetail>();
          const d = byKey.get(m.key) ?? { key: m.key, label: m.label, misses: 0 };
          d.misses += 1;
          byKey.set(m.key, d);
          details.set(t, byKey);
        }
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
      const ds = [...(details.get(type)?.values() ?? [])].sort((a, b) => b.misses - a.misses);
      return { type, misses: m, details: ds, pressure, active: m >= 3 && pressure >= 2 && recent };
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
      Math.min(3, (r.e.responseMs ?? 0) / 1000 / eventBudgetSec(r.q, r.e));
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
  lookups: LookupLike[];
  calibration: Map<Cause, Cause>;
  target: number | null;
  states: Map<string, QState>;
  topics: Map<string, TopicMastery>;
  graduated: Set<string>;
  traps: TrapStat[];
  setLength: SetLengthAdvice;
  estimate: Estimate;
  statsById: Map<string, StatLike & { flagged?: boolean }>;
  /** Knowledge points across questions; absent until knowledge.json has loaded. */
  concepts?: ConceptBook;
}

export function buildEngine(
  events: EventLike[],
  stats: (StatLike & { flagged?: boolean })[],
  estimate: Estimate,
  now: Date = new Date(),
  extra: { cards?: CardLike[]; lookups?: LookupLike[]; target?: number | null; concepts?: ConceptBook } = {},
): Engine {
  const topics = topicMastery(events, now);
  return {
    now,
    lookups: extra.lookups ?? [],
    calibration: causeCalibration(events),
    target: extra.target ?? null,
    states: replayStates(events, stats, extra.cards ?? []),
    topics,
    graduated: graduatedTopics(topics),
    traps: trapStats(events, now),
    setLength: recommendedSetLength(events),
    estimate,
    statsById: new Map(stats.map((s) => [s.questionId, s])),
    concepts: extra.concepts,
  };
}

export function selectionContext(engine: Engine, served?: Set<string>): SelectionContext {
  return {
    served,
    estimate: engine.estimate,
    statsById: engine.statsById,
    strategyOffset: 0,
    now: engine.now,
    states: engine.states,
    graduatedTopics: engine.graduated,
    concepts: engine.concepts,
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

/** Share of a vocab / phrase / grammar practice set given to due reviews. */
export const SINGLE_CATEGORY_DUE_SHARE = 0.2;

/** Reason prefix of a new question on a concept the learner already knows. */
export const KNOWN_PREFIX = "複習：你已熟練的考點";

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
  const gain = gainWeights(engine);
  if (gain) {
    const gsum = Object.values(gain).reduce((a, b) => a + b, 0) || 1;
    for (const c of Object.keys(raw) as Category[]) raw[c] = 0.5 * raw[c] + 0.5 * (gain[c] / gsum);
  }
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
  phase?: Phase;
  /** Coming back after a break: easier new items first. */
  warmup?: boolean;
  /** Questions shown recently, answered or not (served.ts): used last. */
  served?: Set<string>;
}

/** Answers needed in a section before its difficulty follows its own level. */
const CALIBRATED = 12;

/** Target difficulty for listening / reading groups. The section's own
 *  ability counts, not the overall one; a section with few answers starts
 *  in the middle instead of at the level of the other sections. */
function groupTargetB(engine: Engine, category: Category): number {
  const c = engine.estimate.categories.find((x) => x.category === category);
  const own = (c?.theta ?? 0) - 0.5;
  const b = (c?.seen ?? 0) < CALIBRATED ? Math.min(own, -0.3) : own;
  // The group bank spans roughly Lv1 (-1.45) to Lv5 (0.55).
  return Math.max(-1.45, Math.min(0.55, b));
}

/** Spread around the target inside one Part of a mock exam, so a paper has
 *  slightly easier and harder groups like a real one. */
const MOCK_OFFSETS = [0, -0.3, 0.3, -0.5, 0.1];

/**
 * Orders the groups of one Part for a mock exam, best choice first: unseen
 * groups, then the difficulty that fits the learner's level in that section,
 * then settings not used yet. The level is recomputed after every set, so
 * the next mock gets harder (or easier) with the results of this one.
 */
export function mockGroupOrder(engine: Engine, groups: Question[][], served?: Set<string>): Question[][] {
  const first = groups[0]?.[0];
  if (!first) return [];
  const target = groupTargetB(engine, first.category);
  const left = groups
    .filter((g) => !g.some((q) => isFlagged(engine, q.id)))
    .map((g) => {
      const seen = g.some((q) => (engine.states.get(q.id)?.seen ?? 0) > 0);
      const recent = g.some((q) => served?.has(q.id));
      return {
        g,
        b: g.reduce((n, q) => n + difficultyOf(q).b, 0) / g.length,
        base: (seen ? -4 : 0) - (recent ? 3 : 0) - 0.3 * Math.log(-Math.log(Math.random() || 1e-9)),
      };
    });
  const out: Question[][] = [];
  const scenes = new Map<string, number>();
  while (left.length > 0) {
    const want = Math.min(0.55, target + (MOCK_OFFSETS[out.length % MOCK_OFFSETS.length] ?? 0));
    let best = 0;
    let bestScore = -Infinity;
    left.forEach((x, i) => {
      const scene = x.g[0] ? sceneOf(x.g[0]) : "";
      const score = x.base - 3 * Math.abs(x.b - want) - 0.4 * (scenes.get(scene) ?? 0);
      if (score > bestScore) {
        bestScore = score;
        best = i;
      }
    });
    const picked = left.splice(best, 1)[0];
    if (!picked) break;
    out.push(picked.g);
    const scene = picked.g[0] ? sceneOf(picked.g[0]) : "";
    scenes.set(scene, (scenes.get(scene) ?? 0) + 1);
  }
  return out;
}

/** Questions set aside for listening and reading in a mixed set, so reviews
 *  and Part 5 drills cannot crowd them out. */
function sectionQuota(size: number, mix: Record<Category, number>): { listening: number; reading: number } {
  if (size < 8) return { listening: 0, reading: 0 };
  const share = (c: Category, min: number) => Math.max(min, Math.min(Math.round(size * 0.3), Math.round(size * mix[c])));
  return { listening: share("listening", 3), reading: share("reading", 3) };
}

/**
 * Builds one practice set. In a mixed set listening and reading first get
 * their own share (due groups, then new ones). The rest goes to due Part 5
 * reviews, a trap drill when a trap keeps catching the user, a few spot
 * checks of mastered items, then new material at the target difficulty,
 * weighted toward weak topics/categories. Every item carries the reason it was picked.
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
  const phase = opts.phase ?? "none";
  const mix = planMix(engine, weeklyTrend(opts.events, engine.now));
  const mixed = opts.scope === "all";
  const quota = mixed ? sectionQuota(size, mix) : { listening: 0, reading: 0 };
  const p5Size = size - quota.listening - quota.reading;
  // A single Part 5 category (vocab / phrase / grammar practice) is for new
  // material: reviews there take at most a fifth of the set. The rest stay
  // due and come back in later sets and in the daily set.
  const singleCategory = opts.scope === "vocab" || opts.scope === "phrase" || opts.scope === "grammar";
  const dueCap = singleCategory
    ? Math.round(size * SINGLE_CATEGORY_DUE_SHARE)
    : Math.ceil(size * PHASE_INFO[phase].dueShare);
  const p5DueCap = mixed ? Math.ceil(p5Size * PHASE_INFO[phase].dueShare) : dueCap;
  const countOf = (c: "listening" | "reading" | "part5") =>
    items.filter((i) => (c === "part5" ? (i.q.part ?? 5) === 5 : i.q.category === c)).length;
  for (const { st, q } of due) {
    if (count() >= dueCap || used.has(q.id)) continue;
    if ((q.part ?? 5) === 5) {
      if (countOf("part5") >= p5DueCap) continue;
      // Swap in an unseen same-topic sibling: re-answering the very same
      // item mostly tests memory of its options. The sibling's result also
      // counts for the original.
      const sib = siblingFor(engine, q, used);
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
      // Only the questions of the group that are actually due come back
      // (with their passage / audio); ones answered solidly stay out.
      const group = (q.category === "listening" ? LISTENING_QUESTIONS : READING_QUESTIONS).filter((x) => {
        if (x.groupId !== q.groupId) return false;
        const xs = engine.states.get(x.id);
        return !!xs && !xs.mastered && xs.seen > 0 && xs.dueAt <= now && !isFlagged(engine, x.id);
      });
      if (group.length === 0 || count() + group.length > dueCap + 2) continue;
      const section = q.category === "listening" ? "listening" : "reading";
      if (mixed && countOf(section) + group.length > quota[section] + 1) continue;
      addGroup(group, reasonForDue(st, now));
    }
  }

  // 2a. New listening / reading groups.
  // When each part was last practised: groups are taken round-robin
  // across parts, stalest first, so every Part keeps coming up.
  const partLast = new Map<number, number>();
  for (const e of opts.events) {
    const p = QUESTION_BY_ID.get(e.questionId)?.part;
    if (p) partLast.set(p, Math.max(partLast.get(p) ?? 0, new Date(e.createdAt).getTime()));
  }
  const fillGroups = (category: "listening" | "reading", target: number, requiredParts: number[]) => {
    if (target <= 0) return;
    const pool = category === "listening" ? LISTENING_QUESTIONS : READING_QUESTIONS;
    const groups = questionGroups(pool.filter((q) => inScope(q) && !isFlagged(engine, q.id)))
      .filter((g) => g.every((q) => !used.has(q.id)))
      .filter((g) =>
        g.every((q) => {
          const st = engine.states.get(q.id);
          return !st || st.seen === 0 || (!st.mastered && st.dueAt <= now);
        }),
      );
    const fresh = (g: Question[]) => g.every((q) => (engine.states.get(q.id)?.seen ?? 0) === 0);
    const targetB = groupTargetB(engine, category) - (opts.warmup ? 0.5 : 0);
    const gapOf = (g: Question[]) => Math.abs(g.reduce((n, q) => n + difficultyOf(q).b, 0) / g.length - targetB);
    const byPart = new Map<number, Question[][]>();
    for (const g of shuffled(groups)) {
      const p = g[0]?.part ?? 0;
      byPart.set(p, [...(byPart.get(p) ?? []), g]);
    }
    const inSet = new Map<number, number>();
    for (const it of items) {
      const p = it.q.part ?? 0;
      inSet.set(p, (inSet.get(p) ?? 0) + 1);
    }
    const scenes = new Map<string, number>();
    let added = 0;
    const takeFrom = (part: number): boolean => {
      const list = byPart.get(part) ?? [];
      // Unseen first, then difficulty (one level is 0.5), then a setting not
      // used yet. The random term (Gumbel noise) draws from everything that
      // fits about as well, so the same few best matches do not come up
      // every time.
      const scored = list.map((g) => ({
        g,
        score:
          (fresh(g) ? 4 : 0) -
          (g.some((q) => opts.served?.has(q.id)) ? 3 : 0) -
          2 * gapOf(g) -
          0.4 * (scenes.get(g[0] ? sceneOf(g[0]) : "") ?? 0) -
          0.4 * Math.log(-Math.log(Math.random() || 1e-9)),
      }));
      const best = scored.sort((a, b) => b.score - a.score)[0];
      if (!best) return false;
      const g = best.g;
      byPart.set(part, list.filter((x) => x !== g));
      const unit = g.length > 1 ? "題組" : "題";
      addGroup(g, fresh(g) ? `新${unit}` : `上次沒做穩的${unit}`);
      inSet.set(part, (inSet.get(part) ?? 0) + 1);
      const sc = g[0] ? sceneOf(g[0]) : "";
      scenes.set(sc, (scenes.get(sc) ?? 0) + 1);
      added += g.length;
      return true;
    };
    // Practising one section: every Part of it at least once.
    for (const p of requiredParts) if ((inSet.get(p) ?? 0) === 0) takeFrom(p);
    // Then round-robin: fewest in this set first, then least recently
    // practised (stop one short of the target: a group would overshoot it).
    while (added < Math.max(1, target - 1)) {
      const parts = shuffled([...byPart.keys()].filter((p) => (byPart.get(p)?.length ?? 0) > 0));
      if (parts.length === 0) break;
      parts.sort((a, b) => (inSet.get(a) ?? 0) - (inSet.get(b) ?? 0) || (partLast.get(a) ?? 0) - (partLast.get(b) ?? 0));
      if (!takeFrom(parts[0] as number)) break;
    }
  };
  if (mixed) {
    fillGroups("listening", quota.listening - countOf("listening"), []);
    fillGroups("reading", quota.reading - countOf("reading"), []);
  } else if (opts.scope === "listening") {
    fillGroups("listening", size - count(), [1, 2, 3, 4]);
  } else if (opts.scope === "reading") {
    fillGroups("reading", size - count(), [6, 7]);
  }
  // Reviews and drills leave some room for new Part 5 items.
  const newMin = phase === "sprint" || phase === "taper" ? 0 : Math.ceil(p5Size * 0.2);
  const drillCap = size - newMin;

  // 2. Trap drill.
  const trap = allowPart5 && size >= 10 && phase !== "taper" ? engine.traps.find((t) => t.active) : undefined;
  // Drill the single most frequent mistake when it clearly dominates.
  const focus = trap?.details[0] && trap.details[0].misses >= 3 ? trap.details[0] : undefined;
  if (trap) {
    const target = engine.estimate.targetB;
    const pool = PART5_QUESTIONS.filter(
      (q) =>
        inScope(q) &&
        !used.has(q.id) &&
        !isFlagged(engine, q.id) &&
        hasTrap(q, trap.type) &&
        (!focus || hasMisconception(q, focus.key)) &&
        !engine.states.get(q.id)?.mastered,
    ).sort((a, b) => {
      const fa = (engine.states.get(a.id)?.seen ?? 0) - (engine.states.get(b.id)?.seen ?? 0);
      return fa || Math.abs(difficultyOf(a).b - target) - Math.abs(difficultyOf(b).b - target);
    });
    for (const q of shuffled(pool.slice(0, 12)).slice(0, Math.min(4, Math.max(0, drillCap - count())))) {
      used.add(q.id);
      items.push({
        q,
        reason: focus
          ? `「${focus.label}」最近錯了 ${focus.misses} 次・特訓`
          : `${TRAP_LABELS[trap.type]}最近錯了 ${trap.misses} 次・特訓`,
      });
    }
  }

  // 2b. Follow-ups chosen by why recent answers were missed.
  if (phase !== "taper" && allowPart5) {
    const since = now - 14 * DAY;
    const recent = opts.events.filter((e) => !e.correct && new Date(e.createdAt).getTime() >= since);
    const unseenP5 = (q: Question) =>
      (q.part ?? 5) === 5 && inScope(q) && !used.has(q.id) && !isFlagged(engine, q.id) &&
      (engine.states.get(q.id)?.seen ?? 0) === 0;
    const take = (pool: Question[], n: number, reason: (q: Question) => string) => {
      for (const q of shuffled(pool).slice(0, n)) {
        if (count() >= drillCap) break;
        used.add(q.id);
        items.push({ q, reason: reason(q) });
      }
    };
    // Concept gaps: a few fresh items on the topics missed for that reason.
    const conceptTopics = new Map<string, number>();
    for (const e of recent) {
      if (effectiveCause(e) !== "concept") continue;
      const q = QUESTION_BY_ID.get(e.questionId);
      if (q && (q.part ?? 5) === 5) conceptTopics.set(`${q.category}:${q.topic}`, (conceptTopics.get(`${q.category}:${q.topic}`) ?? 0) + 1);
    }
    const topConcept = [...conceptTopics.entries()].filter(([, n]) => n >= 2).sort((a, b) => b[1] - a[1]).slice(0, 2);
    for (const [key] of topConcept) {
      take(PART5_QUESTIONS.filter((q) => unseenP5(q) && `${q.category}:${q.topic}` === key), 2, (q) => `觀念補強：${q.topic}`);
    }
    // Vocabulary: bring looked-up / missed words back in other questions.
    const words = new Set<string>();
    for (const l of engine.lookups) if (now - new Date(l.createdAt).getTime() < 30 * DAY) words.add(l.word.toLowerCase());
    for (const e of recent) {
      if (effectiveCause(e) !== "vocab") continue;
      const q = QUESTION_BY_ID.get(e.questionId);
      // Only real vocabulary answers: a phrase item's answer can be a bare
      // particle ("in", "of"), which matches almost every sentence.
      const w = q && q.category === "vocab" ? (q.options[q.answer] ?? "").toLowerCase() : "";
      if (/^[a-z-]{4,}$/.test(w)) words.add(w);
    }
    const hasWord = (q: Question, w: string) =>
      w.length >= 3 && new RegExp(`\\b${w}\\b`, "i").test(`${q.stem} ${q.options.join(" ")}`);
    let vocabAdded = 0;
    for (const w of shuffled([...words])) {
      if (vocabAdded >= 3) break;
      const hit = PART5_QUESTIONS.find((q) => unseenP5(q) && hasWord(q, w));
      if (hit) {
        take([hit], 1, () => `再見一次「${w}」`);
        vocabAdded++;
      }
    }
    // Misreading: practise reading the whole stem before answering.
    if (recent.filter((e) => effectiveCause(e) === "misread").length >= 3) {
      take(PART5_QUESTIONS.filter((q) => unseenP5(q) && q.stem.split(/\s+/).length >= 18), 2, () => "長句練習：讀完整句再作答");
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
    if (count() >= drillCap) break;
    used.add(q.id);
    items.push({ q, reason: `抽查：${agoLabel(st.lastAt, now)}已掌握，確認還記得` });
  }

  // 4. New material.
  if (count() < size) {
    if (allowPart5) {
      const ctx = selectionContext(engine, opts.served);
      if (opts.warmup) ctx.estimate = { ...engine.estimate, targetB: engine.estimate.targetB - 0.5 };
      const pool = PART5_QUESTIONS.filter(
        (q) =>
          inScope(q) && !used.has(q.id) && !isFlagged(engine, q.id) &&
          // Vocab / phrase / grammar practice: reviews beyond their share
          // wait for a later set instead of coming back in as "new".
          !(singleCategory && (engine.states.get(q.id)?.seen ?? 0) > 0) &&
          // Sprint / taper: no new topics, only ones already practised.
          (phase !== "sprint" && phase !== "taper" ? true : engine.topics.has(`${q.category}:${q.topic}`)),
      );
      const counts: Record<Category, number> = { vocab: 0, phrase: 0, grammar: 0, listening: 0, reading: 0 };
      const picked: Question[] = items.map((i) => i.q).filter((q) => (q.part ?? 5) === 5);
      for (const q of picked) counts[q.category]++;
      const slotOffsets = [0, -0.35, 0.35, -0.15, 0.6, -0.5, 0.15, -0.25];
      while (count() < size) {
        const rest = pool.filter((q) => !used.has(q.id));
        const offset = slotOffsets[count() % slotOffsets.length] ?? 0;
        const next = pickNext(rest, ctx, ctx.estimate.targetB + offset, counts, picked.length, picked);
        if (!next) break;
        used.add(next.id);
        picked.push(next);
        counts[next.category]++;
        const weak = engine.topics.get(`${next.category}:${next.topic}`);
        const st = engine.states.get(next.id);
        const book = engine.concepts;
        const known = book?.familiarity(next);
        const missed = book && !known ? book.weak(next) : undefined;
        const reason =
          known && (!st || st.seen === 0)
            ? `${KNOWN_PREFIX}（${book!.label(next)}）`
            : missed && (!st || st.seen === 0)
              ? `新題・最近錯過的考點：${missed.title}`
              : st && st.seen > 0
            ? st.mastered
              ? `抽查：${agoLabel(st.lastAt, now)}已掌握`
              : reasonForDue(st, now)
            : weak && weak.n >= 5 && weak.mastery < 0.6
              ? `新題・弱點考點：${next.topic}`
              : opts.warmup
                ? "暖身題"
                : "新題";
        items.push({ q: next, reason });
      }
    }
  }

  // TOEIC order: Part 1 -> 7. Sorting is stable, so each group stays
  // together; Part 5 is shuffled so reviews are not clustered.
  const byPartOrder = (a: PlannedItem, b: PlannedItem) => (a.q.part ?? 5) - (b.q.part ?? 5);
  const part5 = shuffled(items.filter((i) => (i.q.part ?? 5) === 5));
  const listening = items.filter((i) => (i.q.part ?? 5) < 5).sort(byPartOrder);
  const reading = items.filter((i) => (i.q.part ?? 5) > 5).sort(byPartOrder);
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
  phase: Phase;
  warmup: boolean;
  /** Days since the last practice when coming back from a break. */
  breakDays: number | null;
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
  const daysLeftNow = daysUntil(settings.examDate, engine.now);
  const phase = phaseOf(daysLeftNow);
  // ~45 s per question including reading the explanation; lighter in the
  // last days before the exam.
  const base = Math.max(8, Math.round((minutes * 60) / 45));
  const targetQuestions = phase === "taper" ? Math.max(8, Math.round(base / 2)) : base;
  const today = dayKey(engine.now);
  const doneToday = events.filter((e) => dayKey(new Date(e.createdAt)) === today).length;
  const remaining = Math.max(0, targetQuestions - doneToday);
  const breakDays = daysSinceLastPractice(events, engine.now);
  const warmup = doneToday === 0 && breakDays !== null && breakDays >= 3;
  const setLen = warmup ? Math.max(8, Math.round(engine.setLength.length * 0.7)) : engine.setLength.length;
  const daysLeft = daysLeftNow;
  return {
    phase,
    warmup,
    breakDays: warmup ? breakDays : null,
    targetQuestions,
    doneToday,
    remaining,
    nextSetSize: remaining > 0 ? Math.min(setLen, Math.max(8, remaining)) : setLen,
    complete: remaining === 0,
    daysLeft,
  };
}

/* ------------------------------------------------------------------ */
/* Why a miss happened                                                  */
/* ------------------------------------------------------------------ */

export type Cause = "time" | "trap" | "concept" | "vocab" | "misread" | "careless" | "unknown";

export const CAUSE_LABELS: Record<Cause, string> = {
  time: "時間不夠",
  trap: "被陷阱騙",
  concept: "觀念不懂",
  vocab: "單字不熟",
  misread: "看錯題意",
  careless: "粗心",
  unknown: "原因不明",
};

export const CAUSE_ORDER: Cause[] = ["concept", "vocab", "trap", "misread", "careless", "time"];

export interface CauseVerdict {
  cause: Cause;
  confidence: "high" | "low";
  detail: string;
}

export interface LookupLike {
  word: string;
  questionId: string | null;
  createdAt: string;
}

export interface CauseContext {
  mode: string;
  timedOut: boolean;
  /** 0..1 position of the question in the set. */
  position: number;
  /** Words looked up for this question (or its passage) before answering. */
  lookedUp: string[];
  topics: Map<string, TopicMastery>;
  /** Misses on the same topic in the last 14 days (before this set). */
  recentTopicMisses: number;
  calibration: Map<Cause, Cause>;
}

const INFERENCE_TOPIC = /NOT|推論|言外之意|意圖|主旨/;

/**
 * The engine's guess at why an answer was missed, from signals already
 * recorded: time pressure, the kind of distractor chosen, topic history,
 * reading time vs. stem length, and looked-up words. Low-confidence
 * guesses are shown as "可能是…" and the user can correct them; repeated
 * corrections retrain the mapping (see causeCalibration).
 */
export function causeFor(
  q: Question,
  a: { answer: number | null; responseMs: number | null; firstActionMs: number | null },
  ctx: CauseContext,
): CauseVerdict | null {
  if (a.answer === q.answer) return null;
  const verdict = rawCause(q, a, ctx);
  const remap = ctx.calibration.get(verdict.cause);
  if (remap && remap !== verdict.cause && verdict.cause !== "time") {
    return { cause: remap, confidence: "low", detail: `依你過去的修正，這類錯誤多半是${CAUSE_LABELS[remap]}` };
  }
  return verdict;
}

function rawCause(
  q: Question,
  a: { answer: number | null; responseMs: number | null; firstActionMs: number | null },
  ctx: CauseContext,
): CauseVerdict {
  const budget = paceBudgetSec(q);
  const sec = a.responseMs !== null && a.responseMs >= 300 ? a.responseMs / 1000 : null;
  const ratio = sec === null ? null : sec / budget;
  if (a.answer === null) {
    return ctx.timedOut
      ? { cause: "time", confidence: "high", detail: "時間到了還沒作答" }
      : { cause: "unknown", confidence: "low", detail: "沒有作答" };
  }
  if (ctx.mode === "exam" && ctx.timedOut && ctx.position >= 0.85 && ratio !== null && ratio < 0.35) {
    return { cause: "time", confidence: "high", detail: `最後趕著作答，只用了 ${Math.round(sec ?? 0)} 秒` };
  }
  // A marked (unknown) word that appears in this question (stem or options) is
  // strong evidence; one elsewhere in the passage is only a hint.
  const qText = `${q.stem} ${q.options.join(" ")}`.toLowerCase();
  const inQuestion = ctx.lookedUp.filter((w) => new RegExp(`\\b${w.toLowerCase()}\\b`).test(qText));
  if (inQuestion.length > 0) {
    return { cause: "vocab", confidence: "high", detail: `你標記了不懂的字「${inQuestion.slice(0, 2).join("、")}」` };
  }
  const chosen = q.options[a.answer] ?? "";
  const trap = trapTypeOf(q, a.answer);
  const mis = misconceptionOf(q, a.answer);
  if (trap === "wordForm" || trap === "lookalike") {
    const what = trap === "wordForm"
      ? mis ? `「${chosen}」——${mis.label}` : `同字根的「${chosen}」，詞性不對`
      : `拼字相近的「${chosen}」`;
    return { cause: "trap", confidence: ratio !== null && ratio < 1 ? "high" : "low", detail: `選了${what}` };
  }
  const tm = ctx.topics.get(`${q.category}:${q.topic}`);
  if ((tm && tm.n >= 4 && tm.mastery < 0.5) || ctx.recentTopicMisses >= 2) {
    const misses = ctx.recentTopicMisses + 1;
    return {
      cause: "concept",
      confidence: ratio !== null && ratio > 1 ? "high" : "low",
      detail: (misses >= 2 ? `「${q.topic}」最近錯了 ${misses} 次` : `「${q.topic}」目前還不穩`) + (mis ? `；${mis.label}` : ""),
    };
  }
  if (tm && tm.n >= 5 && tm.mastery >= 0.75 && ratio !== null && ratio < 0.8) {
    return { cause: "careless", confidence: ratio < 0.6 ? "high" : "low", detail: `平常很穩的「${q.topic}」，這題答得比平常快` };
  }
  const words = q.stem.split(/\s+/).length;
  if ((q.part ?? 5) >= 5 && words > 20 && a.firstActionMs !== null && a.firstActionMs / 1000 < words * 0.25) {
    return { cause: "misread", confidence: "low", detail: `題目 ${words} 個字，${Math.round(a.firstActionMs / 1000)} 秒就作答` };
  }
  if (q.category === "reading" && INFERENCE_TOPIC.test(q.topic)) {
    return { cause: "misread", confidence: "low", detail: "推論、NOT 這類題目容易看錯題意" };
  }
  if (trap === "meaning" && (q.category === "vocab" || q.category === "phrase")) {
    return { cause: "vocab", confidence: "low", detail: `「${q.options[q.answer] ?? ""}」可能是還不熟的字` };
  }
  if (trap === "function" || trap === "verbForm") {
    return { cause: "concept", confidence: "low", detail: `「${q.topic}」的用法` };
  }
  if (ctx.lookedUp.length > 0) {
    return { cause: "vocab", confidence: "low", detail: `你標記了不懂的字「${ctx.lookedUp.slice(0, 2).join("、")}」` };
  }
  return { cause: "unknown", confidence: "low", detail: "系統判斷不出原因" };
}

export const effectiveCause = (e: EventLike): Cause | null =>
  ((e.causeOverride ?? e.cause) as Cause | null | undefined) ?? null;

/** Learns from the user's corrections: when an automatic cause has been
 *  corrected to the same other cause at least 3 times (60%+ of its
 *  corrections), future guesses of that cause are remapped. */
export function causeCalibration(events: EventLike[]): Map<Cause, Cause> {
  const pairs = new Map<Cause, Map<Cause, number>>();
  const totals = new Map<Cause, number>();
  for (const e of events) {
    if (!e.cause || !e.causeOverride || e.cause === e.causeOverride) continue;
    const from = e.cause as Cause;
    const to = e.causeOverride as Cause;
    const m = pairs.get(from) ?? new Map<Cause, number>();
    m.set(to, (m.get(to) ?? 0) + 1);
    pairs.set(from, m);
    totals.set(from, (totals.get(from) ?? 0) + 1);
  }
  const out = new Map<Cause, Cause>();
  for (const [from, m] of pairs) {
    const confirmed = events.filter((e) => e.cause === from && !e.causeOverride && e.correct === false).length;
    const total = (totals.get(from) ?? 0) + Math.floor(confirmed * 0.25);
    for (const [to, n] of m) {
      if (n >= 3 && n / Math.max(1, total) >= 0.6) out.set(from, to);
    }
  }
  return out;
}

export function causeStats(events: EventLike[], now: Date, days = 30): { cause: Cause; n: number }[] {
  const since = now.getTime() - days * DAY;
  const counts = new Map<Cause, number>();
  for (const e of events) {
    if (e.correct || new Date(e.createdAt).getTime() < since) continue;
    const c = effectiveCause(e);
    if (!c || c === "unknown") continue;
    counts.set(c, (counts.get(c) ?? 0) + 1);
  }
  return CAUSE_ORDER.map((cause) => ({ cause, n: counts.get(cause) ?? 0 })).filter((r) => r.n > 0);
}

/** Recent misses per topic (for the concept check), before `before`. */
export function recentTopicMissCounts(events: EventLike[], before: number): Map<string, number> {
  const since = before - 14 * DAY;
  const out = new Map<string, number>();
  for (const e of events) {
    const at = new Date(e.createdAt).getTime();
    if (e.correct || at < since || at >= before) continue;
    const q = QUESTION_BY_ID.get(e.questionId);
    if (!q) continue;
    const key = `${q.category}:${q.topic}`;
    out.set(key, (out.get(key) ?? 0) + 1);
  }
  return out;
}

/* ------------------------------------------------------------------ */
/* Exam phase, target gap, warm-up, daily-goal nudge, guess calibration */
/* ------------------------------------------------------------------ */

export type Phase = "none" | "build" | "consolidate" | "sprint" | "taper";

export const PHASE_INFO: Record<Phase, { label: string; note: string; dueShare: number }> = {
  none: { label: "", note: "", dueShare: 0.4 },
  build: { label: "累積期", note: "新題為主，補強弱點", dueShare: 0.4 },
  consolidate: { label: "鞏固期", note: "新題減少，每週做一次完整模擬考", dueShare: 0.5 },
  sprint: { label: "衝刺期", note: "不再開新考點，複習錯題和不熟的題目", dueShare: 0.7 },
  taper: { label: "考前調整", note: "輕量複習，保持手感就好", dueShare: 0.9 },
};

export function phaseOf(daysLeft: number | null): Phase {
  if (daysLeft === null || daysLeft < 0) return "none";
  if (daysLeft <= 3) return "taper";
  if (daysLeft <= 14) return "sprint";
  if (daysLeft <= 28) return "consolidate";
  return "build";
}

export function daysUntil(examDate: string | null, now: Date): number | null {
  if (!examDate) return null;
  const [y, m, d] = examDate.split("-").map(Number);
  if (!y || !m || !d) return null;
  const exam = new Date(y, m - 1, d).getTime();
  const start = new Date(now.getFullYear(), now.getMonth(), now.getDate()).getTime();
  return Math.round((exam - start) / DAY);
}

export interface TargetGap {
  target: number;
  total: number;
  gap: number;
  listeningGap: number;
  readingGap: number;
  /** The section to prioritise, when one clearly lags. */
  focus: "listening" | "reading" | null;
}

export function targetGap(estimate: Estimate, target: number | null): TargetGap | null {
  if (!target || estimate.score === null || estimate.listening === null || estimate.reading === null) return null;
  const half = target / 2;
  const listeningGap = Math.max(0, half - estimate.listening);
  const readingGap = Math.max(0, half - estimate.reading);
  const gap = Math.max(0, target - estimate.score);
  const focus =
    listeningGap - readingGap >= 20 ? "listening" : readingGap - listeningGap >= 20 ? "reading" : null;
  return { target, total: estimate.score, gap, listeningGap, readingGap, focus };
}

/** Category weights by expected score gain per minute toward the target:
 *  where the score curve is steep (mid ability) and items are quick, a
 *  minute buys more points; sections further from target count more. */
function gainWeights(engine: Engine): Record<Category, number> | null {
  const tg = targetGap(engine.estimate, engine.target);
  if (!tg || tg.gap <= 0) return null;
  const secPer: Record<Category, number> = { vocab: 30, phrase: 30, grammar: 30, listening: 45, reading: 60 };
  const out = {} as Record<Category, number>;
  for (const c of engine.estimate.categories) {
    const s = 1 / (1 + Math.exp(-(0.95 * c.theta + 0.18)));
    const slope = 490 * 0.95 * s * (1 - s);
    const sectionGap = c.category === "listening" ? tg.listeningGap : tg.readingGap;
    out[c.category] = (slope / secPer[c.category]) * (1 + sectionGap / 100) * c.weight;
  }
  return out;
}

export function daysSinceLastPractice(events: EventLike[], now: Date): number | null {
  const last = events[events.length - 1];
  if (!last) return null;
  return Math.floor((now.getTime() - new Date(last.createdAt).getTime()) / DAY);
}

export interface GoalNudge {
  direction: "lower" | "higher";
  avgPerDay: number;
  suggestMinutes: number;
}

/** After a week clearly under (or over) the daily goal, suggest a goal
 *  that matches what actually happens, instead of showing "not done". */
export function goalNudge(
  events: EventLike[],
  settings: { dailyMinutes: number | null; goalNudgeAt: string | null },
  now: Date,
): GoalNudge | null {
  if (events.length === 0) return null;
  if (settings.goalNudgeAt && now.getTime() - new Date(settings.goalNudgeAt).getTime() < 7 * DAY) return null;
  const first = new Date(events[0]?.createdAt ?? now.toISOString()).getTime();
  if (now.getTime() - first < 8 * DAY) return null;
  const minutes = settings.dailyMinutes ?? 20;
  const target = Math.max(8, Math.round((minutes * 60) / 45));
  const perDay: number[] = [];
  for (let d = 1; d <= 7; d++) {
    const day = new Date(now.getFullYear(), now.getMonth(), now.getDate() - d);
    const key = `${day.getFullYear()}-${day.getMonth()}-${day.getDate()}`;
    perDay.push(events.filter((e) => {
      const t = new Date(e.createdAt);
      return `${t.getFullYear()}-${t.getMonth()}-${t.getDate()}` === key;
    }).length);
  }
  const avg = perDay.reduce((a, b) => a + b, 0) / 7;
  const under = perDay.filter((n) => n < target * 0.6).length;
  const over = perDay.filter((n) => n > target * 1.5).length;
  const options = [10, 20, 30, 45, 60];
  const closest = (m: number) => options.reduce((a, b) => (Math.abs(b - m) < Math.abs(a - m) ? b : a));
  const fit = closest((avg * 45) / 60);
  if (under >= 5 && fit < minutes) return { direction: "lower", avgPerDay: Math.round(avg), suggestMinutes: fit };
  if (over >= 5 && fit > minutes) return { direction: "higher", avgPerDay: Math.round(avg), suggestMinutes: fit };
  return null;
}

export interface GuessCalibration {
  n: number;
  accuracy: number;
  chance: number;
}

export function guessCalibration(events: EventLike[]): GuessCalibration | null {
  const rows = events.filter((e) => e.guessed);
  if (rows.length < 8) return null;
  let chance = 0;
  for (const e of rows) chance += 1 / Math.max(2, QUESTION_BY_ID.get(e.questionId)?.options.length ?? 4);
  return {
    n: rows.length,
    accuracy: rows.filter((e) => e.correct).length / rows.length,
    chance: chance / rows.length,
  };
}
