// 複習：以「知識點」為單位，而不是題目。
//
// 四種知識點：單字（w:）、片語（p:）、文法規則（g-…）、換句話說（x:）。
// 內容來自 /knowledge.json（scripts/build_knowledge.py）與 /vocab.json。
// 哪些知識點要複習：
//   - 練習時沒答穩的題目會產生複習卡（review_cards），每張卡對應到題目考的知識點；
//   - 學習區學過的單字；
//   - 已經有複習進度的知識點。
// 進度：單字存在 vocab_progress（和學習區共用），其他存在 knowledge_progress。
// 複習以小題目為主：答完才看完整的卡片（解釋、用法、例句、常見錯誤）。

import { useEffect, useMemo, useRef, useState, type ReactNode } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { Check, ChevronRight, Dumbbell, Search, X } from "lucide-react";
import { api } from "./api";
import {
  Header,
  SpeakButton,
  WordCard,
  canSpeak,
  confusable,
  pronunciationPrefs,
  shuffle,
  speak,
  type VocabData,
  type VocabWord,
} from "./Learn";

/* ---------------- data ---------------- */

interface Example {
  en: string;
  zh: string;
  q?: string;
}
interface PhraseItem {
  id: string;
  phrase: string;
  pattern: string;
  zh: string;
  syn: string;
  examples: Example[];
  qids: string[];
}
interface GrammarItem {
  id: string;
  title: string;
  rule: string;
  signals: string;
  examples: Example[];
  wrong: { bad: string; good: string; why: string };
  qids: string[];
}
interface ParaItem {
  id: string;
  a: string;
  b: string;
  examples: Example[];
  qids: string[];
}
interface ExtraWord {
  w: string;
  zh: string;
  note: string;
}
export interface KnowledgeData {
  version: number;
  phrases: PhraseItem[];
  grammar: GrammarItem[];
  paraphrases: ParaItem[];
  words: ExtraWord[];
  wordExamples: Record<string, Example[]>;
  confusables?: { id: string; title: string; members: string[]; rule: string }[];
  qmap: Record<string, string[]>;
}

export interface ReviewQuestion {
  id: string;
  category: string;
  stem: string;
  options: string[];
  glosses: string[];
  answer: number;
  translation: string | null;
  keyPoint: string | null;
  why: string | null;
}
export interface ReviewCardLike {
  cardKey: string;
  questionId: string;
  front: string;
  back: string;
  example: string;
  updatedAt: string;
}

type ItemType = "word" | "phrase" | "grammar" | "para";
const TYPE_LABEL: Record<ItemType, string> = { word: "單字", phrase: "片語", grammar: "文法", para: "換句話說" };

type Item =
  | { type: "word"; id: string; title: string; zh: string; vocab: VocabWord | null; extra: ExtraWord | null; examples: Example[]; /** 我的生字: the sentence it was marked in, with [[word]]. */ context?: string }
  | { type: "phrase"; id: string; title: string; zh: string; data: PhraseItem }
  | { type: "grammar"; id: string; title: string; zh: string; data: GrammarItem }
  | { type: "para"; id: string; title: string; zh: string; data: ParaItem };

type Status = "active" | "graduated" | "dismissed";
interface ItemState {
  box: number;
  dueAt: number;
  reps: number;
  lapses: number;
  streak: number;
  status: Status;
  updatedAt: number;
}

const DAY = 86400000;
const INTERVALS = [0, 1, 3, 7, 14, 30, 60, 120];
const GRADUATE_BOX = 6;
const SESSION_MAX = 30;

function typeOf(id: string): ItemType {
  return id.startsWith("w:") ? "word" : id.startsWith("p:") ? "phrase" : id.startsWith("x:") ? "para" : "grammar";
}

/** Next state after answering a review question. */
function grade(prev: ItemState | undefined, correct: boolean, fast: boolean, now: number): ItemState {
  const p = prev ?? { box: 0, dueAt: now, reps: 0, lapses: 0, streak: 0, status: "active" as Status, updatedAt: now };
  if (!correct) {
    return { ...p, box: 1, dueAt: now + 10 * 60000, reps: p.reps + 1, lapses: p.lapses + 1, streak: 0, status: "active", updatedAt: now };
  }
  const box = fast ? Math.min(INTERVALS.length - 1, Math.max(1, p.box + 1)) : Math.max(1, p.box);
  const streak = p.streak + 1;
  const graduate = box >= GRADUATE_BOX && streak >= 3;
  return {
    box,
    dueAt: now + INTERVALS[graduate ? INTERVALS.length - 1 : box]! * DAY,
    reps: p.reps + 1,
    lapses: p.lapses,
    streak,
    status: graduate ? "graduated" : "active",
    updatedAt: now,
  };
}

/* ---------------- deck ---------------- */

export interface Deck {
  ready: boolean;
  items: Map<string, Item>;
  states: Map<string, ItemState>;
  lastMissed: Map<string, number>;
  due: Item[];
  knowledge: KnowledgeData | null;
  vocab: VocabData | null;
}

function isDue(id: string, st: ItemState | undefined, lastMissed: number | undefined, now: number): boolean {
  if (!st) return true;
  if (lastMissed !== undefined && lastMissed > st.updatedAt + 1000) return true;
  if (st.status === "dismissed") return false;
  return st.dueAt <= now && (typeOf(id) === "word" ? st.box > 0 : true);
}


