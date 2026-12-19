// Adaptive engine: per-question difficulty, IRT-style ability estimation,
// predicted TOEIC score, weakness analysis, and smart question selection.
//
// Model summary (weights are deliberate, and shown to the user in-app):
// - Each question gets a difficulty b (logit scale). Authored Lv5 challenge
//   items and listening/reading items carry an explicit level; the original
//   Part 5 bank is calibrated honestly as mostly basic-to-intermediate
//   (short stems, options often separable by part of speech), so acing it
//   no longer reads as a 900-level performance.
// - Ability theta is fit by penalized maximum likelihood (1PL IRT) over all
//   answers: correct on hard questions counts more than correct on easy ones.
// - Recent answers weigh more: exponential decay with a 45-day half-life;
//   exam answers weigh 1.15x practice answers.
// - Category abilities shrink toward the overall ability when data is thin,
//   then combine with weights listening 25% / vocab 17.5% / phrase 15% /
//   grammar 17.5% / reading 25%. Listening score comes from the listening
//   ability; reading score from vocab+phrase+grammar+reading (TOEIC L/R 495).
// - Theta maps to a TOEIC total through a logistic curve calibrated so
//   theta 0 ≈ 545, theta 1 ≈ 750, theta 2 ≈ 885; answering speed adds a
//   small capped adjustment (±15). A confidence range widens when the
//   effective sample is small.

import { QUESTION_BY_ID, sceneOf, type Category, type Question } from "./bank";
import type { QState } from "./mastery";
import type { ConceptBook } from "./concepts";

export interface StatLike {
  questionId: string;
  seen: number;
  correct: number;
  wrong: number;
  favorite: boolean;
  inWrongBook: boolean;
  lastCorrect: boolean | null;
  updatedAt: string;
}

export interface EventLike {
  questionId: string;
  correct: boolean;
  mode: string;
  responseMs: number | null;
  difficultyB100: number | null;
  answerChanges?: number | null;
  audioPlays?: number | null;
  firstActionMs?: number | null;
  firstChoiceCorrect?: boolean | null;
  chosenOption?: number | null;
  guessed?: boolean | null;
  explainMs?: number | null;
  grade?: Grade | null;
  substituteFor?: string | null;
  id?: number;
  cause?: string | null;
  causeConfidence?: string | null;
  causeOverride?: string | null;
  createdAt: string;
}

/**
 * How solid one answer was. Right/wrong alone cannot tell a lucky guess
 * or a 50-second struggle from real mastery, so every answer is graded:
 * - stable: correct, within the user's usual pace, no flip-flopping
 * - shaky:  correct but slow, changed from a wrong first choice, changed
 *           several times, replayed the audio, or suspiciously instant
 * - guess:  the user tapped 「猜的」 (counted as a miss)
 * - wrong:  incorrect
 */
export type Grade = "stable" | "shaky" | "guess" | "wrong";

export const GRADE_LABELS: Record<Grade, string> = {
  stable: "穩",
  shaky: "不熟",
  guess: "猜的",
  wrong: "錯",
};

export interface SessionLike {
  mode: string;
  category: string;
  total: number;
  correct: number;
  durationSec: number;
  createdAt: string;
}

export const CATEGORY_WEIGHTS: Record<Category, number> = {
  vocab: 0.175,
  phrase: 0.15,
  grammar: 0.175,
  listening: 0.25,
  reading: 0.25,
};

export const DIFFICULTY_LABELS = ["入門", "基礎", "中等", "進階", "挑戰"] as const;

/* ---------- per-question difficulty ---------- */

const TOPIC_B: Record<string, number> = {
  易混淆字: 0.45,
  假設語氣: 0.45,
  分詞構句: 0.4,
  分詞: 0.3,
  關係子句: 0.3,
  條件句: 0.3,
  主謂一致: 0.2,
  比較級: 0.15,
  不定詞: 0.15,
  動名詞: 0.15,
  被動語態: 0.1,
  時態: 0.1,
  固定搭配: 0.1,
  動詞片語: 0.1,
  介系詞片語: 0.05,
  連接詞: 0.05,
  名詞: 0,
  動詞: 0,
  形容詞: 0,
  介系詞: 0,
  副詞: -0.1,
  數量詞: -0.1,
  代名詞: -0.15,
  冠詞: -0.2,
};

const CATEGORY_B: Record<Category, number> = {
  vocab: 0,
  phrase: 0.1,
  grammar: 0.15,
  listening: 0.1,
  reading: 0.15,
};

function hashJitter(id: string): number {
  let h = 2166136261;
  for (let i = 0; i < id.length; i++) {
    h ^= id.charCodeAt(i);
    h = Math.imul(h, 16777619);
  }
  // Deterministic spread in [-0.275, 0.275] so same-topic items still vary
  // without randomness dominating the level.
  return (((h >>> 0) % 1000) / 1000 - 0.5) * 0.55;
}

function commonPrefixRatio(a: string, b: string): number {
  const x = a.toLowerCase();
  const y = b.toLowerCase();
  const n = Math.min(x.length, y.length);
  let i = 0;
  while (i < n && x[i] === y[i]) i++;
  return n === 0 ? 0 : i / n;
}

export interface Difficulty {
  /** Logit-scale difficulty, roughly -2.2 (easy) .. 2.2 (hard). */
  b: number;
  /** 1..5 */
  level: number;
  label: string;
}

const difficultyCache = new Map<string, Difficulty>();

export function difficultyOf(q: Question): Difficulty {
  const cached = difficultyCache.get(q.id);
  if (cached) return cached;
  if (q.level !== undefined) {
    // Authored levels: Lv5 challenge Part 5 items sit at the top of the
    // scale. The original listening/reading bank tops out at Lv4 on paper
    // but is basic-to-intermediate in practice (short, clearly spoken,
    // options rarely paraphrased), so its b values are shifted down.
    const base =
      q.part === 5
        ? [-1.5, -0.85, -0.2, 0.55, 1.35][q.level - 1] ?? 0
        : (q.level - 3) * 0.5 - 0.45;
    const b = Math.max(-2.2, Math.min(2.2, base + hashJitter(q.id) * 0.35));
    const d: Difficulty = { b, level: q.level, label: DIFFICULTY_LABELS[q.level - 1] ?? "中等" };
    difficultyCache.set(q.id, d);
    return d;
  }
  let b = CATEGORY_B[q.category] + (TOPIC_B[q.topic] ?? 0.1);
  const answer = q.options[q.answer] ?? "";
  const answerChars = answer.replace(/\s/g, "").length;
  b += Math.max(-0.3, Math.min(0.45, (answerChars - 7) * 0.04));
  const answerWords = answer.trim().split(/\s+/).length;
  if (answerWords > 1) b += Math.min(0.3, (answerWords - 1) * 0.1);
  // Look-alike options are stronger traps.
  let maxSim = 0;
  for (let i = 0; i < q.options.length; i++) {
    for (let j = i + 1; j < q.options.length; j++) {
      maxSim = Math.max(
        maxSim,
        commonPrefixRatio(q.options[i] ?? "", q.options[j] ?? ""),
      );
    }
  }
  if (maxSim > 0.5) b += (maxSim - 0.5) * 1.2;
  const stemWords = q.stem.split(/\s+/).length;
  b += Math.max(-0.3, Math.min(0.4, (stemWords - 12) * 0.02));
  b += hashJitter(q.id);
  // Recalibrated 2026-12: the original bank's stems average 7-9 words and
  // many distractors fall to part-of-speech alone, well below real TOEIC
  // Part 5. Shifting b down keeps the score estimate honest.
  b = Math.max(-2.2, Math.min(2.2, (b - 0.85) * 1.15));
  const level = b < -0.9 ? 1 : b < -0.3 ? 2 : b < 0.3 ? 3 : b < 0.9 ? 4 : 5;
  const d: Difficulty = { b, level, label: DIFFICULTY_LABELS[level - 1] ?? "中等" };
  difficultyCache.set(q.id, d);
  return d;
}

