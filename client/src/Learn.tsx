// 學習區：練習以外的單字學習。資料來自 /vocab.json（scripts/build_vocab.py
// 從 content/vocab/*.txt 產生），進度存在 vocab_progress / vocab_lessons。
//
// 每一課 = 學習卡（發音、變形、同義詞、反義詞、片語、例句）→ 小測驗。測驗題目只用這一課的
// 內容（含同義詞、反義詞）自動產生，不會用到練習題庫，所以不會讓練習題「先看過答案」。
// 學過的字用簡單的間隔複習（1、3、7、14、30、60、120 天）定期再出現。

import { useEffect, useMemo, useRef, useState, type ReactNode } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { BookOpen, Check, ChevronLeft, ChevronRight, Dumbbell, RotateCcw, Search, Volume2, X } from "lucide-react";
import { api } from "./api";

/* ---------------- data ---------------- */

export interface VocabForm {
  w: string;
  pos: string;
  zh: string;
}
export interface RelatedWord {
  w: string;
  zh: string;
}
export interface VocabWord {
  w: string;
  kk: string;
  pos: string;
  zh: string;
  forms: VocabForm[];
  phr: { p: string; zh: string }[];
  /** Synonyms and antonyms (content/vocab/relations.txt); missing when there are no common ones. */
  syn?: RelatedWord[];
  ant?: RelatedWord[];
  ex: string;
  exZh: string;
  scene: string;
  tier: "core" | "advanced" | "expert";
}
export interface VocabLesson {
  id: string;
  tier: VocabWord["tier"];
  scene: string;
  part: number;
  parts: number;
  words: string[];
}
export interface VocabData {
  version: number;
  lessons: VocabLesson[];
  words: VocabWord[];
  /** Words too close in meaning to be wrong options for each other. */
  near: string[][];
  /** Chinese for words outside the course (content/vocab/glossary.txt). */
  gloss: Record<string, string>;
}
interface WordState {
  word: string;
  box: number;
  dueAt: number;
  reps: number;
  lapses: number;
  learnedAt: number | null;
}

const DAY = 86400000;
/** Days until the next review for each box (box 0 = not learned yet). */
const INTERVALS = [0, 1, 3, 7, 14, 30, 60, 120];
const PASS = 80;
const TIER_LABEL: Record<VocabWord["tier"], string> = { core: "核心", advanced: "進階", expert: "高分" };

/** Which tiers a target score needs. */
function tiersFor(target: number | null): VocabWord["tier"][] {
  if (target !== null && target <= 600) return ["core"];
  if (target !== null && target <= 850) return ["core", "advanced"];
  return ["core", "advanced", "expert"];
}

/* ---------------- pronunciation ---------------- */

export type Accent = "us" | "uk";
export type Phonetic = "kk" | "ipa";

function loadPref<T extends string>(key: string, fallback: T, allowed: readonly T[]): T {
  try {
    const v = localStorage.getItem(key);
    return v && (allowed as readonly string[]).includes(v) ? (v as T) : fallback;
  } catch {
    return fallback;
  }
}
/** Pronunciation settings chosen in the learning area. */
export function pronunciationPrefs(): { accent: Accent; phonetic: Phonetic } {
  return {
    accent: loadPref("toeic-lab-accent", "us", ["us", "uk"] as const),
    phonetic: loadPref("toeic-lab-phonetic", "kk", ["kk", "ipa"] as const),
  };
}

function savePref(key: string, value: string): void {
  try {
    localStorage.setItem(key, value);
  } catch {
    /* ignore */
  }
}

let voicesCache: SpeechSynthesisVoice[] = [];
function voices(): SpeechSynthesisVoice[] {
  if (typeof window === "undefined" || !("speechSynthesis" in window)) return [];
  const v = window.speechSynthesis.getVoices();
  if (v.length > 0) voicesCache = v;
  return voicesCache;
}
if (typeof window !== "undefined" && "speechSynthesis" in window) {
  window.speechSynthesis.onvoiceschanged = () => voices();
}

export function canSpeak(): boolean {
  return typeof window !== "undefined" && "speechSynthesis" in window;
}

export function speak(text: string, accent: Accent): void {
  if (!canSpeak()) return;
  const lang = accent === "uk" ? "en-GB" : "en-US";
  const all = voices();
  const exact = all.filter((v) => v.lang.replace("_", "-") === lang);
  // Prefer higher-quality voices when the device has several.
  const voice =
    exact.find((v) => /natural|enhanced|premium|google|samantha|daniel|serena/i.test(v.name)) ?? exact[0] ?? null;
  const u = new SpeechSynthesisUtterance(text);
  u.lang = lang;
  if (voice) u.voice = voice;
  u.rate = text.includes(" ") && text.length > 20 ? 0.92 : 0.85;
  window.speechSynthesis.cancel();
  window.speechSynthesis.speak(u);
}

/** KK → IPA (American): stress marks and the two KK diphthong letters. */
export function kkToIpa(kk: string): string {
  return kk
    .replace(/ˋ/g, "ˈ")
    .replace(/ˏ/g, "ˌ")
    .replace(/e(?!ɪ)/g, "eɪ")
    .replace(/o(?!ʊ)/g, "oʊ");
}

/* ---------------- spaced review ---------------- */

function learnState(word: string, prev: WordState | undefined, now: number, missed: boolean): WordState {
  return {
    word,
    box: 1,
    // A word missed in the lesson quiz comes back today; the rest tomorrow.
    dueAt: missed ? now : now + INTERVALS[1]! * DAY,
    reps: (prev?.reps ?? 0) + 1,
    lapses: prev?.lapses ?? 0,
    learnedAt: prev?.learnedAt ?? now,
  };
}