/** Turns a knowledge-point id into the data shown on its card. */
const itemCache = new WeakMap<KnowledgeData, (id: string) => Item | null>();
export function itemFromId(id: string, k: KnowledgeData, v: VocabData): Item | null {
  let f = itemCache.get(k);
  if (!f) {
    f = makeItemFactory(k, v);
    itemCache.set(k, f);
  }
  return f(id);
}

function makeItemFactory(k: KnowledgeData, v: VocabData): (id: string) => Item | null {
  const vocabBy = new Map(v.words.map((w) => [w.w.toLowerCase(), w]));
  const extraBy = new Map(k.words.map((w) => [w.w.toLowerCase(), w]));
  const phraseBy = new Map(k.phrases.map((p) => [p.id, p]));
  const grammarBy = new Map(k.grammar.map((g) => [g.id, g]));
  const paraBy = new Map(k.paraphrases.map((x) => [x.id, x]));

  return (id: string): Item | null => {
    const t = typeOf(id);
    if (t === "word") {
      const key = id.slice(2);
      const vw = vocabBy.get(key) ?? null;
      const ex = extraBy.get(key) ?? null;
      if (!vw && !ex) return null;
      const examples = [...(vw ? [{ en: vw.ex, zh: vw.exZh }] : []), ...(k.wordExamples[key] ?? [])].slice(0, 3);
      return { type: "word", id, title: vw?.w ?? ex!.w, zh: vw?.zh ?? ex!.zh, vocab: vw, extra: ex, examples };
    }
    if (t === "phrase") {
      const d = phraseBy.get(id);
      return d ? { type: "phrase", id, title: d.phrase, zh: d.zh, data: d } : null;
    }
    if (t === "para") {
      const d = paraBy.get(id);
      return d ? { type: "para", id, title: `${d.a} ↔ ${d.b}`, zh: "換句話說", data: d } : null;
    }
    const d = grammarBy.get(id);
    return d ? { type: "grammar", id, title: d.title, zh: d.rule, data: d } : null;
  };

}

/** knowledge.json: knowledge points and the questions that test each one. */
export function useKnowledgeData() {
  return useQuery({
    queryKey: ["knowledge-data"],
    queryFn: async (): Promise<KnowledgeData> => {
      const res = await fetch("/knowledge.json");
      if (!res.ok) throw new Error(`knowledge.json ${res.status}`);
      return (await res.json()) as KnowledgeData;
    },
    staleTime: Infinity,
  });
}

/** Loads everything the review needs and works out what is due. */
export function useReviewDeck(cards: ReviewCardLike[]): Deck {
  const knowledge = useKnowledgeData();
  const vocab = useQuery({
    queryKey: ["vocab-data"],
    queryFn: async (): Promise<VocabData> => {
      const res = await fetch("/vocab.json");
      if (!res.ok) throw new Error(`vocab.json ${res.status}`);
      return (await res.json()) as VocabData;
    },
    staleTime: Infinity,
  });
  const vocabProgress = useQuery({ queryKey: ["vocab-progress"], queryFn: () => api.getVocab({}) });
  const kProgress = useQuery({ queryKey: ["knowledge-progress"], queryFn: () => api.getKnowledge({}) });

  return useMemo(() => {
    const empty: Deck = { ready: false, items: new Map(), states: new Map(), lastMissed: new Map(), due: [], knowledge: null, vocab: null };
    const k = knowledge.data;
    const v = vocab.data;
    if (!k || !v || !vocabProgress.data || !kProgress.data) return empty;
    const makeItem = (id: string) => itemFromId(id, k, v);

    const items = new Map<string, Item>();
    const lastMissed = new Map<string, number>();
    const add = (id: string, missedAt?: number) => {
      // Paraphrase pairs re-ask the original question, which the wrong book already does.
      if (id.startsWith("x:")) return;
      if (!items.has(id)) {
        const it = makeItem(id);
        if (!it) return;
        items.set(id, it);
      }
      if (missedAt !== undefined) lastMissed.set(id, Math.max(missedAt, lastMissed.get(id) ?? 0));
    };
    for (const c of cards) {
      const at = Date.parse(c.updatedAt);
      if (c.cardKey.startsWith("look:")) {
        const id = `w:${c.front.toLowerCase()}`;
        const known = makeItem(id);
        const zh = c.back.split("\n")[0]!.replace(/^[a-z./]+\.\s/, "");
        const word: Item | null = known ?? (zh.startsWith("（題庫內沒有") ? null : { type: "word", id, title: c.front, zh, vocab: null, extra: null, examples: [] });
        if (word?.type !== "word") continue;
        items.set(id, { ...word, context: c.example.includes("[[") ? c.example : undefined });
        lastMissed.set(id, Math.max(at, lastMissed.get(id) ?? 0));
      }
      else for (const id of k.qmap[c.questionId] ?? []) add(id, at);
    }
    const states = new Map<string, ItemState>();
    for (const w of vocabProgress.data.words) {
      if (w.box <= 0) continue;
      const id = `w:${w.word.toLowerCase()}`;
      add(id);
      states.set(id, {
        box: w.box,
        dueAt: w.dueAt,
        reps: w.reps,
        lapses: w.lapses,
        streak: 0,
        status: w.box >= GRADUATE_BOX ? "graduated" : "active",
        updatedAt: w.updatedAt,
      });
    }
    for (const r of kProgress.data.items) {
      add(r.id);
      states.set(r.id, r);
    }
    const now = Date.now();
    const due = [...items.values()]
      .filter((it) => isDue(it.id, states.get(it.id), lastMissed.get(it.id), now))
      .sort((a, b) => (lastMissed.get(b.id) ?? 0) - (lastMissed.get(a.id) ?? 0) || (states.get(a.id)?.dueAt ?? 0) - (states.get(b.id)?.dueAt ?? 0));
    return { ready: true, items, states, lastMissed, due, knowledge: k, vocab: v };
  }, [knowledge.data, vocab.data, vocabProgress.data, kProgress.data, cards]);
}