export function levelForB(b: number): number {
  return b < -0.9 ? 1 : b < -0.3 ? 2 : b < 0.3 ? 3 : b < 0.9 ? 4 : 5;
}

/* ---------- ability estimation ---------- */

interface Observation {
  b: number;
  correct: number; // count of correct
  wrong: number; // count of wrong
  weight: number;
  category: Category;
}

function sigmoid(x: number): number {
  return 1 / (1 + Math.exp(-x));
}

function fitTheta(
  obs: Observation[],
  priorMean: number,
  priorSd: number,
): { theta: number; effectiveN: number; se: number } {
  const precision = 1 / (priorSd * priorSd);
  let theta = priorMean;
  let effectiveN = 0;
  for (const o of obs) effectiveN += o.weight * (o.correct + o.wrong);
  for (let iter = 0; iter < 30; iter++) {
    let grad = -(theta - priorMean) * precision;
    let info = precision;
    for (const o of obs) {
      const p = sigmoid(theta - o.b);
      grad += o.weight * (o.correct * (1 - p) - o.wrong * p);
      info += o.weight * (o.correct + o.wrong) * p * (1 - p);
    }
    const step = Math.max(-0.5, Math.min(0.5, grad / info));
    theta = Math.max(-3, Math.min(3, theta + step));
    if (Math.abs(step) < 0.0005) break;
  }
  let info = precision;
  for (const o of obs) {
    const p = sigmoid(theta - o.b);
    info += o.weight * (o.correct + o.wrong) * p * (1 - p);
  }
  return { theta, effectiveN, se: 1 / Math.sqrt(info) };
}

export interface CategoryAbility {
  category: Category;
  theta: number;
  seen: number;
  correct: number;
  accuracy: number | null;
  weight: number;
  /** Positive = weaker than overall ability. */
  deficit: number;
}

export interface WeakTopic {
  topic: string;
  category: Category;
  seen: number;
  accuracy: number;
  deficit: number;
}

export interface Estimate {
  hasData: boolean;
  totalSeen: number;
  theta: number;
  /** Predicted TOEIC total (10..990), null before any answers. */
  score: number | null;
  reading: number | null;
  listening: number | null;
  rangeLow: number | null;
  rangeHigh: number | null;
  confidence: "診斷中" | "中" | "高";
  effectiveN: number;
  levelLabel: string;
  cefr: string;
  categories: CategoryAbility[];
  weakTopics: WeakTopic[];
  /** Difficulty the system aims at next (about 62% expected success). */
  targetB: number;
  targetLevel: number;
  trend: "up" | "flat" | "down" | null;
  speedAdj: number;
  medianSec: number | null;
  /** Answering-pace / hesitation profile (slow-but-correct etc.). */
  pace: PaceProfile;
  streakDays: number;
  todayCount: number;
  /** Desired category mix for smart selection, weakness-adjusted. */
  desiredMix: Record<Category, number>;
}

function round5(n: number): number {
  return Math.round(n / 5) * 5;
}

function levelLabelFor(score: number): { label: string; cefr: string } {
  if (score >= 945) return { label: "頂尖", cefr: "C1" };
  if (score >= 850) return { label: "高級", cefr: "B2" };
  if (score >= 785) return { label: "中高級", cefr: "B2" };
  if (score >= 650) return { label: "中級", cefr: "B1" };
  if (score >= 550) return { label: "基礎進階", cefr: "B1" };
  if (score >= 400) return { label: "基礎", cefr: "A2" };
  if (score >= 225) return { label: "入門", cefr: "A2" };
  return { label: "起步", cefr: "A1" };
}

