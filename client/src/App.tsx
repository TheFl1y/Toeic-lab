import { useEffect, useMemo, useRef, useState, type ReactNode } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import {
  BarChart3,
  BookOpen,
  CalendarDays,
  Check,
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  CircleHelp,
  Flag,
  Layers,
  Library,
  ListChecks,
  MoreHorizontal,
  Pause,
  Play,
  RotateCcw,
  Search,
  SlidersHorizontal,
  Star,
  Target,
  Timer,
  Trash2,
  TrendingDown,
  TrendingUp,
  Trophy,
  Volume2,
  X,
  FileText,
  Home,
  Plus,
} from "lucide-react";
import {
  CartesianGrid,
  Line,
  LineChart,
  ResponsiveContainer,
  Tooltip,
  XAxis,
  YAxis,
} from "recharts";
import { ApiError, api, savePassword, type ApiResponse } from "./api";
import { LearnApp, ModeTabs } from "./Learn";
import {
  CATEGORY_LABELS,
  LISTENING_QUESTIONS,
  PART5_QUESTIONS,
  QUESTIONS,
  QUESTION_BY_ID,
  READING_QUESTIONS,
  SCENE_LABELS,
  applyMedia,
  familyForWord,
  familyText,
  initBank,
  isBankLoaded,
  type BankPayload,
  questionGroups,
  sceneCounts,
  sceneOf,
  type CardKind,
  type Category,
  type Question,
  type Scene,
  type WordFamily,
} from "./bank";
import {
  DIFFICULTY_LABELS,
  GRADE_LABELS,
  computeEstimate,
  difficultyOf,
  gradeAnswer,
  paceBaseline,
  pickFixedSet,
  type Estimate,
  type EventLike,
  type Grade,
} from "./adaptive";
import {
  CAUSE_LABELS,
  PHASE_INFO,
  TRAP_LABELS,
  belongsInWrongBook,
  causeFor,
  causeStats,
  goalNudge,
  guessCalibration,
  recentTopicMissCounts,
  targetGap,
  type Cause,
  type CauseVerdict,
  buildEngine,
  buildRetrySet,
  buildSmartSet,
  changeStats,
  dailyPlan,
  masteryCounts,
  orderGroupsByScene,
  reasonForDue,
  replayStates,
  selectionContext,
  timeOfDay,
  weakTopicList,
  weeklyTrend,
  type Engine,
  type PlannedItem,
} from "./mastery";

type Progress = ApiResponse<typeof api, "getProgress">;
type Stat = Progress["stats"][number];
type Card = Progress["cards"][number];
type Settings = Progress["settings"];
type Mode = "practice" | "exam";
type PoolKind = "smart" | Category | "wrong" | "fav";

const LETTERS = ["A", "B", "C", "D"];
const KIND_LABELS: Record<CardKind, string> = {
  vocab: "單字卡",
  phrase: "片語卡",
  grammar: "文法卡",
};

/** Listening/reading key points are saved as vocabulary cards. */
function cardKindFor(q: Question): CardKind {
  return q.category === "phrase" ? "phrase" : q.category === "grammar" ? "grammar" : "vocab";
}

interface QuizSetup {
  mode: Mode;
  /** Shown in the quiz header and saved as the session category. */
  title: string;
  /** Mock exam size (TOEIC-style full-part paper). */
  mock?: 50 | 200;
  /** Wall-clock limit for timed modes. */
  timeLimitSec: number | null;
  /** Whether the "why this question" line is shown (off in mock exams). */
  showReasons: boolean;
  /** How to rebuild "another set" from the result screen. */
  again: { kind: "today" } | { kind: "custom"; pool: PoolKind; size: number; mode: Mode } | { kind: "mock"; size: 50 | 200 };
}

interface QuizResult {
  setup: QuizSetup;
  items: PlannedItem[];
  answers: (number | null)[];
  /** Active time (hidden / idle excluded) to the final choice. */
  responseMs: (number | null)[];
  /** Active time to the first choice. */
  firstActionMs: (number | null)[];
  firstChoice: (number | null)[];
  answerChanges: number[];
  audioPlays: number[];
  guessed: boolean[];
  explainMs: (number | null)[];
  /** Words looked up in passages (practice mode). */
  lookups: { word: string; questionId: string }[];
  /** Per question: words looked up in its passage before it was answered. */
  lookedUp: string[][];
  durationSec: number;
}

/** Result enriched by the engine at the moment the set is submitted. */
interface GradedResult extends QuizResult {
  grades: Grade[];
  gradeReasons: (string | null)[];
  /** Ids that became mastered with this set. */
  newlyMastered: string[];
  /** Ids that left the wrong book with this set. */
  graduated: string[];
  /** Wrong-book membership after this set. */
  inWrongBook: boolean[];
  cardsAdded: number;
  fatigue: boolean;
  nextSetLength: number;
  /** Engine's (or the user's corrected) reason for each miss. */
  causes: (CauseVerdict | null)[];
  corrected: boolean[];
  /** Server ids of the recorded answers, once saved (for corrections). */
  eventIds: number[] | null;
  token: number;
}

interface CardPayload {
  cardKey: string;
  questionId: string;
  kind: CardKind;
  front: string;
  back: string;
  example: string;
}

type Screen =
  | { name: "home" }
  | { name: "goal"; first: boolean }
  | { name: "custom" }
  | { name: "stats" }
  | { name: "help" }
  | { name: "quiz"; setup: QuizSetup; items: PlannedItem[]; nonce: number }
  | { name: "result"; result: GradedResult }
  | { name: "browse" }
  | { name: "review"; tab: "wrong" | "fav" | "flag" }
  | { name: "cards" }
  | { name: "learn" };

function shuffle<T>(arr: T[]): T[] {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    const tmp = a[i] as T;
    a[i] = a[j] as T;
    a[j] = tmp;
  }
  return a;
}

function fmtTime(sec: number): string {
  const m = Math.floor(sec / 60);
  const s = sec % 60;
  return `${m}:${String(s).padStart(2, "0")}`;
}

function poolLabel(pool: PoolKind): string {
  if (pool === "smart") return "智能推薦";
  if (pool === "wrong") return "錯題本";
  if (pool === "fav") return "收藏題";
  return CATEGORY_LABELS[pool];
}

/** Number of question groups in a pool (a Part 3 conversation, a Part 7
 *  passage set, or a single item). */
function groupCountOf(questions: Question[]): number {
  return questionGroups(questions).length;
}

const GRADE_STYLES: Record<Grade, string> = {
  stable: "bg-[var(--green-bg)] text-[var(--green)]",
  shaky: "bg-[var(--amber-bg)] text-[var(--amber)]",
  guess: "bg-[var(--amber-bg)] text-[var(--amber)]",
  wrong: "bg-[var(--red-bg)] text-[var(--red)]",
};

function GradeBadge({ grade }: { grade: Grade }) {
  return (
    <span className={`inline-flex shrink-0 items-center rounded-md px-2 py-0.5 text-xs font-bold ${GRADE_STYLES[grade]}`}>
      {GRADE_LABELS[grade]}
    </span>
  );
}

/* ---------- 複習卡內容 ---------- */


function filledStem(q: Question): string {
  return q.stem.replace("______", q.options[q.answer] ?? "");
}

/** 單字家族查詢：答案字 → 記憶點首字 → 題幹空格前的動詞（片語題）。 */
function familyForQuestion(q: Question): WordFamily | null {
  const answerText = q.options[q.answer] ?? "";
  const byAnswer = familyForWord(answerText);
  if (byAnswer) return byAnswer;
  const keyHead = q.keyPoint.split(/[\s=+]/)[0] ?? "";
  const byKey = familyForWord(keyHead);
  if (byKey) return byKey;
  const beforeBlank = q.stem.split("______")[0]?.trim().split(/\s+/).pop() ?? "";
  return familyForWord(beforeBlank);
}

/** Part of speech of a word, from its word family when known. */
function posOf(word: string): string {
  const fam = familyForWord(word);
  if (!fam) return "";
  const w = word.toLowerCase();
  if (fam.base.toLowerCase() === w) return fam.basePos;
  return [...fam.forms, ...fam.related].find((f) => f.word.toLowerCase() === w)?.pos ?? "";
}

/** The English phrase inside a listening / reading key point, e.g.
 *  "主旨題聽開頭第一句：booked a conference room" -> "booked a conference room". */