/* ---------------- quiz per item ---------------- */

interface Quiz {
  prompt: ReactNode;
  speakText?: string;
  sub: string;
  options: string[];
  answer: number;
  /** For grammar items: the bank question used. */
  questionId?: string;
  fastMs: number;
}

const blankRe = (phrase: string) => new RegExp(`\\b${phrase.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}\\b`, "i");

function uniq(xs: string[]): string[] {
  const seen = new Set<string>();
  return xs.filter((x) => {
    const k = x.toLowerCase();
    if (!x || seen.has(k)) return false;
    seen.add(k);
    return true;
  });
}

function withDistractors(right: string, pool: string[]): { options: string[]; answer: number } | null {
  const others = shuffle(uniq(pool.filter((x) => x.toLowerCase() !== right.toLowerCase()))).slice(0, 3);
  if (others.length < 3) return null;
  const options = shuffle([right, ...others]);
  return { options, answer: options.indexOf(right) };
}

export function buildItemQuiz(
  it: Item,
  deck: Deck,
  questions: Map<string, ReviewQuestion>,
  seen: Set<string>,
): Quiz | null {
  const k = deck.knowledge!;
  const v = deck.vocab!;
  if (it.type === "word") {
    const self = { w: it.title, zh: it.zh, forms: it.vocab?.forms ?? [] };
    // Never offer a form of the same word or a word with an overlapping meaning as a wrong option.
    const others = [...v.words.map((w) => ({ w: w.w, zh: w.zh, forms: w.forms })), ...k.words.map((w) => ({ w: w.w, zh: w.zh, forms: [] }))].filter(
      (w) => !confusable(self, w),
    );
    if (it.context && Math.random() < 0.7) {
      // Same as in the test: work the meaning out from the sentence.
      const o = withDistractors(it.zh, others.map((w) => w.zh));
      return (
        o && {
          ...o,
          prompt: (
            <span className="font-exam text-xl leading-relaxed">
              <ContextSentence text={it.context} word={it.title} />
            </span>
          ),
          sub: "從句子判斷，標示的字是什麼意思？",
          fastMs: 15000,
        }
      );
    }
    const r = Math.random();
    const forms = it.vocab ? it.vocab.forms.filter((f) => !/過去|分詞/.test(f.pos) && !f.w.includes(" ")).map((f) => f.w) : [];
    const ex = it.examples.find((e) => blankRe(it.title).test(e.en));
    if (ex && forms.length >= 2 && r < 0.35) {
      // Word-form question: the options are the word's own family, and the sentence decides.
      const o = withDistractors(it.title, forms);
      if (o) {
        return {
          ...o,
          prompt: <span className="font-exam text-xl leading-relaxed">{ex.en.replace(blankRe(it.title), "______")}</span>,
          sub: "填入正確的詞性",
          fastMs: 15000,
        };
      }
    }
    if (r < 0.7) {
      const o = withDistractors(it.zh, others.map((w) => w.zh));
      return o && { ...o, prompt: <span className="font-exam text-3xl font-bold">{it.title}</span>, speakText: it.title, sub: "選出正確的中文意思", fastMs: 8000 };
    }
    const o = withDistractors(it.title, others.map((w) => w.w));
    return o && { ...o, prompt: <span className="text-2xl font-bold">{it.zh}</span>, sub: "選出對應的英文", fastMs: 8000 };
  }
  if (it.type === "phrase") {
    const d = it.data;
    const pool = k.phrases.map((p) => p.phrase).filter((p) => p.split(" ").length === d.phrase.split(" ").length || Math.random() < 0.3);
    const ex = d.examples.find((e) => blankRe(d.phrase).test(e.en));
    if (ex && d.phrase.split(" ").length >= 2) {
      const o = withDistractors(d.phrase, pool);
      return (
        o && {
          ...o,
          prompt: <span className="font-exam text-xl leading-relaxed">{ex.en.replace(blankRe(d.phrase), "______")}</span>,
          sub: "填入完整的片語",
          fastMs: 15000,
        }
      );
    }
    const o = withDistractors(d.zh, k.phrases.map((p) => p.zh));
    return o && { ...o, prompt: <span className="font-exam text-3xl font-bold">{d.phrase}</span>, speakText: d.phrase, sub: "這個片語是什麼意思？", fastMs: 8000 };
  }
  if (it.type === "para") {
    // Re-ask the question the pair came from, with the passage sentence that holds the original wording.
    const d = it.data;
    const ex = d.examples.find((e) => e.q && questions.get(e.q));
    const q = ex?.q ? questions.get(ex.q) : undefined;
    if (q && ex) {
      return {
        prompt: (
          <div>
            <p className="font-exam text-lg leading-relaxed">「<Marked text={ex.en} mark={d.a} />」</p>
            <p className="font-exam mt-3 font-semibold">{q.stem}</p>
          </div>
        ),
        sub: "原文劃線的說法，選項會怎麼換句話說？",
        options: q.options,
        answer: q.answer,
        questionId: q.id,
        fastMs: 20000,
      };
    }
    return null;
  }
  // Grammar: a bank question on this rule, preferring ones not answered yet.
  const qs = it.data.qids.map((id) => questions.get(id)).filter((q): q is ReviewQuestion => !!q && q.options.length >= 3);
  if (qs.length === 0) return null;
  const fresh = qs.filter((q) => !seen.has(q.id));
  const q = shuffle(fresh.length > 0 ? fresh : qs)[0]!;
  return {
    prompt: <span className="font-exam text-xl leading-relaxed">{q.stem}</span>,
    sub: "選出正確答案",
    options: q.options,
    answer: q.answer,
    questionId: q.id,
    fastMs: 30000,
  };
}

