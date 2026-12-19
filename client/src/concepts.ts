// Concept book: groups questions by what they test (a phrase, a word, a
// grammar rule, a set of easily confused words) and tracks how well the
// learner knows each concept across all of its questions.
//
// Why: the per-question schedule (mastery.ts) only knows "this question was
// answered". A learner who has already shown they know "in terms of" kept
// meeting it in new questions, as the answer or as a wrong option. Each
// Concept is one group; its questions are interchangeable instances, so a
// concept answered solidly on first sight in two different questions counts
// as familiar, and new questions on it are held back (one in ten at most,
// spaced by days) until a review is due or the learner misses it again.
//
// Only first attempts count as evidence of knowing a concept; a re-answer
// of the same question only reschedules the review (retention evidence).

import type { Question } from "./bank";
import { gradeOfEvent, type EventLike, type Grade } from "./adaptive";

const DAY = 86400000;

export type ConceptKind = "phrase" | "grammar" | "word" | "confusable" | "paraphrase";
export type ConceptStatus = "new" | "learning" | "familiar" | "due" | "weak";

const KIND_BY_PREFIX: Record<string, ConceptKind> = { p: "phrase", w: "word", c: "confusable", x: "paraphrase" };

export interface ConceptAttempt {
  at: number;
  questionId: string;
  grade: Grade;
  firstSight: boolean;
}

/** One knowledge point and the questions that test it. */
export class Concept {
  readonly attempts: ConceptAttempt[] = [];
  readonly questionIds = new Set<string>();

  constructor(
    readonly id: string,
    readonly title: string,
  ) {}

  get kind(): ConceptKind {
    if (this.id.startsWith("g-")) return "grammar";
    return KIND_BY_PREFIX[this.id.split(":")[0] ?? ""] ?? "phrase";
  }

  /** A grammar rule covers many different sentences, so it needs more proof. */
  get needed(): number {
    return this.kind === "grammar" ? 4 : 2;
  }

  record(a: ConceptAttempt): void {
    this.attempts.push(a);
  }

  /** Solid first-sight answers on different questions since the last miss. */
  get streak(): number {
    const ids = new Set<string>();
    for (let i = this.attempts.length - 1; i >= 0; i--) {
      const a = this.attempts[i]!;
      if (a.grade === "wrong" || a.grade === "guess") break;
      if (a.grade === "stable" && a.firstSight) ids.add(a.questionId);
    }
    return ids.size;
  }

  get lastMissAt(): number {
    for (let i = this.attempts.length - 1; i >= 0; i--) {
      const a = this.attempts[i]!;
      if (a.grade === "wrong" || a.grade === "guess") return a.at;
    }
    return 0;
  }

  get lastAt(): number {
    return this.attempts[this.attempts.length - 1]?.at ?? 0;
  }

  get familiar(): boolean {
    return this.streak >= this.needed;
  }

  /** When a familiar concept should be seen again: 7 days, doubling per extra solid answer, at most 60. */
  get reviewDueAt(): number {
    const extra = Math.max(0, this.streak - this.needed);
    return this.lastAt + Math.min(60, 7 * 2 ** extra) * DAY;
  }

  status(now: number): ConceptStatus {
    if (this.attempts.length === 0) return "new";
    if (this.familiar) return this.reviewDueAt <= now ? "due" : "familiar";
    return this.lastMissAt && now - this.lastMissAt < 14 * DAY ? "weak" : "learning";
  }
}

export interface ConceptSource {
  qmap: Record<string, string[]>;
  titles: Map<string, string>;
  /** Normalized phrase or word -> concept id, to spot familiar wrong options. */
  byText: Map<string, string>;
}

const norm = (s: string) => s.trim().toLowerCase().replace(/[.!?]+$/, "").replace(/\s+/g, " ");

/** All concepts, and which concepts each question tests or shows as a wrong option. */
export class ConceptBook {
  private readonly byId = new Map<string, Concept>();
  private readonly byQuestion = new Map<string, Concept[]>();
  /** Multi-word options (phrases) seen in the last 7 days, with how often. */
  private readonly recentOptions = new Map<string, number>();

  constructor(
    private readonly source: ConceptSource,
    readonly now: number,
  ) {}

