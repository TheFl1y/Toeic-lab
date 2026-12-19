// 我的生字。
//
// 作答前點單字只做標記，不顯示意思（練習從上下文猜字）；答完才顯示中文並
// 存進「我的生字」。每個字是一張 review_cards（card_key = look:原形），例句是
// 當時看到它的句子，用 [[ ]] 標出那個字；複習進度和學習區共用 vocab_progress。

import { createContext, useContext, useEffect, useMemo, useState, type ReactNode } from "react";
import { useMutation, useQueryClient } from "@tanstack/react-query";
import { Check, Eye, EyeOff, X } from "lucide-react";
import { api } from "./api";
import { buildGlossary, type Gloss } from "./glossary";
import { QUESTIONS, QUESTION_BY_ID, WORD_FAMILIES } from "./bank";
import { Header, SpeakButton, WordCard, canSpeak, pronunciationPrefs, type VocabWord } from "./Learn";
import { ContextSentence, useKnowledgeSaver, type Deck } from "./Review";

/** A word as it was seen: the form in the text and its sentence. */
export interface SeenWord {
  word: string;
  sentence: string;
  questionId: string;
}
interface CardLike {
  cardKey: string;
  front: string;
  back: string;
  example: string;
  updatedAt: string;
}

interface WordBook {
  lookup: (word: string) => Gloss | null;
  isSaved: (word: string) => boolean;
  save: (words: SeenWord[]) => void;
  remove: (word: string) => void;
  /** Shows the meaning and saves the word. Only for text already answered. */
  open: (w: SeenWord) => void;
  /** Words saved since the current set started. */
  recent: SeenWord[];
  startSet: () => void;
}

const Ctx = createContext<WordBook | null>(null);
export function useWordBook(): WordBook {
  const c = useContext(Ctx);
  if (!c) throw new Error("WordBookProvider is missing");
  return c;
}

const keyOf = (base: string) => `look:${base.toLowerCase()}`;
const NAME_LABEL = "人名、地名或專有名詞，不用背";

const escapeRe = (s: string) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

/** The sentence with the word marked as [[word]], short enough to store. */
function markSentence({ word, sentence }: SeenWord): string {
  const clean = sentence.replace(/\[\[|\]\]/g, "").slice(0, 1100);
  return clean.replace(new RegExp(`(?<![A-Za-z'’-])${escapeRe(word)}(?![A-Za-z])`), (m) => `[[${m}]]`);
}

export function WordBookProvider({
  cards,
  deck,
  bankReady,
  onError,
  children,
}: {
  cards: CardLike[];
  deck: Deck;
  bankReady: boolean;
  onError: (message: string) => void;
  children: ReactNode;
}) {
  const queryClient = useQueryClient();
  const [recent, setRecent] = useState<SeenWord[]>([]);
  const [shown, setShown] = useState<SeenWord | null>(null);
  // Shown at once, before the server copy arrives.
  const [local, setLocal] = useState<Map<string, boolean>>(new Map());
  const vocab = deck.vocab;
  const lookup = useMemo(() => {
    if (!vocab || !bankReady) return () => null;
    return buildGlossary({ words: vocab.words, gloss: vocab.gloss, families: WORD_FAMILIES, options: QUESTIONS });
  }, [vocab, bankReady]);
  const serverKeys = useMemo(() => new Set(cards.map((c) => c.cardKey)), [cards]);

  const mutation = useMutation({
    // One at a time, so saving and removing the same word cannot overtake each other.
    scope: { id: "wordbook" },
    mutationFn: (v: { save: Parameters<typeof api.saveWords>[0]["words"]; remove: string[] }) =>
      v.save.length > 0 ? api.saveWords({ words: v.save }) : api.removeWords({ words: v.remove }),
    onError: (_e, v) => {
      setLocal((prev) => {
        const m = new Map(prev);
        for (const w of [...v.save.map((x) => x.word), ...v.remove]) m.delete(keyOf(w));
        return m;
      });
      onError("生字儲存失敗，請再試一次。");
    },
    onSettled: () => queryClient.invalidateQueries({ queryKey: ["progress"] }),
  });

  const baseOf = (word: string) => lookup(word)?.base ?? word;
  const setFlags = (bases: string[], on: boolean) =>
    setLocal((prev) => {
      const m = new Map(prev);
      for (const b of bases) m.set(keyOf(b), on);
      return m;
    });

  const book: WordBook = {
    lookup,
    // Cards saved by earlier versions may use the form in the text, not the base.
    isSaved: (word) => [baseOf(word), word].map(keyOf).some((k) => local.get(k) ?? serverKeys.has(k)),
    save: (words) => {
      const out = new Map<string, Parameters<typeof api.saveWords>[0]["words"][number]>();
      for (const w of words) {
        const g = lookup(w.word);
        if (!g || out.has(g.base)) continue;
        out.set(g.base, {
          word: g.base.slice(0, 40),
          questionId: w.questionId,
          zh: `${g.pos ? `${g.pos} ` : ""}${g.zh}`.slice(0, 200),
          sentence: markSentence(w),
        });
      }
      if (words.length > 0) {
        setRecent((prev) => {
          const have = new Set(prev.map((p) => baseOf(p.word).toLowerCase()));
          const add = words.filter((w) => {
            const b = baseOf(w.word).toLowerCase();
            if (have.has(b)) return false;
            have.add(b);
            return true;
          });
          return add.length > 0 ? [...prev, ...add] : prev;
        });
      }
      if (out.size === 0) return;
      setFlags([...out.keys()], true);
      const list = [...out.values()];
      for (let i = 0; i < list.length; i += 40) mutation.mutate({ save: list.slice(i, i + 40), remove: [] });
    },
    remove: (word) => {
      const both = [...new Set([baseOf(word), word])];
      setFlags(both, false);
      mutation.mutate({ save: [], remove: both.map((w) => w.slice(0, 40)) });
    },
    open: (w) => {
      setShown(w);
      if (!book.isSaved(w.word) || !recent.some((r) => baseOf(r.word) === baseOf(w.word))) book.save([w]);
    },
    recent,
    startSet: () => setRecent([]),
  };

  return (
    <Ctx.Provider value={book}>
      {children}
      {shown && <WordSheet key={shown.word} seen={shown} vocab={vocab?.words ?? []} onClose={() => setShown(null)} />}
    </Ctx.Provider>
  );
}