/** A saved sentence; the word is wrapped in [[ ]] (older cards have no mark). */
export function ContextSentence({ text, word }: { text: string; word: string }) {
  const m = text.match(/^([\s\S]*?)\[\[(.+?)\]\]([\s\S]*)$/);
  if (!m) return <Marked text={text} mark={word} />;
  return (
    <>
      {m[1]}
      <mark className="rounded bg-[var(--amber-bg)] px-0.5 font-semibold text-inherit">{m[2]}</mark>
      {m[3]}
    </>
  );
}

/** The sentence with the original wording marked. */
function Marked({ text, mark }: { text: string; mark: string }) {
  const low = text.toLowerCase();
  let i = low.indexOf(mark.toLowerCase());
  let end = i + mark.length;
  if (mark && i < 0) {
    // "last without being plugged in" inside "last a full workday without being plugged in":
    // mark from the first word to the end of the last word.
    const words = mark.toLowerCase().split(/\s+/).filter(Boolean);
    const first = low.search(new RegExp(`\\b${words[0]!.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}\\b`));
    const lastWord = words[words.length - 1]!;
    let last = -1;
    if (first >= 0) {
      const re = new RegExp(`\\b${lastWord.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}\\b`, "g");
      re.lastIndex = first;
      for (let m = re.exec(low); m; m = re.exec(low)) {
        if (m.index >= first) {
          last = m.index;
          if (words.length === 1 || m.index > first) break;
        }
      }
    }
    if (first >= 0 && last >= 0 && last - first < 80) {
      i = first;
      end = last + lastWord.length;
    }
  }
  if (!mark || i < 0) return <>{text}</>;
  return (
    <>
      {text.slice(0, i)}
      <mark className="rounded bg-[var(--amber-bg)] px-0.5 font-semibold text-inherit">{text.slice(i, end)}</mark>
      {text.slice(end)}
    </>
  );
}

/* ---------------- item card ---------------- */

function ExampleList({ examples }: { examples: Example[] }) {
  const { accent } = pronunciationPrefs();
  if (examples.length === 0) return null;
  return (
    <section className="mt-5">
      <h3 className="text-xs font-bold tracking-wide text-[var(--dim)]">例句</h3>
      <ul className="mt-2 space-y-2.5">
        {examples.slice(0, 3).map((e, i) => (
          <li key={i} className="rounded-2xl bg-[var(--surface-alt)] p-3">
            <div className="flex items-start gap-2">
              <p className="font-exam flex-1 leading-relaxed">{e.en}</p>
              <SpeakButton text={e.en} accent={accent} small />
            </div>
            {e.zh && <p className="mt-1 text-sm text-[var(--dim)]">{e.zh.replace(/^問：.*?答：/, "")}</p>}
          </li>
        ))}
      </ul>
    </section>
  );
}

export function ItemCard({ item, questions }: { item: Item; questions?: Map<string, ReviewQuestion> }) {
  return (
    <>
      <ItemBody item={item} questions={questions} />
      {item.type === "word" && item.context && (
        <div className="mt-3 rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-5">
          <h3 className="text-xs font-bold tracking-wide text-[var(--dim)]">你標記它時的句子</h3>
          <p className="font-exam mt-2 leading-relaxed">
            <ContextSentence text={item.context} word={item.title} />
          </p>
        </div>
      )}
    </>
  );
}