  static build(source: ConceptSource, events: EventLike[], questionById: Map<string, Question>, now = Date.now()): ConceptBook {
    const book = new ConceptBook(source, now);
    for (const [qid, ids] of Object.entries(source.qmap)) {
      for (const id of ids) book.concept(id).questionIds.add(qid);
    }
    const seen = new Set<string>();
    for (const e of events) {
      const q = questionById.get(e.questionId);
      if (!q) continue;
      const firstSight = !seen.has(q.id);
      seen.add(q.id);
      const grade = gradeOfEvent(q, e);
      const at = new Date(e.createdAt).getTime();
      for (const c of book.of(q.id)) c.record({ at, questionId: q.id, grade, firstSight });
      if (now - at < 7 * DAY) {
        for (const o of q.options) {
          const key = norm(o);
          if (key.includes(" ")) book.recentOptions.set(key, (book.recentOptions.get(key) ?? 0) + 1);
        }
      }
    }
    return book;
  }

  private concept(id: string): Concept {
    let c = this.byId.get(id);
    if (!c) {
      c = new Concept(id, this.source.titles.get(id) ?? id.replace(/^[a-z]:/, ""));
      this.byId.set(id, c);
    }
    return c;
  }

  get size(): number {
    return this.byId.size;
  }

  get(id: string): Concept | undefined {
    return this.byId.get(id);
  }

  /** Concepts a question tests. */
  of(questionId: string): Concept[] {
    let list = this.byQuestion.get(questionId);
    if (!list) {
      list = (this.source.qmap[questionId] ?? []).filter((id) => !id.startsWith("x:")).map((id) => this.concept(id));
      this.byQuestion.set(questionId, list);
    }
    return list;
  }

  /** The concepts that decide whether a question is "old news": the specific
   *  ones (phrase, word, confusable set) when it has any, else its grammar rule. */
  main(questionId: string): Concept[] {
    const all = this.of(questionId);
    const specific = all.filter((c) => c.kind !== "grammar");
    return specific.length > 0 ? specific : all;
  }

  /** "familiar" when everything the question tests is known and not due, "due"
   *  when it is known but due for a review, else null. */
  familiarity(q: Question): "familiar" | "due" | null {
    const main = this.main(q.id);
    if (main.length === 0) return null;
    const statuses = main.map((c) => c.status(this.now));
    if (statuses.every((s) => s === "familiar")) return "familiar";
    if (statuses.every((s) => s === "familiar" || s === "due")) return "due";
    return null;
  }

  /** A recently missed concept: unseen questions on it are useful parallel items. */
  weak(q: Question): Concept | undefined {
    return this.main(q.id).find((c) => c.status(this.now) === "weak");
  }

  /** Wrong options the learner keeps meeting: phrases seen in the last week
   *  (as any option), counting double when the phrase is already familiar. */
  staleDistractors(q: Question): number {
    let n = 0;
    q.options.forEach((o, i) => {
      if (i === q.answer) return;
      const key = norm(o);
      if (this.recentOptions.has(key)) n++;
      const id = this.source.byText.get(key);
      const c = id ? this.byId.get(id) : undefined;
      if (c && c.status(this.now) === "familiar") n++;
    });
    return n;
  }

  /** Phrases among a question's options that were seen in the last week. */
  recentlySeenOptions(q: Question): number {
    return q.options.filter((o) => this.recentOptions.has(norm(o))).length;
  }

  /** Short label for the reason line, e.g. 「in terms of」. */
  label(q: Question): string {
    return this.main(q.id)
      .map((c) => c.title)
      .slice(0, 2)
      .join("、");
  }

  /** Concepts the learner has proven, for the stats page. */
  counts(): { familiar: number; learning: number; weak: number } {
    let familiar = 0;
    let learning = 0;
    let weak = 0;
    for (const c of this.byId.values()) {
      if (c.kind === "paraphrase" || c.attempts.length === 0) continue;
      const s = c.status(this.now);
      if (s === "familiar" || s === "due") familiar++;
      else if (s === "weak") weak++;
      else learning++;
    }
    return { familiar, learning, weak };
  }
}

interface KnowledgeLike {
  qmap: Record<string, string[]>;
  phrases: { id: string; phrase: string }[];
  grammar: { id: string; title: string }[];
  confusables?: { id: string; title: string }[];
}

/** Builds the lookup tables from knowledge.json. */
export function conceptSource(k: KnowledgeLike): ConceptSource {
  const titles = new Map<string, string>();
  const byText = new Map<string, string>();
  for (const p of k.phrases) {
    titles.set(p.id, p.phrase);
    if (p.phrase.includes(" ")) byText.set(norm(p.phrase), p.id);
  }
  for (const g of k.grammar) titles.set(g.id, g.title);
  for (const c of k.confusables ?? []) titles.set(c.id, c.title);
  for (const ids of Object.values(k.qmap)) {
    for (const id of ids) {
      if (id.startsWith("w:") && !titles.has(id)) titles.set(id, id.slice(2));
    }
  }
  return { qmap: k.qmap, titles, byText };
}