export function computeEstimate(
  stats: StatLike[],
  events: EventLike[],
  sessions: SessionLike[],
  now: Date = new Date(),
): Estimate {
  const totalSeen = stats.reduce((n, s) => n + s.seen, 0);
  // Pace is judged against the user's own recent speed (bounded by what
  // the real test allows), so recompute the baseline before grading.
  setPaceBaseline(events);
  const obs: Observation[] = [];

  // Timestamped events: recency decay (45-day half-life), exam weighs more.
  for (const e of events) {
    const q = QUESTION_BY_ID.get(e.questionId);
    if (!q) continue;
    const ageDays = Math.max(
      0,
      (now.getTime() - new Date(e.createdAt).getTime()) / 86400000,
    );
    const recency = Math.max(0.25, Math.pow(0.5, ageDays / 45));
    // Evidence quality: a lucky guess is a miss, a hesitant correct
    // answer counts only partly, so the estimate reflects exam-ready skill.
    const grade = gradeOfEvent(q, e);
    const [c, w] =
      grade === "stable" ? [1, 0] : grade === "shaky" ? [0.7, 0.3] : [0, 1];
    obs.push({
      // Always recompute: stored difficultyB100 may come from the old,
      // inflated calibration and would keep the estimate too high.
      b: difficultyOf(q).b,
      correct: c,
      wrong: w,
      weight: recency * (e.mode === "exam" ? 1.15 : 1),
      category: q.category,
    });
  }
  // Answers recorded before event tracking existed: fold the aggregated
  // stats in at reduced weight, scaled to the share not covered by events.
  const legacyShare =
    totalSeen > 0 ? Math.max(0, (totalSeen - events.length) / totalSeen) : 0;
  if (legacyShare > 0) {
    for (const s of stats) {
      if (s.seen === 0) continue;
      const q = QUESTION_BY_ID.get(s.questionId);
      if (!q) continue;
      obs.push({
        b: difficultyOf(q).b,
        correct: s.correct,
        wrong: s.wrong,
        weight: legacyShare * 0.6,
        category: q.category,
      });
    }
  }

  const overall = fitTheta(obs, 0, 1.1);
  const categories = (Object.keys(CATEGORY_WEIGHTS) as Category[]).map(
    (cat): CategoryAbility => {
      const catObs = obs.filter((o) => o.category === cat);
      const fit = fitTheta(catObs, overall.theta, 0.8);
      let seen = 0;
      let correct = 0;
      for (const s of stats) {
        if (QUESTION_BY_ID.get(s.questionId)?.category === cat) {
          seen += s.seen;
          correct += s.correct;
        }
      }
      return {
        category: cat,
        theta: fit.theta,
        seen,
        correct,
        accuracy: seen > 0 ? correct / seen : null,
        weight: CATEGORY_WEIGHTS[cat],
        deficit: overall.theta - fit.theta,
      };
    },
  );

  const weightedTheta = categories.reduce(
    (sum, c) => sum + c.weight * c.theta,
    0,
  );

  // Pace profile: each answer is judged against a per-part time budget
  // (Part 5 is meant to be fast, Part 7 slow), then classified as fluent /
  // slow-but-correct / fast-but-wrong / slow-and-wrong. Slow-but-correct
  // means the concept is there but not yet automatic — under real TOEIC
  // time pressure some of those answers would never be reached, so the
  // predicted score is discounted and the range widened. This never
  // changes the next question and never hints during a set; it reacts
  // afterwards (score estimate, review suggestions, future set mix).
  const pace = analyzePace(events);
  const part5Times = events
    .filter((e) => (QUESTION_BY_ID.get(e.questionId)?.part ?? 5) === 5)
    .map((e) => e.responseMs)
    .filter((t): t is number => t !== null && t > 1000 && t < 300000)
    .sort((a, b) => a - b);
  const medianSec =
    part5Times.length >= 10
      ? (part5Times[Math.floor(part5Times.length / 2)] ?? 0) / 1000
      : null;
  const speedAdj = pace.paceAdj;

  // TOEIC-style split: listening ability drives the Listening score;
  // vocab/phrase/grammar/reading drive the Reading score. Categories with
  // no data shrink toward the overall ability, so the split starts even and
  // separates as the user practices each section.
  const thetaOf = (cat: Category) =>
    categories.find((c) => c.category === cat)?.theta ?? weightedTheta;
  const readingWeight =
    CATEGORY_WEIGHTS.vocab + CATEGORY_WEIGHTS.phrase +
    CATEGORY_WEIGHTS.grammar + CATEGORY_WEIGHTS.reading;
  const readingTheta =
    (CATEGORY_WEIGHTS.vocab * thetaOf("vocab") +
      CATEGORY_WEIGHTS.phrase * thetaOf("phrase") +
      CATEGORY_WEIGHTS.grammar * thetaOf("grammar") +
      CATEGORY_WEIGHTS.reading * thetaOf("reading")) / readingWeight;
  const listeningTheta = thetaOf("listening");
  const sideScore = (theta: number, adj: number) =>
    Math.max(5, Math.min(495, round5(5 + 490 * sigmoid(0.95 * theta + 0.18) + adj)));

  const hasData = totalSeen > 0;
  const reading = hasData ? sideScore(readingTheta, speedAdj) : null;
  const listening = hasData ? sideScore(listeningTheta, 0) : null;
  const score =
    reading === null || listening === null
      ? null
      : Math.max(10, Math.min(990, reading + listening));

  // Confidence range from the standard error of theta.
  const s = sigmoid(0.95 * weightedTheta + 0.18);
  const derivative = 980 * 0.95 * s * (1 - s);
  const missingCats = categories.filter((c) => c.seen === 0).length;
  // Evidence at real TOEIC difficulty: without enough Lv4-5 answers the
  // estimate is an extrapolation from easier items, so the range stays
  // wide and confidence capped no matter how many easy items were aced.
  const hardSeen = obs
    .filter((o) => o.b >= 0.55)
    .reduce((n, o) => n + o.correct + o.wrong, 0);
  const halfWidth = Math.max(
    hardSeen >= 25 ? 20 : 55,
    Math.min(
      200,
      round5(1.28 * overall.se * derivative) +
        missingCats * 30 +
        // A lot of slow-but-correct answers makes the score less certain:
        // knowledge is there, exam-speed fluency is not proven yet.
        (pace.slowCorrectShare > 0.3 ? 20 : pace.slowCorrectShare > 0.18 ? 10 : 0),
    ),
  );
  const confidence: Estimate["confidence"] =
    // A total score needs answers from both sections; without them one side
    // is only extrapolated from the other.
    overall.effectiveN < 25 || categories.some((c) => (c.category === "listening" || c.category === "reading") && c.seen < 10)
      ? "診斷中"
      : overall.effectiveN < 100 || missingCats > 0 || hardSeen < 25
        ? "中"
        : "高";

  // Weak topics: difficulty-adjusted shortfall vs expectation.
  const topicAgg = new Map<
    string,
    { category: Category; seen: number; correct: number; expected: number }
  >();
  for (const st of stats) {
    if (st.seen === 0) continue;
    const q = QUESTION_BY_ID.get(st.questionId);
    if (!q) continue;
    const agg = topicAgg.get(q.topic) ?? {
      category: q.category,
      seen: 0,
      correct: 0,
      expected: 0,
    };
    agg.seen += st.seen;
    agg.correct += st.correct;
    agg.expected += st.seen * sigmoid(overall.theta - difficultyOf(q).b);
    topicAgg.set(q.topic, agg);
  }
  const weakTopics: WeakTopic[] = [...topicAgg.entries()]
    // Require a real sample and shrink small-sample deficits: with only a
    // few answers, one unlucky topic otherwise dominates smart selection
    // and the user keeps meeting the same kind of question.
    .filter(([, a]) => a.seen >= 6)
    .map(([topic, a]) => ({
      topic,
      category: a.category,
      seen: a.seen,
      accuracy: a.correct / a.seen,
      deficit: ((a.expected - a.correct) / a.seen) * (a.seen / (a.seen + 8)),
    }))
    .filter((t) => t.deficit > 0.04)
    .sort((a, b) => b.deficit - a.deficit)
    .slice(0, 3);

  // Recent form: last 30 events vs difficulty-adjusted expectation.
  let trend: Estimate["trend"] = null;
  if (events.length >= 20) {
    const recent = events.slice(-30);
    let residual = 0;
    for (const e of recent) {
      const q = QUESTION_BY_ID.get(e.questionId);
      if (!q) continue;
      const b = difficultyOf(q).b;
      residual += (e.correct ? 1 : 0) - sigmoid(overall.theta - b);
    }
    const mean = residual / recent.length;
    trend = mean > 0.07 ? "up" : mean < -0.07 ? "down" : "flat";
  }

  // Streak and today's volume from session dates (viewer-local days).
  const dayKey = (d: Date) =>
    `${d.getFullYear()}-${d.getMonth()}-${d.getDate()}`;
  const sessionDays = new Set(sessions.map((x) => dayKey(new Date(x.createdAt))));
  let streakDays = 0;
  const cursor = new Date(now);
  if (!sessionDays.has(dayKey(cursor))) cursor.setDate(cursor.getDate() - 1);
  while (sessionDays.has(dayKey(cursor))) {
    streakDays++;
    cursor.setDate(cursor.getDate() - 1);
  }
  const todayCount = sessions
    .filter((x) => dayKey(new Date(x.createdAt)) === dayKey(now))
    .reduce((n, x) => n + x.total, 0);

  // Desired mix: base weights nudged (not swung) toward weak categories,
  // so a weak category gets somewhat more practice without crowding out
  // the rest of the bank.
  const mixRaw = categories.map((c) => {
    const catPace = pace.byCategory.find((x) => x.category === c.category);
    // Slow-but-correct categories get a little more room in future sets so
    // fluency can build on fresh questions. This only shapes later sets —
    // it never swaps the next question mid-set.
    const fluencyNudge =
      catPace && catPace.n >= 8 ? Math.exp(0.45 * catPace.slowCorrectRate) : 1;
    return (
      c.weight *
      Math.exp(0.35 * Math.min(1, Math.max(0, c.deficit))) *
      fluencyNudge
    );
  });
  const mixSum = mixRaw.reduce((a, b) => a + b, 0) || 1;
  const desiredMix = Object.fromEntries(
    categories.map((c, i) => [c.category, (mixRaw[i] ?? c.weight) / mixSum]),
  ) as Record<Category, number>;

  const { label, cefr } = levelLabelFor(score ?? 545);
  const targetB = weightedTheta - 0.5;

  return {
    hasData,
    totalSeen,
    theta: weightedTheta,
    score,
    reading,
    listening,
    rangeLow: score === null ? null : Math.max(10, score - halfWidth),
    rangeHigh: score === null ? null : Math.min(990, score + halfWidth),
    confidence,
    effectiveN: overall.effectiveN,
    levelLabel: label,
    cefr,
    categories,
    weakTopics,
    targetB,
    targetLevel: levelForB(targetB),
    trend,
    speedAdj,
    medianSec,
    pace,
    streakDays,
    todayCount,
    desiredMix,
  };
}