function ItemBody({ item, questions }: { item: Item; questions?: Map<string, ReviewQuestion> }) {
  const { accent, phonetic } = pronunciationPrefs();
  const box = "rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-5";
  if (item.type === "word") {
    if (item.vocab) {
      return (
        <>
          <WordCard word={item.vocab} accent={accent} phonetic={phonetic} />
          {item.examples.length > 1 && (
            <div className={`${box} mt-3`}>
              <ExampleList examples={item.examples.slice(1)} />
            </div>
          )}
        </>
      );
    }
    return (
      <div className={box}>
        <div className="flex items-center gap-2">
          <h2 className="font-exam text-3xl font-bold">{item.title}</h2>
          <div className="ml-auto">
            <SpeakButton text={item.title} accent={accent} />
          </div>
        </div>
        <p className="mt-3 text-lg">{item.zh}</p>
        {item.extra?.note && <p className="mt-2 text-sm text-[var(--dim)]">用法：{item.extra.note}</p>}
        <ExampleList examples={item.examples} />
      </div>
    );
  }
  if (item.type === "phrase") {
    const d = item.data;
    return (
      <div className={box}>
        <div className="flex items-center gap-2">
          <h2 className="font-exam text-3xl font-bold">{d.phrase}</h2>
          <div className="ml-auto">
            <SpeakButton text={d.phrase} accent={accent} />
          </div>
        </div>
        <p className="mt-3 text-lg">{d.zh}</p>
        {d.pattern && <p className="mt-2 text-sm"><span className="text-[var(--dim)]">用法　</span><span className="font-exam">{d.pattern}</span></p>}
        {d.syn && <p className="mt-1 text-sm"><span className="text-[var(--dim)]">同義　</span><span className="font-exam">{d.syn}</span></p>}
        <ExampleList examples={d.examples} />
      </div>
    );
  }
  if (item.type === "para") {
    const d = item.data;
    return (
      <div className={box}>
        <p className="text-xs font-bold text-[var(--dim)]">換句話說</p>
        <h2 className="font-exam mt-2 text-2xl font-bold">
          {d.a} <span className="text-[var(--dim)]">→</span> {d.b}
        </h2>
        <p className="mt-2 text-sm text-[var(--dim)]">文章或對話裡的說法，在正確選項中會換成意思相同的另一種說法；照抄原文字詞的選項反而常是陷阱。</p>
        {d.examples.map((e, i) => {
          const q = e.q ? questions?.get(e.q) : undefined;
          return (
            <section key={i} className="mt-4 space-y-2 rounded-2xl bg-[var(--surface-alt)] p-3.5 text-sm">
              <p>
                <span className="text-[var(--dim)]">原文　</span>
                <span className="font-exam text-base"><Marked text={e.en} mark={d.a} /></span>
              </p>
              {q && (
                <>
                  <p>
                    <span className="text-[var(--dim)]">題目　</span>
                    <span className="font-exam text-base">{q.stem}</span>
                  </p>
                  <p>
                    <span className="text-[var(--dim)]">答案　</span>
                    <span className="font-exam text-base font-semibold text-[var(--green)]">{q.options[q.answer]}</span>
                    {q.glosses[q.answer] && <span className="text-[var(--dim)]">（{q.glosses[q.answer]}）</span>}
                  </p>
                  {q.why && <p className="text-[var(--text)]">{q.why}</p>}
                </>
              )}
            </section>
          );
        })}
      </div>
    );
  }
  const d = item.data;
  return (
    <div className={box}>
      <p className="text-xs font-bold text-[var(--dim)]">文法規則</p>
      <h2 className="mt-1 text-2xl font-bold">{d.title}</h2>
      <p className="mt-3 leading-relaxed">{d.rule}</p>
      <p className="mt-3 text-sm"><span className="text-[var(--dim)]">看到這些要想到它　</span>{d.signals}</p>
      <ExampleList examples={d.examples} />
      <section className="mt-5">
        <h3 className="text-xs font-bold tracking-wide text-[var(--dim)]">常見錯誤</h3>
        <p className="font-exam mt-2 text-[var(--red)] line-through decoration-1">{d.wrong.bad}</p>
        <p className="font-exam mt-1 text-[var(--green)]">{d.wrong.good}</p>
        <p className="mt-1 text-sm text-[var(--dim)]">{d.wrong.why}</p>
      </section>
    </div>
  );
}

/* ---------------- screens ---------------- */

type View = { name: "home" } | { name: "session"; ids: string[] } | { name: "library" } | { name: "item"; id: string };

/** Saves review states: words go to vocab_progress, everything else to knowledge_progress. */
export function useKnowledgeSaver(titleOf: (id: string) => string | undefined) {
  const queryClient = useQueryClient();
  const saveK = useMutation({
    mutationFn: (items: Parameters<typeof api.saveKnowledge>[0]["items"]) => api.saveKnowledge({ items }),
    onSettled: () => queryClient.invalidateQueries({ queryKey: ["knowledge-progress"] }),
  });
  const saveV = useMutation({
    mutationFn: (words: Parameters<typeof api.saveVocab>[0]["words"]) => api.saveVocab({ words }),
    onSettled: () => queryClient.invalidateQueries({ queryKey: ["vocab-progress"] }),
  });
  return (updates: [string, ItemState][]) => {
    const words = updates.filter(([id]) => typeOf(id) === "word");
    const others = updates.filter(([id]) => typeOf(id) !== "word");
    for (let i = 0; i < others.length; i += 80) {
      saveK.mutate(others.slice(i, i + 80).map(([id, s]) => ({ id, box: s.box, dueAt: s.dueAt, reps: s.reps, lapses: s.lapses, streak: s.streak, status: s.status })));
    }
    for (let i = 0; i < words.length; i += 80) {
      saveV.mutate(
        words.slice(i, i + 80).map(([id, s]) => ({
          word: titleOf(id) ?? id.slice(2),
          box: s.status === "dismissed" ? Math.max(GRADUATE_BOX, s.box) : s.box,
          dueAt: s.dueAt,
          reps: s.reps,
          lapses: s.lapses,
          learnedAt: Date.now(),
        })),
      );
    }
  };
}

/** Knowledge points behind a question that the user has as review cards. */
export function cardItemsOf(deck: Deck, questionId: string): string[] {
  return (deck.knowledge?.qmap[questionId] ?? []).filter((id) => deck.items.has(id));
}

/**
 * A question answered solidly in practice or a mock exam counts as a correct
 * review of the knowledge points behind it, so the same point is not drilled
 * twice. Points also missed in this set, and points already reviewed in the
 * last 12 hours, are left alone.
 */