function phraseFromKeyPoint(kp: string): string | null {
  const hits = (kp.match(/[A-Za-z][A-Za-z'’,.\- ]*[A-Za-z.!?]/g) ?? [])
    .map((x) => x.trim())
    .filter((x) => x.split(/\s+/).length >= 2);
  return hits.sort((a, b) => b.length - a.length)[0] ?? null;
}

/** The question sentence of a Part 2 item (first transcript line). */
function part2Question(q: Question): string | null {
  const first = (q.stimulus ?? "").split("\n").map((l) => l.trim()).find(Boolean);
  if (!first) return null;
  return first.replace(/^[^:]{1,40}:\s*/, "");
}

const stripPhrase = (kp: string, phrase: string | null) =>
  (phrase ? kp.replace(phrase, "") : kp).replace(/[：:，,；;\s]+$/u, "").trim();

/**
 * The review card for a question, or null when a card would not be worth
 * reviewing on its own (a Part 1 photo item, or a listening / reading item
 * without an English phrase to learn). The stored text is a plain summary;
 * the review screen renders cards richly from the question (CardFaces).
 */
function buildMainCard(q: Question): CardPayload | null {
  const answerText = q.options[q.answer] ?? "";
  const gloss = q.glosses[q.answer] ?? "";
  const base = { cardKey: `q:${q.id}`, questionId: q.id };
  if (q.category === "vocab") {
    return {
      ...base,
      kind: "vocab",
      front: answerText,
      back: `${posOf(answerText) ? `${posOf(answerText)} ` : ""}${gloss}\n${q.keyPoint}`,
      example: `${filledStem(q)}\n${q.translation}`,
    };
  }
  if (q.category === "phrase") {
    return { ...base, kind: "phrase", front: q.keyPoint, back: `${answerText}：${gloss}`, example: `${filledStem(q)}\n${q.translation}` };
  }
  if (q.category === "grammar") {
    return {
      ...base,
      kind: "grammar",
      front: `${q.topic}｜${q.stem}`,
      back: `(${LETTERS[q.answer]}) ${answerText}\n${q.keyPoint}`,
      example: `${filledStem(q)}\n${q.translation}`,
    };
  }
  if (q.part === 2) {
    const ask = part2Question(q);
    if (!ask) return null;
    return { ...base, kind: "phrase", front: ask, back: `${answerText}${gloss ? `（${gloss}）` : ""}`, example: q.translation };
  }
  const phrase = phraseFromKeyPoint(q.keyPoint);
  if (q.part === 1 || !phrase) return null;
  return { ...base, kind: "phrase", front: phrase, back: `${answerText}${gloss ? `（${gloss}）` : ""}`, example: q.translation };
}

/* ---------- 複習卡畫面（依題目即時產生，舊卡也會用新格式） ---------- */

function Highlight({ text, word }: { text: string; word: string }) {
  if (!word) return <>{text}</>;
  const i = text.toLowerCase().indexOf(word.toLowerCase());
  if (i < 0) return <>{text}</>;
  return (
    <>
      {text.slice(0, i)}
      <b className="rounded bg-[var(--amber-bg)] px-0.5">{text.slice(i, i + word.length)}</b>
      {text.slice(i + word.length)}
    </>
  );
}

function CardSection({ label, children }: { label: string; children: ReactNode }) {
  return (
    <div className="mt-4 first:mt-0">
      <p className="text-xs font-semibold tracking-wide text-[var(--dim)]">{label}</p>
      <div className="mt-1 text-[15px] leading-relaxed">{children}</div>
    </div>
  );
}

function FamilyDetails({ fam }: { fam: WordFamily | null }) {
  if (!fam) return null;
  return (
    <details className="mt-4 rounded-xl border border-[var(--border)] px-4 py-2.5 text-[15px]">
      <summary className="cursor-pointer font-semibold">單字家族：{fam.base}</summary>
      <p className="font-exam mt-2 whitespace-pre-line leading-relaxed">{familyText(fam)}</p>
    </details>
  );
}

function OtherOptions({ q, label }: { q: Question; label: string }) {
  const rows = q.options.map((o, i) => ({ o, g: q.glosses[i] ?? "", i })).filter((r) => r.i !== q.answer);
  return (
    <CardSection label={label}>
      <ul className="space-y-0.5">
        {rows.map((r) => (
          <li key={r.i}>
            <span className="font-exam">{r.o}</span>
            {r.g && <span className="text-[var(--dim)]">　{r.g}</span>}
          </li>
        ))}
      </ul>
    </CardSection>
  );
}

type CardGroup = "vocab" | "phrase" | "grammar" | "lr";
const CARD_GROUP_LABELS: Record<CardGroup, string> = { vocab: "單字", phrase: "片語", grammar: "文法", lr: "聽力・閱讀" };

interface CardView {
  group: CardGroup;
  tag: string;
  title: string;
  prompt: string;
  front: ReactNode;
  back: ReactNode;
}

function cardView(card: Card): CardView {
  const q = card.cardKey.startsWith("q:") ? QUESTION_BY_ID.get(card.questionId) : undefined;
  if (card.cardKey.startsWith("look:") || !q) {
    // Looked-up words and cards whose question is gone: stored text.
    const word = card.front;
    return {
      group: "vocab",
      tag: KIND_LABELS[card.kind],
      title: word,
      prompt: "想想這個字的意思",
      front: (
        <>
          <p className="font-exam text-4xl font-bold">{word}</p>
          {card.example && (
            <p className="font-exam mt-4 text-[17px] leading-relaxed">
              <Highlight text={card.example} word={word} />
            </p>
          )}
        </>
      ),
      back: (
        <>
          <CardSection label="意思">{card.back.split("\n\n")[0]}</CardSection>
          <FamilyDetails fam={familyForWord(word)} />
        </>
      ),
    };
  }
  const answer = q.options[q.answer] ?? "";
  const gloss = q.glosses[q.answer] ?? "";
  const sentence = filledStem(q);
  if (q.category === "vocab") {
    const pos = posOf(answer);
    return {
      group: "vocab",
      tag: "單字",
      title: answer,
      prompt: "想想這個字的意思和詞性",
      front: (
        <>
          <p className="font-exam text-4xl font-bold">{answer}</p>
          <p className="font-exam mt-4 text-[17px] leading-relaxed">
            <Highlight text={sentence} word={answer} />
          </p>
        </>
      ),
      back: (
        <>
          <CardSection label="意思">
            <span className="text-lg font-semibold">{pos && <span className="mr-1.5 text-[var(--dim)]">{pos}</span>}{gloss}</span>
          </CardSection>
          <CardSection label="例句">
            <span className="font-exam"><Highlight text={sentence} word={answer} /></span>
            <span className="block text-[var(--dim)]">{q.translation}</span>
          </CardSection>
          {q.keyPoint && <CardSection label="用法">{q.keyPoint}</CardSection>}
          <OtherOptions q={q} label="其他選項" />
          <FamilyDetails fam={familyForQuestion(q)} />
        </>
      ),
    };
  }
  if (q.category === "phrase") {
    return {
      group: "phrase",
      tag: "片語",
      title: q.keyPoint || answer,
      prompt: "空格要填什麼？想出完整片語和意思",
      front: <p className="font-exam text-2xl font-bold leading-relaxed">{q.stem}</p>,
      back: (
        <>
          <CardSection label="答案">
            <span className="font-exam text-lg font-semibold">{q.keyPoint || answer}</span>
            {gloss && !(q.keyPoint ?? "").includes(gloss) && <span className="block">{gloss}</span>}
          </CardSection>
          <CardSection label="例句">
            <span className="font-exam"><Highlight text={sentence} word={answer} /></span>
            <span className="block text-[var(--dim)]">{q.translation}</span>
          </CardSection>
          <OtherOptions q={q} label="其他選項" />
          <FamilyDetails fam={familyForQuestion(q)} />
        </>
      ),
    };
  }
  if (q.category === "grammar") {
    return {
      group: "grammar",
      tag: `文法・${q.topic}`,
      title: `${q.topic}｜${q.stem}`,
      prompt: "選出答案，並說出規則",
      front: (
        <>
          <p className="font-exam text-xl font-bold leading-relaxed">{q.stem}</p>
          <ul className="font-exam mt-4 space-y-1 text-[17px]">
            {q.options.map((o, i) => (
              <li key={i}>({LETTERS[i]}) {o}</li>
            ))}
          </ul>
        </>
      ),
      back: (
        <>
          <CardSection label="答案">
            <span className="font-exam text-lg font-semibold">({LETTERS[q.answer]}) {answer}</span>
            {gloss && <span className="ml-1.5 text-[var(--dim)]">{gloss}</span>}
          </CardSection>
          <CardSection label="規則">{q.keyPoint}</CardSection>
          <CardSection label="例句">
            <span className="font-exam">{sentence}</span>
            <span className="block text-[var(--dim)]">{q.translation}</span>
          </CardSection>
          <details className="mt-4 text-[15px]">
            <summary className="cursor-pointer text-[var(--dim)]">完整解析</summary>
            <p className="mt-1 leading-relaxed">{q.why}</p>
          </details>
        </>
      ),
    };
  }
  if (q.part === 2 && part2Question(q)) {
    const ask = part2Question(q) ?? "";
    return {
      group: "lr",
      tag: "聽力 Part 2 問答",
      title: ask,
      prompt: "最自然的回應是什麼？",
      front: <p className="font-exam text-2xl font-bold leading-relaxed">{ask}</p>,
      back: (
        <>
          <CardSection label="最佳回應">
            <span className="font-exam text-lg font-semibold">{answer}</span>
            {gloss && <span className="block">{gloss}</span>}
          </CardSection>
          <CardSection label="為什麼">{q.why}</CardSection>
        </>
      ),
    };
  }
  const phrase = phraseFromKeyPoint(q.keyPoint);
  const section = q.category === "listening" ? "聽力" : "閱讀";
  if (phrase) {
    return {
      group: "lr",
      tag: `${section} Part ${q.part ?? ""} 換句話說`,
      title: phrase,
      prompt: "題目選項會怎麼換句話說？",
      front: (
        <>
          <p className="text-sm text-[var(--dim)]">原文說：</p>
          <p className="font-exam mt-1 text-2xl font-bold leading-relaxed">{phrase}</p>
        </>
      ),
      back: (
        <>
          <CardSection label="選項寫成">
            <span className="font-exam text-lg font-semibold">{answer}</span>
            {gloss && <span className="block">{gloss}</span>}
          </CardSection>
          <CardSection label="題目">
            <span className="font-exam">{q.stem}</span>
          </CardSection>
          {stripPhrase(q.keyPoint, phrase) && <CardSection label="解題提示">{stripPhrase(q.keyPoint, phrase)}</CardSection>}
        </>
      ),
    };
  }
  // Older cards from listening / reading items without a phrase.
  return {
    group: "lr",
    tag: `${section} Part ${q.part ?? ""}`,
    title: q.stem,
    prompt: "想想答案的關鍵",
    front: <p className="font-exam text-xl font-bold leading-relaxed">{q.stem}</p>,
    back: (
      <>
        <CardSection label="答案">
          <span className="font-exam text-lg font-semibold">{answer}</span>
          {gloss && <span className="block">{gloss}</span>}
        </CardSection>
        <CardSection label="為什麼">{q.why}</CardSection>
      </>
    ),
  };
}

function isDue(card: Card): boolean {
// Brand-new cards are due immediately, regardless of clock skew
// between the server that stamped dueAt and this device.
return card.reps === 0 || new Date(card.dueAt).getTime() <= Date.now();
}

function dueLabel(card: Card): string {
const due = new Date(card.dueAt);
const now = new Date();
if (isDue(card)) return "現在到期";
const startOfDay = (d: Date) => new Date(d.getFullYear(), d.getMonth(), d.getDate());
const days = Math.round(
(startOfDay(due).getTime() - startOfDay(now).getTime()) / 86400000,
);
if (days <= 0) return "今天到期";
if (days === 1) return "明天到期";
return `${due.toLocaleDateString("zh-TW", { month: "numeric", day: "numeric"})} 到期`;
}

function intervalHint(days: number): string {
if (days < 1) return "10 分鐘後";
if (days < 2) return "約 1 天後";
return `約 ${Math.round(days)} 天後`;
}


/* ---------- 資料庫媒體（音檔／照片） ---------- */

// Audio and photos live in database blob storage. A clip that has not
// been generated yet is synthesized by the backend from the stored
// transcript/settings the first time its group is opened, then served
// from storage afterwards. Requests are de-duplicated per group.
const mediaRequests = new Map<string, Promise<void>>();

function ensureGroupMedia(
  groupId: string | undefined,
  onReady: () => void,
): void {
  if (!groupId) return;
  let pending = mediaRequests.get(groupId);
  if (!pending) {
    pending = (async () => {
      // A still-pending status means the speech service rate-limited
      // generation; wait, then try once more before giving up to the
      // manual retry in the placeholder.
      for (let attempt = 0; attempt < 3; attempt++) {
        try {
          const r = await api.getMedia({ groupIds: [groupId] });
          applyMedia(r.media);
          if (!r.media.some((m) => m.status === "pending")) return;
        } catch {
          mediaRequests.delete(groupId);
          return;
        }
        await new Promise((resolve) => setTimeout(resolve, 12000));
      }
      mediaRequests.delete(groupId);
    })();
    mediaRequests.set(groupId, pending);
  }
  void pending.then(onReady);
}

function retryGroupMedia(
  groupId: string | undefined,
  onReady: () => void,
): void {
  if (groupId) mediaRequests.delete(groupId);
  ensureGroupMedia(groupId, onReady);
}

function questionNeedsMedia(q: Question): boolean {
  return (
    q.category === "listening" &&
    (!q.audio || (q.part === 1 && !q.image))
  );
}

/** Placeholder shown where the player/photo will appear while the
 *  backend generates and stores the media for this group. */
function MediaPlaceholder({
  kind,
  status,
  onRetry,
}: {
  kind: "audio" | "image";
  status: "pending" | "ready" | "failed" | undefined;
  onRetry: () => void;
}) {
  const label = kind === "audio" ? "音檔" : "照片";
  return (
    <div
      role="status"
      className="flex items-center gap-3 rounded-2xl bg-[var(--surface-alt)] px-4 py-4 text-sm text-[var(--dim)]"
    >
      <Volume2 size={18} className="shrink-0" />
      {status === "failed" ? (
        <>
          <span className="flex-1">{label}準備失敗，請檢查網路後再試一次。</span>
          <button
            type="button"
            onClick={onRetry}
            aria-label={`重新準備${label}`}
            className="shrink-0 rounded-full bg-[var(--accent)] px-3.5 py-1.5 text-sm font-bold text-[var(--on-accent)]"
          >
            重試
          </button>
        </>
      ) : (
        <span>{label}準備中…第一次使用需要產生，稍等幾秒。</span>
      )}
    </div>
  );
}

/* ---------- 聽力音檔播放器 ---------- */

function AudioPlayer({
  src,
  label,
  playLimit = null,
  playsUsed = 0,
  onPlayStart,
}: {
  src: string;
  label: string;
  /** Mock exam: max full plays per audio (TOEIC plays each item once). */
  playLimit?: number | null;
  playsUsed?: number;
  onPlayStart?: () => void;
}) {
  const audioRef = useRef<HTMLAudioElement | null>(null);
  const [playing, setPlaying] = useState(false);
  const [progress, setProgress] = useState(0);
  const [duration, setDuration] = useState(0);
  const [current, setCurrent] = useState(0);
  const [ended, setEnded] = useState(false);

  const limitReached =
    playLimit !== null && playsUsed >= playLimit && !playing && (ended || current === 0);

  const toggle = () => {
    const audio = audioRef.current;
    if (!audio) return;
    if (playing) {
      audio.pause();
      return;
    }
    if (limitReached) return;
    if (ended || audio.currentTime === 0) onPlayStart?.();
    setEnded(false);
    void audio.play();
  };

  return (
    <div className="flex items-center gap-3 rounded-2xl bg-[var(--surface-alt)] px-3 py-3">
      <audio
        ref={audioRef}
        src={src}
        preload="metadata"
        onPlay={() => setPlaying(true)}
        onPause={() => setPlaying(false)}
        onEnded={() => {
          setPlaying(false);
          setEnded(true);
          setProgress(1);
        }}
        onLoadedMetadata={(e) => setDuration(e.currentTarget.duration || 0)}
        onTimeUpdate={(e) => {
          const a = e.currentTarget;
          setCurrent(a.currentTime);
          if (a.duration > 0) setProgress(a.currentTime / a.duration);
        }}
      />
      <button
        type="button"
        onClick={toggle}
        disabled={limitReached}
        aria-label={
          limitReached
            ? `${label}已達播放次數上限`
            : playing
              ? `暫停${label}`
              : `播放${label}`
        }
        className={`flex h-12 w-12 shrink-0 items-center justify-center rounded-full text-white ${
          limitReached ? "bg-[var(--dim)] opacity-60" : "bg-[var(--red)]"
        }`}
      >
        {playing ? <Pause size={22} /> : <Play size={22} className="ml-0.5" />}
      </button>
      <div className="min-w-0 flex-1">
        <p className="flex items-center gap-1.5 text-sm font-semibold">
          <Volume2 size={15} className="shrink-0" />
          <span className="truncate">{label}</span>
          {playLimit !== null && (
            <span className="shrink-0 text-xs font-normal text-[var(--dim)]">
              已播放 {playsUsed}/{playLimit} 次
            </span>
          )}
        </p>
        <div
          className="mt-1.5 h-2 overflow-hidden rounded-full bg-[var(--surface)]"
          role="progressbar"
          aria-valuenow={Math.round(progress * 100)}
          aria-valuemin={0}
          aria-valuemax={100}
          aria-label={`${label}播放進度`}
        >
          <div
            className="h-full rounded-full bg-[var(--red)] transition-[width] duration-200"
            style={{ width: `${progress * 100}%` }}
          />
        </div>
        <p className="mt-1 text-xs text-[var(--dim)]">
          {limitReached
            ? "模擬考每段音檔最多播放 2 次（正式多益只播 1 次）"
            : `${fmtTime(Math.floor(current))} / ${duration ? fmtTime(Math.round(duration)) : "--:--"}`}
        </p>
      </div>
    </div>
  );
}

/* ---------- 文章查字 ---------- */

// Built-in glossary: every single-word option in the bank with its gloss,
// plus word families (base, forms, related words). Covers the vocabulary
// the bank itself teaches; other words say so honestly.
let GLOSS_INDEX: Map<string, { gloss: string; pos: string }> | null = null;

function glossFor(word: string): { gloss: string; pos: string } | null {
  if (!GLOSS_INDEX) {
    GLOSS_INDEX = new Map();
    for (const q of QUESTIONS) {
      q.options.forEach((o, i) => {
        const w = o.trim().toLowerCase();
        const g = (q.glosses[i] ?? "").trim();
        if (/^[a-z][a-z-]*$/.test(w) && g && !GLOSS_INDEX?.has(w)) GLOSS_INDEX?.set(w, { gloss: g, pos: "" });
      });
    }
  }
  const w = word.toLowerCase();
  const fam = familyForWord(w);
  if (fam) {
    if (fam.base.toLowerCase() === w) return { gloss: fam.baseGloss, pos: fam.basePos };
    const f = [...fam.forms, ...fam.related].find((x) => x.word.toLowerCase() === w);
    if (f) return { gloss: f.gloss, pos: f.pos };
  }
  return GLOSS_INDEX.get(w) ?? (fam ? { gloss: `${fam.base}（${fam.baseGloss}）的變化形`, pos: "" } : null);
}

function lookupCard(word: string, q: Question, sentence: string): CardPayload {
  const g = glossFor(word);
  const fam = familyForWord(word);
  const back = `${g ? `${g.pos ? `${g.pos} ` : ""}${g.gloss}` : "（題庫內沒有這個字的解釋，複習時可自行查詢）"}${fam ? `\n\n${familyText(fam)}` : ""}`;
  return {
    cardKey: `look:${word.toLowerCase()}`,
    questionId: q.id,
    kind: "vocab",
    front: word,
    back,
    example: sentence,
  };
}

/** Reading passage with the current Part 6 blank(s) highlighted. With
 *  onLookup, every word can be tapped to see its meaning and save it. */
function StimulusBox({
  question,
  highlightBlanks,
  onLookup,
  cardKeys,
  onAddCards,
}: {
  question: Question;
  highlightBlanks?: number[];
  onLookup?: (word: string) => void;
  cardKeys?: Set<string>;
  onAddCards?: (cards: CardPayload[]) => void;
}) {
  const q = question;
  const [picked, setPicked] = useState<{ word: string; sentence: string } | null>(null);
  if (!q.stimulus) return null;
  const parts = q.stimulus.split(/(\(\d\) ______)/g);
  const sentenceAround = (text: string, idx: number) => {
    const startIdx = Math.max(text.lastIndexOf(".", idx), text.lastIndexOf("\n", idx)) + 1;
    const ends = [text.indexOf(".", idx), text.indexOf("\n", idx)].filter((x) => x >= 0);
    const endIdx = ends.length ? Math.min(...ends) + 1 : text.length;
    return text.slice(startIdx, endIdx).trim();
  };
  const renderText = (text: string, key: number) => {
    if (!onLookup) return <span key={key}>{text}</span>;
    const tokens = text.split(/([A-Za-z][A-Za-z'-]*)/g);
    let offset = 0;
    return (
      <span key={key}>
        {tokens.map((t, j) => {
          const at = offset;
          offset += t.length;
          if (!/^[A-Za-z]/.test(t)) return <span key={j}>{t}</span>;
          const active = picked?.word.toLowerCase() === t.toLowerCase();
          return (
            <span
              key={j}
              role="button"
              tabIndex={-1}
              onClick={() => {
                const word = t.replace(/'s$/, "");
                setPicked({ word, sentence: sentenceAround(text, at) });
                onLookup(word);
              }}
              className={active ? "rounded bg-[var(--amber-bg)] text-[var(--amber)]" : "cursor-pointer"}
            >
              {t}
            </span>
          );
        })}
      </span>
    );
  };
  const g = picked ? glossFor(picked.word) : null;
  const card = picked ? lookupCard(picked.word, q, picked.sentence) : null;
  const saved = card ? (cardKeys?.has(card.cardKey) ?? false) : false;
  return (
    <div className="rounded-2xl bg-[var(--surface-alt)] px-4 py-3">
      {q.stimulusTitle && (
        <p className="mb-2 inline-flex items-center gap-1.5 text-xs font-bold text-[var(--dim)]">
          <FileText size={13} /> {q.stimulusTitle}
          {onLookup && <span className="font-normal">・點單字可查意思</span>}
        </p>
      )}
      <div className="font-exam max-h-[58dvh] overflow-y-auto whitespace-pre-line text-[15px] leading-relaxed md:max-h-[70dvh]">
        {parts.map((part, i) => {
          const m = part.match(/^\((\d)\) ______$/);
          if (m) {
            const isCurrent = highlightBlanks
              ? highlightBlanks.includes(Number(m[1]))
              : Number(m[1]) === q.blankIndex;
            return (
              <span
                key={i}
                className={
                  isCurrent
                    ? "rounded bg-[var(--red)] px-1 font-bold text-white"
                    : "rounded bg-[var(--surface)] px-1 font-semibold"
                }
              >
                ({m[1]}) ______
              </span>
            );
          }
          return renderText(part, i);
        })}
      </div>
      {picked && card && (
        <div role="status" className="mt-3 flex flex-wrap items-center gap-x-3 gap-y-2 rounded-xl bg-[var(--surface)] px-3 py-2.5">
          <span className="font-exam text-lg font-bold">{picked.word}</span>
          <span className="text-sm">{g ? `${g.pos ? `${g.pos} ` : ""}${g.gloss}` : "題庫內沒有這個字的解釋"}</span>
          <span className="ml-auto flex gap-2">
            {onAddCards && (
              <button
                type="button"
                disabled={saved}
                onClick={() => onAddCards([card])}
                className={`rounded-full px-3 py-1.5 text-sm font-semibold ${saved ? "text-[var(--green)]" : "bg-[var(--accent)] text-[var(--on-accent)]"}`}
              >
                {saved ? "已在單字卡" : "加入單字卡"}
              </button>
            )}
            <button type="button" aria-label="關閉查字" onClick={() => setPicked(null)} className="px-1.5">
              <X size={16} />
            </button>
          </span>
        </div>
      )}
    </div>
  );
}

/** Printed graphic for Part 3/4 graphic questions: shown before answering,
 *  combined with what is heard (current-format TOEIC item type). */
function GraphicBox({ question }: { question: Question }) {
  const q = question;
  if (!q.graphic) return null;
  const lines = q.graphic.split("\n").filter((l) => l.trim().length > 0);
  return (
    <div className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3">
      <p className="mb-2 inline-flex items-center gap-1.5 text-xs font-bold text-[var(--dim)]">
        <FileText size={13} /> {q.graphicTitle ?? "圖表（作答時對照音檔）"}
      </p>
      <div className="overflow-x-auto">
        <table className="w-full border-collapse text-sm">
          <tbody>
            {lines.map((line, i) => {
              const cells = line.split("|").map((c) => c.trim());
              return (
                <tr key={i} className={i === 0 ? "bg-[var(--surface-alt)] font-bold" : ""}>
                  {cells.map((cell, j) => (
                    <td key={j} className="border border-[var(--border)] px-2.5 py-1.5">
                      <span className="font-exam">{cell}</span>
                    </td>
                  ))}
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>
    </div>
  );
}

/* ---------- 詳解區塊 ---------- */

function Explanation({
  question,
  userAnswer,
  cardKeys,
  onAddCards,
  onRemoveCard,
  flagged,
  onToggleFlag,
  hideAudio = false,
  hideStimulus = false,
}: {
  question: Question;
  userAnswer?: number | null;
  cardKeys: Set<string>;
  onAddCards: (cards: CardPayload[]) => void;
  onRemoveCard?: (cardKey: string) => void;
  flagged?: boolean;
  onToggleFlag?: (q: Question, flagged: boolean) => void;
  hideAudio?: boolean;
  hideStimulus?: boolean;
}) {
  const q = question;
  const [, setMediaVersion] = useState(0);
  useEffect(() => {
    if (questionNeedsMedia(q)) {
      ensureGroupMedia(q.groupId, () => setMediaVersion((v) => v + 1));
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [q.id, q.audio, q.image]);
  const mainCard = buildMainCard(q);
  const inDeck = mainCard ? cardKeys.has(mainCard.cardKey) : false;
  return (
    <div className="mt-4 space-y-4 border-t border-[var(--border)] pt-4">
      <div className="flex flex-wrap items-center gap-x-3 gap-y-2">
        <span className="text-sm font-semibold text-[var(--green)]">
          正確答案 ({LETTERS[q.answer]}){" "}
          <span className="font-exam text-base">{q.options[q.answer]}</span>
        </span>
        <span className="text-sm text-[var(--dim)]">{q.glosses[q.answer]}</span>
        {userAnswer !== undefined && userAnswer !== null && userAnswer !== q.answer && (
          <span className="text-sm font-semibold text-[var(--red)]">
            你的答案 ({LETTERS[userAnswer]}) {q.options[userAnswer]}
          </span>
        )}
        {userAnswer === null && (
          <span className="text-sm font-semibold text-[var(--red)]">未作答</span>
        )}
      </div>

      {q.image ? (
        <PhotoImg src={q.image} className="mx-auto max-h-[360px] w-full rounded-2xl object-contain" />
      ) : q.part === 1 ? (
        <MediaPlaceholder kind="image" status={q.imageStatus} onRetry={() => retryGroupMedia(q.groupId, () => setMediaVersion((v) => v + 1))} />
      ) : null}
      {q.audio && !hideAudio ? (
        <AudioPlayer src={q.audio} label="聽力音檔" />
      ) : q.category === "listening" && !hideAudio ? (
        q.audioStatus === "failed" ? (
          <TtsPlayer question={q} />
        ) : (
          <MediaPlaceholder kind="audio" status={q.audioStatus} onRetry={() => retryGroupMedia(q.groupId, () => setMediaVersion((v) => v + 1))} />
        )
      ) : null}
      {q.graphic && !hideStimulus && <GraphicBox question={q} />}
      {q.stimulus && !hideStimulus && <StimulusBox question={q} />}

      <div>
        <p className="text-xs font-semibold tracking-wide text-[var(--dim)]">中文翻譯</p>
        <p className="mt-1 text-[15px] leading-relaxed">{q.translation}</p>
      </div>

      <div>
        <p className="text-xs font-semibold tracking-wide text-[var(--dim)]">詳解</p>
        <p className="mt-1 text-[15px] leading-relaxed">{q.why}</p>
      </div>

      <ul className="space-y-1.5">
        {q.options.map((opt, i) => {
          const isAnswer = i === q.answer;
          const isUser = userAnswer === i;
          return (
            <li
              key={i}
              className={`flex flex-wrap items-center gap-x-2 gap-y-0.5 rounded-lg px-3 py-2 text-sm ${
                isAnswer ? "bg-[var(--green-bg)]" : isUser ? "bg-[var(--red-bg)]" : "bg-[var(--surface-alt)]"
              }`}
            >
              <span className="font-bold">({LETTERS[i]})</span>
              <span className="font-exam">{opt}</span>
              <span className="text-[var(--dim)]">{q.glosses[i]}</span>
              {isAnswer && <Check size={15} className="text-[var(--green)]" />}
              {!isAnswer && isUser && <X size={15} className="text-[var(--red)]" />}
            </li>
          );
        })}
      </ul>

      <div className="rounded-xl bg-[var(--amber-bg)] px-4 py-3">
        <p className="text-xs font-semibold tracking-wide text-[var(--amber)]">記憶點</p>
        <p className="font-exam mt-1 text-[15px] font-semibold">{q.keyPoint}</p>
      </div>

      <WordFamilyBox question={q} />

      <div className="flex flex-wrap items-center gap-2">
        {mainCard && (
        <button
          type="button"
          aria-label={inDeck ? `從複習卡移除這題重點` : `把這題重點加入${KIND_LABELS[cardKindFor(q)]}`}
          onClick={() =>
            inDeck ? onRemoveCard?.(mainCard.cardKey) : onAddCards([mainCard])
          }
          disabled={inDeck && !onRemoveCard}
          className={`inline-flex items-center gap-1.5 rounded-full px-3.5 py-2 text-sm font-semibold ${
            inDeck
              ? "bg-[var(--green-bg)] text-[var(--green)]"
              : "border border-[var(--border)] bg-[var(--surface)]"
          }`}
        >
          {inDeck ? <Check size={15} /> : <Plus size={15} />}
          {inDeck ? (onRemoveCard ? "已在複習卡（點一下移除）" : "已在複習卡") : "加入複習卡"}
        </button>
        )}
        {onToggleFlag && (
          <button
            type="button"
            aria-pressed={flagged ?? false}
            onClick={() => onToggleFlag(q, !(flagged ?? false))}
            className={`ml-auto inline-flex items-center gap-1.5 rounded-full px-3 py-2 text-sm ${
              flagged ? "bg-[var(--red-bg)] font-semibold text-[var(--red)]" : "text-[var(--dim)]"
            }`}
          >
            <Flag size={14} /> {flagged ? "已標記有問題" : "這題有問題？"}
          </button>
        )}
      </div>
    </div>
  );
}



/* ---------- 單字家族（原型／變形／相關字） ---------- */

function WordFamilyBox({ question }: { question: Question }) {
const q = question;
const fam = familyForQuestion(q);
// 詞形變化題：選項同字根時列出詞形對照（serve/serving/served/service）
const singleWords = q.options.filter((o) => /^[A-Za-z][A-Za-z-]*$/.test(o.trim()));
let commonPrefix = "";
if (singleWords.length >= 3) {
const first = (singleWords[0] ?? "").toLowerCase();
let n = first.length;
for (const w of singleWords.slice(1)) {
const lw = w.toLowerCase();
let i = 0;
while (i < n && i < lw.length && first[i] === lw[i]) i++;
n = i;
}
if (n >= 4) commonPrefix = first.slice(0, n);
}
if (!fam && !commonPrefix) return null;
const posGuess = (w: string): string => {
const lw = w.toLowerCase();
if (lw.endsWith("ly")) return "adv.";
if (lw.endsWith("ing")) return "V-ing";
if (lw.endsWith("ed")) return "V-ed";
if (/(tion|sion|ness|ment|ity|ance|ence)$/.test(lw)) return "n.";
if (/(ous|ive|ful|less|able|ible|al)$/.test(lw)) return "adj.";
return "";
};
return (
<div className="rounded-xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3">
<p className="inline-flex items-center gap-1.5 text-xs font-semibold tracking-wide text-[var(--dim)]">
<Layers size={13} /> 單字家族・原型／變形／相關單字
</p>
{fam && (
<div className="mt-2 space-y-2 text-[15px] leading-relaxed">
<p>
<span className="text-sm text-[var(--dim)]">原型 </span>
<span className="font-exam text-lg font-bold">{fam.base}</span>
<span className="ml-2 text-sm">{fam.basePos} {fam.baseGloss}</span>
</p>
{fam.forms.length > 0 && (
<p>
<span className="text-sm font-semibold text-[var(--dim)]">變形　</span>
{fam.forms.map((f, i) => (
<span key={f.word}>
{i > 0 && <span className="text-[var(--dim)]">；</span>}
<span className="font-exam font-semibold">{f.word}</span>{" "}
<span className="text-sm text-[var(--dim)]">{f.pos}</span> {f.gloss}
</span>
))}
</p>
)}
{fam.related.length > 0 && (
<p>
<span className="text-sm font-semibold text-[var(--dim)]">相關　</span>
{fam.related.map((f, i) => (
<span key={f.word}>
{i > 0 && <span className="text-[var(--dim)]">；</span>}
<span className="font-exam font-semibold">{f.word}</span>{" "}
<span className="text-sm text-[var(--dim)]">{f.pos}</span> {f.gloss}
</span>
))}
</p>
)}
{fam.collocations.length > 0 && (
<p>
<span className="text-sm font-semibold text-[var(--dim)]">搭配　</span>
<span className="font-exam">{fam.collocations.join("；")}</span>
</p>
)}
</div>
)}
{commonPrefix && (
<p className="mt-2 text-[15px] leading-relaxed">
<span className="text-sm font-semibold text-[var(--dim)]">本題詞形對照　</span>
{q.options.map((opt, i) => (
<span key={opt}>
{i > 0 && <span className="text-[var(--dim)]">；</span>}
<span className={`font-exam ${i === q.answer ? "font-bold text-[var(--green)]" : ""}`}>{opt}</span>
{posGuess(opt) && <span className="text-sm text-[var(--dim)]"> {posGuess(opt)}</span>}{" "}
{q.glosses[i]}
</span>
))}
</p>
)}
</div>
);
}


/* ---------- 題目列（題庫瀏覽／錯題本共用） ---------- */

/* ---------- 題目列（題庫瀏覽／錯題本共用） ---------- */

function QuestionRow({
question,
stat,
cardKeys,
onAddCards,
onToggleFavorite,
}: {
question: Question;
stat?: Stat;
cardKeys: Set<string>;
onAddCards: (cards: CardPayload[]) => void;
onToggleFavorite: (q: Question, fav: boolean) => void;
}) {
const [open, setOpen] = useState(false);
const q = question;
return (
<div className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3">
<button
type="button"
className="flex w-full items-start gap-3 text-left"
aria-expanded={open}
aria-label={`${q.id} ${q.stem}`}
onClick={() => setOpen((v) =>!v)}
>
<span className="mt-0.5 shrink-0 rounded-md bg-[var(--surface-alt)] px-2 py-0.5 text-xs font-bold">
{q.id}
</span>
<span className="min-w-0 flex-1">
<span className="font-exam block text-[15px] leading-snug">{q.stem}</span>
<span className="mt-1 block text-xs text-[var(--dim)]">
{q.groupLabel ? `${q.groupLabel}・` : ""}{CATEGORY_LABELS[q.category]}・{q.topic}・{SCENE_LABELS[sceneOf(q)]}・Lv{difficultyOf(q).level}{" "}
{difficultyOf(q).label}
{stat && stat.seen > 0 && (
<>
{" "}・答對 {stat.correct}／答錯 {stat.wrong}
</>
)}
</span>
</span>
<ChevronDown
size={18}
className={`mt-1 shrink-0 text-[var(--dim)] transition-transform ${open? "rotate-180": ""}`}
/>
</button>
{open && (
<div>
<div className="mt-3 flex items-center justify-between">
<span className="text-sm text-[var(--dim)]">答案與詳解</span>
<button
type="button"
aria-label={stat?.favorite? `取消收藏 ${q.id}`: `收藏 ${q.id}`}
className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] px-3 py-1 text-sm"
onClick={() => onToggleFavorite(q,!(stat?.favorite?? false))}
>
<Star
size={15}
className={stat?.favorite? "fill-[var(--amber)] text-[var(--amber)]": ""}
/>
{stat?.favorite? "已收藏": "收藏"}
</button>
</div>
<Explanation question={q} cardKeys={cardKeys} onAddCards={onAddCards} />
</div>
)}
</div>
);
}


/* ---------- 首頁 ---------- */

function TrendIcon({ trend }: { trend: Estimate["trend"] }) {
  if (trend === "up") return <TrendingUp size={16} className="text-[var(--green)]" aria-label="進步中" />;
  if (trend === "down") return <TrendingDown size={16} className="text-[var(--red)]" aria-label="近期下滑" />;
  return null;
}

function HomeScreen({
  progress,
  estimate,
  engine,
  onStartToday,
  onCards,
  onReview,
  onCustom,
  onMock,
  onBrowse,
  onStats,
  onGoal,
  onHelp,
  onReset,
  onNudge,
  onLearn,
}: {
  onLearn: () => void;
  progress: Progress | undefined;
  estimate: Estimate;
  engine: Engine;
  onNudge: (minutes: number | null) => void;
  onStartToday: () => void;
  onCards: () => void;
  onReview: (tab: "wrong" | "fav") => void;
  onCustom: () => void;
  onMock: (size: 50 | 200) => void;
  onBrowse: () => void;
  onStats: () => void;
  onGoal: () => void;
  onHelp: () => void;
  onReset: () => void;
}) {
  const [menuOpen, setMenuOpen] = useState(false);
  const [confirmReset, setConfirmReset] = useState(false);
  const settings = progress?.settings;
  const events = progress?.events ?? [];
  const stats = progress?.stats ?? [];
  const cards = progress?.cards ?? [];
  const dueCards = cards.filter(isDue).length;
  const wrongCount = stats.filter((s) => s.inWrongBook).length;
  const favCount = stats.filter((s) => s.favorite).length;
  const plan = dailyPlan(engine, events, {
    dailyMinutes: settings?.dailyMinutes ?? null,
    examDate: settings?.examDate ?? null,
  });
  const counts = masteryCounts(engine);
  const showScore = estimate.score !== null && estimate.confidence !== "診斷中";
  const gap = showScore ? targetGap(estimate, settings?.targetScore ?? null) : null;
  const nudge = goalNudge(
    events,
    { dailyMinutes: settings?.dailyMinutes ?? null, goalNudgeAt: settings?.goalNudgeAt ?? null },
    engine.now,
  );
  const recentMock = (progress?.sessions ?? []).some(
    (s) => s.category.includes("模擬考") && engine.now.getTime() - new Date(s.createdAt).getTime() < 7 * 86400000,
  );
  const suggestMock = (plan.phase === "consolidate" || plan.phase === "sprint") && !recentMock;
  const pct = Math.min(100, Math.round((plan.doneToday / plan.targetQuestions) * 100));

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <div className="flex items-center gap-2 pt-5">
        <h1 className="text-xl font-bold">多益練習</h1>
        <div className="relative ml-auto">
          <button
            type="button"
            aria-label="更多選項"
            aria-expanded={menuOpen}
            onClick={() => setMenuOpen((v) => !v)}
            className="flex h-10 w-10 items-center justify-center rounded-full border border-[var(--border)] bg-[var(--surface)]"
          >
            <MoreHorizontal size={20} />
          </button>
          {menuOpen && (
            <div className="absolute right-0 z-20 mt-2 w-52 overflow-hidden rounded-2xl border border-[var(--border)] bg-[var(--surface)] shadow-lg">
              {(
                [
                  [BarChart3, "詳細數據", onStats],
                  [Target, "目標設定", onGoal],
                  [CircleHelp, "系統怎麼運作", onHelp],
                ] as const
              ).map(([Icon, label, fn]) => (
                <button
                  key={label}
                  type="button"
                  onClick={() => {
                    setMenuOpen(false);
                    fn();
                  }}
                  className="flex w-full items-center gap-2.5 px-4 py-3 text-left text-sm hover:bg-[var(--surface-alt)]"
                >
                  <Icon size={17} /> {label}
                </button>
              ))}
              <button
                type="button"
                onClick={() => setConfirmReset(true)}
                className="flex w-full items-center gap-2.5 border-t border-[var(--border)] px-4 py-3 text-left text-sm text-[var(--red)]"
              >
                <Trash2 size={17} /> 重置學習進度
              </button>
            </div>
          )}
        </div>
      </div>

      <ModeTabs mode="practice" onChange={(m) => m === "learn" && onLearn()} />

      {confirmReset && (
        <div role="alertdialog" className="mt-3 rounded-2xl bg-[var(--red-bg)] px-4 py-3 text-sm">
          <p className="font-semibold text-[var(--red)]">確定清除所有作答紀錄、錯題本和複習卡？目標設定會保留。</p>
          <div className="mt-2 flex gap-2">
            <button
              type="button"
              className="rounded-full bg-[var(--red)] px-4 py-1.5 font-semibold text-white"
              onClick={() => {
                onReset();
                setConfirmReset(false);
                setMenuOpen(false);
              }}
            >
              確定清除
            </button>
            <button
              type="button"
              className="rounded-full border border-[var(--border)] bg-[var(--surface)] px-4 py-1.5"
              onClick={() => setConfirmReset(false)}
            >
              取消
            </button>
          </div>
        </div>
      )}

      {/* 狀態列：倒數、目標、預估 */}
      <button
        type="button"
        onClick={showScore ? onStats : onGoal}
        className="mt-3 flex w-full flex-wrap items-center gap-x-3 gap-y-1 text-left text-sm text-[var(--dim)]"
      >
        {plan.daysLeft !== null && plan.daysLeft >= 0 ? (
          <span className="inline-flex items-center gap-1 font-semibold text-[var(--text)]">
            <CalendarDays size={15} /> 距離考試 {plan.daysLeft} 天
          </span>
        ) : (
          <span className="inline-flex items-center gap-1 underline">
            <CalendarDays size={15} /> 設定考試日期
          </span>
        )}
        {settings?.targetScore ? <span>目標 {settings.targetScore}</span> : null}
        {showScore ? (
          <span className="inline-flex items-center gap-1">
            預估 <b className="text-[var(--text)]">{estimate.rangeLow}–{estimate.rangeHigh}</b>
            <TrendIcon trend={estimate.trend} />
          </span>
        ) : (
          <span>多做幾組後顯示預估分數</span>
        )}
      </button>

      {(plan.phase !== "none" || gap) && (
        <div className="mt-2 space-y-0.5 text-sm">
          {plan.phase !== "none" && (
            <p>
              <b>{PHASE_INFO[plan.phase].label}</b>・{PHASE_INFO[plan.phase].note}
            </p>
          )}
          {gap && (
            <p className="text-[var(--dim)]">
              {gap.gap > 0
                ? `離目標 ${gap.target} 還差約 ${Math.round(gap.gap / 5) * 5} 分${
                    gap.focus ? `，主要差在${gap.focus === "listening" ? "聽力" : "閱讀"}，題組會多排一些` : ""
                  }`
                : `預估已達目標 ${gap.target}，保持手感就好`}
            </p>
          )}
        </div>
      )}

      {nudge && (
        <div className="mt-3 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3 text-sm">
          <p>
            {nudge.direction === "lower"
              ? `最近一週平均每天做 ${nudge.avgPerDay} 題，比目標少不少。要把每天的時間調成 ${nudge.suggestMinutes} 分鐘嗎？`
              : `最近一週平均每天做 ${nudge.avgPerDay} 題，超過目標很多。要把每天的時間調成 ${nudge.suggestMinutes} 分鐘嗎？`}
          </p>
          <div className="mt-2 flex gap-2">
            <button type="button" onClick={() => onNudge(nudge.suggestMinutes)} className="rounded-full bg-[var(--accent)] px-4 py-1.5 font-semibold text-[var(--on-accent)]">
              好，調整
            </button>
            <button type="button" onClick={() => onNudge(null)} className="rounded-full border border-[var(--border)] px-4 py-1.5">
              維持不變
            </button>
          </div>
        </div>
      )}

      {/* 今日任務 */}
      <section className="mt-4 rounded-3xl bg-[var(--accent)] px-5 py-5 text-[var(--on-accent)]">
        <div className="flex items-baseline gap-2">
          <h2 className="text-lg font-bold">今日任務</h2>
          <span className="ml-auto text-sm opacity-85">
            {plan.doneToday} / {plan.targetQuestions} 題
          </span>
        </div>
        <div className="mt-2 h-2 overflow-hidden rounded-full bg-white/15" role="progressbar" aria-valuenow={pct} aria-valuemin={0} aria-valuemax={100} aria-label="今日進度">
          <div className="h-full rounded-full bg-[var(--red)]" style={{ width: `${pct}%` }} />
        </div>

        {dueCards > 0 && (
          <button
            type="button"
            onClick={onCards}
            className="mt-4 flex w-full items-center gap-3 rounded-2xl bg-white/10 px-4 py-3 text-left"
          >
            <Layers size={20} className="shrink-0" />
            <span className="flex-1">
              <span className="block font-semibold">先複習 {dueCards} 張到期的卡片</span>
              <span className="block text-xs opacity-80">約 {Math.max(1, Math.round(dueCards / 6))} 分鐘</span>
            </span>
            <ChevronRight size={18} />
          </button>
        )}

        <button
          type="button"
          onClick={onStartToday}
          className="mt-3 flex w-full items-center justify-center gap-2 rounded-2xl bg-[var(--red)] px-4 py-4 text-lg font-bold text-white"
        >
          <Play size={20} />
          {plan.complete ? "今日已完成，想再練一組" : plan.doneToday > 0 ? "繼續今日題組" : "開始今日題組"}
        </button>
        <p className="mt-2 text-center text-xs opacity-80">
          {plan.complete
            ? "今天的量已經達標，多練的題目一樣會被記錄。"
            : plan.warmup
              ? `隔了 ${plan.breakDays} 天，這組先暖身，約 ${plan.nextSetSize} 題`
              : `這組約 ${plan.nextSetSize} 題${counts.due > 0 ? `，含到期複習` : ""}`}
        </p>
        {suggestMock && (
          <button
            type="button"
            onClick={() => onMock(200)}
            className="mt-3 flex w-full items-center justify-center gap-1 rounded-2xl bg-white/10 px-4 py-2.5 text-sm font-semibold"
          >
            這週還沒做完整模擬考，找時間做一次 <ChevronRight size={16} />
          </button>
        )}
      </section>

      {/* 錯題、收藏 */}
      <div className="mt-3 grid grid-cols-2 gap-2">
        <button
          type="button"
          onClick={() => onReview("wrong")}
          className="flex items-center justify-between rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3"
        >
          <span className="font-semibold">錯題本</span>
          <span className="text-sm text-[var(--dim)]">{wrongCount} 題</span>
        </button>
        <button
          type="button"
          onClick={onCards}
          className="flex items-center justify-between rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3"
        >
          <span className="font-semibold">複習卡</span>
          <span className="text-sm text-[var(--dim)]">{dueCards > 0 ? `${dueCards} 張到期` : `${cards.length} 張`}</span>
        </button>
      </div>

      {/* 其他入口 */}
      <h2 className="mt-6 text-sm font-semibold text-[var(--dim)]">其他練習</h2>
      <div className="mt-2 grid grid-cols-2 gap-2">
        {(
          [
            [SlidersHorizontal, "自訂練習", "選範圍與題數", onCustom],
            [Timer, "模擬考 50 題", "40 分鐘・Part 1–7", () => onMock(50)],
            [Trophy, "完整模擬考", "200 題・120 分鐘", () => onMock(200)],
            [Library, "題庫", favCount > 0 ? `含收藏 ${favCount} 題` : "瀏覽與搜尋", onBrowse],
          ] as const
        ).map(([Icon, label, sub, fn]) => (
          <button
            key={label}
            type="button"
            onClick={fn}
            className="flex items-start gap-3 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3 text-left"
          >
            <Icon size={20} className="mt-0.5 shrink-0" />
            <span>
              <span className="block font-semibold">{label}</span>
              <span className="block text-xs text-[var(--dim)]">{sub}</span>
            </span>
          </button>
        ))}
      </div>
    </div>
  );
}

/* ---------- 目標設定 ---------- */

function GoalScreen({
  settings,
  first,
  onSave,
  onBack,
}: {
  settings: Settings | undefined;
  first: boolean;
  onSave: (s: { targetScore: number | null; examDate: string | null; dailyMinutes: number }) => void;
  onBack: () => void;
}) {
  const [target, setTarget] = useState<number | null>(settings?.targetScore ?? null);
  const [date, setDate] = useState(settings?.examDate ?? "");
  const [minutes, setMinutes] = useState(settings?.dailyMinutes ?? 20);
  const targets = [500, 600, 700, 750, 800, 850, 900, 950];
  return (
    <div className="mx-auto w-full max-w-xl px-4 pb-10">
      <div className="flex items-center gap-2 pt-4">
        {!first && (
          <button type="button" onClick={onBack} className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3 py-1.5 text-sm">
            <ChevronLeft size={15} /> 首頁
          </button>
        )}
        <h1 className="text-lg font-bold">{first ? "先設定你的目標" : "目標設定"}</h1>
      </div>
      {first && (
        <p className="mt-2 text-sm text-[var(--dim)]">系統會依照考試日期和每天能讀的時間，幫你排好每天該做的量。</p>
      )}

      <h2 className="mt-6 font-semibold">目標分數</h2>
      <div className="mt-2 grid grid-cols-4 gap-2">
        {targets.map((t) => (
          <button
            key={t}
            type="button"
            aria-pressed={target === t}
            onClick={() => setTarget(t)}
            className={`rounded-xl px-2 py-2.5 font-semibold ${target === t ? "bg-[var(--accent)] text-[var(--on-accent)]" : "border border-[var(--border)] bg-[var(--surface)]"}`}
          >
            {t}
          </button>
        ))}
      </div>

      <h2 className="mt-6 font-semibold">考試日期</h2>
      <input
        type="date"
        aria-label="考試日期"
        value={date}
        onChange={(e) => setDate(e.target.value)}
        className="mt-2 w-full rounded-xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3"
      />
      <p className="mt-1 text-xs text-[var(--dim)]">還沒報名可以先空著。</p>

      <h2 className="mt-6 font-semibold">每天大約能讀多久</h2>
      <div className="mt-2 grid grid-cols-5 gap-2">
        {[10, 20, 30, 45, 60].map((m) => (
          <button
            key={m}
            type="button"
            aria-pressed={minutes === m}
            onClick={() => setMinutes(m)}
            className={`rounded-xl px-2 py-2.5 font-semibold ${minutes === m ? "bg-[var(--accent)] text-[var(--on-accent)]" : "border border-[var(--border)] bg-[var(--surface)]"}`}
          >
            {m} 分
          </button>
        ))}
      </div>

      <button
        type="button"
        onClick={() => onSave({ targetScore: target, examDate: date || null, dailyMinutes: minutes })}
        className="mt-8 w-full rounded-2xl bg-[var(--red)] px-4 py-4 text-lg font-bold text-white"
      >
        {first ? "開始" : "儲存"}
      </button>
      {first && (
        <button type="button" onClick={() => onSave({ targetScore: null, examDate: null, dailyMinutes: 20 })} className="mt-2 w-full py-2 text-sm text-[var(--dim)]">
          先跳過
        </button>
      )}
    </div>
  );
}

/* ---------- 自訂練習 ---------- */

function CustomScreen({
  statsById,
  onStart,
  onBack,
}: {
  statsById: Map<string, Stat>;
  onStart: (pool: PoolKind, size: number, mode: Mode) => void;
  onBack: () => void;
}) {
  const [pool, setPool] = useState<PoolKind>("smart");
  const [mode, setMode] = useState<Mode>("practice");
  const [size, setSize] = useState(20);
  const wrongCount = QUESTIONS.filter((q) => statsById.get(q.id)?.inWrongBook).length;
  const favCount = QUESTIONS.filter((q) => statsById.get(q.id)?.favorite).length;
  const pools: [PoolKind, string, string][] = [
    ["smart", "智能推薦", "全部題型，依弱點配題"],
    ["vocab", "單字", "Part 5"],
    ["phrase", "片語", "Part 5"],
    ["grammar", "文法", "Part 5"],
    ["listening", "聽力", "Part 1–4"],
    ["reading", "閱讀", "Part 6–7"],
    ["wrong", "錯題本", `${wrongCount} 題`],
    ["fav", "收藏題", `${favCount} 題`],
  ];
  const sizes = pool === "listening" ? [9, 15, 24] : pool === "reading" ? [8, 16, 24] : [10, 20, 30];
  const chosenSize = sizes.includes(size) ? size : (sizes[1] ?? 20);
  const disabled = (pool === "wrong" && wrongCount === 0) || (pool === "fav" && favCount === 0);
  return (
    <div className="mx-auto w-full max-w-xl px-4 pb-10">
      <div className="flex items-center gap-2 pt-4">
        <button type="button" onClick={onBack} className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3 py-1.5 text-sm">
          <ChevronLeft size={15} /> 首頁
        </button>
        <h1 className="text-lg font-bold">自訂練習</h1>
      </div>

      <h2 className="mt-5 font-semibold">範圍</h2>
      <div className="mt-2 grid grid-cols-2 gap-2">
        {pools.map(([value, label, sub]) => (
          <button
            key={value}
            type="button"
            aria-pressed={pool === value}
            onClick={() => setPool(value)}
            className={`rounded-xl px-3 py-2.5 text-left ${pool === value ? "bg-[var(--accent)] text-[var(--on-accent)]" : "border border-[var(--border)] bg-[var(--surface)]"}`}
          >
            <span className="block font-semibold">{label}</span>
            <span className="block text-xs opacity-75">{sub}</span>
          </button>
        ))}
      </div>

      <h2 className="mt-5 font-semibold">題數</h2>
      <div className="mt-2 grid grid-cols-3 gap-2">
        {sizes.map((n) => (
          <button
            key={n}
            type="button"
            aria-pressed={chosenSize === n}
            onClick={() => setSize(n)}
            className={`rounded-xl px-2 py-2.5 font-semibold ${chosenSize === n ? "bg-[var(--accent)] text-[var(--on-accent)]" : "border border-[var(--border)] bg-[var(--surface)]"}`}
          >
            約 {n} 題
          </button>
        ))}
      </div>

      <h2 className="mt-5 font-semibold">方式</h2>
      <div className="mt-2 grid grid-cols-2 gap-2">
        {(
          [
            ["practice", "練習", "每題（組）作答後看詳解"],
            ["exam", "限時測驗", "計時作答，交卷後看詳解"],
          ] as const
        ).map(([value, label, sub]) => (
          <button
            key={value}
            type="button"
            aria-pressed={mode === value}
            onClick={() => setMode(value)}
            className={`rounded-xl px-3 py-2.5 text-left ${mode === value ? "bg-[var(--accent)] text-[var(--on-accent)]" : "border border-[var(--border)] bg-[var(--surface)]"}`}
          >
            <span className="block font-semibold">{label}</span>
            <span className="block text-xs opacity-75">{sub}</span>
          </button>
        ))}
      </div>

      <button
        type="button"
        disabled={disabled}
        onClick={() => onStart(pool, chosenSize, mode)}
        className="mt-8 flex w-full items-center justify-center gap-2 rounded-2xl bg-[var(--red)] px-4 py-4 text-lg font-bold text-white disabled:opacity-40"
      >
        <Play size={20} /> 開始
      </button>
    </div>
  );
}


/* ---------- 作答畫面（題組一起顯示、答案一起送出） ---------- */

interface QuizBlock {
  key: string;
  indices: number[];
}

/** Consecutive questions sharing a groupId form one block shown together. */
function blocksOf(questions: Question[]): QuizBlock[] {
  const blocks: QuizBlock[] = [];
  questions.forEach((q, i) => {
    const prev = blocks[blocks.length - 1];
    const prevFirst =
      prev && prev.indices[0] !== undefined ? questions[prev.indices[0]] : undefined;
    if (q.groupId && prev && prevFirst?.groupId === q.groupId) {
      prev.indices.push(i);
    } else {
      blocks.push({ key: q.groupId ?? q.id, indices: [i] });
    }
  });
  return blocks;
}


/** Idle threshold per part: past this long without any input (or audio
 *  playing), the clock stops counting toward the answer time. */
function idleLimitMs(q: Question | undefined): number {
  const part = q?.part ?? 5;
  if (part === 7) return 180000;
  if (part === 6 || part === 3 || part === 4) return 120000;
  return 75000;
}

function QuizScreen({
  setup,
  items,
  statsById,
  cardKeys,
  showListeningIntro,
  onListeningIntroSeen,
  onAddCards,
  onRemoveCard,
  onToggleFavorite,
  onToggleFlag,
  onFinish,
  onQuit,
}: {
  setup: QuizSetup;
  items: PlannedItem[];
  statsById: Map<string, Stat>;
  cardKeys: Set<string>;
  showListeningIntro: boolean;
  onListeningIntroSeen: () => void;
  onAddCards: (cards: CardPayload[]) => void;
  onRemoveCard: (cardKey: string) => void;
  onToggleFavorite: (q: Question, fav: boolean) => void;
  onToggleFlag: (q: Question, flagged: boolean) => void;
  onFinish: (result: QuizResult) => void;
  onQuit: () => void;
}) {
  const selected = useMemo(() => items.map((i) => i.q), [items]);
  const n = selected.length;
  const isPractice = setup.mode === "practice";
  const [currentBlock, setCurrentBlock] = useState(0);
  const [answers, setAnswers] = useState<(number | null)[]>(() => Array(n).fill(null) as null[]);
  const [revealed, setRevealed] = useState<boolean[]>(() => Array(n).fill(false) as boolean[]);
  const [responseMs, setResponseMs] = useState<(number | null)[]>(() => Array(n).fill(null) as null[]);
  const [firstActionMs, setFirstActionMs] = useState<(number | null)[]>(() => Array(n).fill(null) as null[]);
  const [firstChoice, setFirstChoice] = useState<(number | null)[]>(() => Array(n).fill(null) as null[]);
  const [answerChanges, setAnswerChanges] = useState<number[]>(() => Array(n).fill(0) as number[]);
  const [guessed, setGuessed] = useState<boolean[]>(() => Array(n).fill(false) as boolean[]);
  const [explainMs, setExplainMs] = useState<(number | null)[]>(() => Array(n).fill(null) as null[]);
  const [lookups, setLookups] = useState<{ word: string; questionId: string; block: string; before: boolean }[]>([]);
  const [elapsed, setElapsed] = useState(0);
  const [audioPlays, setAudioPlays] = useState<Record<string, number>>({});
  const [confirmQuit, setConfirmQuit] = useState(false);
  const [confirmSubmit, setConfirmSubmit] = useState(false);
  const finishedRef = useRef(false);
  const startRef = useRef(Date.now());
  const sectionRef = useRef<HTMLElement | null>(null);

  // Active clock: advances only while the page is visible and the user is
  // actually engaged (input, scrolling or audio playing within the idle
  // limit). Answer times use it, so stepping away for a message never
  // looks like hesitation.
  const activeRef = useRef(0);
  const lastTickRef = useRef(Date.now());
  const lastInputRef = useRef(Date.now());
  const idleRef = useRef(75000);
  // Mark for incremental per-question timing inside a block.
  const markRef = useRef(0);
  // When the current block's explanations were revealed (active clock).
  const revealAtRef = useRef<number | null>(null);

  const blocks = useMemo(() => blocksOf(selected), [selected]);
  const block = blocks[currentBlock] ?? blocks[0] ?? { key: "empty", indices: [] };
  const firstIndex = block.indices[0] ?? 0;
  const firstQ = selected[firstIndex] as Question;
  const blockSize = block.indices.length;
  const isGroup = blockSize > 1;
  const answeredCount = answers.filter((a) => a !== null).length;
  const blockAnswered = block.indices.filter((i) => answers[i] !== null).length;
  const blockRevealed = isPractice && block.indices.every((i) => revealed[i]);
  const blockCorrect = block.indices.filter((i) => answers[i] === selected[i]?.answer).length;
  const isLast = currentBlock === blocks.length - 1;
  const unanswered = n - answeredCount;
  const remaining = setup.timeLimitSec === null ? null : Math.max(0, setup.timeLimitSec - elapsed);
  const playLimit = setup.mock === 200 ? 1 : setup.mock === 50 ? 2 : null;

  useEffect(() => {
    const touch = () => {
      lastInputRef.current = Date.now();
    };
    const opts = { capture: true, passive: true } as const;
    const evts = ["pointerdown", "keydown", "scroll", "touchstart", "wheel", "timeupdate"];
    for (const e of evts) document.addEventListener(e, touch, opts);
    const t = setInterval(() => {
      const now = Date.now();
      const delta = now - lastTickRef.current;
      lastTickRef.current = now;
      if (document.visibilityState === "visible" && now - lastInputRef.current < idleRef.current) {
        activeRef.current += delta;
      }
      setElapsed(Math.floor((now - startRef.current) / 1000));
    }, 250);
    return () => {
      clearInterval(t);
      for (const e of evts) document.removeEventListener(e, touch, opts);
    };
  }, []);

  /** Explanation time for the current block, split across its questions. */
  const closeExplanation = (base: (number | null)[]): (number | null)[] => {
    if (!isPractice || revealAtRef.current === null) return base;
    const dwell = activeRef.current - revealAtRef.current;
    revealAtRef.current = null;
    const next = [...base];
    for (const i of block.indices) {
      if (revealed[i] && next[i] === null) next[i] = Math.round(dwell / blockSize);
    }
    return next;
  };

  const finish = (finalAnswers: (number | null)[]) => {
    if (finishedRef.current) return;
    finishedRef.current = true;
    const ex = closeExplanation(explainMs);
    onFinish({
      setup,
      items,
      answers: finalAnswers,
      responseMs,
      firstActionMs,
      firstChoice,
      answerChanges,
      audioPlays: selected.map((qq) => audioPlays[qq.groupId ?? qq.id] ?? 0),
      guessed,
      explainMs: ex,
      lookups: lookups.map((l) => ({ word: l.word, questionId: l.questionId })),
      lookedUp: selected.map((_, i) => {
        const key = blocks.find((b) => b.indices.includes(i))?.key;
        return [...new Set(lookups.filter((l) => l.block === key && l.before).map((l) => l.word))];
      }),
      durationSec: Math.round((Date.now() - startRef.current) / 1000),
    });
  };

  useEffect(() => {
    if (remaining === 0) finish(answers);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [remaining]);

  useEffect(() => {
    markRef.current = activeRef.current;
    lastInputRef.current = Date.now();
    idleRef.current = idleLimitMs(firstQ);
    window.scrollTo({ top: 0 });
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [currentBlock]);

  // Media from blob storage: generate on first use, prefetch the next group.
  const [, setMediaVersion] = useState(0);
  useEffect(() => {
    if (questionNeedsMedia(firstQ)) {
      ensureGroupMedia(firstQ.groupId, () => setMediaVersion((v) => v + 1));
    }
    const nextBlock = blocks[currentBlock + 1];
    const nextQ = nextBlock ? selected[nextBlock.indices[0] ?? 0] : undefined;
    if (nextQ && questionNeedsMedia(nextQ)) {
      ensureGroupMedia(nextQ.groupId, () => setMediaVersion((v) => v + 1));
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [currentBlock, firstQ.id, firstQ.audio, firstQ.image]);

  const introShown = showListeningIntro && (firstQ.part === 1 || firstQ.part === 2);
  useEffect(() => {
    if (introShown) onListeningIntroSeen();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [introShown]);

  const reveal = (indices: number[]) => {
    setRevealed((prev) => {
      const next = [...prev];
      for (const i of indices) next[i] = true;
      return next;
    });
    revealAtRef.current = activeRef.current;
  };

  const choose = (qIndex: number, optIdx: number) => {
    if (isPractice && revealed[qIndex]) return;
    const prevAnswer = answers[qIndex] ?? null;
    if (prevAnswer === optIdx) return;
    const next = [...answers];
    next[qIndex] = optIdx;
    setAnswers(next);
    const elapsedActive = activeRef.current - markRef.current;
    setResponseMs((prev) => {
      const t = [...prev];
      t[qIndex] = elapsedActive;
      return t;
    });
    if (prevAnswer === null) {
      setFirstActionMs((prev) => {
        const t = [...prev];
        t[qIndex] = elapsedActive;
        return t;
      });
      setFirstChoice((prev) => {
        const t = [...prev];
        t[qIndex] = optIdx;
        return t;
      });
      // The next question in a group is timed from this first answer.
      markRef.current = activeRef.current;
    } else {
      setAnswerChanges((prev) => {
        const c = [...prev];
        c[qIndex] = (c[qIndex] ?? 0) + 1;
        return c;
      });
    }
    if (isPractice && !isGroup) reveal([qIndex]);
    setConfirmSubmit(false);
  };

  const toggleGuess = (qIndex: number) =>
    setGuessed((prev) => {
      const g = [...prev];
      g[qIndex] = !g[qIndex];
      return g;
    });

  const submitBlock = () => {
    if (blockAnswered < blockSize) return;
    reveal(block.indices);
    requestAnimationFrame(() => sectionRef.current?.scrollIntoView({ block: "start" }));
  };

  const goTo = (target: number) => {
    setExplainMs(closeExplanation(explainMs));
    setCurrentBlock(target);
    window.scrollTo({ top: 0 });
  };

  const unitLabel = isGroup ? "組" : "題";
  const lastIndex = block.indices[block.indices.length - 1] ?? firstIndex;
  const reasonFor = (i: number) => (setup.showReasons ? items[i]?.reason : undefined);

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <div className="flex flex-wrap items-center gap-2 pt-4">
        {confirmQuit ? (
          <>
            <span className="text-sm font-semibold">結束這組？還沒交卷的作答不會記錄。</span>
            <button type="button" className="rounded-full bg-[var(--red)] px-3 py-1 text-sm font-semibold text-white" onClick={onQuit}>
              結束
            </button>
            <button type="button" className="rounded-full border border-[var(--border)] px-3 py-1 text-sm" onClick={() => setConfirmQuit(false)}>
              繼續作答
            </button>
          </>
        ) : (
          <>
            <button
              type="button"
              aria-label="結束這組"
              className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3 py-1.5 text-sm"
              onClick={() => setConfirmQuit(true)}
            >
              <X size={15} /> 結束
            </button>
            <span className="truncate text-sm text-[var(--dim)]">{setup.title}</span>
            <span
              className={`ml-auto inline-flex items-center gap-1 rounded-full px-3 py-1.5 text-sm font-semibold ${
                remaining !== null && remaining <= 60 ? "bg-[var(--red-bg)] text-[var(--red)]" : "bg-[var(--surface)]"
              }`}
            >
              <Timer size={15} />
              {remaining !== null ? fmtTime(remaining) : fmtTime(elapsed)}
            </span>
          </>
        )}
      </div>

      <div className="mt-4 flex items-center gap-3">
        <div
          className="h-2 flex-1 overflow-hidden rounded-full bg-[var(--surface-alt)]"
          role="progressbar"
          aria-valuenow={answeredCount}
          aria-valuemin={0}
          aria-valuemax={n}
          aria-label="作答進度"
        >
          <div className="h-full rounded-full bg-[var(--accent)] transition-all" style={{ width: `${(answeredCount / n) * 100}%` }} />
        </div>
        <span className="text-sm font-semibold tabular-nums">
          {firstIndex + 1}
          {isGroup ? `–${lastIndex + 1}` : ""} / {n}
        </span>
      </div>

      <section ref={sectionRef} className="mt-4 scroll-mt-4 rounded-3xl border border-[var(--border)] bg-[var(--surface)] px-5 py-5">
        {isGroup && reasonFor(firstIndex) && (
          <p className="mb-3 text-xs text-[var(--dim)]">為什麼出這組：{reasonFor(firstIndex)}</p>
        )}

        {firstQ.category === "listening" && !firstQ.audio && (
          firstQ.audioStatus === "failed" ? (
            <TtsPlayer
              key={firstQ.groupId ?? firstQ.id}
              question={firstQ}
              playLimit={playLimit}
              playsUsed={audioPlays[firstQ.groupId ?? firstQ.id] ?? 0}
              onPlayStart={() =>
                setAudioPlays((prev) => ({
                  ...prev,
                  [firstQ.groupId ?? firstQ.id]: (prev[firstQ.groupId ?? firstQ.id] ?? 0) + 1,
                }))
              }
            />
          ) : (
            <MediaPlaceholder kind="audio" status={firstQ.audioStatus} onRetry={() => retryGroupMedia(firstQ.groupId, () => setMediaVersion((v) => v + 1))} />
          )
        )}
        {firstQ.audio && (
          <AudioPlayer
            key={firstQ.groupId ?? firstQ.id}
            src={firstQ.audio}
            label={isGroup ? `聽力音檔（本組 ${blockSize} 題）` : "聽力音檔"}
            playLimit={playLimit}
            playsUsed={audioPlays[firstQ.groupId ?? firstQ.id] ?? 0}
            onPlayStart={() =>
              setAudioPlays((prev) => ({
                ...prev,
                [firstQ.groupId ?? firstQ.id]: (prev[firstQ.groupId ?? firstQ.id] ?? 0) + 1,
              }))
            }
          />
        )}
        {firstQ.part === 1 && !firstQ.image && (
          <div className="mt-4">
            <MediaPlaceholder kind="image" status={firstQ.imageStatus} onRetry={() => retryGroupMedia(firstQ.groupId, () => setMediaVersion((v) => v + 1))} />
          </div>
        )}
        {firstQ.image && (
          <div className="mt-4">
            <PhotoImg src={firstQ.image} className="mx-auto max-h-[420px] w-full rounded-2xl object-contain" />
          </div>
        )}
        {firstQ.graphic && (
          <div className="mt-4">
            <GraphicBox question={firstQ} />
          </div>
        )}
        {firstQ.category === "reading" && firstQ.stimulus && (
          <StimulusBox
            question={firstQ}
            highlightBlanks={block.indices.map((i) => selected[i]?.blankIndex).filter((x): x is number => x !== undefined)}
            onLookup={
              isPractice
                ? (word) =>
                    setLookups((prev) => [
                      ...prev,
                      { word, questionId: firstQ.id, block: block.key, before: !blockRevealed },
                    ])
                : undefined
            }
            cardKeys={cardKeys}
            onAddCards={onAddCards}
          />
        )}

        {blockRevealed && isGroup && (
          <div className="mt-4 rounded-2xl bg-[var(--surface-alt)] px-4 py-3">
            <p className={`text-lg font-bold ${blockCorrect === blockSize ? "text-[var(--green)]" : ""}`} role="status">
              本組答對 {blockCorrect} / {blockSize} 題
            </p>
            {firstQ.category === "listening" && firstQ.stimulus && (
              <div className="mt-3">
                <StimulusBox question={firstQ} />
              </div>
            )}
          </div>
        )}

        {block.indices.map((qIndex, posInBlock) => {
          const q = selected[qIndex] as Question;
          const qRevealed = isPractice && (revealed[qIndex] ?? false);
          const stat = statsById.get(q.id);
          const fav = stat?.favorite ?? false;
          const hiddenOptions = (q.part === 1 || q.part === 2) && !qRevealed;
          const verdict =
            qRevealed && answers[qIndex] === q.answer
              ? gradeAnswer(q, {
                  correct: true,
                  responseMs: responseMs[qIndex] ?? null,
                  answerChanges: answerChanges[qIndex] ?? 0,
                  firstChoiceCorrect: firstChoice[qIndex] === null ? null : firstChoice[qIndex] === q.answer,
                  guessed: guessed[qIndex] ?? false,
                  audioPlays: audioPlays[q.groupId ?? q.id] ?? 0,
                  mode: setup.mode,
                  lookedUp: lookups.some((l) => l.block === block.key && l.before),
                  firstInGroup: !!q.groupId && posInBlock === 0,
                })
              : null;
          return (
            <div
              key={q.id}
              className={
                posInBlock === 0
                  ? isGroup || firstQ.audio || firstQ.stimulus
                    ? "mt-5"
                    : ""
                  : "mt-7 border-t border-[var(--border)] pt-5"
              }
            >
              <div className="flex items-start gap-2">
                <div className="min-w-0 flex-1">
                  {isGroup && <span className="text-xs font-bold text-[var(--dim)]">第 {qIndex + 1} 題</span>}
                  {!isGroup && reasonFor(qIndex) && (
                    <p className="text-xs text-[var(--dim)]">為什麼出這題：{reasonFor(qIndex)}</p>
                  )}
                </div>
                <button
                  type="button"
                  aria-label={fav ? "取消收藏" : "收藏"}
                  aria-pressed={fav}
                  className="shrink-0 rounded-full p-1.5"
                  onClick={() => onToggleFavorite(q, !fav)}
                >
                  <Star size={18} className={fav ? "fill-[var(--amber)] text-[var(--amber)]" : "text-[var(--dim)]"} />
                </button>
              </div>

              {hiddenOptions ? (
                <p className="mt-2 text-lg leading-relaxed">
                  {q.part === 1 ? "聽音檔，選出最符合照片的敘述。" : "聽音檔，選出最適合的回應。"}
                  {introShown && (
                    <span className="block text-sm text-[var(--dim)]">
                      和正式多益一樣，選項只會唸出、不會印出來。音檔依序唸 Option A、B、C{q.part === 1 ? "、D" : ""}，中間有停頓。
                    </span>
                  )}
                </p>
              ) : (
                <p className="font-exam mt-2 text-xl leading-relaxed">{q.stem}</p>
              )}

              <div className="mt-5 space-y-2.5">
                {q.options.map((opt, i) => {
                  const selectedOpt = answers[qIndex] === i;
                  let cls = "border-[var(--border)] bg-[var(--surface)]";
                  if (qRevealed) {
                    if (i === q.answer) cls = "border-[var(--green)] bg-[var(--green-bg)]";
                    else if (selectedOpt) cls = "border-[var(--red)] bg-[var(--red-bg)]";
                    else cls = "border-[var(--border)] opacity-70";
                  } else if (selectedOpt) {
                    cls = "border-[var(--accent)] bg-[var(--surface-alt)]";
                  }
                  return (
                    <button
                      key={i}
                      type="button"
                      aria-pressed={selectedOpt}
                      aria-label={hiddenOptions ? `Option ${LETTERS[i]}` : `選項 ${LETTERS[i]} ${opt}`}
                      onClick={() => choose(qIndex, i)}
                      className={`flex w-full items-center gap-3 rounded-2xl border-2 px-4 py-3.5 text-left transition-colors ${cls}`}
                    >
                      <span
                        className={`flex h-8 w-8 shrink-0 items-center justify-center rounded-full text-sm font-bold ${
                          qRevealed && i === q.answer
                            ? "bg-[var(--green)] text-white"
                            : qRevealed && selectedOpt
                              ? "bg-[var(--red)] text-white"
                              : selectedOpt
                                ? "bg-[var(--accent)] text-[var(--on-accent)]"
                                : "bg-[var(--surface-alt)]"
                        }`}
                      >
                        {qRevealed && i === q.answer ? <Check size={16} /> : qRevealed && selectedOpt ? <X size={16} /> : LETTERS[i]}
                      </span>
                      <span className={`font-exam ${opt.length > 40 ? "text-[15px] leading-snug" : "text-lg"}`}>
                        {hiddenOptions ? `Option ${LETTERS[i]}` : opt}
                      </span>
                    </button>
                  );
                })}
              </div>

              {/* 「猜的」：可在作答前後標記，直到離開這題（組） */}
              {!setup.mock && (
                <div className="mt-3 flex justify-end">
                  <button
                    type="button"
                    aria-pressed={guessed[qIndex] ?? false}
                    onClick={() => toggleGuess(qIndex)}
                    className={`rounded-full px-3.5 py-1.5 text-sm font-semibold ${
                      guessed[qIndex]
                        ? "bg-[var(--amber)] text-white"
                        : "border border-[var(--border)] text-[var(--dim)]"
                    }`}
                  >
                    {guessed[qIndex] ? "✓ 這題是猜的" : "猜的"}
                  </button>
                </div>
              )}

              {qRevealed && (
                <>
                  <p
                    className={`mt-3 text-lg font-bold ${answers[qIndex] === q.answer ? "text-[var(--green)]" : "text-[var(--red)]"}`}
                    role="status"
                  >
                    {answers[qIndex] === q.answer ? "答對了" : "答錯了"}
                    {verdict && verdict.grade !== "stable" && (
                      <span className="ml-2 text-sm font-semibold text-[var(--amber)]">
                        但還不熟：{verdict.reason}，之後會再確認
                      </span>
                    )}
                  </p>
                  <Explanation
                    question={q}
                    userAnswer={answers[qIndex] ?? null}
                    cardKeys={cardKeys}
                    onAddCards={onAddCards}
                    onRemoveCard={onRemoveCard}
                    flagged={stat?.flagged ?? false}
                    onToggleFlag={onToggleFlag}
                    hideAudio
                    hideStimulus={isGroup}
                  />
                </>
              )}
            </div>
          );
        })}
      </section>

      <div className="sticky bottom-0 mt-4 flex items-center gap-2 bg-[var(--bg)]/95 py-3 pb-safe backdrop-blur">
        <button
          type="button"
          disabled={currentBlock === 0}
          onClick={() => goTo(Math.max(0, currentBlock - 1))}
          className="inline-flex items-center gap-1 rounded-xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3 font-semibold disabled:opacity-40"
        >
          <ChevronLeft size={18} /> 上一{unitLabel}
        </button>
        {!isPractice ? (
          !isLast ? (
            <button type="button" onClick={() => goTo(currentBlock + 1)} className="inline-flex flex-1 items-center justify-center gap-1 rounded-xl bg-[var(--accent)] px-4 py-3 font-bold text-[var(--on-accent)]">
              下一{unitLabel} <ChevronRight size={18} />
            </button>
          ) : confirmSubmit ? (
            <button type="button" onClick={() => finish(answers)} className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3 font-bold text-white">
              {unanswered > 0 ? `還有 ${unanswered} 題沒答，確定交卷` : "確定交卷"}
            </button>
          ) : (
            <button
              type="button"
              onClick={() => (unanswered > 0 ? setConfirmSubmit(true) : finish(answers))}
              className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3 font-bold text-white"
            >
              <ListChecks size={18} /> 交卷
            </button>
          )
        ) : isGroup && !blockRevealed ? (
          <button
            type="button"
            disabled={blockAnswered < blockSize}
            onClick={submitBlock}
            className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3 font-bold text-white disabled:opacity-40"
          >
            <ListChecks size={18} />
            {blockAnswered < blockSize ? `還有 ${blockSize - blockAnswered} 題沒答` : "送出這組"}
          </button>
        ) : !isLast ? (
          <button
            type="button"
            disabled={!blockRevealed}
            onClick={() => goTo(currentBlock + 1)}
            className="inline-flex flex-1 items-center justify-center gap-1 rounded-xl bg-[var(--accent)] px-4 py-3 font-bold text-[var(--on-accent)] disabled:opacity-40"
          >
            下一{unitLabel} <ChevronRight size={18} />
          </button>
        ) : (
          <button
            type="button"
            disabled={!blockRevealed}
            onClick={() => finish(answers)}
            className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3 font-bold text-white disabled:opacity-40"
          >
            <ListChecks size={18} /> 看結果
          </button>
        )}
      </div>

      {!isPractice && (
        <div className="mt-5 flex flex-wrap gap-1.5" aria-label="題號">
          {selected.map((qq, i) => {
            const inCurrentBlock = block.indices.includes(i);
            return (
              <button
                key={qq.id}
                type="button"
                aria-label={`跳到第 ${i + 1} 題${answers[i] !== null ? "（已作答）" : ""}`}
                aria-current={inCurrentBlock}
                onClick={() => {
                  const target = blocks.findIndex((b) => b.indices.includes(i));
                  if (target >= 0) goTo(target);
                }}
                className={`h-9 w-9 rounded-lg text-sm font-semibold ${
                  inCurrentBlock
                    ? "bg-[var(--accent)] text-[var(--on-accent)]"
                    : answers[i] !== null
                      ? "bg-[var(--surface-alt)]"
                      : "border border-[var(--border)] bg-[var(--surface)] text-[var(--dim)]"
                }`}
              >
                {i + 1}
              </button>
            );
          })}
        </div>
      )}
    </div>
  );
}

/* ---------- 結果 ---------- */

/**
 * Rough TOEIC-style conversion of a section percent-correct to the 5-495
 * scale (anchor points approximating published equating tables).
 */
function mockSectionScore(correct: number, total: number): number {
  if (total === 0) return 5;
  const pct = correct / total;
  const anchors: [number, number][] = [
    [0, 5], [0.25, 120], [0.4, 200], [0.5, 255], [0.6, 310],
    [0.7, 360], [0.8, 405], [0.9, 450], [1, 495],
  ];
  for (let i = 1; i < anchors.length; i++) {
    const [x1, y1] = anchors[i] as [number, number];
    if (pct <= x1) {
      const [x0, y0] = anchors[i - 1] as [number, number];
      const y = y0 + ((y1 - y0) * (pct - x0)) / (x1 - x0);
      return Math.max(5, Math.min(495, Math.round(y / 5) * 5));
    }
  }
  return 495;
}

function ResultScreen({
  result,
  statsById,
  cardKeys,
  onAddCards,
  onRemoveCard,
  onToggleFavorite,
  onToggleFlag,
  onCorrectCause,
  onRetry,
  onAgain,
  onHome,
}: {
  result: GradedResult;
  statsById: Map<string, Stat>;
  cardKeys: Set<string>;
  onAddCards: (cards: CardPayload[]) => void;
  onRemoveCard: (cardKey: string) => void;
  onToggleFavorite: (q: Question, fav: boolean) => void;
  onToggleFlag: (q: Question, flagged: boolean) => void;
  onCorrectCause: (index: number, cause: Cause) => void;
  onRetry: (missed: Question[]) => void;
  onAgain: () => void;
  onHome: () => void;
}) {
  const questions = result.items.map((i) => i.q);
  const [editing, setEditing] = useState<number | null>(null);
  const causeCounts = new Map<Cause, number>();
  for (const c of result.causes) if (c && c.cause !== "unknown") causeCounts.set(c.cause, (causeCounts.get(c.cause) ?? 0) + 1);
  const CAUSE_PLAN: Record<Cause, string> = {
    concept: "之後會多出這個考點的新題",
    vocab: "這些字會在其他題目再出現，重點已加入單字卡",
    trap: "同類陷阱累積幾次後會安排特訓",
    misread: "之後會多練長句，記得讀完整句再選",
    careless: "這些考點你其實會，下次放慢一點",
    time: "下一組可以試試「自訂練習」的限時測驗",
    unknown: "",
  };
  const [filter, setFilter] = useState<"all" | "review">("review");
  const [openIds, setOpenIds] = useState<Set<string>>(
    () => new Set(questions.filter((_, i) => result.grades[i] === "wrong").map((q) => q.id)),
  );
  const total = questions.length;
  const correct = questions.filter((q, i) => result.answers[i] === q.answer).length;
  const pct = Math.round((correct / total) * 100);
  const idxBy = (g: Grade[]) => questions.map((_, i) => i).filter((i) => g.includes(result.grades[i] as Grade));
  const missed = idxBy(["wrong", "guess"]);
  const shaky = idxBy(["shaky"]);
  const notSolid = [...missed, ...shaky].sort((a, b) => a - b);
  const firstShakyReason = shaky.map((i) => result.gradeReasons[i]).find((r) => !!r);

  const shown = questions
    .map((q, i) => ({ q, i }))
    .filter(({ i }) => filter === "all" || result.grades[i] !== "stable");

  const toggleOpen = (id: string) =>
    setOpenIds((prev) => {
      const next = new Set(prev);
      if (next.has(id)) next.delete(id);
      else next.add(id);
      return next;
    });

  const mock = result.setup.mock
    ? (() => {
        const section = (cats: Category[]) => {
          const idx = questions.map((q, i) => ({ q, i })).filter(({ q }) => cats.includes(q.category));
          const c = idx.filter(({ q, i }) => result.answers[i] === q.answer).length;
          return { correct: c, total: idx.length, score: mockSectionScore(c, idx.length) };
        };
        const listening = section(["listening"]);
        const reading = section(["vocab", "phrase", "grammar", "reading"]);
        const parts = [1, 2, 3, 4, 5, 6, 7].map((part) => {
          const idx = questions.map((q, i) => ({ q, i })).filter(({ q }) => (q.part ?? 5) === part);
          const c = idx.filter(({ q, i }) => result.answers[i] === q.answer).length;
          return { part, correct: c, total: idx.length };
        });
        return { listening, reading, parts };
      })()
    : null;

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <section className="mt-6 rounded-3xl bg-[var(--accent)] px-5 py-6 text-center text-[var(--on-accent)]">
        {mock ? (
          <>
            <p className="text-sm opacity-85">模擬考換算分數</p>
            <p className="font-exam mt-1 text-5xl font-bold">{mock.listening.score + mock.reading.score}</p>
            <div className="mx-auto mt-3 grid max-w-sm grid-cols-2 gap-2">
              {(
                [
                  ["聽力", mock.listening],
                  ["閱讀", mock.reading],
                ] as const
              ).map(([label, sec]) => (
                <div key={label} className="rounded-xl bg-white/10 px-2 py-2">
                  <p className="text-xs opacity-80">{label}</p>
                  <p className="font-exam text-2xl font-bold">{sec.score}</p>
                  <p className="text-xs opacity-80">答對 {sec.correct}/{sec.total}</p>
                </div>
              ))}
            </div>
            <div className="mt-3 flex flex-wrap justify-center gap-1.5">
              {mock.parts
                .filter((p) => p.total > 0)
                .map(({ part, correct: c, total: t }) => (
                  <span key={part} className="rounded-full bg-white/10 px-2.5 py-1 text-xs font-semibold">
                    Part {part}：{c}/{t}
                  </span>
                ))}
            </div>
            <p className="mt-3 text-xs opacity-75">依答對率換算，僅供參考</p>
          </>
        ) : (
          <>
            <p className="font-exam text-5xl font-bold">{pct}%</p>
            <p className="mt-1 text-sm opacity-85">
              答對 {correct} / {total} 題・用時 {fmtTime(result.durationSec)}
            </p>
          </>
        )}
      </section>

      {/* 系統安排：講結果與接下來會發生什麼，不講機制 */}
      <section aria-label="接下來的安排" className="mt-4 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-4">
        <h2 className="font-bold">接下來的安排</h2>
        <ul className="mt-2 space-y-2 text-sm leading-relaxed">
          {missed.length > 0 && (
            <li className="flex gap-2">
              <GradeBadge grade="wrong" />
              <span>{missed.length} 題答錯或是猜的，明天會再出現，或換一題同考點的新題。</span>
            </li>
          )}
          {[...causeCounts.entries()].map(([cause, n]) => (
            <li key={cause} className="flex gap-2 pl-1">
              <span className="shrink-0 font-semibold">{CAUSE_LABELS[cause]} {n} 題：</span>
              <span>{CAUSE_PLAN[cause]}</span>
            </li>
          ))}
          {shaky.length > 0 && (
            <li className="flex gap-2">
              <GradeBadge grade="shaky" />
              <span>
                {shaky.length} 題答對但還不熟{firstShakyReason ? `（例如${firstShakyReason}）` : ""}，1–4 天後再確認。
              </span>
            </li>
          )}
          {result.newlyMastered.length > 0 && (
            <li className="flex gap-2">
              <GradeBadge grade="stable" />
              <span>{result.newlyMastered.length} 題答得很穩，之後不會再出，只會偶爾抽查。</span>
            </li>
          )}
          {result.graduated.length > 0 && (
            <li className="flex gap-2">
              <Check size={18} className="shrink-0 text-[var(--green)]" />
              <span>{result.graduated.length} 題錯題已經練熟，移出錯題本。</span>
            </li>
          )}
          {result.cardsAdded > 0 && (
            <li className="flex gap-2">
              <Layers size={18} className="shrink-0" />
              <span>{result.cardsAdded} 題的重點已自動加入複習卡。</span>
            </li>
          )}
          {result.fatigue && (
            <li className="flex gap-2">
              <Timer size={18} className="shrink-0 text-[var(--amber)]" />
              <span>後半段明顯變慢、正確率也下滑。之後每組改為約 {result.nextSetLength} 題。</span>
            </li>
          )}
          {notSolid.length === 0 && result.cardsAdded === 0 && (
            <li>全部答得很穩，這組題目都不需要再複習。</li>
          )}
        </ul>
      </section>

      <div className="mt-4 flex flex-wrap gap-2">
        {notSolid.length > 0 && !result.setup.mock && (
          <button
            type="button"
            onClick={() => onRetry(notSolid.map((i) => questions[i] as Question))}
            className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3 font-bold text-white"
          >
            <RotateCcw size={18} /> 馬上再練（{notSolid.length} 題）
          </button>
        )}
        <button
          type="button"
          onClick={onAgain}
          className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3 font-bold"
        >
          <Play size={18} /> 下一組
        </button>
        <button
          type="button"
          onClick={onHome}
          aria-label="回首頁"
          className="inline-flex items-center justify-center gap-2 rounded-xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3 font-bold"
        >
          <Home size={18} />
        </button>
      </div>
      {notSolid.length > 0 && !result.setup.mock && (
        <p className="mt-1.5 text-center text-xs text-[var(--dim)]">單題會換成同考點的新題，避免只是記住答案。</p>
      )}

      <div className="mt-6 flex items-center gap-2">
        <h2 className="inline-flex items-center gap-2 text-lg font-bold">
          <BookOpen size={19} /> 逐題詳解
        </h2>
        <div className="ml-auto flex rounded-full border border-[var(--border)] bg-[var(--surface)] p-1">
          {(
            [
              ["review", `要複習 ${notSolid.length}`],
              ["all", `全部 ${total}`],
            ] as const
          ).map(([value, label]) => (
            <button
              key={value}
              type="button"
              aria-pressed={filter === value}
              onClick={() => setFilter(value)}
              className={`rounded-full px-3 py-1.5 text-sm font-semibold ${
                filter === value ? "bg-[var(--accent)] text-[var(--on-accent)]" : "text-[var(--dim)]"
              }`}
            >
              {label}
            </button>
          ))}
        </div>
      </div>

      {shown.length === 0 ? (
        <p className="mt-6 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-8 text-center text-[var(--dim)]">
          沒有需要複習的題目。
        </p>
      ) : (
        <div className="mt-3 space-y-2.5">
          {shown.map(({ q, i }) => {
            const grade = result.grades[i] as Grade;
            const open = openIds.has(q.id);
            const stat = statsById.get(q.id);
            const fav = stat?.favorite ?? false;
            const why = result.gradeReasons[i];
            return (
              <div key={q.id} className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3">
                <button
                  type="button"
                  aria-expanded={open}
                  className="flex w-full items-start gap-3 text-left"
                  onClick={() => toggleOpen(q.id)}
                >
                  <GradeBadge grade={grade} />
                  <span className="min-w-0 flex-1">
                    <span className="font-exam block text-[15px] leading-snug">
                      {i + 1}. {q.part === 1 || q.part === 2 ? `Part ${q.part} 聽力` : q.stem}
                    </span>
                    {why && <span className="mt-1 block text-xs text-[var(--dim)]">{why}</span>}
                    {result.causes[i] && (
                      <span className="mt-1 block text-xs">
                        <b>
                          {result.causes[i]?.confidence === "low" && !result.corrected[i] ? "可能是" : ""}
                          {CAUSE_LABELS[result.causes[i]?.cause ?? "unknown"]}
                        </b>
                        {!result.corrected[i] && result.causes[i]?.detail ? `：${result.causes[i]?.detail}` : ""}
                        {result.corrected[i] ? "（已修正）" : ""}
                      </span>
                    )}
                    {grade === "wrong" && (
                      <span className="mt-1 block text-xs text-[var(--dim)]">
                        {result.answers[i] === null
                          ? "沒有作答"
                          : `你選 (${LETTERS[result.answers[i] as number]})，正確是 (${LETTERS[q.answer]})`}
                      </span>
                    )}
                  </span>
                  <ChevronDown size={18} className={`mt-1 shrink-0 text-[var(--dim)] transition-transform ${open ? "rotate-180" : ""}`} />
                </button>
                {result.causes[i] && (
                  <div className="mt-2">
                    {editing === i ? (
                      <div className="flex flex-wrap gap-1.5">
                        {(["concept", "vocab", "trap", "misread", "careless", "time"] as Cause[]).map((c) => (
                          <button
                            key={c}
                            type="button"
                            onClick={() => {
                              onCorrectCause(i, c);
                              setEditing(null);
                            }}
                            className={`rounded-full px-3 py-1.5 text-sm ${
                              result.causes[i]?.cause === c
                                ? "bg-[var(--accent)] font-semibold text-[var(--on-accent)]"
                                : "border border-[var(--border)] bg-[var(--surface)]"
                            }`}
                          >
                            {CAUSE_LABELS[c]}
                          </button>
                        ))}
                        <button type="button" onClick={() => setEditing(null)} className="px-2 text-sm text-[var(--dim)]">
                          取消
                        </button>
                      </div>
                    ) : (
                      <button
                        type="button"
                        disabled={!result.eventIds}
                        onClick={() => setEditing(i)}
                        className="text-xs text-[var(--dim)] underline disabled:no-underline disabled:opacity-60"
                      >
                        {result.eventIds ? "原因不對？點這裡改" : "儲存中…"}
                      </button>
                    )}
                  </div>
                )}
                {open && (
                  <div>
                    <div className="mt-2 flex justify-end">
                      <button
                        type="button"
                        aria-label={fav ? "取消收藏" : "收藏"}
                        className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] px-3 py-1 text-sm"
                        onClick={() => onToggleFavorite(q, !fav)}
                      >
                        <Star size={15} className={fav ? "fill-[var(--amber)] text-[var(--amber)]" : ""} />
                        {fav ? "已收藏" : "收藏"}
                      </button>
                    </div>
                    <Explanation
                      question={q}
                      userAnswer={result.answers[i] ?? null}
                      cardKeys={cardKeys}
                      onAddCards={onAddCards}
                      onRemoveCard={onRemoveCard}
                      flagged={stat?.flagged ?? false}
                      onToggleFlag={onToggleFlag}
                    />
                  </div>
                )}
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}

/* ---------- 題庫瀏覽 ---------- */

function BrowseScreen({
  statsById,
  cardKeys,
  onAddCards,
  onToggleFavorite,
  onBack,
}: {
  statsById: Map<string, Stat>;
  cardKeys: Set<string>;
  onAddCards: (cards: CardPayload[]) => void;
  onToggleFavorite: (q: Question, fav: boolean) => void;
  onBack: () => void;
}) {
  const [query, setQuery] = useState("");
  const [cat, setCat] = useState<"all" | Category>("all");
  const [scene, setScene] = useState<"all" | Scene>("all");
  const [level, setLevel] = useState(0);
  const [shownCount, setShownCount] = useState(30);

  const filtered = useMemo(() => {
    const kw = query.trim().toLowerCase();
    return QUESTIONS.filter((q) => {
      if (cat !== "all" && q.category !== cat) return false;
      if (scene !== "all" && sceneOf(q) !== scene) return false;
      if (level !== 0 && difficultyOf(q).level !== level) return false;
      if (!kw) return true;
      return (
        q.id.toLowerCase().includes(kw) ||
        q.stem.toLowerCase().includes(kw) ||
        q.topic.includes(kw) ||
        q.options.some((o) => o.toLowerCase().includes(kw)) ||
        q.keyPoint.toLowerCase().includes(kw)
      );
    });
  }, [query, cat, scene, level]);

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <div className="flex items-center gap-2 pt-4">
        <button
          type="button"
          onClick={onBack}
          className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3 py-1.5 text-sm"
        >
          <ChevronLeft size={15} /> 首頁
        </button>
        <h1 className="text-lg font-bold">題庫瀏覽</h1>
        <span className="ml-auto text-sm text-[var(--dim)]">
          {cat === "listening" || cat === "reading"
            ? `共 ${groupCountOf(filtered)} 組`
            : `共 ${filtered.length} 題`}
        </span>
      </div>

      <label className="mt-4 flex items-center gap-2 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-1">
        <Search size={18} className="shrink-0 text-[var(--dim)]" />
        <input
          aria-label="搜尋題目"
          value={query}
          onChange={(e) => {
            setQuery(e.target.value);
            setShownCount(30);
          }}
          placeholder="搜尋題目、單字、考點或題號（如 V001、L301、R701）"
          className="w-full bg-transparent py-2.5 text-[15px] outline-none"
        />
        {query && (
          <button type="button" aria-label="清除搜尋" onClick={() => setQuery("")}>
            <X size={16} className="text-[var(--dim)]" />
          </button>
        )}
      </label>

      <div className="mt-3 flex flex-wrap gap-2">
        {(
          [
            ["all", `全部 ${QUESTIONS.length}`],
            ["vocab", `單字 ${QUESTIONS.filter((q) => q.category === "vocab").length}`],
            ["phrase", `片語 ${QUESTIONS.filter((q) => q.category === "phrase").length}`],
            ["grammar", `文法 ${QUESTIONS.filter((q) => q.category === "grammar").length}`],
            ["listening", `聽力 ${groupCountOf(LISTENING_QUESTIONS)} 組`],
            ["reading", `閱讀 ${groupCountOf(READING_QUESTIONS)} 組`],
          ] as const
        ).map(([value, label]) => (
          <button
            key={value}
            type="button"
            aria-pressed={cat === value}
            onClick={() => {
              setCat(value);
              setShownCount(30);
            }}
            className={`min-w-[30%] flex-1 rounded-xl px-2 py-2.5 text-sm font-semibold ${
              cat === value
                ? "bg-[var(--accent)] text-[var(--on-accent)]"
                : "border border-[var(--border)] bg-[var(--surface)]"
            }`}
          >
            {label}
          </button>
        ))}
      </div>

      <div className="mt-2 grid grid-cols-6 gap-1.5" aria-label="依難度篩選">
        {[0, 1, 2, 3, 4, 5].map((lv) => (
          <button
            key={lv}
            type="button"
            aria-pressed={level === lv}
            aria-label={lv === 0 ? "全部難度" : `難度 Lv${lv} ${DIFFICULTY_LABELS[lv - 1]}`}
            onClick={() => {
              setLevel(lv);
              setShownCount(30);
            }}
            className={`rounded-lg px-1 py-2 text-xs font-semibold ${
              level === lv
                ? "bg-[var(--accent)] text-[var(--on-accent)]"
                : "border border-[var(--border)] bg-[var(--surface)] text-[var(--dim)]"
            }`}
          >
            {lv === 0 ? "全部難度" : `Lv${lv} ${DIFFICULTY_LABELS[lv - 1]}`}
          </button>
        ))}
      </div>

      <div className="mt-2 flex flex-wrap gap-1.5" aria-label="依情境篩選">
        <button
          type="button"
          aria-pressed={scene === "all"}
          onClick={() => {
            setScene("all");
            setShownCount(30);
          }}
          className={`rounded-lg px-2.5 py-2 text-xs font-semibold ${
            scene === "all"
              ? "bg-[var(--accent)] text-[var(--on-accent)]"
              : "border border-[var(--border)] bg-[var(--surface)] text-[var(--dim)]"
          }`}
        >
          全部情境
        </button>
        {sceneCounts(QUESTIONS).map((row) => (
          <button
            key={row.scene}
            type="button"
            aria-pressed={scene === row.scene}
            aria-label={`情境 ${row.label} ${row.count} 題`}
            onClick={() => {
              setScene(row.scene);
              setShownCount(30);
            }}
            className={`rounded-lg px-2.5 py-2 text-xs font-semibold ${
              scene === row.scene
                ? "bg-[var(--accent)] text-[var(--on-accent)]"
                : "border border-[var(--border)] bg-[var(--surface)] text-[var(--dim)]"
            }`}
          >
            {row.label} {row.count}
          </button>
        ))}
      </div>

      <div className="mt-4 space-y-2.5">
        {filtered.slice(0, shownCount).map((q) => (
          <QuestionRow
            key={q.id}
            question={q}
            stat={statsById.get(q.id)}
            cardKeys={cardKeys}
            onAddCards={onAddCards}
            onToggleFavorite={onToggleFavorite}
          />
        ))}
        {filtered.length === 0 && (
          <p className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-8 text-center text-[var(--dim)]">
            找不到符合條件的題目，換個關鍵字或難度試試。
          </p>
        )}
      </div>

      {shownCount < filtered.length && (
        <button
          type="button"
          onClick={() => setShownCount((n) => n + 30)}
          className="mt-4 w-full rounded-xl border border-[var(--border)] bg-[var(--surface)] py-3 font-semibold"
        >
          載入更多（已顯示 {shownCount} / {filtered.length}）
        </button>
      )}
    </div>
  );
}

/* ---------- 錯題本／收藏 ---------- */


/* ---------- 錯題本／收藏／有問題的題目 ---------- */

function ReviewScreen({
  tab,
  statsById,
  cardKeys,
  onAddCards,
  onToggleFavorite,
  onStart,
  onClearWrong,
  onBack,
}: {
  tab: "wrong" | "fav" | "flag";
  statsById: Map<string, Stat>;
  cardKeys: Set<string>;
  onAddCards: (cards: CardPayload[]) => void;
  onToggleFavorite: (q: Question, fav: boolean) => void;
  onStart: (pool: "wrong" | "fav") => void;
  onClearWrong: () => void;
  onBack: () => void;
}) {
  const [activeTab, setActiveTab] = useState(tab);
  const [confirmClear, setConfirmClear] = useState(false);
  const wrongQs = QUESTIONS.filter((q) => statsById.get(q.id)?.inWrongBook);
  const favQs = QUESTIONS.filter((q) => statsById.get(q.id)?.favorite);
  const flagQs = QUESTIONS.filter((q) => statsById.get(q.id)?.flagged);
  const list = activeTab === "wrong" ? wrongQs : activeTab === "fav" ? favQs : flagQs;
  const titles = { wrong: "錯題本", fav: "收藏題", flag: "有問題的題目" } as const;

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <div className="flex items-center gap-2 pt-4">
        <button type="button" onClick={onBack} className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3 py-1.5 text-sm">
          <ChevronLeft size={15} /> 首頁
        </button>
        <h1 className="text-lg font-bold">{titles[activeTab]}</h1>
      </div>

      <div className="mt-4 grid grid-cols-3 gap-2">
        {(
          [
            ["wrong", `錯題 ${wrongQs.length}`],
            ["fav", `收藏 ${favQs.length}`],
            ["flag", `有問題 ${flagQs.length}`],
          ] as const
        ).map(([value, label]) => (
          <button
            key={value}
            type="button"
            aria-pressed={activeTab === value}
            onClick={() => setActiveTab(value)}
            className={`rounded-xl px-2 py-2.5 text-sm font-semibold ${
              activeTab === value ? "bg-[var(--accent)] text-[var(--on-accent)]" : "border border-[var(--border)] bg-[var(--surface)]"
            }`}
          >
            {label}
          </button>
        ))}
      </div>

      {list.length > 0 ? (
        <>
          {activeTab !== "flag" && (
            <button
              type="button"
              onClick={() => onStart(activeTab)}
              className="mt-4 flex w-full items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3.5 font-bold text-white"
            >
              <Play size={18} />
              {activeTab === "wrong" ? "練習錯題" : "練習收藏題"}（{Math.min(20, list.length)} 題）
            </button>
          )}
          <p className="mt-2 text-center text-xs text-[var(--dim)]">
            {activeTab === "wrong"
              ? "要在不同天穩穩答對兩次才會移出錯題本；猜對的不算。"
              : activeTab === "flag"
                ? "你標記過可能有錯的題目，這些題不會再被排進練習。"
                : "在詳解裡可以取消收藏。"}
          </p>
          <div className="mt-4 space-y-2.5">
            {list.map((q) => (
              <QuestionRow
                key={q.id}
                question={q}
                stat={statsById.get(q.id)}
                cardKeys={cardKeys}
                onAddCards={onAddCards}
                onToggleFavorite={onToggleFavorite}
              />
            ))}
          </div>
          {activeTab === "wrong" && (
            <div className="mt-6 text-center">
              {confirmClear ? (
                <span className="inline-flex flex-wrap items-center justify-center gap-2 text-sm">
                  確定清空錯題本？作答紀錄會保留。
                  <button
                    type="button"
                    className="rounded-full bg-[var(--red)] px-3 py-1 font-semibold text-white"
                    onClick={() => {
                      onClearWrong();
                      setConfirmClear(false);
                    }}
                  >
                    確定清空
                  </button>
                  <button type="button" className="rounded-full border border-[var(--border)] px-3 py-1" onClick={() => setConfirmClear(false)}>
                    取消
                  </button>
                </span>
              ) : (
                <button type="button" className="inline-flex items-center gap-1 text-sm text-[var(--dim)]" onClick={() => setConfirmClear(true)}>
                  <Trash2 size={14} /> 清空錯題本
                </button>
              )}
            </div>
          )}
        </>
      ) : (
        <div className="mt-6 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-10 text-center">
          <p className="font-semibold">
            {activeTab === "wrong" ? "錯題本是空的" : activeTab === "fav" ? "還沒有收藏題" : "沒有標記過的題目"}
          </p>
          <p className="mt-1 text-sm text-[var(--dim)]">
            {activeTab === "wrong"
              ? "答錯或猜的題目會自動收進來。"
              : activeTab === "fav"
                ? "作答時點星號就能收藏。"
                : "詳解最下面可以標記「這題有問題」。"}
          </p>
        </div>
      )}
    </div>
  );
}


/* ---------- 複習卡（間隔複習） ---------- */

function CardsScreen({
  cards,
  onGrade,
  onDelete,
  onBack,
}: {
  cards: Card[];
  onGrade: (card: Card, grade: 0 | 1 | 2) => void;
  onDelete: (card: Card) => void;
  onBack: () => void;
}) {
  const dueCards = cards.filter(isDue);
  const [queue, setQueue] = useState<number[]>(() => dueCards.map((c) => c.id));
  const [index, setIndex] = useState(0);
  const [flipped, setFlipped] = useState(false);
  const [graded, setGraded] = useState({ forgot: 0, fuzzy: 0, remembered: 0 });
  const [kindFilter, setKindFilter] = useState<"all" | CardGroup>("all");
  const [confirmDeleteId, setConfirmDeleteId] = useState<number | null>(null);

  const currentId = queue[index];
  const current =
    currentId === undefined ? undefined : cards.find((c) => c.id === currentId);
  const finished = queue.length > 0 && index >= queue.length;

  useEffect(() => {
    if (currentId !== undefined && !current) {
      setIndex((i) => i + 1);
      setFlipped(false);
    }
  }, [currentId, current]);

  const grade = (g: 0 | 1 | 2) => {
    if (!current) return;
    onGrade(current, g);
    setGraded((prev) => ({
      forgot: prev.forgot + (g === 0 ? 1 : 0),
      fuzzy: prev.fuzzy + (g === 1 ? 1 : 0),
      remembered: prev.remembered + (g === 2 ? 1 : 0),
    }));
    setFlipped(false);
    setIndex((i) => i + 1);
  };

  const restart = (ids: number[]) => {
    setQueue(shuffle(ids));
    setIndex(0);
    setFlipped(false);
    setGraded({ forgot: 0, fuzzy: 0, remembered: 0 });
  };

  const nextDue = cards
    .filter((c) => new Date(c.dueAt).getTime() > Date.now())
    .sort((a, b) => a.dueAt.localeCompare(b.dueAt))[0];
  const listed = cards.filter(
    (c) => kindFilter === "all" || cardView(c).group === kindFilter,
  );
  const kindCounts = (Object.keys(CARD_GROUP_LABELS) as CardGroup[])
    .map((k) => ({
      kind: k,
      n: cards.filter((c) => cardView(c).group === k).length,
    }))
    .filter((k) => k.n > 0);

  const goodInterval = current
    ? current.reps === 0
      ? 1
      : current.reps === 1
        ? 3
        : Math.max(3, current.intervalDays * current.ease)
    : 1;
  const fuzzyInterval = current
    ? Math.max(1, current.intervalDays * 1.2)
    : 1;

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <div className="flex items-center gap-2 pt-4">
        <button
          type="button"
          onClick={onBack}
          className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3 py-1.5 text-sm"
        >
          <ChevronLeft size={15} /> 首頁
        </button>
        <h1 className="inline-flex items-center gap-2 text-lg font-bold">
          <Layers size={19} /> 複習卡
        </h1>
        <span className="ml-auto text-sm text-[var(--dim)]">
          共 {cards.length} 張・到期 {dueCards.length} 張
        </span>
      </div>
      <p className="mt-2 text-sm text-[var(--dim)]">
        記得的卡間隔會拉長（1 天 → 3 天 → 越熟越久），忘記的卡 10 分鐘後再出現。
        答錯、猜的和不熟的題目會自動做成卡片。
      </p>

      {cards.length === 0 ? (
        <div className="mt-6 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-10 text-center">
          <Layers size={32} className="mx-auto text-[var(--dim)]" />
          <p className="mt-3 font-semibold">還沒有複習卡</p>
          <p className="mx-auto mt-1 max-w-md text-sm leading-relaxed text-[var(--dim)]">
            答錯、猜的或不熟的題目會自動做成卡片；詳解裡也能手動加入，閱讀文章中點單字也能存成單字卡。
          </p>
          <button
            type="button"
            onClick={onBack}
            className="mt-4 rounded-xl bg-[var(--accent)] px-5 py-2.5 font-bold text-[var(--on-accent)]"
          >
            回首頁開始練習
          </button>
        </div>
      ) : (
        <>
          {current ? (
            <section aria-label="複習進行中" className="mt-5">
              <div className="flex items-center gap-3">
                <span className="text-sm font-semibold">
                  第 {index + 1} / {queue.length} 張
                </span>
                <div
                  className="h-2 flex-1 overflow-hidden rounded-full bg-[var(--surface-alt)]"
                  role="progressbar"
                  aria-valuenow={index}
                  aria-valuemin={0}
                  aria-valuemax={queue.length}
                  aria-label="複習進度"
                >
                  <div
                    className="h-full rounded-full bg-[var(--green)] transition-all"
                    style={{ width: `${(index / queue.length) * 100}%` }}
                  />
                </div>
                <span className="text-sm text-[var(--dim)]">
                  記得 {graded.remembered}・模糊 {graded.fuzzy}・忘記 {graded.forgot}
                </span>
              </div>

              {(() => {
                const view = cardView(current);
                return (
                  <div
                    className={`mt-4 rounded-3xl border-2 bg-[var(--surface)] px-5 py-6 ${
                      flipped ? "border-[var(--green)]" : "border-[var(--border)]"
                    }`}
                  >
                    <p className="flex flex-wrap items-center gap-2">
                      <span className="rounded-md bg-[var(--accent)] px-2 py-0.5 text-xs font-bold text-[var(--on-accent)]">
                        {view.tag}
                      </span>
                      <span className="text-xs text-[var(--dim)]">
                        {current.reps > 0 ? `已複習 ${current.reps} 次` : "新卡片"}
                        {current.lapses > 0 && `・忘記過 ${current.lapses} 次`}
                      </span>
                    </p>
                    {!flipped ? (
                      <button
                        type="button"
                        onClick={() => setFlipped(true)}
                        aria-label={`複習卡正面：${view.title}。${view.prompt}。點一下看答案`}
                        className="mt-4 block w-full text-left"
                      >
                        {view.front}
                        <span className="mt-6 block text-sm text-[var(--dim)]">{view.prompt}，再點一下看答案</span>
                      </button>
                    ) : (
                      <div className="mt-4">
                        <div className="border-b border-[var(--border)] pb-4 opacity-80">{view.front}</div>
                        <div className="mt-4">{view.back}</div>
                        <button
                          type="button"
                          onClick={() => setFlipped(false)}
                          className="mt-5 text-sm text-[var(--dim)] underline"
                        >
                          翻回正面
                        </button>
                      </div>
                    )}
                  </div>
                );
              })()}

              {flipped && (
                <div className="mt-3 grid grid-cols-3 gap-2">
                  <button
                    type="button"
                    onClick={() => grade(0)}
                    className="rounded-xl bg-[var(--red)] px-2 py-3.5 font-bold text-white"
                  >
                    忘記了
                    <span className="block text-xs font-normal opacity-85">
                      {intervalHint(0)}
                    </span>
                  </button>
                  <button
                    type="button"
                    onClick={() => grade(1)}
                    className="rounded-xl bg-[var(--amber-bg)] px-2 py-3.5 font-bold text-[var(--amber)]"
                  >
                    有點模糊
                    <span className="block text-xs font-normal opacity-85">
                      {intervalHint(fuzzyInterval)}
                    </span>
                  </button>
                  <button
                    type="button"
                    onClick={() => grade(2)}
                    className="rounded-xl bg-[var(--green)] px-2 py-3.5 font-bold text-white"
                  >
                    記得
                    <span className="block text-xs font-normal opacity-85">
                      {intervalHint(goodInterval)}
                    </span>
                  </button>
                </div>
              )}
            </section>
          ) : (
            <section className="mt-5 rounded-3xl border border-[var(--border)] bg-[var(--surface)] px-5 py-8 text-center">
              {finished ? (
                <>
                  <Check size={32} className="mx-auto text-[var(--green)]" />
                  <p className="mt-3 text-lg font-bold">這輪複習完成！</p>
                  <p className="mt-1 text-sm text-[var(--dim)]">
                    記得 {graded.remembered} 張・模糊 {graded.fuzzy} 張・忘記{" "}
                    {graded.forgot} 張
                    {nextDue && `・下一張卡 ${dueLabel(nextDue)}`}
                  </p>
                </>
              ) : (
                <>
                  <Layers size={32} className="mx-auto text-[var(--dim)]" />
                  <p className="mt-3 text-lg font-bold">目前沒有到期的卡片</p>
                  <p className="mt-1 text-sm text-[var(--dim)]">
                    {nextDue
                      ? `下一張卡${dueLabel(nextDue)}，到時再回來複習效果最好。`
                      : "所有卡片都複習完了。"}
                  </p>
                </>
              )}
              <div className="mt-4 flex flex-wrap justify-center gap-2">
                <button
                  type="button"
                  onClick={() => restart(cards.map((c) => c.id))}
                  className="inline-flex items-center gap-2 rounded-xl bg-[var(--accent)] px-4 py-2.5 font-bold text-[var(--on-accent)]"
                >
                  <RotateCcw size={16} /> 複習全部 {cards.length} 張
                </button>
                <button
                  type="button"
                  onClick={onBack}
                  className="inline-flex items-center gap-2 rounded-xl border border-[var(--border)] px-4 py-2.5 font-bold"
                >
                  <Home size={16} /> 回首頁
                </button>
              </div>
            </section>
          )}

          {/* 卡片清單 */}
          <div className="mt-7 flex flex-wrap items-center gap-2">
            <h2 className="font-bold">全部卡片</h2>
            <div className="ml-auto flex flex-wrap gap-1.5">
              <button
                type="button"
                aria-pressed={kindFilter === "all"}
                onClick={() => setKindFilter("all")}
                className={`rounded-full px-3 py-1.5 text-sm font-semibold ${
                  kindFilter === "all"
                    ? "bg-[var(--accent)] text-[var(--on-accent)]"
                    : "border border-[var(--border)] bg-[var(--surface)]"
                }`}
              >
                全部 {cards.length}
              </button>
              {kindCounts.map(({ kind, n }) => (
                <button
                  key={kind}
                  type="button"
                  aria-pressed={kindFilter === kind}
                  onClick={() => setKindFilter(kind)}
                  className={`rounded-full px-3 py-1.5 text-sm font-semibold ${
                    kindFilter === kind
                      ? "bg-[var(--accent)] text-[var(--on-accent)]"
                      : "border border-[var(--border)] bg-[var(--surface)]"
                  }`}
                >
                  {CARD_GROUP_LABELS[kind]} {n}
                </button>
              ))}
            </div>
          </div>
          <div className="mt-3 space-y-2">
            {listed.map((card) => (
              <div
                key={card.id}
                className="flex items-center gap-3 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3"
              >
                <span className="min-w-0 flex-1">
                  <span className="font-exam block truncate font-semibold">
                    {cardView(card).title}
                  </span>
                  <span className="block truncate text-xs text-[var(--dim)]">
                    {cardView(card).tag}・複習 {card.reps} 次
                  </span>
                </span>
                <span
                  className={`shrink-0 text-xs font-semibold ${
                    isDue(card)
                      ? "text-[var(--red)]"
                      : "text-[var(--dim)]"
                  }`}
                >
                  {dueLabel(card)}
                </span>
                {confirmDeleteId === card.id ? (
                  <>
                    <button
                      type="button"
                      aria-label={`確定刪除卡片 ${card.front}`}
                      className="shrink-0 rounded-full bg-[var(--red)] px-2.5 py-1 text-xs font-bold text-white"
                      onClick={() => {
                        onDelete(card);
                        setConfirmDeleteId(null);
                      }}
                    >
                      確定刪除
                    </button>
                    <button
                      type="button"
                      aria-label="取消刪除"
                      className="shrink-0 rounded-full border border-[var(--border)] px-2.5 py-1 text-xs"
                      onClick={() => setConfirmDeleteId(null)}
                    >
                      取消
                    </button>
                  </>
                ) : (
                  <button
                    type="button"
                    aria-label={`刪除卡片 ${card.front}`}
                    className="shrink-0 rounded-full border border-[var(--border)] p-2 text-[var(--dim)]"
                    onClick={() => setConfirmDeleteId(card.id)}
                  >
                    <Trash2 size={14} />
                  </button>
                )}
              </div>
            ))}
            {listed.length === 0 && (
              <p className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-6 text-center text-sm text-[var(--dim)]">
                這個分類還沒有卡片。
              </p>
            )}
          </div>
        </>
      )}
    </div>
  );
}


/* ---------- 詳細數據 ---------- */

function StatCard({ title, children }: { title: string; children: ReactNode }) {
  return (
    <section className="mt-3 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-4">
      <h2 className="font-bold">{title}</h2>
      <div className="mt-2 text-sm leading-relaxed">{children}</div>
    </section>
  );
}

const pctText = (v: number | null) => (v === null ? "—" : `${Math.round(v * 100)}%`);

function StatsScreen({
  progress,
  estimate,
  engine,
  onHelp,
  onBack,
}: {
  progress: Progress | undefined;
  estimate: Estimate;
  engine: Engine;
  onHelp: () => void;
  onBack: () => void;
}) {
  const events: EventLike[] = progress?.events ?? [];
  const sessions = progress?.sessions ?? [];
  const counts = masteryCounts(engine);
  const weekly = weeklyTrend(events, engine.now);
  const weak = weakTopicList(engine.topics).slice(0, 6);
  const changes = changeStats(events);
  const tod = timeOfDay(events).filter((r) => r.accuracy !== null);
  const baseline = paceBaseline();
  const causes = causeStats(events, engine.now);
  const freshByPart = [1, 2, 3, 4, 5, 6, 7].map((part) => {
    const qs = QUESTIONS.filter((q) => (q.part ?? 5) === part);
    return {
      part,
      total: qs.length,
      fresh: qs.filter((q) => (engine.states.get(q.id)?.seen ?? 0) === 0).length,
    };
  });
  const causeTotal = causes.reduce((n, c) => n + c.n, 0);
  const guessCal = guessCalibration(events);
  const gap = targetGap(estimate, progress?.settings.targetScore ?? null);
  // Strategy notes from recently missed listening / reading items (these
  // used to become review cards; they read better as a short list).
  const tips = (() => {
    const since = engine.now.getTime() - 30 * 86400000;
    const seenTips = new Set<string>();
    const out: { id: string; part: number; tip: string }[] = [];
    for (let i = events.length - 1; i >= 0 && out.length < 6; i--) {
      const e = events[i];
      if (!e || e.correct || new Date(e.createdAt).getTime() < since) continue;
      const q = QUESTION_BY_ID.get(e.questionId);
      if (!q || (q.category !== "listening" && q.category !== "reading") || !q.keyPoint) continue;
      if (seenTips.has(q.keyPoint)) continue;
      seenTips.add(q.keyPoint);
      out.push({ id: q.id, part: q.part ?? 0, tip: q.keyPoint });
    }
    return out;
  })();
  const mockTrend = sessions
    .filter((s) => s.category.startsWith("模擬考") || s.category.startsWith("總模擬考") || s.category.startsWith("完整模擬考"))
    .slice()
    .reverse()
    .map((s) => ({
      date: new Date(s.createdAt).toLocaleDateString("zh-TW", { month: "numeric", day: "numeric" }),
      score: mockSectionScore(s.correct, s.total) * 2,
    }));
  const partNames: Record<number, string> = { 1: "Part 1", 2: "Part 2", 3: "Part 3", 4: "Part 4", 5: "Part 5", 6: "Part 6", 7: "Part 7" };

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <div className="flex items-center gap-2 pt-4">
        <button type="button" onClick={onBack} className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3 py-1.5 text-sm">
          <ChevronLeft size={15} /> 首頁
        </button>
        <h1 className="text-lg font-bold">詳細數據</h1>
        <button type="button" onClick={onHelp} className="ml-auto inline-flex items-center gap-1 text-sm text-[var(--dim)]">
          <CircleHelp size={15} /> 怎麼算的
        </button>
      </div>

      <StatCard title="預估成績">
        {estimate.score === null ? (
          <p className="text-[var(--dim)]">還沒有作答紀錄。</p>
        ) : (
          <>
            <p>
              <span className="font-exam text-3xl font-bold">{estimate.rangeLow}–{estimate.rangeHigh}</span>
              <span className="ml-2 text-[var(--dim)]">可信度：{estimate.confidence}</span>
            </p>
            <p className="mt-1 text-[var(--dim)]">聽力約 {estimate.listening}・閱讀約 {estimate.reading}</p>
            {gap && (
              <p className="mt-1">
                {gap.gap > 0
                  ? `目標 ${gap.target}：聽力還差約 ${Math.round(gap.listeningGap / 5) * 5} 分、閱讀還差約 ${Math.round(gap.readingGap / 5) * 5} 分。題組會優先排「每分鐘最能加分」的部分。`
                  : `已達目標 ${gap.target}。`}
              </p>
            )}
            {estimate.confidence !== "高" && (
              <p className="mt-1 text-xs text-[var(--dim)]">做更多難題和模擬考後，範圍會縮小。</p>
            )}
          </>
        )}
      </StatCard>

      <StatCard title="題目掌握">
        <div className="grid grid-cols-3 gap-2 text-center">
          {(
            [
              ["已掌握", counts.mastered, "var(--green)"],
              ["練習中", counts.learning, "var(--amber)"],
              ["還沒做", counts.fresh, "var(--dim)"],
            ] as const
          ).map(([label, v, color]) => (
            <div key={label} className="rounded-xl bg-[var(--surface-alt)] px-2 py-3">
              <p className="font-exam text-2xl font-bold" style={{ color }}>{v}</p>
              <p className="text-xs">{label}</p>
            </div>
          ))}
        </div>
        {counts.due > 0 && <p className="mt-2 text-[var(--dim)]">有 {counts.due} 題到了複習時間，會排進接下來的題組。</p>}
      </StatCard>

      <StatCard title="各 Part 還沒做過的題目">
        <ul className="space-y-1.5">
          {freshByPart.map((r) => (
            <li key={r.part} className="flex items-center gap-2">
              <span className="w-14 shrink-0">Part {r.part}</span>
              <span className="h-2 flex-1 overflow-hidden rounded-full bg-[var(--surface-alt)]">
                <span
                  className={`block h-full rounded-full ${r.fresh / r.total < 0.15 ? "bg-[var(--red)]" : "bg-[var(--green)]"}`}
                  style={{ width: `${(r.fresh / r.total) * 100}%` }}
                />
              </span>
              <span className={`w-20 text-right ${r.fresh / r.total < 0.15 ? "font-semibold text-[var(--red)]" : "text-[var(--dim)]"}`}>
                {r.fresh} / {r.total}
              </span>
            </li>
          ))}
        </ul>
        {freshByPart.some((r) => r.fresh === 0) && (
          <p className="mt-2 text-[var(--dim)]">
            新題用完的 Part，之後只會出到期的複習題；想多練這些 Part，需要再補充題目。
          </p>
        )}
      </StatCard>

      {mockTrend.length >= 2 && (
        <StatCard title="模擬考趨勢">
          <div className="h-48 w-full">
            <ResponsiveContainer width="100%" height="100%">
              <LineChart data={mockTrend} margin={{ top: 8, right: 8, left: -16, bottom: 0 }}>
                <CartesianGrid strokeDasharray="3 3" stroke="var(--border)" />
                <XAxis dataKey="date" tick={{ fontSize: 12, fill: "var(--dim)" }} />
                <YAxis domain={[10, 990]} tick={{ fontSize: 12, fill: "var(--dim)" }} />
                <Tooltip />
                <Line type="monotone" dataKey="score" name="換算分數" stroke="var(--red)" strokeWidth={2} dot />
              </LineChart>
            </ResponsiveContainer>
          </div>
        </StatCard>
      )}

      <StatCard title="本週和上週比較">
        <p className="text-xs text-[var(--dim)]">「穩定答對率」：猶豫的答對算一半，猜對不算。</p>
        <table className="mt-2 w-full text-left">
          <thead className="text-xs text-[var(--dim)]">
            <tr>
              <th className="py-1 font-normal">類別</th>
              <th className="py-1 font-normal">上週</th>
              <th className="py-1 font-normal">本週</th>
            </tr>
          </thead>
          <tbody>
            {weekly.map((w) => (
              <tr key={w.category} className="border-t border-[var(--border)]">
                <td className="py-1.5">{CATEGORY_LABELS[w.category]}</td>
                <td className="py-1.5">{pctText(w.lastWeek)}</td>
                <td className="py-1.5 font-semibold">
                  {pctText(w.thisWeek)}
                  {w.thisWeek !== null && w.lastWeek !== null && (
                    <span className={w.thisWeek >= w.lastWeek ? "text-[var(--green)]" : "text-[var(--red)]"}>
                      {" "}{w.thisWeek >= w.lastWeek ? "↑" : "↓"}
                    </span>
                  )}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
        <p className="mt-2 text-xs text-[var(--dim)]">本週沒進步的類別，下週會自動多排一些。</p>
      </StatCard>

      <StatCard title="弱點考點">
        {weak.length === 0 ? (
          <p className="text-[var(--dim)]">目前沒有明顯的弱點考點（每個考點至少要做 5 題才會判斷）。</p>
        ) : (
          <ul className="space-y-1.5">
            {weak.map((t) => (
              <li key={t.key} className="flex items-center gap-2">
                <span className="flex-1">{CATEGORY_LABELS[t.category]}・{t.topic}</span>
                <span className="text-[var(--dim)]">{t.n} 題</span>
                <span className="w-12 text-right font-semibold text-[var(--red)]">{Math.round(t.mastery * 100)}%</span>
              </li>
            ))}
          </ul>
        )}
      </StatCard>

      <StatCard title="最近 30 天答錯的原因">
        {causeTotal === 0 ? (
          <p className="text-[var(--dim)]">還沒有足夠的資料。結果頁可以修正系統判斷的原因，系統會依你的修正調整判斷方式。</p>
        ) : (
          <ul className="space-y-1.5">
            {causes.map((c) => (
              <li key={c.cause} className="flex items-center gap-2">
                <span className="w-20 shrink-0">{CAUSE_LABELS[c.cause]}</span>
                <span className="h-2 flex-1 overflow-hidden rounded-full bg-[var(--surface-alt)]">
                  <span className="block h-full rounded-full bg-[var(--red)]" style={{ width: `${(c.n / causeTotal) * 100}%` }} />
                </span>
                <span className="w-10 text-right text-[var(--dim)]">{c.n}</span>
              </li>
            ))}
          </ul>
        )}
      </StatCard>

      {tips.length > 0 && (
        <StatCard title="最近答錯題目的解題技巧">
          <ul className="space-y-1.5">
            {tips.map((t) => (
              <li key={t.id} className="flex gap-2">
                <span className="shrink-0 rounded-md bg-[var(--surface-alt)] px-1.5 text-xs font-bold leading-6">P{t.part}</span>
                <span>{t.tip}</span>
              </li>
            ))}
          </ul>
        </StatCard>
      )}

      <StatCard title="常掉進的陷阱">
        {engine.traps.length === 0 ? (
          <p className="text-[var(--dim)]">最近 30 天沒有重複出現的陷阱類型。</p>
        ) : (
          <ul className="space-y-1.5">
            {engine.traps.map((t) => (
              <li key={t.type} className="flex items-center gap-2">
                <span className="flex-1">{TRAP_LABELS[t.type]}</span>
                <span className="text-[var(--dim)]">錯 {t.misses} 次</span>
                {t.active && <span className="rounded-md bg-[var(--red-bg)] px-2 py-0.5 text-xs font-bold text-[var(--red)]">特訓中</span>}
              </li>
            ))}
          </ul>
        )}
      </StatCard>

      <StatCard title="答題速度">
        {Object.keys(baseline).length === 0 ? (
          <p className="text-[var(--dim)]">每個 Part 答對 10 題後，系統會學會你平常的速度。</p>
        ) : (
          <ul className="space-y-1">
            {Object.entries(baseline).map(([part, b]) => (
              <li key={part} className="flex gap-2">
                <span className="flex-1">{partNames[Number(part)] ?? `Part ${part}`}</span>
                <span className={b.factor > 1.15 ? "text-[var(--amber)]" : b.factor < 0.85 ? "text-[var(--green)]" : ""}>
                  {b.factor > 1.15 ? "比一般考生慢" : b.factor < 0.85 ? "比一般考生快" : "速度正常"}
                </span>
              </li>
            ))}
          </ul>
        )}
        {estimate.pace.fluency !== null && (
          <p className="mt-2">答對的題目裡，有 <b>{estimate.pace.fluency}%</b> 是不用猶豫就答對的。</p>
        )}
        {guessCal && (
          <p className="mt-2">
            標記為「猜的」{guessCal.n} 題，其實答對 <b>{Math.round(guessCal.accuracy * 100)}%</b>（隨便選約 {Math.round(guessCal.chance * 100)}%）。
            {guessCal.accuracy >= guessCal.chance + 0.2
              ? "你的直覺比你以為的準，沒把握時先相信第一印象。"
              : guessCal.accuracy <= guessCal.chance + 0.05
                ? "猜的時候和亂選差不多，先用刪去法排除明顯錯的選項再猜。"
                : "猜的時候略有優勢，搭配刪去法會更好。"}
          </p>
        )}
        {changes.tracked >= 5 && (
          <p className="mt-2">
            改答案 {changes.tracked} 次：改對 {changes.wrongToRight} 次、改錯 {changes.rightToWrong} 次。
            {changes.rightToWrong > changes.wrongToRight
              ? "你的第一直覺比較準，沒把握時別急著改。"
              : changes.wrongToRight > changes.rightToWrong
                ? "檢查對你有幫助，猶豫時值得再想一下。"
                : ""}
          </p>
        )}
      </StatCard>

      <StatCard title="每組題數">
        <p>
          目前每組約 <b>{engine.setLength.length}</b> 題。
          {engine.setLength.basis === "fatigue"
            ? "你的練習在這個長度之後常常變慢、正確率下滑。"
            : engine.setLength.basis === "stamina"
              ? "你做完整組都很穩，所以題數往上加。"
              : "做幾組之後，系統會依你的專注時間調整。"}
        </p>
      </StatCard>

      {tod.length >= 2 && (
        <StatCard title="不同時段的表現">
          <ul className="space-y-1">
            {tod.map((r) => (
              <li key={r.label} className="flex gap-2">
                <span className="flex-1">{r.label}</span>
                <span className="text-[var(--dim)]">{r.n} 題</span>
                <span className="w-12 text-right font-semibold">{pctText(r.accuracy)}</span>
              </li>
            ))}
          </ul>
        </StatCard>
      )}
    </div>
  );
}

/* ---------- 系統怎麼運作 ---------- */

function HelpScreen({ onBack }: { onBack: () => void }) {
  const items: [string, string][] = [
    ["每題會被評成四級", "穩（答對、速度正常、沒改答案）、不熟（答對但想很久、從錯改對、改很多次、重播多次，或快到不合理）、猜的（你按了「猜的」）、錯。"],
    ["「慢」是跟你自己比", "每個 Part 答對 10 題後，系統以你最近的速度當基準。但基準最多放寬到一般考生的 1.3 倍，因為正式考試有時間限制。"],
    ["切出畫面不算時間", "切到別的 App，或超過一段時間沒有任何操作，計時會暫停，不會被誤判成猶豫。"],
    ["每題都有自己的複習日期", "錯或猜的：隔天再出（詳解只看幾秒就跳過的，當天就再出）。不熟：1–4 天後。第一次就答得很穩：直接算掌握，不再出現。曾經錯過的題目，要在不同天穩穩答對兩次才算掌握。"],
    ["同一天重做不算學會", "剛看完詳解就重做答對，多半只是記得答案，所以不會因此移出錯題本。重練時，單題會換成同考點的新題。"],
    ["弱點和陷阱", "系統會統計每個考點的穩定度，弱的多排、已經很穩的少排。同一種陷阱（例如詞性變化）30 天內錯 3 次以上，會自動插入特訓題。"],
    ["每天該做多少", "依你設定的每日時間換算題數；每組的題數依你的專注時間調整：常在第 N 題後變慢，之後每組就出 N 題左右。"],
    ["答錯的原因", "系統會從時間、選了哪種錯誤選項、這個考點的歷史、讀題時間和查過的單字，判斷是觀念不懂、單字不熟、被陷阱騙、看錯題意、粗心還是時間不夠，並安排對應的練習。判斷不對時在結果頁點一下修正；同一種修正累積 3 次以上，系統之後就會照你的修正來判斷。"],
    ["點單字查意思", "練習模式下，閱讀文章裡的單字點一下就能看意思、存成單字卡。查過的字會在之後的題目再出現；作答前查了字才答對，會算成「不熟」。"],
    ["依考試日期調整", "距離考試 4 週以上：新題為主。2–4 週：新題減少，每週提醒做一次完整模擬考。最後 2 週：不再開新考點，以複習為主。最後 3 天：每日量減半，輕量複習。"],
    ["依目標分數分配", "系統估算每個類別再進步一點能加多少分、每題要花多久，優先排每分鐘最能加分、離目標最遠的部分。"],
    ["暖身與每日量", "隔了 3 天以上回來，第一組題數較少、難度較低。連續一週明顯少於或多於每日目標時，首頁會建議調整每日時間。"],
    ["複習卡和題目連動", "題目答錯、猜的或不熟，對應的複習卡會立刻到期；複習卡按「忘記」，對應的題目也會提早出現。"],
    ["預估分數", "以每題難度和作答品質估計能力：猜對當作答錯，不熟的答對只算一部分。題目做得少、或難題做得少時，範圍會比較寬。題庫是仿真題，分數僅供參考。"],
  ];
  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <div className="flex items-center gap-2 pt-4">
        <button type="button" onClick={onBack} className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3 py-1.5 text-sm">
          <ChevronLeft size={15} /> 返回
        </button>
        <h1 className="text-lg font-bold">系統怎麼運作</h1>
      </div>
      <div className="mt-3 space-y-2">
        {items.map(([title, body]) => (
          <section key={title} className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3">
            <h2 className="font-semibold">{title}</h2>
            <p className="mt-1 text-sm leading-relaxed text-[var(--dim)]">{body}</p>
          </section>
        ))}
      </div>
    </div>
  );
}

/* ---------- App ---------- */

/** Seconds per question for timed custom tests. */
function timedSeconds(q: Question): number {
  if (q.category === "listening") return 45;
  if (q.category === "reading") return 60;
  return 30;
}

/** Keeps questions of the same group next to each other (stable order). */
function keepGroupsTogether(items: PlannedItem[]): PlannedItem[] {
  const out: PlannedItem[] = [];
  const done = new Set<string>();
  for (const it of items) {
    const g = it.q.groupId;
    if (!g || it.q.part === 1 || it.q.part === 2) {
      out.push(it);
    } else if (!done.has(g)) {
      done.add(g);
      out.push(...items.filter((x) => x.q.groupId === g));
    }
  }
  return out;
}

const MODE_KEY = "toeic-lab-mode";
function loadMode(): "practice" | "learn" {
  try {
    return localStorage.getItem(MODE_KEY) === "learn" ? "learn" : "practice";
  } catch {
    return "practice";
  }
}
function saveMode(mode: "practice" | "learn"): void {
  try {
    localStorage.setItem(MODE_KEY, mode);
  } catch {
    /* ignore */
  }
}

export function App() {
  const queryClient = useQueryClient();
  const [screen, setScreen] = useState<Screen>(() => (loadMode() === "learn" ? { name: "learn" } : { name: "home" }));
  const [notice, setNotice] = useState("");
  const [localCardKeys, setLocalCardKeys] = useState<Set<string>>(new Set());
  // Events of sets just submitted, shown to the engine until the server
  // copy arrives, so "next set" never repeats what was just answered.
  const [pending, setPending] = useState<{ base: number; events: EventLike[] }>({ base: 0, events: [] });
  const nonceRef = useRef(0);
  const onboardCheckedRef = useRef(false);
  const introSavedRef = useRef(false);

  useEffect(() => {
    window.scrollTo({ top: 0 });
    document.scrollingElement?.scrollTo({ top: 0 });
    document.querySelector<HTMLElement>("[data-generated-space-root]")?.scrollTo({ top: 0 });
  }, [screen]);

  const bank = useQuery({
    queryKey: ["bank"],
    // The bank itself is a static file; only media status comes from the
    // database.
    queryFn: async (): Promise<BankPayload> => {
      const [res, media] = await Promise.all([
        fetch("/bank.json"),
        api.listMedia({}).catch(() => ({ media: [] as BankPayload["media"] })),
      ]);
      if (!res.ok) throw new Error(`bank.json ${res.status}`);
      const bankData = (await res.json()) as Omit<BankPayload, "media">;
      return { ...bankData, media: media.media };
    },
    staleTime: Infinity,
  });
  const bankReady = useMemo(() => {
    if (bank.data) {
      initBank(bank.data);
      return true;
    }
    return isBankLoaded();
  }, [bank.data]);
  const progress = useQuery({
    queryKey: ["progress"],
    queryFn: () => api.getProgress({}),
  });
  const serverEvents: EventLike[] = progress.data?.events ?? [];
  useEffect(() => {
    if (pending.events.length > 0 && serverEvents.length >= pending.base + pending.events.length) {
      setPending({ base: 0, events: [] });
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [progress.data]);
  const events = useMemo(
    () => (pending.events.length > 0 ? [...serverEvents, ...pending.events] : serverEvents),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [progress.data, pending],
  );
  const stats = progress.data?.stats ?? [];
  const settings = progress.data?.settings;
  const statsById = useMemo(
    () => new Map((progress.data?.stats ?? []).map((s) => [s.questionId, s])),
    [progress.data],
  );
  const estimate = useMemo(
    () => computeEstimate(stats, events, progress.data?.sessions ?? []),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [progress.data, events, bankReady],
  );
  const engine = useMemo(
    () =>
      buildEngine(events, stats, estimate, new Date(), {
        cards: progress.data?.cards ?? [],
        lookups: progress.data?.lookups ?? [],
        target: progress.data?.settings.targetScore ?? null,
      }),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [estimate],
  );
  const cardByKey = useMemo(
    () => new Map((progress.data?.cards ?? []).map((c) => [c.cardKey, c])),
    [progress.data],
  );
  const cardKeys = useMemo(() => {
    const keys = new Set(cardByKey.keys());
    for (const k of localCardKeys) keys.add(k);
    return keys;
  }, [cardByKey, localCardKeys]);

  // First visit: ask for the goal before anything else.
  useEffect(() => {
    if (onboardCheckedRef.current || !progress.data || !bankReady) return;
    onboardCheckedRef.current = true;
    if (!progress.data.settings.onboarded && progress.data.events.length === 0) {
      setScreen({ name: "goal", first: true });
    }
  }, [progress.data, bankReady]);

  const invalidate = () => queryClient.invalidateQueries({ queryKey: ["progress"] });
  const record = useMutation({
    mutationFn: (v: { payload: Parameters<typeof api.recordSession>[0]; token: number }) =>
      api.recordSession(v.payload),
    onSuccess: (res, v) =>
      setScreen((s) =>
        s.name === "result" && s.result.token === v.token
          ? { ...s, result: { ...s.result, eventIds: res.eventIds } }
          : s,
      ),
    onError: () => setNotice("成績儲存失敗，進度可能沒有更新，請檢查網路後再試。"),
    onSettled: invalidate,
  });
  const setCause = useMutation({
    mutationFn: (args: { eventId: number; cause: Cause | null }) => api.setCause(args),
    onError: () => setNotice("錯因修正儲存失敗，請再試一次。"),
    onSettled: invalidate,
  });
  const favorite = useMutation({
    mutationFn: (args: { questionId: string; favorite: boolean }) => api.toggleFavorite(args),
    onError: () => setNotice("收藏儲存失敗，請再試一次。"),
    onSettled: invalidate,
  });
  const flag = useMutation({
    mutationFn: (args: { questionId: string; flagged: boolean }) => api.toggleFlag(args),
    onError: () => setNotice("標記失敗，請再試一次。"),
    onSettled: invalidate,
  });
  const addCards = useMutation({
    mutationFn: (cards: CardPayload[]) => api.addCards({ cards }),
    onMutate: (cards) =>
      setLocalCardKeys((prev) => {
        const next = new Set(prev);
        for (const c of cards) next.add(c.cardKey);
        return next;
      }),
    onError: (_err, cards) => {
      setLocalCardKeys((prev) => {
        const next = new Set(prev);
        for (const c of cards) next.delete(c.cardKey);
        return next;
      });
      setNotice("加入複習卡失敗，請再試一次。");
    },
    onSettled: invalidate,
  });
  const gradeCard = useMutation({
    mutationFn: (args: { id: number; grade: 0 | 1 | 2 }) => api.gradeCard(args),
    onError: () => setNotice("複習進度儲存失敗，請再試一次。"),
    onSettled: invalidate,
  });
  const deleteCard = useMutation({
    mutationFn: (id: number) => api.deleteCard({ id }),
    onError: () => setNotice("刪除卡片失敗，請再試一次。"),
    onSettled: invalidate,
  });
  const clearWrong = useMutation({
    mutationFn: () => api.clearWrongBook({}),
    onError: () => setNotice("清空錯題本失敗，請再試一次。"),
    onSettled: invalidate,
  });
  const reset = useMutation({
    mutationFn: () => api.resetProgress({}),
    onSuccess: () => {
      setLocalCardKeys(new Set());
      setPending({ base: 0, events: [] });
    },
    onError: () => setNotice("重置進度失敗，請再試一次。"),
    onSettled: invalidate,
  });
  const saveSettings = useMutation({
    mutationFn: (args: Parameters<typeof api.saveSettings>[0]) => api.saveSettings(args),
    onError: () => setNotice("設定儲存失敗，請再試一次。"),
    onSettled: invalidate,
  });

  const goHome = () => setScreen({ name: "home" });

  const startSet = (setup: QuizSetup, items: PlannedItem[]) => {
    if (items.length === 0) {
      setNotice("這個範圍目前沒有可以出的題目。");
      return;
    }
    setNotice("");
    nonceRef.current += 1;
    // TOEIC order (Part 1 -> 7); the sort is stable, so groups stay together.
    const ordered = keepGroupsTogether(items).sort((a, b) => (a.q.part ?? 5) - (b.q.part ?? 5));
    setScreen({ name: "quiz", setup, items: ordered, nonce: nonceRef.current });
  };

  const startToday = () => {
    const plan = dailyPlan(engine, events, {
      dailyMinutes: settings?.dailyMinutes ?? null,
      examDate: settings?.examDate ?? null,
    });
    startSet(
      { mode: "practice", title: "今日題組", timeLimitSec: null, showReasons: true, again: { kind: "today" } },
      buildSmartSet(engine, { size: plan.nextSetSize, scope: "all", events, phase: plan.phase, warmup: plan.warmup }),
    );
  };

  const listItems = (qs: Question[], size: number): PlannedItem[] => {
    const now = engine.now.getTime();
    const sorted = qs
      .filter((q) => !statsById.get(q.id)?.flagged)
      .map((q) => ({ q, st: engine.states.get(q.id) }))
      .sort((a, b) => (a.st?.dueAt ?? 0) - (b.st?.dueAt ?? 0));
    return sorted.slice(0, size).map(({ q, st }) => ({
      q,
      reason: st && st.seen > 0 ? reasonForDue(st, now) : "你收藏的題目",
    }));
  };

  const startCustom = (pool: PoolKind, size: number, mode: Mode) => {
    let items: PlannedItem[];
    if (pool === "wrong") {
      items = listItems(QUESTIONS.filter((q) => statsById.get(q.id)?.inWrongBook), size);
    } else if (pool === "fav") {
      items = listItems(QUESTIONS.filter((q) => statsById.get(q.id)?.favorite), size);
    } else {
      items = buildSmartSet(engine, { size, scope: pool === "smart" ? "all" : pool, events });
    }
    const timeLimitSec = mode === "exam" ? items.reduce((n, it) => n + timedSeconds(it.q), 0) : null;
    startSet(
      {
        mode,
        title: `${mode === "exam" ? "限時測驗" : "練習"}・${poolLabel(pool)}`,
        timeLimitSec,
        showReasons: mode === "practice",
        again: { kind: "custom", pool, size, mode },
      },
      items,
    );
  };

  // TOEIC-style paper scaled from the real 200-question proportions.
  // 50: L 25 (P1×2, P2×5, P3 3 sets, P4 3 sets) + R 25 (P5×9, P6 1 set, P7 ≈12)
  // 200: L 100 (P1×6, P2×25, P3 13 sets, P4 10 sets) + R 100 (P5×30, P6 4 sets, P7 ≈54)
  const startMock = (size: 50 | 200) => {
    const full = size === 200;
    const ctx = selectionContext(engine);
    const fresh = (groups: Question[][]) => {
      const seenOf = (g: Question[]) => g.reduce((n, q) => n + (engine.states.get(q.id)?.seen ?? 0), 0);
      return orderGroupsByScene(
        shuffle(groups.filter((g) => !g.some((q) => statsById.get(q.id)?.flagged))).sort(
          (a, b) => seenOf(a) - seenOf(b),
        ),
      );
    };
    const byPart = (part: number) =>
      LISTENING_QUESTIONS.concat(READING_QUESTIONS).filter((q) => q.part === part);
    const pickGroups = (part: number, groupCount: number) =>
      fresh(questionGroups(byPart(part))).slice(0, groupCount).flat();
    const pickPart7 = (target: number): Question[] => {
      const groups = fresh(questionGroups(byPart(7)));
      const picked: Question[][] = [];
      let total = 0;
      for (const g of groups) {
        if (total + g.length <= target) {
          picked.push(g);
          total += g.length;
        }
        if (total === target) break;
      }
      if (total < target) {
        const rest = groups.filter((g) => !picked.includes(g));
        const gap = target - total;
        // Exact fit: add one group of the missing size, or swap one picked
        // group for a larger one; otherwise accept the smallest overshoot.
        const exact = rest.find((g) => g.length === gap);
        let swapped = false;
        if (!exact) {
          outer: for (let i = picked.length - 1; i >= 0; i--) {
            for (const g of rest) {
              if (g.length - (picked[i]?.length ?? 0) === gap) {
                picked[i] = g;
                swapped = true;
                break outer;
              }
            }
          }
        }
        if (exact) picked.push(exact);
        else if (!swapped) {
          const smallest = rest.sort((a, b) => a.length - b.length)[0];
          if (smallest) picked.push(smallest);
        }
      }
      return picked.flat();
    };
    const perCat = full ? 10 : 3;
    const part5 = (["vocab", "phrase", "grammar"] as Category[]).flatMap((cat) =>
      pickFixedSet(
        PART5_QUESTIONS.filter((q) => q.category === cat && !statsById.get(q.id)?.flagged),
        perCat,
        ctx,
      ),
    );
    const questions = [
      ...pickGroups(1, full ? 6 : 2),
      ...pickGroups(2, full ? 25 : 5),
      ...pickGroups(3, full ? 13 : 3),
      ...pickGroups(4, full ? 10 : 3),
      ...shuffle(part5),
      ...pickGroups(6, full ? 4 : 1),
      ...pickPart7(full ? 54 : 12),
    ];
    startSet(
      {
        mode: "exam",
        title: full ? "完整模擬考 200 題" : "模擬考 50 題",
        mock: size,
        timeLimitSec: full ? 120 * 60 : 40 * 60,
        showReasons: false,
        again: { kind: "mock", size },
      },
      questions.map((q) => ({ q, reason: "" })),
    );
  };

  const handleFinish = (r: QuizResult) => {
    const questions = r.items.map((i) => i.q);
    const nowIso = new Date().toISOString();
    const graded = questions.map((q, i) => {
      const answer = r.answers[i] ?? null;
      const g = gradeAnswer(q, {
        correct: answer === q.answer,
        responseMs: r.responseMs[i] ?? null,
        answerChanges: r.answerChanges[i] ?? 0,
        firstChoiceCorrect: r.firstChoice[i] === null || r.firstChoice[i] === undefined ? null : r.firstChoice[i] === q.answer,
        guessed: r.guessed[i] ?? false,
        audioPlays: r.audioPlays[i] ?? 0,
        mode: r.setup.mode,
        lookedUp: (r.lookedUp[i]?.length ?? 0) > 0,
        firstInGroup: !!q.groupId && (i === 0 || questions[i - 1]?.groupId !== q.groupId),
      });
      return { ...g, reason: answer === null ? "沒有作答" : g.reason };
    });
    // Why each miss happened (guesses count as misses for this purpose).
    const nowMs = Date.now();
    const topicMisses = recentTopicMissCounts(events, nowMs);
    const timedOut = r.setup.timeLimitSec !== null && r.durationSec >= r.setup.timeLimitSec - 1;
    const causes = questions.map((q, i) => {
      const missed = r.answers[i] !== q.answer || graded[i]?.grade === "guess";
      if (!missed) return null;
      const answer = r.answers[i] ?? null;
      return causeFor(
        q,
        // A lucky guess is diagnosed as if the chosen option were unknown.
        { answer: answer === q.answer ? -1 : answer, responseMs: r.responseMs[i] ?? null, firstActionMs: r.firstActionMs[i] ?? null },
        {
          mode: r.setup.mode,
          timedOut,
          position: questions.length > 1 ? i / (questions.length - 1) : 1,
          lookedUp: r.lookedUp[i] ?? [],
          topics: engine.topics,
          recentTopicMisses: topicMisses.get(`${q.category}:${q.topic}`) ?? 0,
          calibration: engine.calibration,
        },
      );
    });
    const newEvents: EventLike[] = questions.map((q, i) => ({
      questionId: q.id,
      correct: r.answers[i] === q.answer,
      mode: r.setup.mode,
      responseMs: r.responseMs[i] ?? null,
      difficultyB100: Math.round(difficultyOf(q).b * 100),
      answerChanges: r.answerChanges[i] ?? 0,
      audioPlays: r.audioPlays[i] ?? 0,
      firstActionMs: r.firstActionMs[i] ?? null,
      firstChoiceCorrect: r.firstChoice[i] === null || r.firstChoice[i] === undefined ? null : r.firstChoice[i] === q.answer,
      chosenOption: r.answers[i] ?? null,
      guessed: r.guessed[i] ?? false,
      explainMs: r.explainMs[i] ?? null,
      grade: graded[i]?.grade ?? "wrong",
      substituteFor: r.items[i]?.substituteFor ?? null,
      cause: causes[i]?.cause ?? null,
      causeConfidence: causes[i]?.confidence ?? null,
      createdAt: nowIso,
    }));

    // Schedules before vs. after this set.
    const before = engine.states;
    const after = replayStates([...events, ...newEvents], stats);
    const answeredIds = new Set(questions.map((q) => q.id));
    const newlyMastered = questions
      .filter((q) => after.get(q.id)?.mastered && !before.get(q.id)?.mastered)
      .map((q) => q.id);
    const touched = new Set([
      ...answeredIds,
      ...r.items.map((it) => it.substituteFor).filter((x): x is string => !!x),
    ]);
    const graduated = [...touched].filter(
      (id) => statsById.get(id)?.inWrongBook && !belongsInWrongBook(after.get(id)),
    );
    const inWrongBook = questions.map((q) => belongsInWrongBook(after.get(q.id)));
    const wrongBookUpdates = [...touched]
      .filter((id) => !answeredIds.has(id))
      .map((id) => ({ questionId: id, inWrongBook: belongsInWrongBook(after.get(id)) }));

    // Auto review cards for anything not answered solidly.
    const cards = questions
      .filter((_, i) => graded[i]?.grade !== "stable")
      .map(buildMainCard)
      .filter((c): c is CardPayload => c !== null)
      .filter((c, i, arr) => !cardKeys.has(c.cardKey) && arr.findIndex((x) => x.cardKey === c.cardKey) === i)
      .slice(0, 60);
    if (cards.length > 0) addCards.mutate(cards);

    // Fatigue inside this set: later third slower or less accurate.
    const timed = questions
      .map((q, i) => ({ q, ms: r.responseMs[i] ?? null, ok: r.answers[i] === q.answer }))
      .filter((x): x is { q: Question; ms: number; ok: boolean } => x.ms !== null);
    let fatigue = false;
    if (timed.length >= 12) {
      const half = timed.slice(0, Math.floor(timed.length / 2));
      const tail = timed.slice(Math.floor((timed.length * 2) / 3));
      const acc = (xs: typeof timed) => xs.filter((x) => x.ok).length / xs.length;
      const ratio = (xs: typeof timed) =>
        xs.reduce((n, x) => n + Math.min(3, x.ms / 1000 / Math.max(1, timedSeconds(x.q))), 0) / xs.length;
      fatigue = acc(half) - acc(tail) >= 0.15 || ratio(tail) - ratio(half) >= 0.35;
    }
    const nextEngine = buildEngine([...events, ...newEvents], stats, estimate);

    nonceRef.current += 1;
    const token = nonceRef.current;
    record.mutate({ token, payload: {
      mode: r.setup.mode,
      category: r.setup.title.slice(0, 30),
      durationSec: r.durationSec,
      results: questions.map((q, i) => ({
        questionId: q.id,
        correct: r.answers[i] === q.answer,
        responseMs: r.responseMs[i] ?? null,
        difficultyB100: Math.round(difficultyOf(q).b * 100),
        answerChanges: r.answerChanges[i] ?? 0,
        audioPlays: r.audioPlays[i] ?? 0,
        firstActionMs: r.firstActionMs[i] ?? null,
        firstChoiceCorrect: newEvents[i]?.firstChoiceCorrect ?? null,
        chosenOption: r.answers[i] ?? null,
        guessed: r.guessed[i] ?? false,
        explainMs: r.explainMs[i] ?? null,
        grade: graded[i]?.grade ?? "wrong",
        substituteFor: r.items[i]?.substituteFor ?? null,
        inWrongBook: inWrongBook[i] ?? false,
        cause: causes[i]?.cause,
        causeConfidence: causes[i]?.confidence,
      })),
      wrongBookUpdates,
      lookups: r.lookups.slice(0, 200).map((l) => ({ word: l.word.slice(0, 40), questionId: l.questionId })),
    } });
    setPending((prev) => ({
      base: prev.events.length > 0 ? prev.base : serverEvents.length,
      events: [...prev.events, ...newEvents],
    }));
    setScreen({
      name: "result",
      result: {
        ...r,
        grades: graded.map((g) => g.grade),
        gradeReasons: graded.map((g) => g.reason),
        newlyMastered,
        graduated,
        inWrongBook,
        cardsAdded: cards.length,
        fatigue,
        nextSetLength: nextEngine.setLength.length,
        causes,
        corrected: questions.map(() => false),
        eventIds: null,
        token,
      },
    });
  };

  const correctCause = (index: number, cause: Cause) => {
    if (screen.name !== "result") return;
    const res = screen.result;
    const eventId = res.eventIds?.[index];
    if (!eventId) return;
    setCause.mutate({ eventId, cause });
    const causes = [...res.causes];
    const prev = causes[index];
    causes[index] = { cause, confidence: "high", detail: prev?.detail ?? "" };
    const corrected = [...res.corrected];
    corrected[index] = true;
    setScreen({ name: "result", result: { ...res, causes, corrected } });
  };

  const again = (setup: QuizSetup) => {
    const a = setup.again;
    if (a.kind === "today") startToday();
    else if (a.kind === "mock") startMock(a.size);
    else startCustom(a.pool, a.size, a.mode);
  };

  const toggleFavorite = (q: Question, fav: boolean) => favorite.mutate({ questionId: q.id, favorite: fav });
  const toggleFlag = (q: Question, flagged: boolean) => flag.mutate({ questionId: q.id, flagged });
  const handleAddCards = (cards: CardPayload[]) => {
    if (cards.length > 0) addCards.mutate(cards);
  };
  const removeCard = (cardKey: string) => {
    const card = cardByKey.get(cardKey);
    setLocalCardKeys((prev) => {
      const next = new Set(prev);
      next.delete(cardKey);
      return next;
    });
    if (card) deleteCard.mutate(card.id);
  };

  return (
    <div className="min-h-screen bg-[var(--bg)] text-[var(--text)]">
      {notice && (
        <div role="status" className="mx-auto mt-3 flex w-[calc(100%-2rem)] max-w-3xl items-center gap-2 rounded-xl bg-[var(--red-bg)] px-4 py-2.5 text-sm text-[var(--red)]">
          <span className="flex-1">{notice}</span>
          <button type="button" aria-label="關閉通知" onClick={() => setNotice("")}>
            <X size={16} />
          </button>
        </div>
      )}
      {progress.error instanceof ApiError && progress.error.needsPassword ? (
        <PasswordScreen
          onSubmit={(pw) => {
            savePassword(pw);
            void progress.refetch();
          }}
        />
      ) : progress.error instanceof ApiError && !progress.data ? (
        <div className="px-4 py-16 text-center">
          <p className="text-[var(--red)]">{progress.error.message}</p>
          <button type="button" onClick={() => void progress.refetch()} className="mt-4 rounded-full bg-[var(--accent)] px-5 py-2.5 font-bold text-[var(--on-accent)]">
            重新連線
          </button>
        </div>
      ) : !bankReady ? (
        bank.isError ? (
          <div className="px-4 py-16 text-center">
            <p className="text-[var(--red)]">題庫載入失敗，請檢查網路後再試一次。</p>
            <button type="button" onClick={() => void bank.refetch()} className="mt-4 rounded-full bg-[var(--accent)] px-5 py-2.5 font-bold text-[var(--on-accent)]">
              重新載入
            </button>
          </div>
        ) : (
          <p className="px-4 py-16 text-center text-[var(--dim)]">載入題庫中…</p>
        )
      ) : progress.isPending && screen.name === "home" ? (
        <p className="px-4 py-16 text-center text-[var(--dim)]">載入學習進度中…</p>
      ) : screen.name === "home" ? (
        <HomeScreen
          progress={progress.data}
          estimate={estimate}
          engine={engine}
          onStartToday={startToday}
          onCards={() => setScreen({ name: "cards" })}
          onReview={(tab) => setScreen({ name: "review", tab })}
          onCustom={() => setScreen({ name: "custom" })}
          onMock={startMock}
          onBrowse={() => setScreen({ name: "browse" })}
          onStats={() => setScreen({ name: "stats" })}
          onGoal={() => setScreen({ name: "goal", first: false })}
          onHelp={() => setScreen({ name: "help" })}
          onReset={() => reset.mutate()}
          onLearn={() => {
            saveMode("learn");
            setScreen({ name: "learn" });
          }}
          onNudge={(minutes) =>
            saveSettings.mutate(
              minutes === null
                ? { goalNudgeAt: new Date().toISOString() }
                : { dailyMinutes: minutes, goalNudgeAt: new Date().toISOString() },
            )
          }
        />
      ) : screen.name === "learn" ? (
        <LearnApp
          targetScore={settings?.targetScore ?? null}
          examDate={settings?.examDate ?? null}
          onPractice={() => {
            saveMode("practice");
            goHome();
          }}
        />
      ) : screen.name === "goal" ? (
        <GoalScreen
          settings={settings}
          first={screen.first}
          onSave={(s) => {
            saveSettings.mutate({ ...s, onboarded: true });
            goHome();
          }}
          onBack={goHome}
        />
      ) : screen.name === "custom" ? (
        <CustomScreen statsById={statsById} onStart={startCustom} onBack={goHome} />
      ) : screen.name === "stats" ? (
        <StatsScreen progress={progress.data} estimate={estimate} engine={engine} onHelp={() => setScreen({ name: "help" })} onBack={goHome} />
      ) : screen.name === "help" ? (
        <HelpScreen onBack={goHome} />
      ) : screen.name === "quiz" ? (
        <QuizScreen
          key={screen.nonce}
          setup={screen.setup}
          items={screen.items}
          statsById={statsById}
          cardKeys={cardKeys}
          showListeningIntro={!(settings?.seenListeningIntro ?? false)}
          onListeningIntroSeen={() => {
            if (introSavedRef.current) return;
            introSavedRef.current = true;
            saveSettings.mutate({ seenListeningIntro: true });
          }}
          onAddCards={handleAddCards}
          onRemoveCard={removeCard}
          onToggleFavorite={toggleFavorite}
          onToggleFlag={toggleFlag}
          onFinish={handleFinish}
          onQuit={goHome}
        />
      ) : screen.name === "result" ? (
        <ResultScreen
          result={screen.result}
          statsById={statsById}
          cardKeys={cardKeys}
          onAddCards={handleAddCards}
          onRemoveCard={removeCard}
          onToggleFavorite={toggleFavorite}
          onToggleFlag={toggleFlag}
          onCorrectCause={correctCause}
          onRetry={(missed) =>
            startSet(
              { mode: "practice", title: "再練一次", timeLimitSec: null, showReasons: true, again: screen.result.setup.again },
              buildRetrySet(engine, missed, new Set(screen.result.items.map((i) => i.q.id))),
            )
          }
          onAgain={() => again(screen.result.setup)}
          onHome={goHome}
        />
      ) : screen.name === "browse" ? (
        <BrowseScreen statsById={statsById} cardKeys={cardKeys} onAddCards={handleAddCards} onToggleFavorite={toggleFavorite} onBack={goHome} />
      ) : screen.name === "cards" ? (
        <CardsScreen
          cards={progress.data?.cards ?? []}
          onGrade={(card, grade) => gradeCard.mutate({ id: card.id, grade })}
          onDelete={(card) => deleteCard.mutate(card.id)}
          onBack={goHome}
        />
      ) : (
        <ReviewScreen
          tab={screen.tab}
          statsById={statsById}
          cardKeys={cardKeys}
          onAddCards={handleAddCards}
          onToggleFavorite={toggleFavorite}
          onStart={(pool) => startCustom(pool, 20, "practice")}
          onClearWrong={() => clearWrong.mutate()}
          onBack={goHome}
        />
      )}
    </div>
  );
}


/* ---------- 照片：原網址載入失敗時的說明 ---------- */

function PhotoImg({ src, className }: { src: string; className: string }) {
  const [broken, setBroken] = useState(false);
  if (broken) {
    return (
      <div className="rounded-2xl bg-[var(--surface-alt)] px-4 py-6 text-center text-sm text-[var(--dim)]">
        照片的原始網站目前無法載入，請依聽到的敘述作答。
      </div>
    );
  }
  return <img src={src} alt="Part 1 照片描述題的照片" className={className} referrerPolicy="no-referrer" onError={() => setBroken(true)} />;
}

/* ---------- 免費語音額度用完時：用瀏覽器語音朗讀逐字稿 ---------- */

function TtsPlayer({
  question,
  playLimit = null,
  playsUsed = 0,
  onPlayStart,
}: {
  question: Question;
  playLimit?: number | null;
  playsUsed?: number;
  onPlayStart?: () => void;
}) {
  const [playing, setPlaying] = useState(false);
  const [lineIdx, setLineIdx] = useState(0);
  const pulseRef = useRef<number | null>(null);
  const supported = typeof window !== "undefined" && "speechSynthesis" in window;
  const lines = (question.stimulus ?? "")
    .split("\n")
    .map((l) => l.trim())
    .filter(Boolean);
  const limitReached = playLimit !== null && playsUsed >= playLimit && !playing;

  useEffect(
    () => () => {
      try {
        window.speechSynthesis.cancel();
      } catch {
        /* ignore */
      }
      if (pulseRef.current !== null) clearInterval(pulseRef.current);
    },
    [],
  );

  const stop = () => {
    try {
      window.speechSynthesis.cancel();
    } catch {
      /* ignore */
    }
    setPlaying(false);
    if (pulseRef.current !== null) clearInterval(pulseRef.current);
    pulseRef.current = null;
  };

  const play = () => {
    if (!supported || limitReached) return;
    const synth = window.speechSynthesis;
    synth.cancel();
    const voices = synth.getVoices().filter((v) => v.lang.toLowerCase().startsWith("en"));
    const speakers = new Map<string, SpeechSynthesisVoice | undefined>();
    const pick = (name: string) => {
      if (!speakers.has(name)) speakers.set(name, voices[speakers.size % Math.max(1, voices.length)]);
      return speakers.get(name);
    };
    onPlayStart?.();
    setPlaying(true);
    setLineIdx(0);
    // Counts as activity for the answer-time clock.
    pulseRef.current = window.setInterval(() => document.dispatchEvent(new Event("timeupdate")), 1000);
    lines.forEach((line, i) => {
      const m = line.match(/^([A-Z][A-Za-z.]*(?: [A-Z][a-z]+)?):\s*(.*)$/);
      const u = new SpeechSynthesisUtterance(m ? (m[2] ?? "") : line);
      u.lang = "en-US";
      u.rate = 0.92;
      const v = pick(m ? (m[1] ?? "narrator") : "narrator");
      if (v) {
        u.voice = v;
        u.lang = v.lang;
      }
      u.onstart = () => setLineIdx(i);
      if (i === lines.length - 1) u.onend = stop;
      synth.speak(u);
    });
  };

  if (!supported || lines.length === 0) {
    return (
      <div className="rounded-2xl bg-[var(--surface-alt)] px-4 py-4 text-sm text-[var(--dim)]">
        {question.audioError ?? "音檔暫時無法產生"}，這個瀏覽器也不支援語音朗讀。
      </div>
    );
  }
  return (
    <div className="flex items-center gap-3 rounded-2xl bg-[var(--surface-alt)] px-3 py-3">
      <button
        type="button"
        onClick={playing ? stop : play}
        disabled={limitReached}
        aria-label={playing ? "停止播放" : "播放聽力"}
        className={`flex h-12 w-12 shrink-0 items-center justify-center rounded-full text-white ${limitReached ? "bg-[var(--dim)] opacity-60" : "bg-[var(--red)]"}`}
      >
        {playing ? <Pause size={22} /> : <Play size={22} className="ml-0.5" />}
      </button>
      <div className="min-w-0 flex-1">
        <p className="flex items-center gap-1.5 text-sm font-semibold">
          <Volume2 size={15} className="shrink-0" />
          <span className="truncate">聽力（瀏覽器語音）</span>
          {playLimit !== null && (
            <span className="shrink-0 text-xs font-normal text-[var(--dim)]">已播放 {playsUsed}/{playLimit} 次</span>
          )}
        </p>
        <div className="mt-1.5 h-2 overflow-hidden rounded-full bg-[var(--surface)]">
          <div className="h-full rounded-full bg-[var(--red)]" style={{ width: `${playing ? ((lineIdx + 1) / lines.length) * 100 : 0}%` }} />
        </div>
        <p className="mt-1 text-xs text-[var(--dim)]">
          {limitReached ? "已達播放次數上限" : `${question.audioError ?? "音檔暫時無法產生"}，先用瀏覽器語音代替。`}
        </p>
      </div>
    </div>
  );
}


/* ---------- 密碼（部署時設定 APP_PASSWORD 才會出現） ---------- */

function PasswordScreen({ onSubmit }: { onSubmit: (password: string) => void }) {
  const [value, setValue] = useState("");
  const [tried, setTried] = useState(false);
  return (
    <form
      className="mx-auto w-full max-w-sm px-4 py-16"
      onSubmit={(e) => {
        e.preventDefault();
        if (!value) return;
        setTried(true);
        onSubmit(value);
      }}
    >
      <h1 className="text-xl font-bold">輸入密碼</h1>
      <p className="mt-1 text-sm text-[var(--dim)]">這個網站設了密碼，輸入一次後這台裝置會記住。</p>
      <input
        type="password"
        aria-label="密碼"
        autoFocus
        value={value}
        onChange={(e) => setValue(e.target.value)}
        className="mt-4 w-full rounded-xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3 text-base"
      />
      {tried && <p className="mt-2 text-sm text-[var(--red)]">密碼不對，請再試一次。</p>}
      <button type="submit" className="mt-4 w-full rounded-2xl bg-[var(--red)] px-4 py-3.5 font-bold text-white">
        進入
      </button>
    </form>
  );
}