/* ---------- smart question selection ---------- */

export interface SelectionContext {
  estimate: Estimate;
  statsById: Map<string, StatLike>;
  /** Offset added to target difficulty: negative = consolidate, positive = challenge. */
  strategyOffset: number;
  now?: Date;
  /** Per-question mastery schedule (mastery.ts); when given, it replaces
   *  the plain seen/cooldown heuristics below. */
  states?: Map<string, QState>;
  /** Shown recently but maybe never answered: used after the others. */
  served?: Set<string>;
  /** Topics already mastered: new items there get less room. */
  graduatedTopics?: Set<string>;
  /** Knowledge points across questions (concepts.ts). */
  concepts?: ConceptBook;
}

/**
 * Scores a candidate question for the next slot. Higher is better.
 *
 * Anti-repetition is the dominant term by design: unseen questions get a
 * large bonus, recently-seen ones a large penalty, and wrong-book items
 * only come back once they are actually due (days later, not the same
 * session or the next one). Difficulty fit and weak-category/topic focus
 * are gentle nudges, and questions already picked for this set push down
 * same-topic / same-answer lookalikes, so a set spreads across the bank
 * instead of circling one weak topic at one difficulty.
 */
export function candidateScore(
  q: Question,
  ctx: SelectionContext,
  targetB: number,
  selectedCounts: Record<Category, number>,
  selectedTotal: number,
  selectedQuestions: Question[] = [],
  desiredShare?: number,
): number {
  const { estimate, statsById } = ctx;
  const now = ctx.now ?? new Date();
  const d = difficultyOf(q);
  // Gentle difficulty kernel: being a level off should not outweigh
  // freshness, or only the thin slice of the bank near the target is
  // ever sampled.
  const diff = Math.abs(d.b - targetB);
  let score = -0.85 * diff - 0.3 * diff * diff;
  // Too-easy items are the original complaint: once a question sits well
  // below the target, penalize it extra so unseen basic items stop
  // crowding out appropriately hard ones.
  if (d.b < targetB - 0.7) score -= (targetB - 0.7 - d.b) * 1.1;
  // Far above the target, the unseen bonus must not drag Lv5 challenge
  // items into a beginner's set (or a beginner's mock exam).
  if (d.b > targetB + 1.1) score -= (d.b - targetB - 1.1) * 1.4;

  // Category balance toward the weakness-adjusted desired mix
  // (renormalized over the categories actually in the pool by pickNext).
  const desired = desiredShare ?? estimate.desiredMix[q.category];
  const share = selectedTotal > 0 ? selectedCounts[q.category] / selectedTotal : 0;
  score += (desired - share) * 4.5;

  // Weak topic focus: a nudge, never a magnet.
  const weak = estimate.weakTopics.find(
    (t) => t.topic === q.topic && t.category === q.category,
  );
  if (weak) score += Math.min(0.35, weak.deficit * 1.2);

  // Diversity within the set being built: each already-picked question
  // with the same topic, or the same correct answer (in / on / up ...),
  // makes another lookalike progressively less likely.
  let sameTopic = 0;
  let sameAnswer = 0;
  const answerText = (q.options[q.answer] ?? "").toLowerCase();
  for (const s of selectedQuestions) {
    if (s.category === q.category && s.topic === q.topic) sameTopic++;
    if ((s.options[s.answer] ?? "").toLowerCase() === answerText) sameAnswer++;
  }
  score -= Math.min(1.8, sameTopic * 0.45);
  score -= Math.min(1.6, sameAnswer * 0.8);

  // Scene dispersion: the bank historically skewed business/office, and
  // the user felt every set was about work. Spread real-life settings
  // (travel, dining, shopping, transport, health, weather, daily life,
  // entertainment, community...) inside a set, and cap the business
  // share: once business items reach about a third of the set so far,
  // further business candidates are pushed down hard and life-scene
  // candidates get a lift, so a 20-question smart set mixes settings
  // instead of reading like an office memo collection. This only shapes
  // which fresh questions are sampled; it never overrides the unseen /
  // cooldown terms below by enough to repeat a recent question.
  if (selectedQuestions.length > 0) {
    const scene = sceneOf(q);
    let sameScene = 0;
    let businessCount = 0;
    for (const s of selectedQuestions) {
      const ss = sceneOf(s);
      if (ss === scene) sameScene++;
      if (ss === "business") businessCount++;
    }
    score -= Math.min(1.1, sameScene * 0.22);
    const businessShare = businessCount / selectedQuestions.length;
    if (scene === "business") {
      if (businessShare >= 0.34) score -= 1.2;
      else if (businessShare >= 0.25) score -= 0.5;
    } else if (businessShare >= 0.34) {
      score += 0.5;
    } else if (sameScene === 0) {
      score += 0.15; // a setting the set has not touched yet
    }
  }

  if (ctx.graduatedTopics?.has(`${q.category}:${q.topic}`)) score -= 0.6;
  if (ctx.concepts && (q.part ?? 5) === 5) score += conceptTerm(q, ctx.concepts, selectedQuestions);
  const st = ctx.states?.get(q.id);
  if (ctx.states) {
    if (!st || st.seen === 0) return score + (ctx.served?.has(q.id) ? 0.4 : 2.4);
    const nowMs = now.getTime();
    if (st.mastered) {
      // Mastered items stay out; only an overdue spot check comes back.
      return st.dueAt <= nowMs ? score + 0.2 : score - 6;
    }
    if (st.dueAt <= nowMs) {
      const overdueDays = (nowMs - st.dueAt) / 86400000;
      return score + 2.6 + Math.min(0.8, overdueDays * 0.1) +
        (st.lastGrade === "wrong" || st.lastGrade === "guess" ? 0.4 : 0);
    }
    return score - 3; // scheduled for later: keep it out for now
  }
  const stat = statsById.get(q.id);
  if (!stat || stat.seen === 0) {
    score += 2.4; // fresh material first, by a wide margin
  } else {
    score -= Math.min(2.4, 0.9 + stat.seen * 0.55);
    const daysSince =
      (now.getTime() - new Date(stat.updatedAt).getTime()) / 86400000;
    // Recency cooldown applies to every seen question, wrong-book or not:
    // nothing answered in the last few days should resurface while the
    // bank still has unseen questions.
    if (daysSince < 1) score -= 1.6;
    else if (daysSince < 3) score -= 0.9;
    else if (daysSince < 7) score -= 0.45;
    if (stat.inWrongBook) {
      // Spaced retry only once due; before that the cooldown above keeps
      // it out instead of drilling the same missed item repeatedly.
      if (daysSince >= 2) score += 2.6;
      if (daysSince >= 7) score += 0.5;
    } else if (stat.lastCorrect && daysSince < 7) {
      score -= 0.5; // just mastered; don't repeat soon
    } else if (daysSince > 21) {
      score += 0.35; // due for a retention check
    }
    if (stat.favorite) score += 0.15;
  }
  return score;
}