export function practiceUpdates(deck: Deck, solidIds: string[], missedIds: string[], now: number): [string, ItemState][] {
  const missed = new Set(missedIds.flatMap((q) => deck.knowledge?.qmap[q] ?? []));
  const out = new Map<string, ItemState>();
  for (const qid of solidIds) {
    for (const id of cardItemsOf(deck, qid)) {
      if (missed.has(id) || out.has(id)) continue;
      const prev = deck.states.get(id);
      if (prev && prev.status !== "active") continue;
      if (prev && now - prev.updatedAt < 12 * 3600000) continue;
      out.set(id, grade(prev, true, true, now));
    }
  }
  return [...out];
}

/** All review cards behind this question are learned (graduated or "我已經會了"). */
export function cardsLearned(deck: Deck, questionId: string): boolean {
  const ids = cardItemsOf(deck, questionId);
  return ids.length > 0 && ids.every((id) => {
    const s = deck.states.get(id);
    return !!s && s.status !== "active";
  });
}

export function ReviewApp({
  cards,
  questions,
  seenIds,
  startIds,
  onBack,
}: {
  cards: ReviewCardLike[];
  questions: ReviewQuestion[];
  seenIds: Set<string>;
  /** Starts a session on these items right away. */
  startIds?: string[];
  onBack: () => void;
}) {
  const deck = useReviewDeck(cards);
  const [view, setView] = useState<View>(startIds?.length ? { name: "session", ids: startIds } : { name: "home" });
  const qById = useMemo(() => new Map(questions.map((q) => [q.id, q])), [questions]);
  const persist = useKnowledgeSaver((id) => deck.items.get(id)?.title);
  useEffect(() => {
    window.scrollTo({ top: 0 });
  }, [view]);

  if (!deck.ready) return <div className="mx-auto max-w-3xl px-4 py-16 text-center text-[var(--dim)]">載入複習資料中…</div>;

  if (view.name === "session") {
    return (
      <Session
        ids={view.ids}
        deck={deck}
        questions={qById}
        seen={seenIds}
        onSave={persist}
        onDone={() => setView({ name: "home" })}
      />
    );
  }
  if (view.name === "library") {
    return <Library deck={deck} onBack={() => setView({ name: "home" })} onOpen={(id) => setView({ name: "item", id })} />;
  }
  if (view.name === "item") {
    const it = deck.items.get(view.id);
    return (
      <div className="mx-auto w-full max-w-3xl px-4 pb-10">
        <Header title={it ? TYPE_LABEL[it.type] : "知識點"} onBack={() => setView({ name: "library" })} />
        {it && <ItemCard item={it} questions={qById} />}
        {it && (
          <button
            type="button"
            onClick={() => setView({ name: "session", ids: [it.id] })}
            className="mt-4 flex w-full items-center justify-center gap-2 rounded-full bg-[var(--accent)] py-3 font-bold text-[var(--on-accent)]"
          >
            <Dumbbell size={17} /> 練一題
          </button>
        )}
      </div>
    );
  }

  const counts = (filter: (it: Item) => boolean) => [...deck.items.values()].filter(filter).length;
  const session = interleave(deck.due).slice(0, SESSION_MAX);
  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <Header
        title="複習"
        onBack={onBack}
        right={
          <button type="button" aria-label="所有知識點" onClick={() => setView({ name: "library" })} className="flex h-10 w-10 items-center justify-center rounded-full border border-[var(--border)] bg-[var(--surface)]">
            <Search size={18} />
          </button>
        }
      />
      <div className="rounded-3xl bg-[var(--accent)] p-5 text-[var(--on-accent)]">
        <p className="text-sm opacity-80">今天要複習</p>
        <p className="mt-1 text-2xl font-bold">{deck.due.length} 個知識點</p>
        {deck.due.length > 0 && <p className="mt-1 text-sm opacity-80">這一輪 {session.length} 個，約 {Math.max(1, Math.round(session.length * 0.4))} 分鐘</p>}
        {session.length > 0 && (
          <button type="button" onClick={() => setView({ name: "session", ids: session.map((s) => s.id) })} className="mt-4 rounded-full bg-[var(--on-accent)] px-5 py-2.5 font-bold text-[var(--accent)]">
            開始複習
          </button>
        )}
        {deck.due.length === 0 && <p className="mt-2 text-sm">目前沒有到期的知識點。練習時答錯或猶豫的題目，會自動把考點加進來。</p>}
      </div>
      <div className="mt-3 grid grid-cols-3 gap-2 text-sm">
        {(["word", "phrase", "grammar"] as const).map((t) => (
          <div key={t} className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] p-3 text-center">
            <div className="text-xl font-bold">{counts((it) => it.type === t)}</div>
            <div className="text-[var(--dim)]">{TYPE_LABEL[t]}</div>
          </div>
        ))}
      </div>
      <button type="button" onClick={() => setView({ name: "library" })} className="mt-3 flex w-full items-center gap-2 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3.5 text-left">
        <span className="flex-1 font-semibold">所有知識點</span>
        <span className="text-sm text-[var(--dim)]">已熟記 {counts((it) => { const s = deck.states.get(it.id); return !!s && s.status !== "active"; })}</span>
        <ChevronRight size={18} />
      </button>
      <p className="mt-4 text-sm leading-relaxed text-[var(--dim)]">
        複習以小題目為主：答完會顯示完整的解釋、用法和例句。答對而且很快，下次間隔會拉長；連續答對、間隔超過兩個月就會移到「已熟記」，之後練習時又錯，會自動回到複習（按過「我已經會了」的也一樣）。在練習或模擬考裡穩穩答對相關題目，也算複習一次。
      </p>
    </div>
  );
}