/* ---------------- shared bits ---------------- */

export function shuffle<T>(arr: T[]): T[] {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j] as T, a[i] as T];
  }
  return a;
}

export function SpeakButton({ text, accent, label, small }: { text: string; accent: Accent; label?: string; small?: boolean }) {
  if (!canSpeak()) return null;
  return (
    <button
      type="button"
      aria-label={`播放 ${text}`}
      onClick={(e) => {
        e.stopPropagation();
        speak(text, accent);
      }}
      className={`inline-flex shrink-0 items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] font-semibold ${
        small ? "h-8 px-2.5 text-xs" : "h-10 px-3.5 text-sm"
      }`}
    >
      <Volume2 size={small ? 14 : 17} />
      {label}
    </button>
  );
}

export function Header({ title, onBack, right }: { title: string; onBack: () => void; right?: ReactNode }) {
  return (
    <div className="flex items-center gap-2 pt-5 pb-3">
      <button
        type="button"
        aria-label="返回"
        onClick={onBack}
        className="flex h-10 w-10 items-center justify-center rounded-full border border-[var(--border)] bg-[var(--surface)]"
      >
        <ChevronLeft size={20} />
      </button>
      <h1 className="text-lg font-bold">{title}</h1>
      <div className="ml-auto">{right}</div>
    </div>
  );
}

/** 練習／學習 切換，放在兩邊首頁的最上方。 */
export function ModeTabs({ mode, onChange }: { mode: "practice" | "learn"; onChange: (m: "practice" | "learn") => void }) {
  return (
    <div className="mt-4 grid grid-cols-2 rounded-full border border-[var(--border)] bg-[var(--surface-alt)] p-1 text-sm font-semibold">
      {(
        [
          ["practice", "練習", Dumbbell],
          ["learn", "學習", BookOpen],
        ] as const
      ).map(([m, label, Icon]) => (
        <button
          key={m}
          type="button"
          aria-pressed={mode === m}
          onClick={() => onChange(m)}
          className={`flex items-center justify-center gap-1.5 rounded-full py-2 ${
            mode === m ? "bg-[var(--surface)] shadow-sm" : "text-[var(--dim)]"
          }`}
        >
          <Icon size={16} /> {label}
        </button>
      ))}
    </div>
  );
}

/* ---------------- word card ---------------- */

function RelatedWords({ title, words, accent }: { title: string; words: RelatedWord[] | undefined; accent: Accent }) {
  if (!words?.length) return null;
  return (
    <section className="mt-5">
      <h3 className="text-xs font-bold tracking-wide text-[var(--dim)]">{title}</h3>
      <ul className="mt-2 flex flex-wrap gap-2">
        {words.map((r) => (
          <li key={r.w}>
            <button type="button" onClick={() => speak(r.w, accent)} className="rounded-xl border border-[var(--border)] px-3 py-1.5 text-left">
              <span className="font-semibold">{r.w}</span>
              <span className="ml-2 text-sm text-[var(--dim)]">{r.zh}</span>
            </button>
          </li>
        ))}
      </ul>
    </section>
  );
}

export function WordCard({ word, accent, phonetic }: { word: VocabWord; accent: Accent; phonetic: Phonetic }) {
  const pron = phonetic === "kk" ? `[${word.kk}]` : `/${kkToIpa(word.kk)}/`;
  return (
    <div className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-5">
      <div className="flex flex-wrap items-center gap-2">
        <h2 className="text-3xl font-bold tracking-tight">{word.w}</h2>
        <div className="ml-auto flex gap-1.5">
          <SpeakButton text={word.w} accent="us" label="美" />
          <SpeakButton text={word.w} accent="uk" label="英" />
        </div>
      </div>
      <div className="mt-1 font-mono text-sm text-[var(--dim)]">{pron}</div>
      <div className="mt-3 text-lg">
        <span className="mr-2 rounded-md bg-[var(--surface-alt)] px-1.5 py-0.5 text-sm text-[var(--dim)]">{word.pos}</span>
        {word.zh}
      </div>

      {word.forms.length > 0 && (
        <section className="mt-5">
          <h3 className="text-xs font-bold tracking-wide text-[var(--dim)]">變形</h3>
          <ul className="mt-2 space-y-1.5">
            {word.forms.map((f) => (
              <li key={f.w + f.pos} className="flex items-center gap-2">
                <button type="button" onClick={() => speak(f.w, accent)} className="font-semibold underline decoration-dotted underline-offset-4">
                  {f.w}
                </button>
                <span className="text-xs text-[var(--dim)]">{f.pos}</span>
                <span className="text-sm">{f.zh}</span>
              </li>
            ))}
          </ul>
        </section>
      )}

      <RelatedWords title="同義詞" words={word.syn} accent={accent} />
      <RelatedWords title="反義詞" words={word.ant} accent={accent} />

      {word.phr.length > 0 && (
        <section className="mt-5">
          <h3 className="text-xs font-bold tracking-wide text-[var(--dim)]">相關片語</h3>
          <ul className="mt-2 space-y-1.5">
            {word.phr.map((p) => (
              <li key={p.p} className="flex items-baseline gap-2">
                <button type="button" onClick={() => speak(p.p, accent)} className="text-left font-semibold">
                  {p.p}
                </button>
                <span className="text-sm text-[var(--dim)]">{p.zh}</span>
              </li>
            ))}
          </ul>
        </section>
      )}

      <section className="mt-5 rounded-2xl bg-[var(--surface-alt)] p-3.5">
        <div className="flex items-start gap-2">
          <p className="flex-1 leading-relaxed">{word.ex}</p>
          <SpeakButton text={word.ex} accent={accent} small />
        </div>
        <p className="mt-1 text-sm text-[var(--dim)]">{word.exZh}</p>
      </section>
    </div>
  );
}