/**
 * Knowledge-point terms. A new question on a concept the learner has already
 * proven is held back: it scores about like an already-answered question, and
 * once a set holds one such review per ten questions, further ones are pushed
 * out. A concept due for review gets only a small penalty. Two questions on
 * the same phrase / word / confusable set rarely share a set; a grammar rule
 * is broad, so sharing it costs little. A concept missed recently makes its
 * unseen questions (parallel items) a little more likely, and wrong options
 * the learner met in the last week (or already knows) make a question less
 * useful: the same phrases kept turning up as distractors.
 */
export function conceptTerm(q: Question, book: ConceptBook, selected: Question[]): number {
  let score = 0;
  const fam = book.familiarity(q);
  if (fam === "familiar") score -= 2.6;
  else if (fam === "due") score -= 0.6;
  if (fam) {
    const inSet = selected.filter((s) => (s.part ?? 5) === 5 && book.familiarity(s)).length;
    if (inSet >= 1 + Math.floor(selected.length / 10)) score -= 3;
  }
  const mine = book.main(q.id);
  if (mine.length > 0) {
    const ids = new Set(mine.map((c) => c.id));
    const grammarOnly = mine.every((c) => c.kind === "grammar");
    const dup = selected.filter((s) => book.main(s.id).some((c) => ids.has(c.id))).length;
    score -= Math.min(2.4, dup * (grammarOnly ? 0.3 : 1.2));
  }
  if (!fam && book.weak(q)) score += 0.5;
  score -= Math.min(1.2, book.staleDistractors(q) * 0.3);
  return score;
}

/**
 * Picks the next question by softmax sampling over the best candidates
 * rather than always taking the single argmax. Argmax over hundreds of
 * candidates with a small random term is nearly deterministic — the same
 * handful of top-scoring questions wins every session. Sampling spreads
 * picks across everything that scores well.
 */
export function pickNext(
  candidates: Question[],
  ctx: SelectionContext,
  targetB: number,
  selectedCounts: Record<Category, number>,
  selectedTotal: number,
  selectedQuestions: Question[] = [],
): Question | null {
  if (candidates.length === 0) return null;
  // Clamp the selection target to the top of the Lv5 challenge bank.
  const effectiveTarget = Math.max(-1.2, Math.min(1.35, targetB));
  // Renormalize the desired mix over the categories present in this pool
  // (smart practice is Part 5 only, so listening/reading shares would
  // otherwise distort the balance term).
  const poolCategories = [...new Set(candidates.map((q) => q.category))];
  const mixSum =
    poolCategories.reduce((n, c) => n + ctx.estimate.desiredMix[c], 0) || 1;
  const scored = candidates.map((q) => ({
    q,
    score: candidateScore(
      q,
      ctx,
      effectiveTarget,
      selectedCounts,
      selectedTotal,
      selectedQuestions,
      ctx.estimate.desiredMix[q.category] / mixSum,
    ),
  }));
  scored.sort((a, b) => b.score - a.score);
  const top = scored.slice(0, 60);
  const max = top[0]?.score ?? 0;
  const temperature = 0.8;
  let totalWeight = 0;
  const weights = top.map((t) => {
    const w = Math.exp((t.score - max) / temperature);
    totalWeight += w;
    return w;
  });
  let roll = Math.random() * totalWeight;
  for (let i = 0; i < top.length; i++) {
    roll -= weights[i] ?? 0;
    if (roll <= 0) return top[i]?.q ?? null;
  }
  return top[top.length - 1]?.q ?? null;
}

/**
 * Builds a fixed set (exam mode): slots spread around the target difficulty
 * so the paper samples easier and harder items, like a real test form.
 */
export function pickFixedSet(
  pool: Question[],
  count: number,
  ctx: SelectionContext,
): Question[] {
  const offsets = [0, -0.35, 0.45, -0.6, 0.8, -0.2, 0.2, -0.45, 0.6, -0.3];
  const remaining = [...pool];
  const picked: Question[] = [];
  const counts: Record<Category, number> = {
    vocab: 0, phrase: 0, grammar: 0, listening: 0, reading: 0,
  };
  const baseTarget = ctx.estimate.targetB + ctx.strategyOffset;
  for (let i = 0; i < count && remaining.length > 0; i++) {
    const offset = offsets[i % offsets.length] ?? 0;
    const next = pickNext(
      remaining,
      ctx,
      baseTarget + offset,
      counts,
      picked.length,
      picked,
    );
    if (!next) break;
    picked.push(next);
    counts[next.category]++;
    remaining.splice(remaining.indexOf(next), 1);
  }
  return picked;
}

/** Elo-style in-session ability update after one answer. */
export function updateTheta(theta: number, b: number, correct: boolean, answered: number): number {
  const expected = sigmoid(theta - b);
  const k = 0.45 / (1 + answered * 0.06);
  return Math.max(-3, Math.min(3, theta + k * ((correct ? 1 : 0) - expected)));
}