/** Mixes the types so a session does not show twenty grammar rules in a row. */
function interleave(items: Item[]): Item[] {
  const byType = new Map<ItemType, Item[]>();
  for (const it of items) byType.set(it.type, [...(byType.get(it.type) ?? []), it]);
  const out: Item[] = [];
  while (out.length < items.length) {
    for (const t of ["grammar", "phrase", "word"] as const) {
      const next = byType.get(t)?.shift();
      if (next) out.push(next);
    }
  }
  return out;
}

function Session({
  ids,
  deck,
  questions,
  seen,
  onSave,
  onDone,
}: {
  ids: string[];
  deck: Deck;
  questions: Map<string, ReviewQuestion>;
  seen: Set<string>;
  onSave: (updates: [string, ItemState][]) => void;
  onDone: () => void;
}) {
  const [queue, setQueue] = useState<string[]>(ids);
  const [pos, setPos] = useState(0);
  const [picked, setPicked] = useState<number | null>(null);
  const [results, setResults] = useState<{ right: number; wrong: number }>({ right: 0, wrong: 0 });
  const local = useRef(new Map<string, ItemState>());
  const pending = useRef<[string, ItemState][]>([]);
  const retried = useRef(new Set<string>());
  const started = useRef(Date.now());
  const id = queue[pos];
  const item = id ? deck.items.get(id) : undefined;
  const quiz = useMemo(() => (item ? buildItemQuiz(item, deck, questions, seen) : null), [item, deck, questions, seen]);
  const { accent } = pronunciationPrefs();

  useEffect(() => {
    started.current = Date.now();
    if (quiz?.speakText && item?.type === "word") speak(quiz.speakText, accent);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [pos, queue]);
  const flush = () => {
    if (pending.current.length > 0) {
      onSave(pending.current);
      pending.current = [];
    }
  };
  useEffect(() => () => flush(), []); // eslint-disable-line react-hooks/exhaustive-deps

  const stateOf = (x: string) => local.current.get(x) ?? deck.states.get(x);
  const record = (x: string, s: ItemState) => {
    local.current.set(x, s);
    pending.current = [...pending.current.filter(([k]) => k !== x), [x, s]];
    if (pending.current.length >= 20) flush();
  };

  const next = () => {
    setPicked(null);
    setPos((p) => p + 1);
  };

  // Items without a usable quiz are shown as plain cards and counted as seen.
  if (item && !quiz && picked === null) {
    return (
      <SessionFrame pos={pos} total={queue.length} onExit={() => { flush(); onDone(); }}>
        <ItemCard item={item} questions={questions} />
        <button type="button" onClick={() => { record(item.id, grade(stateOf(item.id), true, false, Date.now())); next(); }} className="mt-4 w-full rounded-full bg-[var(--accent)] py-3 font-bold text-[var(--on-accent)]">
          下一個
        </button>
      </SessionFrame>
    );
  }

  if (!item || !quiz) {
    return (
      <div className="mx-auto w-full max-w-3xl px-4 pb-10">
        <Header title="複習完成" onBack={() => { flush(); onDone(); }} />
        <div className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-6 text-center">
          <p className="text-4xl font-bold">{results.right} / {results.right + results.wrong}</p>
          <p className="mt-2 text-[var(--dim)]">{results.wrong > 0 ? "答錯的知識點已排在近期再複習。" : "全部答對，下次間隔會拉長。"}</p>
        </div>
        <button type="button" onClick={() => { flush(); onDone(); }} className="mt-4 w-full rounded-full bg-[var(--accent)] py-3 font-bold text-[var(--on-accent)]">
          回複習首頁
        </button>
      </div>
    );
  }

  const choose = (k: number) => {
    if (picked !== null) return;
    setPicked(k);
    const correct = k === quiz.answer;
    const fast = Date.now() - started.current <= quiz.fastMs;
    record(item.id, grade(stateOf(item.id), correct, fast, Date.now()));
    setResults((r) => (correct ? { ...r, right: r.right + 1 } : { ...r, wrong: r.wrong + 1 }));
    // A missed item comes back once later in the same session.
    if (!correct && !retried.current.has(item.id)) {
      retried.current.add(item.id);
      setQueue((q) => [...q, item.id]);
    }
  };
  const dismiss = () => {
    const s = stateOf(item.id);
    const now = Date.now();
    record(item.id, { box: Math.max(GRADUATE_BOX, s?.box ?? 0), dueAt: now + INTERVALS[INTERVALS.length - 1]! * DAY, reps: (s?.reps ?? 0) + 1, lapses: s?.lapses ?? 0, streak: s?.streak ?? 0, status: "dismissed", updatedAt: now });
    setQueue((q) => q.filter((x, i) => i <= pos || x !== item.id));
    next();
  };

  return (
    <SessionFrame pos={pos} total={queue.length} onExit={() => { flush(); onDone(); }}>
      <div className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-5">
        <p className="text-xs font-bold text-[var(--dim)]">{TYPE_LABEL[item.type]}・{quiz.sub}</p>
        <div className="mt-2 flex items-start gap-2">
          <div className="flex-1">{quiz.prompt}</div>
          {quiz.speakText && canSpeak() && <SpeakButton text={quiz.speakText} accent={accent} small />}
        </div>
      </div>
      <div className="mt-3 space-y-2">
        {quiz.options.map((o, k) => {
          const state = picked === null ? "" : k === quiz.answer ? "right" : k === picked ? "wrong" : "dim";
          return (
            <button
              key={o + k}
              type="button"
              onClick={() => choose(k)}
              className={`font-exam flex w-full items-center gap-2 rounded-2xl border px-4 py-3.5 text-left ${
                state === "right" ? "border-[var(--green)] bg-[var(--green-bg)]" : state === "wrong" ? "border-[var(--red)] bg-[var(--red-bg)]" : "border-[var(--border)] bg-[var(--surface)]"
              } ${state === "dim" ? "opacity-60" : ""}`}
            >
              <span className="flex-1">{o}</span>
              {state === "right" && <Check size={18} className="text-[var(--green)]" />}
              {state === "wrong" && <X size={18} className="text-[var(--red)]" />}
            </button>
          );
        })}
      </div>
      {picked !== null && (
        <div className="mt-5">
          <p className={`mb-3 font-bold ${picked === quiz.answer ? "text-[var(--green)]" : "text-[var(--red)]"}`}>
            {picked === quiz.answer ? "答對了" : "答錯了，看一下重點"}
          </p>
          {quiz.questionId && item.type === "grammar" && (() => {
            const q = questions.get(quiz.questionId);
            return q?.translation ? <p className="mb-3 text-sm text-[var(--dim)]">{q.translation}</p> : null;
          })()}
          <ItemCard item={item} questions={questions} />
          <div className="mt-4 grid grid-cols-[auto_1fr] gap-2">
            <button type="button" onClick={dismiss} className="rounded-full border border-[var(--border)] px-4 py-3 text-sm font-semibold">
              我已經會了
            </button>
            <button type="button" onClick={next} className="rounded-full bg-[var(--accent)] py-3 font-bold text-[var(--on-accent)]">
              {pos + 1 >= queue.length ? "看結果" : "下一個"}
            </button>
          </div>
        </div>
      )}
    </SessionFrame>
  );
}

function SessionFrame({ pos, total, onExit, children }: { pos: number; total: number; onExit: () => void; children: ReactNode }) {
  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <Header title="複習" onBack={onExit} right={<span className="text-sm text-[var(--dim)]">{Math.min(pos + 1, total)} / {total}</span>} />
      <div className="mb-3 h-1.5 overflow-hidden rounded-full bg-[var(--surface-alt)]">
        <div className="h-full bg-[var(--accent)]" style={{ width: `${(pos / Math.max(1, total)) * 100}%` }} />
      </div>
      {children}
    </div>
  );
}