/* ---------------- bottom card ---------------- */

function WordSheet({ seen, vocab, onClose }: { seen: SeenWord; vocab: VocabWord[]; onClose: () => void }) {
  const book = useWordBook();
  const { accent, phonetic } = pronunciationPrefs();
  const [full, setFull] = useState(false);
  const g = book.lookup(seen.word);
  const base = g?.base ?? seen.word;
  const course = g ? vocab.find((v) => v.w.toLowerCase() === base.toLowerCase()) : undefined;
  const saved = book.isSaved(seen.word);
  useEffect(() => {
    const esc = (e: KeyboardEvent) => e.key === "Escape" && onClose();
    document.addEventListener("keydown", esc);
    return () => document.removeEventListener("keydown", esc);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);
  return (
    <div className="fixed inset-0 z-50 flex items-end justify-center" onClick={onClose}>
      <div
        role="dialog"
        aria-label={`單字 ${seen.word}`}
        onClick={(e) => e.stopPropagation()}
        className="max-h-[75dvh] w-full max-w-3xl overflow-y-auto rounded-t-3xl border border-[var(--border)] bg-[var(--surface)] px-5 pt-4 pb-6 shadow-2xl"
      >
        <div className="flex items-center gap-2">
          <span className="font-exam text-2xl font-bold">{g ? base : seen.word}</span>
          {g && canSpeak() && <SpeakButton text={base} accent={accent} small />}
          <button type="button" aria-label="關閉" onClick={onClose} className="ml-auto p-1.5">
            <X size={20} />
          </button>
        </div>
        {g && base.toLowerCase() !== seen.word.toLowerCase() && <p className="text-sm text-[var(--dim)]">題目裡是 {seen.word}</p>}
        <p className="mt-1 text-lg">
          {g ? (
            <>
              {g.pos && <span className="mr-2 text-sm text-[var(--dim)]">{g.pos}</span>}
              {g.zh}
            </>
          ) : (
            <span className="text-base text-[var(--dim)]">{NAME_LABEL}</span>
          )}
        </p>
        {course?.syn && course.syn.length > 0 && !full && (
          <p className="mt-1 text-sm">
            <span className="text-[var(--dim)]">同義詞　</span>
            {course.syn.map((s) => s.w).join("、")}
          </p>
        )}
        {g && (
          <div className="mt-3 flex flex-wrap items-center gap-2 text-sm">
            <span className={`inline-flex items-center gap-1 ${saved ? "font-semibold text-[var(--green)]" : "text-[var(--dim)]"}`}>
              {saved ? (
                <>
                  <Check size={15} /> 已記到我的生字
                </>
              ) : (
                "沒有記到我的生字"
              )}
            </span>
            <button
              type="button"
              onClick={() => (saved ? book.remove(seen.word) : book.save([seen]))}
              className="rounded-full border border-[var(--border)] px-3 py-1.5 font-semibold"
            >
              {saved ? "移除" : "記下來"}
            </button>
            {course && (
              <button type="button" onClick={() => setFull((v) => !v)} className="ml-auto px-1 py-1.5 underline">
                {full ? "收起" : "看完整單字卡"}
              </button>
            )}
          </div>
        )}
        {full && course && (
          <div className="mt-4">
            <WordCard word={course} accent={accent} phonetic={phonetic} />
          </div>
        )}
      </div>
    </div>
  );
}

/* ---------------- tappable text ---------------- */

/** The sentence around a position, without a speaker label ("Woman: "). */
function sentenceAt(text: string, at: number): string {
  let start = 0;
  let end = text.length;
  for (const m of text.matchAll(/[.!?]["”’)]?(?=\s)|\n/g)) {
    const stop = m.index + m[0].length;
    if (/\b(Mr|Ms|Mrs|Dr|No|St|a\.m|p\.m)\.$/.test(text.slice(0, stop)) && !/^\s+[A-Z]/.test(text.slice(stop))) continue;
    if (/\b(Mr|Ms|Mrs|Dr|No|St)\.$/.test(text.slice(0, stop))) continue;
    if (stop <= at) start = stop;
    else {
      end = stop;
      break;
    }
  }
  return text.slice(start, end).trim().replace(/^[A-Z][A-Za-z ]{0,20}:\s+/, "");
}

/**
 * English text whose words can be tapped. `blank` draws the numbered blanks
 * of a Part 6 passage.
 */
export function TapText({
  text,
  marked,
  onTap,
  blank,
}: {
  text: string;
  /** Lower-case words shown as marked. */
  marked?: Set<string>;
  onTap: (word: string, sentence: string) => void;
  blank?: (n: number) => ReactNode;
}) {
  const tokens = text.split(/(\(\d\) ______|[A-Za-z][A-Za-z'’-]*)/g);
  let offset = 0;
  return (
    <>
      {tokens.map((t, i) => {
        const at = offset;
        offset += t.length;
        const b = blank && t.match(/^\((\d)\) ______$/);
        if (b) return <span key={i}>{blank(Number(b[1]))}</span>;
        if (!/^[A-Za-z]/.test(t)) return t;
        const on = marked?.has(t.toLowerCase());
        return (
          <span
            key={i}
            role="button"
            tabIndex={-1}
            onClick={() => onTap(t, sentenceAt(text, at))}
            className={on ? "cursor-pointer rounded bg-[var(--amber-bg)] text-[var(--amber)] underline decoration-2 underline-offset-4" : "cursor-pointer"}
          >
            {t}
          </span>
        );
      })}
    </>
  );
}

/** The sentence with its blank replaced by the right answer. */
export function fillBlanks(sentence: string, questionId: string): string {
  const own = QUESTION_BY_ID.get(questionId);
  if (!own) return sentence;
  const group = own.groupId ? QUESTIONS.filter((q) => q.groupId === own.groupId) : [own];
  return sentence
    .replace(/\((\d)\) ______/g, (all, n: string) => {
      const q = group.find((x) => x.blankIndex === Number(n));
      return q?.options[q.answer] ?? all;
    })
    .replace("______", own.options[own.answer] ?? "______")
    .replace(/ +([.,?!])(?=\s|$)/g, "$1");
}

/** Text that has been answered: tapping a word shows its meaning. */
export function OpenText({ text, questionId, blank }: { text: string; questionId: string; blank?: (n: number) => ReactNode }) {
  const book = useWordBook();
  const saved = new Set(book.recent.filter((r) => book.isSaved(r.word)).map((r) => r.word.toLowerCase()));
  return <TapText text={text} marked={saved} blank={blank} onTap={(word, sentence) => book.open({ word, sentence: fillBlanks(sentence, questionId), questionId })} />;
}

/* ---------------- marked words, shown after answering ---------------- */

/** Right after a question: what the marked words mean, and whether the guess was right. */
export function MarkedWords({ words }: { words: SeenWord[] }) {
  const book = useWordBook();
  const { accent } = pronunciationPrefs();
  if (words.length === 0) return null;
  return (
    <section aria-label="你標記的字" className="mt-4 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3">
      <h3 className="text-sm font-bold">你標記的字，猜對了嗎？</h3>
      <ul className="mt-1 divide-y divide-[var(--border)]">
        {words.map((w) => {
          const g = book.lookup(w.word);
          const guessed = !!g && !book.isSaved(w.word);
          return (
            <li key={w.word.toLowerCase()} className="flex items-center gap-2 py-2">
              <button type="button" onClick={() => book.open(w)} className="min-w-0 flex-1 text-left">
                <span className="font-exam font-bold">{w.word}</span>
                <span className="ml-2 text-sm">{g ? `${g.pos ? `${g.pos} ` : ""}${g.zh}` : <span className="text-[var(--dim)]">{NAME_LABEL}</span>}</span>
              </button>
              {g && <SpeakButton text={g.base} accent={accent} small />}
              {g && (
                <button
                  type="button"
                  aria-pressed={guessed}
                  onClick={() => (guessed ? book.save([w]) : book.remove(w.word))}
                  className={`shrink-0 rounded-full px-3 py-1.5 text-sm font-semibold ${
                    guessed ? "bg-[var(--green-bg)] text-[var(--green)]" : "border border-[var(--border)]"
                  }`}
                >
                  {guessed ? "✓ 猜對了" : "猜對了"}
                </button>
              )}
            </li>
          );
        })}
      </ul>
      <p className="mt-1 text-xs text-[var(--dim)]">沒按「猜對了」的字會記到「我的生字」，之後複習。</p>
    </section>
  );
}

/** Result page: every word of the set, with the ones to keep ticked. */
export function SetWords() {
  const book = useWordBook();
  const { accent } = pronunciationPrefs();
  const words = book.recent.filter((w) => book.lookup(w.word));
  if (words.length === 0) return null;
  const kept = words.filter((w) => book.isSaved(w.word)).length;
  return (
    <section aria-label="這次標記的字" className="mt-4 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-4">
      <h2 className="font-bold">這次標記了 {words.length} 個字</h2>
      <p className="mt-0.5 text-sm text-[var(--dim)]">打勾的 {kept} 個會排進複習，已經會的取消打勾就好。</p>
      <ul className="mt-2 divide-y divide-[var(--border)]">
        {words.map((w) => {
          const g = book.lookup(w.word)!;
          const on = book.isSaved(w.word);
          return (
            <li key={g.base} className="flex items-center gap-2 py-1">
              <label className="flex min-w-0 flex-1 cursor-pointer items-center gap-3 py-1.5">
                <input
                  type="checkbox"
                  checked={on}
                  onChange={() => (on ? book.remove(w.word) : book.save([w]))}
                  className="h-5 w-5 shrink-0 accent-[var(--accent)]"
                />
                <span className={on ? "" : "opacity-50"}>
                  <span className="font-exam font-bold">{g.base}</span>
                  <span className="ml-2 text-sm">
                    {g.pos} {g.zh}
                  </span>
                </span>
              </label>
              <SpeakButton text={g.base} accent={accent} small />
            </li>
          );
        })}
      </ul>
    </section>
  );
}

/* ---------------- 我的生字 ---------------- */

const LEARNED_BOX = 4;

export function myWordCards<T extends CardLike>(cards: T[]): T[] {
  return cards.filter((c) => c.cardKey.startsWith("look:"));
}

export function MyWords({
  cards,
  lookups,
  deck,
  onBack,
  onReview,
}: {
  cards: CardLike[];
  lookups: { word: string; questionId: string | null }[];
  deck: Deck;
  onBack: () => void;
  onReview: (ids: string[]) => void;
}) {
  const book = useWordBook();
  const { accent } = pronunciationPrefs();
  const saveState = useKnowledgeSaver((id) => deck.items.get(id)?.title);
  const [tab, setTab] = useState<"learning" | "learned">("learning");
  const [hide, setHide] = useState(false);
  const [peek, setPeek] = useState<Set<string>>(new Set());

  const timesSeen = new Map<string, Set<string>>();
  for (const l of lookups) {
    const b = (book.lookup(l.word)?.base ?? l.word).toLowerCase();
    timesSeen.set(b, (timesSeen.get(b) ?? new Set()).add(l.questionId ?? ""));
  }
  const all = myWordCards(cards)
    .filter((c) => book.isSaved(c.front))
    .map((c) => {
      const id = `w:${c.front.toLowerCase()}`;
      const st = deck.states.get(id);
      const at = Date.parse(c.updatedAt);
      // Marking a learned word again means it was forgotten.
      const learned = !!st && st.box >= LEARNED_BOX && st.updatedAt >= at - 1000;
      const often = (timesSeen.get(c.front.toLowerCase())?.size ?? 0) >= 2 || (st?.lapses ?? 0) >= 2;
      return { c, id, st, at, learned, often };
    })
    .sort((a, b) => b.at - a.at);
  const list = all.filter((x) => x.learned === (tab === "learned"));
  const dueIds = new Set(deck.due.map((d) => d.id));
  const due = all.filter((x) => dueIds.has(x.id)).map((x) => x.id);

  const drop = (x: (typeof all)[number]) => {
    book.remove(x.c.front);
    // A word outside the course is only reviewed because it was marked here.
    if (x.st && !deck.vocab?.words.some((v) => v.w.toLowerCase() === x.c.front.toLowerCase())) {
      saveState([[x.id, { ...x.st, status: "dismissed", dueAt: Date.now() + 3650 * 86400000, updatedAt: Date.now() }]]);
    }
  };

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <Header
        title="我的生字"
        onBack={onBack}
        right={
          all.length > 0 && (
            <button
              type="button"
              aria-pressed={hide}
              onClick={() => {
                setHide((v) => !v);
                setPeek(new Set());
              }}
              className="inline-flex items-center gap-1.5 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3.5 py-2 text-sm font-semibold"
            >
              {hide ? <Eye size={16} /> : <EyeOff size={16} />} {hide ? "顯示中文" : "遮住中文"}
            </button>
          )
        }
      />
      {due.length > 0 && (
        <button type="button" onClick={() => onReview(due.slice(0, 30))} className="mb-3 w-full rounded-full bg-[var(--accent)] py-3 font-bold text-[var(--on-accent)]">
          複習 {Math.min(30, due.length)} 個生字
        </button>
      )}
      <div className="grid grid-cols-2 rounded-full border border-[var(--border)] bg-[var(--surface-alt)] p-1 text-sm font-semibold">
        {(
          [
            ["learning", "還在學", all.filter((x) => !x.learned).length],
            ["learned", "已學會", all.filter((x) => x.learned).length],
          ] as const
        ).map(([t, label, n]) => (
          <button
            key={t}
            type="button"
            aria-pressed={tab === t}
            onClick={() => setTab(t)}
            className={`rounded-full py-2 ${tab === t ? "bg-[var(--surface)] shadow-sm" : "text-[var(--dim)]"}`}
          >
            {label} {n}
          </button>
        ))}
      </div>
      {list.length === 0 ? (
        <p className="mt-3 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-8 text-center text-sm leading-relaxed text-[var(--dim)]">
          {tab === "learned"
            ? "複習時連續答對幾次，字就會移到這裡。"
            : "做題時點一下不懂的字就會做記號，答完後會顯示意思並記到這裡。"}
        </p>
      ) : (
        <ul className="mt-3 space-y-2">
          {list.map((x) => {
            const g = book.lookup(x.c.front);
            const covered = hide && !peek.has(x.id);
            return (
              <li key={x.id} className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3">
                <div className="flex items-center gap-2">
                  <span className="font-exam text-lg font-bold">{x.c.front}</span>
                  <SpeakButton text={x.c.front} accent={accent} small />
                  {x.often && <span className="rounded-md bg-[var(--amber-bg)] px-2 py-0.5 text-xs font-bold text-[var(--amber)]">常忘</span>}
                  <button type="button" aria-label={`移除 ${x.c.front}`} onClick={() => drop(x)} className="ml-auto px-1 py-1 text-sm text-[var(--dim)] underline">
                    移除
                  </button>
                </div>
                {covered ? (
                  <button type="button" onClick={() => setPeek((p) => new Set(p).add(x.id))} className="mt-1 rounded-lg bg-[var(--surface-alt)] px-3 py-1 text-sm text-[var(--dim)]">
                    先猜猜看，點一下看中文
                  </button>
                ) : (
                  <p className="mt-0.5 text-sm">{g ? `${g.pos ? `${g.pos} ` : ""}${g.zh}` : x.c.back.split("\n")[0]}</p>
                )}
                {x.c.example && (
                  <p className="font-exam mt-1.5 text-sm leading-relaxed text-[var(--dim)]">
                    <ContextSentence text={x.c.example} word={x.c.front} />
                  </p>
                )}
              </li>
            );
          })}
        </ul>
      )}
    </div>
  );
}