// ---------- answering pace & hesitation intelligence ----------
//
// The user asked the system to react when they take too long — without
// hints and without swapping the next question. So pace is analysed after
// the fact and feeds three places: the predicted score (slow-but-correct
// answers are discounted because the real test is timed), the review
// suggestions (slow-but-correct topics become review cards and get a
// little more room in future sets), and the post-set report that tells
// the user what the system learned. Nothing interrupts a set in progress.

export type PaceClass =
  | "fluent" // fast and correct: automatic
  | "steady" // correct within budget
  | "slowCorrect" // correct but well over budget: knows it, not fluent yet
  | "fastWrong" // wrong very quickly: guess / careless / trap
  | "slowWrong" // wrong after long effort: concept gap
  | "wrong"
  | "unknown";

/**
 * Comfortable time budget in seconds for one question, by part. Listening
 * budgets include the audio itself; reading budgets include an amortised
 * share of the passage. Part 5 scales with level and stem length.
 */
export function paceBudgetSec(q: Question): number {
  return defaultBudgetSec(q) * (paceFactor[q.part ?? 5] ?? 1);
}

/** Typical-user budget before personalisation. */
export function defaultBudgetSec(q: Question): number {
  const part = q.part ?? 5;
  if (part === 1) return 25;
  if (part === 2) return 22;
  if (part === 3 || part === 4) return 38;
  if (part === 6) return 45;
  if (part === 7) return 65;
  const level = difficultyOf(q).level;
  const stemWords = q.stem.split(/\s+/).length;
  return 15 + level * 3 + (stemWords > 20 ? 5 : stemWords > 15 ? 3 : 0);
}

/* ---------- personal pace baseline ---------- */

// Per-part multiplier on the default budget, learnt from the user's own
// recent correct answers. Bounded to [0.6, 1.3]: a fast user is held to
// their own faster norm, while a slow user is never allowed to normalise
// a pace the real test's time limit would not survive.
let paceFactor: Record<number, number> = {};
let paceBaselineInfo: Record<number, { factor: number; n: number }> = {};

export function computePaceBaseline(
  events: EventLike[],
): Record<number, { factor: number; n: number }> {
  const ratiosByPart = new Map<number, number[]>();
  for (let i = events.length - 1; i >= 0; i--) {
    const e = events[i];
    if (!e || !e.correct || e.guessed) continue;
    if (e.responseMs === null || e.responseMs < 800 || e.responseMs > 600000) continue;
    const q = QUESTION_BY_ID.get(e.questionId);
    if (!q || isGroupStart(q, e)) continue; // passage / audio time inside
    const part = q.part ?? 5;
    const arr = ratiosByPart.get(part) ?? [];
    if (arr.length >= 80) continue; // most recent 80 per part
    arr.push(e.responseMs / 1000 / defaultBudgetSec(q));
    ratiosByPart.set(part, arr);
  }
  const out: Record<number, { factor: number; n: number }> = {};
  for (const [part, ratios] of ratiosByPart) {
    if (ratios.length < 10) continue;
    const m = median(ratios) ?? 1;
    out[part] = { factor: Math.max(0.6, Math.min(1.3, m)), n: ratios.length };
  }
  return out;
}

export function setPaceBaseline(events: EventLike[]): void {
  markGroupStarts(events);
  paceBaselineInfo = computePaceBaseline(events);
  paceFactor = Object.fromEntries(
    Object.entries(paceBaselineInfo).map(([k, v]) => [k, v.factor]),
  );
}

export function paceBaseline(): Record<number, { factor: number; n: number }> {
  return paceBaselineInfo;
}

/* ---------- answer grading ---------- */

export interface AnswerSignals {
  correct: boolean;
  responseMs: number | null;
  answerChanges?: number | null;
  firstChoiceCorrect?: boolean | null;
  guessed?: boolean | null;
  audioPlays?: number | null;
  mode?: string;
  /** First question of a passage / conversation: its time includes
   *  reading the passage or listening to the audio. */
  firstInGroup?: boolean;
}

/* ---------- passage / audio intake time ---------- */

const GROUPED_PARTS = new Set([3, 4, 6, 7]);

/** Seconds needed just to take in a group's audio or passage before the
 *  first question can be answered: listening at ~2.6 words/s plus pauses
 *  between turns; reading at ~3 words/s (about 180 words a minute). */
export function intakeSec(q: Question): number {
  const part = q.part ?? 5;
  if (!GROUPED_PARTS.has(part) || !q.stimulus) return 0;
  const words = q.stimulus.split(/\s+/).filter(Boolean).length;
  if (part === 3 || part === 4) return words / 2.6 + q.stimulus.split("\n").length * 0.6;
  return words / 3;
}

// Events that were the first question answered in their group within a
// set (their time includes the intake above). Recomputed from the event
// order whenever a history is loaded.
let groupStarts = new WeakSet<EventLike>();

export function markGroupStarts(events: EventLike[]): void {
  groupStarts = new WeakSet();
  let prev: EventLike | undefined;
  for (const e of events) {
    const g = QUESTION_BY_ID.get(e.questionId)?.groupId ?? null;
    const pg = prev ? (QUESTION_BY_ID.get(prev.questionId)?.groupId ?? null) : null;
    if (!(prev && prev.createdAt === e.createdAt && g !== null && g === pg)) groupStarts.add(e);
    prev = e;
  }
}

const isGroupStart = (q: Question, e: EventLike) => GROUPED_PARTS.has(q.part ?? 5) && groupStarts.has(e);

/** Time allowance for one recorded answer. */
export function eventBudgetSec(q: Question, e: EventLike): number {
  return paceBudgetSec(q) + (isGroupStart(q, e) ? intakeSec(q) : 0);
}

export function gradeAnswer(
  q: Question,
  a: AnswerSignals,
): { grade: Grade; reason: string | null } {
  if (!a.correct) return { grade: "wrong", reason: null };
  if (a.guessed) return { grade: "guess", reason: "你標記為猜的" };
  const budget = paceBudgetSec(q) + (a.firstInGroup ? intakeSec(q) : 0);
  const sec =
    a.responseMs !== null && a.responseMs >= 800 && a.responseMs <= 900000
      ? a.responseMs / 1000
      : null;
  if (a.firstChoiceCorrect === false && (a.answerChanges ?? 0) >= 1) {
    return { grade: "shaky", reason: "原本選錯，改了才對" };
  }
  if ((a.answerChanges ?? 0) >= 2) {
    return { grade: "shaky", reason: `改了 ${a.answerChanges} 次答案` };
  }
  if (sec !== null && sec > budget * 1.5) {
    return {
      grade: "shaky",
      reason: `想了 ${Math.round(sec)} 秒（你平常約 ${Math.round(budget)} 秒）`,
    };
  }
  if (q.category === "listening" && a.mode !== "exam" && (a.audioPlays ?? 0) >= 2) {
    return { grade: "shaky", reason: `重播 ${(a.audioPlays ?? 0) - 1} 次才答對` };
  }
  const part = q.part ?? 5;
  if (sec !== null && part >= 5 && sec < 2.5 && sec < budget * 0.18) {
    return { grade: "shaky", reason: "答得異常快，可能是蒙對的" };
  }
  return { grade: "stable", reason: null };
}