/* ---------------- confusable words ---------------- */

interface WordLike {
  w: string;
  zh: string;
  forms?: { w: string }[];
}

function senses(zh: string): string[] {
  return zh
    .replace(/[（(][^）)]*[）)]/g, "")
    .split(/[；;、，,／/]/)
    .map((x) => x.trim())
    .filter(Boolean);
}

/**
 * True when b cannot be used as a wrong option for a: it belongs to the same
 * word family (decide / decision), shares a long stem (satisfied / satisfaction),
 * or has a meaning that overlaps (both 「決定」).
 */
export function confusable(a: WordLike, b: WordLike): boolean {
  const aw = a.w.toLowerCase();
  const bw = b.w.toLowerCase();
  if (aw === bw) return true;
  const famA = new Set([aw, ...(a.forms ?? []).map((f) => f.w.toLowerCase())]);
  const famB = new Set([bw, ...(b.forms ?? []).map((f) => f.w.toLowerCase())]);
  for (const x of famA) if (famB.has(x)) return true;
  let common = 0;
  while (common < Math.min(aw.length, bw.length) && aw[common] === bw[common]) common++;
  if (common >= 5 && common >= Math.min(aw.length, bw.length) * 0.6) return true;
  const sa = senses(a.zh);
  const sb = senses(b.zh);
  for (const x of sa) {
    for (const y of sb) {
      if (x === y || (x.length >= 2 && y.includes(x)) || (y.length >= 2 && x.includes(y))) return true;
      for (let i = 0; i + 2 <= x.length; i++) if (/[\u3400-\u9fff]{2}/.test(x.slice(i, i + 2)) && y.includes(x.slice(i, i + 2))) return true;
    }
  }
  return false;
}

/* ---------------- quiz ---------------- */

interface QuizItem {
  word: string;
  kind: "meaning" | "reverse" | "form" | "phrase" | "listen" | "synonym" | "antonym";
  prompt: string;
  sub?: string;
  speakText?: string;
  options: string[];
  answer: number;
  explain: string;
}

function escapeRe(s: string): string {
  return s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}