function Library({ deck, onBack, onOpen }: { deck: Deck; onBack: () => void; onOpen: (id: string) => void }) {
  const [type, setType] = useState<ItemType | "all">("all");
  const [status, setStatus] = useState<"all" | "due" | "learning" | "known">("all");
  const [q, setQ] = useState("");
  const dueIds = new Set(deck.due.map((d) => d.id));
  const query = q.trim().toLowerCase();
  const list = [...deck.items.values()].filter((it) => {
    if (type !== "all" && it.type !== type) return false;
    const s = deck.states.get(it.id);
    const known = !!s && s.status !== "active";
    if (status === "due" && !dueIds.has(it.id)) return false;
    if (status === "learning" && known) return false;
    if (status === "known" && !known) return false;
    return !query || it.title.toLowerCase().includes(query) || it.zh.includes(q.trim());
  });
  const chip = (active: boolean) => `rounded-full border px-3 py-1.5 text-sm ${active ? "border-[var(--accent)] font-bold" : "border-[var(--border)] text-[var(--dim)]"}`;
  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <Header title="所有知識點" onBack={onBack} />
      <input value={q} onChange={(e) => setQ(e.target.value)} placeholder="搜尋英文或中文" className="w-full rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3" />
      <div className="mt-3 flex flex-wrap gap-2">
        {(["all", "word", "phrase", "grammar"] as const).map((t) => (
          <button key={t} type="button" aria-pressed={type === t} onClick={() => setType(t)} className={chip(type === t)}>
            {t === "all" ? "全部" : TYPE_LABEL[t]}
          </button>
        ))}
      </div>
      <div className="mt-2 flex flex-wrap gap-2">
        {([["all", "全部"], ["due", "待複習"], ["learning", "學習中"], ["known", "已熟記"]] as const).map(([s, label]) => (
          <button key={s} type="button" aria-pressed={status === s} onClick={() => setStatus(s)} className={chip(status === s)}>
            {label}
          </button>
        ))}
      </div>
      <p className="mt-3 text-sm text-[var(--dim)]">{list.length} 個</p>
      <ul className="mt-2 divide-y divide-[var(--border)] rounded-2xl border border-[var(--border)] bg-[var(--surface)]">
        {list.slice(0, 200).map((it) => (
          <li key={it.id}>
            <button type="button" onClick={() => onOpen(it.id)} className="flex w-full items-baseline gap-2 px-4 py-3 text-left">
              <span className="w-14 shrink-0 text-xs text-[var(--dim)]">{TYPE_LABEL[it.type]}</span>
              <span className="font-exam font-semibold">{it.title}</span>
              <span className="flex-1 truncate text-sm text-[var(--dim)]">{it.type === "grammar" ? "" : it.zh}</span>
              {dueIds.has(it.id) && <span className="text-xs text-[var(--amber)]">待複習</span>}
            </button>
          </li>
        ))}
      </ul>
    </div>
  );
}