/** Stored grade when present (graded at answer time), else derived. */
export function gradeOfEvent(q: Question, e: EventLike): Grade {
  if (e.grade) {
    // Answers saved before passage / audio time was allowed for: a first
    // question of a group marked "shaky" may only have been slow because
    // the passage was being read. Re-judge it with the allowance.
    if (e.grade === "shaky" && e.correct && isGroupStart(q, e)) {
      return gradeAnswer(q, {
        correct: true,
        responseMs: e.responseMs,
        answerChanges: e.answerChanges ?? null,
        firstChoiceCorrect: e.firstChoiceCorrect ?? null,
        guessed: e.guessed ?? null,
        audioPlays: e.audioPlays ?? null,
        mode: e.mode,
        firstInGroup: true,
      }).grade;
    }
    return e.grade;
  }
  if (e.guessed && e.correct) return "guess";
  return gradeAnswer(q, {
    firstInGroup: isGroupStart(q, e),
    correct: e.correct,
    responseMs: e.responseMs,
    answerChanges: e.answerChanges ?? null,
    firstChoiceCorrect: e.firstChoiceCorrect ?? null,
    guessed: e.guessed ?? null,
    audioPlays: e.audioPlays ?? null,
    mode: e.mode,
  }).grade;
}

export interface PaceVerdict {
  cls: PaceClass;
  /** seconds taken / budget; null when untimed. */
  ratio: number | null;
  sec: number | null;
  budgetSec: number;
  hesitant: boolean;
}

export function classifyPace(
  q: Question,
  correct: boolean,
  responseMs: number | null,
  answerChanges?: number | null,
): PaceVerdict {
  const budgetSec = paceBudgetSec(q);
  const hesitant = (answerChanges ?? 0) >= 1;
  if (responseMs === null || responseMs < 800 || responseMs > 900000) {
    return { cls: "unknown", ratio: null, sec: null, budgetSec, hesitant };
  }
  const sec = responseMs / 1000;
  const ratio = sec / budgetSec;
  let cls: PaceClass;
  if (correct) {
    cls = ratio <= 0.75 ? "fluent" : ratio > 1.5 ? "slowCorrect" : "steady";
  } else {
    cls = ratio < 0.55 ? "fastWrong" : ratio > 1.5 ? "slowWrong" : "wrong";
  }
  return { cls, ratio, sec, budgetSec, hesitant };
}

export const PACE_LABELS: Record<PaceClass, string> = {
  fluent: "快又對・熟練",
  steady: "節奏正常",
  slowCorrect: "慢但對・懂但不熟",
  fastWrong: "快而錯・疑似猜測或粗心",
  slowWrong: "慢又錯・觀念缺口",
  wrong: "答錯",
  unknown: "未計時",
};

export interface CategoryPace {
  category: Category;
  n: number;
  medianRatio: number | null;
  slowCorrectRate: number;
  fastWrongRate: number;
  accuracy: number | null;
}

export interface PaceTopic {
  topic: string;
  category: Category;
  n: number;
  slowCorrect: number;
  fastWrong: number;
}

export interface PaceProfile {
  /** Timed answers analysed. */
  n: number;
  counts: Record<PaceClass, number>;
  medianRatio: number | null;
  slowCorrectShare: number;
  fastWrongShare: number;
  /** 0..100, share of correct answers that were not slow. */
  fluency: number | null;
  /** Predicted-score adjustment from pace (negative = time-pressure discount). */
  paceAdj: number;
  byCategory: CategoryPace[];
  slowTopics: PaceTopic[];
  fastWrongTopics: PaceTopic[];
  hesitation: {
    tracked: number;
    changedShare: number;
    /** Accuracy after changing an answer vs. keeping the first choice. */
    changedAccuracy: number | null;
    keptAccuracy: number | null;
  };
  replay: {
    n: number;
    avgPlays: number | null;
    /** Accuracy on listening items replayed 2+ times vs. played once. */
    replayAccuracy: number | null;
    onceAccuracy: number | null;
  };
  fatigue: {
    sessions: number;
    /** Second-half pace ratio minus first-half (positive = slowing down). */
    ratioDelta: number | null;
    /** Second-half accuracy minus first-half. */
    accuracyDelta: number | null;
  };
}

function median(values: number[]): number | null {
  if (values.length === 0) return null;
  const sorted = [...values].sort((a, b) => a - b);
  const mid = Math.floor(sorted.length / 2);
  return sorted.length % 2 === 1
    ? (sorted[mid] ?? null)
    : ((sorted[mid - 1] ?? 0) + (sorted[mid] ?? 0)) / 2;
}

interface PaceRow {
  q: Question;
  correct: boolean;
  verdict: PaceVerdict;
  answerChanges: number | null;
  audioPlays: number | null;
  createdAt: string;
}

function paceRows(events: EventLike[]): PaceRow[] {
  const rows: PaceRow[] = [];
  for (const e of events) {
    const q = QUESTION_BY_ID.get(e.questionId);
    if (!q) continue;
    rows.push({
      q,
      correct: e.correct,
      verdict: classifyPace(q, e.correct, e.responseMs, e.answerChanges),
      answerChanges: e.answerChanges ?? null,
      audioPlays: e.audioPlays ?? null,
      createdAt: e.createdAt,
    });
  }
  return rows;
}