/** 5–10 questions built only from this lesson's words. */
export function buildQuiz(lessonWords: VocabWord[], all: VocabWord[], near: string[][]): QuizItem[] {
  const pool = lessonWords;
  // Wrong options: words from this lesson first, then other words, never a form or near-synonym of the answer.
  const pick = (exclude: VocabWord, n: number, field: (w: VocabWord) => string) => {
    const ok = (w: VocabWord) => w !== exclude && !confusable(exclude, w);
    const ordered = [...shuffle(lessonWords.filter(ok)), ...shuffle(all.filter((w) => !lessonWords.includes(w) && ok(w)))];
    const out: string[] = [];
    for (const w of ordered) {
      const v = field(w);
      if (v !== field(exclude) && !out.includes(v)) out.push(v);
      if (out.length >= n) break;
    }
    return out;
  };
  const make = (word: VocabWord, kind: QuizItem["kind"]): QuizItem | null => {
    if (kind === "meaning") {
      const opts = shuffle([word.zh, ...pick(word, 3, (w) => w.zh)]);
      if (opts.length < 4) return null;
      return { word: word.w, kind, prompt: word.w, sub: "選出正確的中文意思", speakText: word.w, options: opts, answer: opts.indexOf(word.zh), explain: `${word.w}（${word.pos}）＝${word.zh}` };
    }
    if (kind === "reverse" || kind === "listen") {
      const opts = shuffle([word.w, ...pick(word, 3, (w) => w.w)]);
      if (opts.length < 4) return null;
      return kind === "reverse"
        ? { word: word.w, kind, prompt: word.zh, sub: "選出對應的英文", options: opts, answer: opts.indexOf(word.w), explain: `${word.zh}＝${word.w}` }
        : { word: word.w, kind, prompt: "聽發音，選出這個字", speakText: word.w, options: opts, answer: opts.indexOf(word.w), explain: `你聽到的是 ${word.w}（${word.zh}）` };
    }
    if (kind === "form") {
      const family = [word.w, ...word.forms.filter((f) => !/過去|分詞/.test(f.pos)).map((f) => f.w)].filter((w) => !w.includes(" "));
      const hit = family.find((f) => new RegExp(`\\b${escapeRe(f)}\\b`, "i").test(word.ex));
      if (!hit || family.length < 2) return null;
      // Options come only from the word's own family, so the sentence alone decides
      // (another word from the lesson could also fit the sentence).
      const opts = shuffle([hit, ...new Set(family.filter((f) => f.toLowerCase() !== hit.toLowerCase()))].slice(0, 4));
      if (opts.length < 3) return null;
      const sentence = word.ex.replace(new RegExp(`\\b${escapeRe(hit)}\\b`, "i"), "______");
      const form = [word, ...word.forms].find((f) => ("w" in f ? f.w : "") === hit);
      return { word: word.w, kind, prompt: sentence, sub: "填入正確的字（注意詞性）", options: opts, answer: opts.indexOf(hit), explain: `${hit}${form ? `（${form.pos} ${form.zh}）` : ""}。${word.exZh}` };
    }
    if (kind === "synonym" || kind === "antonym") {
      const listed = kind === "synonym" ? word.syn : word.ant;
      const right = listed?.length ? listed[Math.floor(Math.random() * listed.length)] : undefined;
      if (!right) return null;
      // Wrong options share the part of speech, and must be unrelated to both the word and the answer.
      const related = new Set([...(word.syn ?? []), ...(word.ant ?? [])].map((r) => r.w.toLowerCase()));
      const asked = [word.w.toLowerCase(), right.w.toLowerCase()];
      for (const g of near) if (asked.some((x) => g.includes(x))) for (const x of g) related.add(x);
      const pos = (p: string) => p.split("/")[0];
      const linked = (w: VocabWord) =>
        [w.w, ...w.forms.map((f) => f.w)].some((x) => related.has(x.toLowerCase())) ||
        [...(w.syn ?? []), ...(w.ant ?? [])].some((r) => r.w.toLowerCase() === word.w.toLowerCase() || related.has(r.w.toLowerCase()));
      const ok = (w: VocabWord) => w !== word && pos(w.pos) === pos(word.pos) && !linked(w) && !confusable(word, w) && !confusable(right, w);
      const others = [...shuffle(lessonWords.filter(ok)), ...shuffle(all.filter((w) => !lessonWords.includes(w) && ok(w)))].slice(0, 3).map((w) => w.w);
      if (others.length < 3) return null;
      const opts = shuffle([right.w, ...others]);
      const same = kind === "synonym";
      return { word: word.w, kind, prompt: word.w, sub: same ? "選出意思最接近的字" : "選出意思相反的字", speakText: word.w, options: opts, answer: opts.indexOf(right.w), explain: `${word.w}（${word.zh}）${same ? "≈" : "↔"} ${right.w}（${right.zh}）` };
    }
    // phrase
    // Any of the word's phrases can be asked; distractors must not mean the same thing
    // as one of this word's own phrases (e.g. two different "優惠碼" phrases).
    const own = word.phr.length ? word.phr[Math.floor(Math.random() * word.phr.length)] : undefined;
    if (!own) return null;
    const core = (z: string) => z.replace(/[（）()；;，,、\s…]/g, "");
    const mine = word.phr.map((p) => core(p.zh));
    const clash = (z: string) => mine.some((m) => m === core(z) || (core(z).length >= 2 && (m.includes(core(z)) || core(z).includes(m))));
    const others = shuffle([...new Set(pool.filter((w) => w !== word).flatMap((w) => w.phr.filter((p) => p.p.toLowerCase() !== own.p.toLowerCase()).map((p) => p.zh)))]).filter((z) => !clash(z));
    if (others.length < 3) return null;
    const opts = shuffle([own.zh, ...others.slice(0, 3)]);
    return { word: word.w, kind, prompt: own.p, sub: "這個片語是什麼意思？", speakText: own.p, options: opts, answer: opts.indexOf(own.zh), explain: `${own.p}＝${own.zh}` };
  };
  const kinds: QuizItem["kind"][] = ["meaning", "form", "phrase", "reverse", "listen", "synonym", "antonym", "meaning", "form", "reverse"];
  const items: QuizItem[] = [];
  const used = new Set<string>();
  for (const kind of kinds) {
    if (kind === "listen" && !canSpeak()) continue;
    const candidates = shuffle(lessonWords.filter((w) => !used.has(w.w)));
    for (const w of candidates) {
      const q = make(w, kind);
      if (q) {
        items.push(q);
        used.add(w.w);
        break;
      }
    }
  }
  // Short lessons: top up with meaning questions.
  for (const w of shuffle(lessonWords)) {
    if (items.length >= 5) break;
    if (!used.has(w.w)) {
      const q = make(w, "meaning");
      if (q) {
        items.push(q);
        used.add(w.w);
      }
    }
  }
  return shuffle(items);
}