export function analyzePace(events: EventLike[]): PaceProfile {
  const rows = paceRows(events);
  const timed = rows.filter((r) => r.verdict.ratio !== null);
  const counts: Record<PaceClass, number> = {
    fluent: 0, steady: 0, slowCorrect: 0, fastWrong: 0,
    slowWrong: 0, wrong: 0, unknown: 0,
  };
  for (const r of rows) counts[r.verdict.cls] = (counts[r.verdict.cls] ?? 0) + 1;

  const ratios = timed.map((r) => Math.min(3, r.verdict.ratio ?? 0));
  const medianRatio = median(ratios);
  const correctTimed = timed.filter((r) => r.correct).length;
  const slowCorrectShare =
    timed.length > 0 ? counts.slowCorrect / timed.length : 0;
  const fastWrongShare =
    timed.length > 0 ? counts.fastWrong / timed.length : 0;
  const fluency =
    correctTimed >= 10
      ? Math.round((1 - counts.slowCorrect / correctTimed) * 100)
      : null;
  const paceAdj =
    timed.length < 15 || medianRatio === null
      ? 0
      : Math.max(
          -28,
          Math.min(
            5,
            Math.round(
              (1.05 - medianRatio) * 16 -
                slowCorrectShare * 30 -
                fastWrongShare * 10,
            ),
          ),
        );

  const byCategory = (Object.keys(CATEGORY_WEIGHTS) as Category[]).map(
    (cat): CategoryPace => {
      const catRows = timed.filter((r) => r.q.category === cat);
      const slow = catRows.filter((r) => r.verdict.cls === "slowCorrect").length;
      const fastWrong = catRows.filter((r) => r.verdict.cls === "fastWrong").length;
      return {
        category: cat,
        n: catRows.length,
        medianRatio: median(catRows.map((r) => Math.min(3, r.verdict.ratio ?? 0))),
        slowCorrectRate: catRows.length > 0 ? slow / catRows.length : 0,
        fastWrongRate: catRows.length > 0 ? fastWrong / catRows.length : 0,
        accuracy:
          catRows.length > 0
            ? catRows.filter((r) => r.correct).length / catRows.length
            : null,
      };
    },
  );

  const topicAgg = new Map<string, PaceTopic>();
  for (const r of timed) {
    const key = `${r.q.category}:${r.q.topic}`;
    const agg = topicAgg.get(key) ?? {
      topic: r.q.topic, category: r.q.category, n: 0, slowCorrect: 0, fastWrong: 0,
    };
    agg.n++;
    if (r.verdict.cls === "slowCorrect") agg.slowCorrect++;
    if (r.verdict.cls === "fastWrong") agg.fastWrong++;
    topicAgg.set(key, agg);
  }
  const slowTopics = [...topicAgg.values()]
    .filter((t) => t.slowCorrect >= 2 && t.slowCorrect / t.n >= 0.25)
    .sort((a, b) => b.slowCorrect - a.slowCorrect)
    .slice(0, 3);
  const fastWrongTopics = [...topicAgg.values()]
    .filter((t) => t.fastWrong >= 2 && t.fastWrong / t.n >= 0.25)
    .sort((a, b) => b.fastWrong - a.fastWrong)
    .slice(0, 3);

  const trackedRows = rows.filter((r) => r.answerChanges !== null);
  const changed = trackedRows.filter((r) => (r.answerChanges ?? 0) >= 1);
  const kept = trackedRows.filter((r) => (r.answerChanges ?? 0) === 0);
  const acc = (list: PaceRow[]) =>
    list.length >= 5 ? list.filter((r) => r.correct).length / list.length : null;

  const listeningRows = rows.filter(
    (r) => r.q.category === "listening" && r.audioPlays !== null,
  );
  const replayed = listeningRows.filter((r) => (r.audioPlays ?? 0) >= 2);
  const playedOnce = listeningRows.filter((r) => (r.audioPlays ?? 0) <= 1);

  // Fatigue: events from one finished set share a timestamp. For sets with
  // at least 10 timed answers, compare the second half with the first.
  const batches = new Map<string, PaceRow[]>();
  for (const r of timed) {
    const arr = batches.get(r.createdAt) ?? [];
    arr.push(r);
    batches.set(r.createdAt, arr);
  }
  let fatigueSessions = 0;
  const ratioDeltas: number[] = [];
  const accDeltas: number[] = [];
  for (const batch of batches.values()) {
    if (batch.length < 10) continue;
    fatigueSessions++;
    const half = Math.floor(batch.length / 2);
    const first = batch.slice(0, half);
    const second = batch.slice(half);
    const r1 = median(first.map((r) => Math.min(3, r.verdict.ratio ?? 0)));
    const r2 = median(second.map((r) => Math.min(3, r.verdict.ratio ?? 0)));
    if (r1 !== null && r2 !== null) ratioDeltas.push(r2 - r1);
    const a1 = first.filter((r) => r.correct).length / first.length;
    const a2 = second.filter((r) => r.correct).length / second.length;
    accDeltas.push(a2 - a1);
  }

  return {
    n: timed.length,
    counts,
    medianRatio,
    slowCorrectShare,
    fastWrongShare,
    fluency,
    paceAdj,
    byCategory,
    slowTopics,
    fastWrongTopics,
    hesitation: {
      tracked: trackedRows.length,
      changedShare:
        trackedRows.length > 0 ? changed.length / trackedRows.length : 0,
      changedAccuracy: acc(changed),
      keptAccuracy: acc(kept),
    },
    replay: {
      n: listeningRows.length,
      avgPlays:
        listeningRows.length > 0
          ? listeningRows.reduce((n, r) => n + (r.audioPlays ?? 0), 0) /
            listeningRows.length
          : null,
      replayAccuracy: acc(replayed),
      onceAccuracy: acc(playedOnce),
    },
    fatigue: {
      sessions: fatigueSessions,
      ratioDelta: median(ratioDeltas),
      accuracyDelta: median(accDeltas),
    },
  };
}

export interface SessionPaceItem {
  question: Question;
  correct: boolean;
  responseMs: number | null;
  answerChanges: number;
  audioPlays: number;
}

export interface SessionPace {
  verdicts: PaceVerdict[];
  counts: Record<PaceClass, number>;
  timed: number;
  changedCount: number;
  totalReplays: number;
  /** Second half vs first half within this set (null when too small). */
  fatigue: { ratioDelta: number; accuracyDelta: number } | null;
  slowCorrectQuestions: Question[];
  fastWrongQuestions: Question[];
}

/** Pace analysis for one just-finished set, for the post-set report. */
export function analyzeSessionPace(items: SessionPaceItem[]): SessionPace {
  const verdicts = items.map((it) =>
    classifyPace(it.question, it.correct, it.responseMs, it.answerChanges),
  );
  const counts: Record<PaceClass, number> = {
    fluent: 0, steady: 0, slowCorrect: 0, fastWrong: 0,
    slowWrong: 0, wrong: 0, unknown: 0,
  };
  for (const v of verdicts) counts[v.cls] = (counts[v.cls] ?? 0) + 1;
  const timedIdx = items
    .map((_, i) => i)
    .filter((i) => verdicts[i]?.ratio !== null);
  let fatigue: SessionPace["fatigue"] = null;
  if (timedIdx.length >= 10) {
    const half = Math.floor(timedIdx.length / 2);
    const first = timedIdx.slice(0, half);
    const second = timedIdx.slice(half);
    const r1 = median(first.map((i) => Math.min(3, verdicts[i]?.ratio ?? 0)));
    const r2 = median(second.map((i) => Math.min(3, verdicts[i]?.ratio ?? 0)));
    const a1 =
      first.filter((i) => items[i]?.correct).length / Math.max(1, first.length);
    const a2 =
      second.filter((i) => items[i]?.correct).length / Math.max(1, second.length);
    if (r1 !== null && r2 !== null) {
      fatigue = { ratioDelta: r2 - r1, accuracyDelta: a2 - a1 };
    }
  }
  return {
    verdicts,
    counts,
    timed: timedIdx.length,
    changedCount: items.filter((it) => it.answerChanges >= 1).length,
    totalReplays: items.reduce(
      (n, it) => n + Math.max(0, it.audioPlays - 1),
      0,
    ),
    fatigue,
    slowCorrectQuestions: items
      .filter((_, i) => verdicts[i]?.cls === "slowCorrect")
      .map((it) => it.question),
    fastWrongQuestions: items
      .filter((_, i) => verdicts[i]?.cls === "fastWrong")
      .map((it) => it.question),
  };
}