function QuizRun({
  items,
  accent,
  onDone,
}: {
  items: QuizItem[];
  accent: Accent;
  onDone: (missed: Set<string>, score: number) => void;
}) {
  const [i, setI] = useState(0);
  const [picked, setPicked] = useState<number | null>(null);
  const missed = useRef(new Set<string>());
  const correct = useRef(0);
  const q = items[i];
  useEffect(() => {
    if (q?.kind === "listen" && q.speakText) speak(q.speakText, accent);
  }, [q, accent]);
  if (!q) return null;
  const choose = (k: number) => {
    if (picked !== null) return;
    setPicked(k);
    if (k === q.answer) correct.current += 1;
    else missed.current.add(q.word);
  };
  const next = () => {
    if (i + 1 >= items.length) onDone(missed.current, Math.round((correct.current / items.length) * 100));
    else {
      setI(i + 1);
      setPicked(null);
    }
  };
  return (
    <div>
      <div className="mb-3 flex items-center gap-2 text-sm text-[var(--dim)]">
        小測驗 {i + 1} / {items.length}
        <div className="h-1.5 flex-1 overflow-hidden rounded-full bg-[var(--surface-alt)]">
          <div className="h-full bg-[var(--accent)]" style={{ width: `${(i / items.length) * 100}%` }} />
        </div>
      </div>
      <div className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-5">
        <p className="text-xs font-bold text-[var(--dim)]">{q.sub}</p>
        <div className="mt-2 flex items-start gap-2">
          <p className={`flex-1 ${q.kind === "form" ? "text-lg leading-relaxed" : "text-2xl font-bold"}`}>{q.prompt}</p>
          {q.speakText && <SpeakButton text={q.speakText} accent={accent} small />}
        </div>
      </div>
      <div className="mt-3 space-y-2">
        {q.options.map((o, k) => {
          const state = picked === null ? "" : k === q.answer ? "right" : k === picked ? "wrong" : "dim";
          return (
            <button
              key={o + k}
              type="button"
              onClick={() => choose(k)}
              className={`flex w-full items-center gap-2 rounded-2xl border px-4 py-3.5 text-left ${
                state === "right"
                  ? "border-[var(--green)] bg-[var(--green-bg)]"
                  : state === "wrong"
                    ? "border-[var(--red)] bg-[var(--red-bg)]"
                    : "border-[var(--border)] bg-[var(--surface)]"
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
        <div className="mt-4">
          <p className={`text-sm ${picked === q.answer ? "text-[var(--green)]" : "text-[var(--red)]"}`}>
            {picked === q.answer ? "答對了。" : "答錯了。"}
            <span className="text-[var(--text)]"> {q.explain}</span>
          </p>
          <button type="button" onClick={next} className="mt-3 w-full rounded-full bg-[var(--accent)] py-3 font-bold text-[var(--on-accent)]">
            {i + 1 >= items.length ? "看結果" : "下一題"}
          </button>
        </div>
      )}
    </div>
  );
}

/* ---------------- screens ---------------- */

type View =
  | { name: "home" }
  | { name: "lesson"; lessonId: string }
  | { name: "word"; word: string }
  | { name: "search" }
  | { name: "mine" };

export function LearnApp({
  targetScore,
  examDate,
  myWordCount,
  renderMyWords,
  onPractice,
  onReview,
}: {
  targetScore: number | null;
  examDate: string | null;
  myWordCount: number;
  renderMyWords: (onBack: () => void) => ReactNode;
  onPractice: () => void;
  onReview: () => void;
}) {
  const queryClient = useQueryClient();
  const [view, setView] = useState<View>({ name: "home" });
  const [accent, setAccentState] = useState<Accent>(() => loadPref("toeic-lab-accent", "us", ["us", "uk"] as const));
  const [phonetic, setPhoneticState] = useState<Phonetic>(() => loadPref("toeic-lab-phonetic", "kk", ["kk", "ipa"] as const));
  const setAccent = (a: Accent) => {
    setAccentState(a);
    savePref("toeic-lab-accent", a);
  };
  const setPhonetic = (p: Phonetic) => {
    setPhoneticState(p);
    savePref("toeic-lab-phonetic", p);
  };

  useEffect(() => {
    window.scrollTo({ top: 0 });
  }, [view]);

  const data = useQuery({
    queryKey: ["vocab-data"],
    queryFn: async (): Promise<VocabData> => {
      const res = await fetch("/vocab.json");
      if (!res.ok) throw new Error(`vocab.json ${res.status}`);
      return (await res.json()) as VocabData;
    },
    staleTime: Infinity,
  });
  const progress = useQuery({ queryKey: ["vocab-progress"], queryFn: () => api.getVocab({}) });
  const save = useMutation({
    mutationFn: (args: Parameters<typeof api.saveVocab>[0]) => api.saveVocab(args),
    onSettled: () => queryClient.invalidateQueries({ queryKey: ["vocab-progress"] }),
  });

  // Local overlay so the screen updates before the server answers.
  const [local, setLocal] = useState<Map<string, WordState>>(new Map());
  const [localLessons, setLocalLessons] = useState<Map<string, number>>(new Map());
  const states = useMemo(() => {
    const m = new Map<string, WordState>((progress.data?.words ?? []).map((w) => [w.word, w]));
    for (const [k, v] of local) m.set(k, v);
    return m;
  }, [progress.data, local]);
  const lessonBest = useMemo(() => {
    const m = new Map<string, number>((progress.data?.lessons ?? []).map((l) => [l.id, l.bestScore]));
    for (const [k, v] of localLessons) m.set(k, Math.max(v, m.get(k) ?? 0));
    return m;
  }, [progress.data, localLessons]);

  const persist = (updates: WordState[], lesson?: { id: string; score: number }) => {
    setLocal((prev) => {
      const m = new Map(prev);
      for (const u of updates) m.set(u.word, u);
      return m;
    });
    if (lesson) setLocalLessons((prev) => new Map(prev).set(lesson.id, Math.max(lesson.score, prev.get(lesson.id) ?? 0)));
    for (let k = 0; k < Math.max(1, Math.ceil(updates.length / 80)); k++) {
      save.mutate({ words: updates.slice(k * 80, k * 80 + 80), lesson: k === 0 ? lesson : undefined });
    }
  };

  if (data.isPending || progress.isPending) {
    return <div className="mx-auto max-w-3xl px-4 py-16 text-center text-[var(--dim)]">載入單字中…</div>;
  }
  if (data.isError || !data.data) {
    return (
      <div className="mx-auto max-w-3xl px-4 py-16 text-center">
        <p>單字資料載入失敗。</p>
        <button type="button" onClick={() => data.refetch()} className="mt-4 rounded-full bg-[var(--accent)] px-5 py-2.5 font-bold text-[var(--on-accent)]">
          重試
        </button>
      </div>
    );
  }
  const vocab = data.data;
  const byWord = new Map(vocab.words.map((w) => [w.w, w]));
  const home = () => setView({ name: "home" });

  if (view.name === "lesson") {
    const lesson = vocab.lessons.find((l) => l.id === view.lessonId);
    if (!lesson) return null;
    return (
      <LessonScreen
        lesson={lesson}
        words={lesson.words.map((w) => byWord.get(w)).filter((w): w is VocabWord => !!w)}
        all={vocab.words}
        near={vocab.near}
        accent={accent}
        phonetic={phonetic}
        onBack={home}
        onFinish={(missed, score) => {
          const now = Date.now();
          persist(
            lesson.words.map((w) => learnState(w, states.get(w), now, missed.has(w))),
            { id: lesson.id, score },
          );
        }}
        onNext={() => {
          const next = nextLesson(vocab, lessonBest, tiersFor(targetScore));
          setView(next ? { name: "lesson", lessonId: next.id } : { name: "home" });
        }}
      />
    );
  }
  if (view.name === "word") {
    const w = byWord.get(view.word);
    return (
      <div className="mx-auto w-full max-w-3xl px-4 pb-10">
        <Header title="單字" onBack={() => setView({ name: "search" })} />
        {w && <WordCard word={w} accent={accent} phonetic={phonetic} />}
      </div>
    );
  }
  if (view.name === "mine") return renderMyWords(home);
  if (view.name === "search") {
    return <SearchScreen vocab={vocab} states={states} onBack={home} onOpen={(word) => setView({ name: "word", word })} />;
  }

  return (
    <LearnHome
      vocab={vocab}
      states={states}
      lessonBest={lessonBest}
      targetScore={targetScore}
      examDate={examDate}
      accent={accent}
      phonetic={phonetic}
      onAccent={setAccent}
      onPhonetic={setPhonetic}
      onPractice={onPractice}
      onLesson={(id) => setView({ name: "lesson", lessonId: id })}
      onReview={onReview}
      onSearch={() => setView({ name: "search" })}
      myWordCount={myWordCount}
      onMyWords={() => setView({ name: "mine" })}
    />
  );
}

function dueWords(states: Map<string, WordState>, byWord: Map<string, VocabWord>): VocabWord[] {
  const now = Date.now();
  return [...states.values()]
    .filter((s) => s.box > 0 && s.dueAt <= now && byWord.has(s.word))
    .sort((a, b) => a.dueAt - b.dueAt)
    .map((s) => byWord.get(s.word) as VocabWord);
}

function nextLesson(vocab: VocabData, best: Map<string, number>, tiers: VocabWord["tier"][]): VocabLesson | undefined {
  return vocab.lessons.find((l) => tiers.includes(l.tier) && (best.get(l.id) ?? -1) < PASS);
}

/** New words per day: what is left for the target, spread over the days
 *  before the exam (the last two weeks are kept for review only). */
function dailyNewWords(vocab: VocabData, states: Map<string, WordState>, tiers: VocabWord["tier"][], examDate: string | null): number {
  const today = new Date();
  today.setHours(0, 0, 0, 0);
  // Words learned today still count toward today's share.
  const left = vocab.words.filter((w) => {
    const s = states.get(w.w);
    return tiers.includes(w.tier) && (!s || s.box === 0 || (s.learnedAt !== null && s.learnedAt >= today.getTime()));
  }).length;
  if (left === 0) return 0;
  if (!examDate) return Math.min(left, 20);
  const days = Math.ceil((new Date(`${examDate}T00:00:00`).getTime() - Date.now()) / DAY);
  if (days <= 14) return 0;
  return Math.min(left, Math.max(10, Math.min(60, Math.ceil(left / (days - 14)))));
}

function LearnHome({
  vocab,
  states,
  lessonBest,
  targetScore,
  examDate,
  accent,
  phonetic,
  onAccent,
  onPhonetic,
  onPractice,
  onLesson,
  onReview,
  onSearch,
  myWordCount,
  onMyWords,
}: {
  vocab: VocabData;
  states: Map<string, WordState>;
  lessonBest: Map<string, number>;
  targetScore: number | null;
  examDate: string | null;
  accent: Accent;
  phonetic: Phonetic;
  onAccent: (a: Accent) => void;
  onPhonetic: (p: Phonetic) => void;
  onPractice: () => void;
  onLesson: (id: string) => void;
  onReview: () => void;
  onSearch: () => void;
  myWordCount: number;
  onMyWords: () => void;
}) {
  const tiers = tiersFor(targetScore);
  const byWord = new Map(vocab.words.map((w) => [w.w, w]));
  const due = dueWords(states, byWord).length;
  const next = nextLesson(vocab, lessonBest, tiers);
  const today = new Date();
  today.setHours(0, 0, 0, 0);
  const learnedToday = [...states.values()].filter((s) => byWord.has(s.word) && s.learnedAt !== null && s.learnedAt >= today.getTime()).length;
  const daily = dailyNewWords(vocab, states, tiers, examDate);
  const learned = vocab.words.filter((w) => (states.get(w.w)?.box ?? 0) > 0).length;
  const mastered = vocab.words.filter((w) => (states.get(w.w)?.box ?? 0) >= 4).length;
  const [openScene, setOpenScene] = useState<string | null>(null);

  const scenes = useMemo(() => {
    const m = new Map<string, VocabLesson[]>();
    for (const l of vocab.lessons) {
      const key = `${TIER_LABEL[l.tier]}・${l.scene}`;
      m.set(key, [...(m.get(key) ?? []), l]);
    }
    return [...m.entries()];
  }, [vocab]);

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <div className="flex items-center gap-2 pt-5">
        <h1 className="text-xl font-bold">單字學習</h1>
        <button
          type="button"
          aria-label="搜尋單字"
          onClick={onSearch}
          className="ml-auto flex h-10 w-10 items-center justify-center rounded-full border border-[var(--border)] bg-[var(--surface)]"
        >
          <Search size={18} />
        </button>
      </div>
      <ModeTabs mode="learn" onChange={(m) => m === "practice" && onPractice()} />

      <div className="mt-5 rounded-3xl bg-[var(--accent)] p-5 text-[var(--on-accent)]">
        <p className="text-sm opacity-80">今天</p>
        <p className="mt-1 text-lg font-bold">
          {daily > 0 ? `新字 ${Math.min(learnedToday, daily)} / ${daily}` : "新字已全部學完"}
          {due > 0 && `・待複習 ${due}`}
        </p>
        <div className="mt-4 flex flex-wrap gap-2">
          {due > 0 && (
            <button type="button" onClick={onReview} className="rounded-full bg-[var(--on-accent)] px-4 py-2 font-bold text-[var(--accent)]">
              複習 {due} 個字
            </button>
          )}
          {next && (learnedToday < daily || due === 0) && (
            <button
              type="button"
              onClick={() => onLesson(next.id)}
              className={`rounded-full px-4 py-2 font-bold ${
                due > 0 ? "border border-[var(--on-accent)]" : "bg-[var(--on-accent)] text-[var(--accent)]"
              }`}
            >
              {learnedToday >= daily ? "再學一課" : "學下一課"}：{next.scene} {next.part}
            </button>
          )}
        </div>
      </div>

      <div className="mt-3 grid grid-cols-2 gap-2 text-center text-sm">
        <div className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] p-3">
          <div className="text-xl font-bold">{learned}</div>
          <div className="text-[var(--dim)]">已學過 / {vocab.words.length}</div>
        </div>
        <div className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] p-3">
          <div className="text-xl font-bold">{mastered}</div>
          <div className="text-[var(--dim)]">已熟記</div>
        </div>
      </div>

      <button
        type="button"
        onClick={onMyWords}
        className="mt-3 flex w-full items-center gap-3 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3.5 text-left"
      >
        <span className="flex-1">
          <span className="block font-semibold">我的生字</span>
          <span className="text-sm text-[var(--dim)]">做題時標記的字</span>
        </span>
        <span className="text-sm text-[var(--dim)]">{myWordCount} 個</span>
        <ChevronRight size={18} />
      </button>

      <h2 className="mt-6 mb-2 text-sm font-bold text-[var(--dim)]">課程</h2>
      <div className="space-y-2">
        {scenes.map(([key, lessons]) => {
          const done = lessons.filter((l) => (lessonBest.get(l.id) ?? -1) >= PASS).length;
          const open = openScene === key;
          return (
            <div key={key} className="overflow-hidden rounded-2xl border border-[var(--border)] bg-[var(--surface)]">
              <button type="button" onClick={() => setOpenScene(open ? null : key)} className="flex w-full items-center gap-3 px-4 py-3.5 text-left">
                <span className="flex-1 font-semibold">{key}</span>
                <span className="text-sm text-[var(--dim)]">
                  {done} / {lessons.length} 課
                </span>
                <ChevronRight size={18} className={`transition-transform ${open ? "rotate-90" : ""}`} />
              </button>
              {open && (
                <div className="border-t border-[var(--border)]">
                  {lessons.map((l) => {
                    const best = lessonBest.get(l.id);
                    return (
                      <button
                        key={l.id}
                        type="button"
                        onClick={() => onLesson(l.id)}
                        className="flex w-full items-center gap-3 px-4 py-3 text-left text-sm hover:bg-[var(--surface-alt)]"
                      >
                        <span className="w-12 font-semibold">第 {l.part} 課</span>
                        <span className="flex-1 truncate text-[var(--dim)]">{l.words.slice(0, 4).join("、")}…</span>
                        {best !== undefined && (
                          <span className={best >= PASS ? "text-[var(--green)]" : "text-[var(--amber)]"}>{best >= PASS ? "完成" : `${best}%`}</span>
                        )}
                      </button>
                    );
                  })}
                </div>
              )}
            </div>
          );
        })}
      </div>

      <h2 className="mt-6 mb-2 text-sm font-bold text-[var(--dim)]">發音設定</h2>
      <div className="flex flex-wrap gap-2 text-sm">
        {(
          [
            ["us", "美式發音"],
            ["uk", "英式發音"],
          ] as const
        ).map(([a, label]) => (
          <button
            key={a}
            type="button"
            aria-pressed={accent === a}
            onClick={() => onAccent(a)}
            className={`rounded-full border px-3.5 py-1.5 ${accent === a ? "border-[var(--accent)] font-bold" : "border-[var(--border)] text-[var(--dim)]"}`}
          >
            {label}
          </button>
        ))}
        {(
          [
            ["kk", "KK 音標"],
            ["ipa", "國際音標"],
          ] as const
        ).map(([p, label]) => (
          <button
            key={p}
            type="button"
            aria-pressed={phonetic === p}
            onClick={() => onPhonetic(p)}
            className={`rounded-full border px-3.5 py-1.5 ${phonetic === p ? "border-[var(--accent)] font-bold" : "border-[var(--border)] text-[var(--dim)]"}`}
          >
            {label}
          </button>
        ))}
      </div>
      {!canSpeak() && <p className="mt-2 text-sm text-[var(--amber)]">這個瀏覽器不支援語音播放，換成 Safari 或 Chrome 就能聽發音。</p>}
    </div>
  );
}

function LessonScreen({
  lesson,
  words,
  all,
  near,
  accent,
  phonetic,
  onBack,
  onFinish,
  onNext,
}: {
  lesson: VocabLesson;
  words: VocabWord[];
  all: VocabWord[];
  near: string[][];
  accent: Accent;
  phonetic: Phonetic;
  onBack: () => void;
  onFinish: (missed: Set<string>, score: number) => void;
  onNext: () => void;
}) {
  const [stage, setStage] = useState<"cards" | "quiz" | "done">("cards");
  const [i, setI] = useState(0);
  const [quiz, setQuiz] = useState<QuizItem[]>([]);
  const [result, setResult] = useState<{ score: number; missed: string[] } | null>(null);
  const word = words[i];
  useEffect(() => {
    if (stage === "cards" && word) speak(word.w, accent);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [i, stage]);
  const title = `${lesson.scene} 第 ${lesson.part} 課`;

  if (stage === "quiz") {
    return (
      <div className="mx-auto w-full max-w-3xl px-4 pb-10">
        <Header title={title} onBack={onBack} />
        <QuizRun
          items={quiz}
          accent={accent}
          onDone={(missed, score) => {
            setResult({ score, missed: [...missed] });
            setStage("done");
            onFinish(missed, score);
          }}
        />
      </div>
    );
  }
  if (stage === "done" && result) {
    const pass = result.score >= PASS;
    return (
      <div className="mx-auto w-full max-w-3xl px-4 pb-10">
        <Header title={title} onBack={onBack} />
        <div className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-6 text-center">
          <p className="text-4xl font-bold">{result.score}%</p>
          <p className="mt-2 text-[var(--dim)]">{pass ? "這一課完成了，學過的字會排進複習。" : `要 ${PASS}% 才算完成，再看一次卡片後重測。`}</p>
          {result.missed.length > 0 && <p className="mt-3 text-sm">答錯的字今天會再出現在複習：{result.missed.join("、")}</p>}
        </div>
        <div className="mt-4 grid gap-2">
          {pass ? (
            <button type="button" onClick={onNext} className="rounded-full bg-[var(--accent)] py-3 font-bold text-[var(--on-accent)]">
              學下一課
            </button>
          ) : (
            <button
              type="button"
              onClick={() => {
                setI(0);
                setStage("cards");
              }}
              className="flex items-center justify-center gap-2 rounded-full bg-[var(--accent)] py-3 font-bold text-[var(--on-accent)]"
            >
              <RotateCcw size={17} /> 再看一次卡片
            </button>
          )}
          <button type="button" onClick={onBack} className="rounded-full border border-[var(--border)] py-3 font-semibold">
            回學習首頁
          </button>
        </div>
      </div>
    );
  }
  if (!word) return null;
  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <Header title={title} onBack={onBack} right={<span className="text-sm text-[var(--dim)]">{i + 1} / {words.length}</span>} />
      <WordCard word={word} accent={accent} phonetic={phonetic} />
      <div className="mt-4 flex gap-2">
        <button
          type="button"
          disabled={i === 0}
          onClick={() => setI(i - 1)}
          className="flex h-12 w-12 items-center justify-center rounded-full border border-[var(--border)] bg-[var(--surface)] disabled:opacity-40"
          aria-label="上一個"
        >
          <ChevronLeft size={20} />
        </button>
        {i + 1 < words.length ? (
          <button type="button" onClick={() => setI(i + 1)} className="flex-1 rounded-full bg-[var(--accent)] font-bold text-[var(--on-accent)]">
            下一個
          </button>
        ) : (
          <button
            type="button"
            onClick={() => {
              setQuiz(buildQuiz(words, all, near));
              setStage("quiz");
            }}
            className="flex-1 rounded-full bg-[var(--accent)] font-bold text-[var(--on-accent)]"
          >
            開始小測驗
          </button>
        )}
      </div>
    </div>
  );
}

function SearchScreen({
  vocab,
  states,
  onBack,
  onOpen,
}: {
  vocab: VocabData;
  states: Map<string, WordState>;
  onBack: () => void;
  onOpen: (word: string) => void;
}) {
  const [q, setQ] = useState("");
  const query = q.trim().toLowerCase();
  const hits = query
    ? vocab.words.filter(
        (w) =>
          w.w.toLowerCase().includes(query) ||
          w.zh.includes(q.trim()) ||
          w.forms.some((f) => f.w.toLowerCase().includes(query)),
      )
    : vocab.words.filter((w) => (states.get(w.w)?.box ?? 0) > 0);
  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <Header title="查單字" onBack={onBack} />
      <input
        autoFocus
        value={q}
        onChange={(e) => setQ(e.target.value)}
        placeholder="輸入英文或中文"
        className="w-full rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3"
      />
      <p className="mt-3 text-sm text-[var(--dim)]">{query ? `找到 ${hits.length} 個` : `已學過的字（${hits.length}）`}</p>
      <ul className="mt-2 divide-y divide-[var(--border)] rounded-2xl border border-[var(--border)] bg-[var(--surface)]">
        {hits.slice(0, 100).map((w) => (
          <li key={w.w}>
            <button type="button" onClick={() => onOpen(w.w)} className="flex w-full items-baseline gap-2 px-4 py-3 text-left">
              <span className="font-semibold">{w.w}</span>
              <span className="text-xs text-[var(--dim)]">{w.pos}</span>
              <span className="flex-1 truncate text-sm">{w.zh}</span>
            </button>
          </li>
        ))}
      </ul>
    </div>
  );
}
