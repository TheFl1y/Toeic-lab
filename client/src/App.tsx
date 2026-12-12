import { useEffect, useMemo, useRef, useState} from "react";
import { useMutation, useQuery, useQueryClient} from "@tanstack/react-query";
import { SafeAreaTopScrim} from "@hatch/space-sdk/client";
import {
BookOpen,
Bookmark,
Brain,
Check,
ChevronDown,
ChevronLeft,
ChevronRight,
Clock,
Copy,
Download,
FileText,
Flame,
Gauge,
GraduationCap,
Headphones,
Home,
Layers,
Library,
ListChecks,
Pause,
Play,
Plus,
RotateCcw,
Search,
Sparkles,
Star,
Target,
Timer,
Trash2,
TrendingDown,
TrendingUp,
Trophy,
Volume2,
X,
Zap,
Hourglass,
} from "lucide-react";
import { api, type ApiResponse} from "./api";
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
PACE_LABELS,
analyzeSessionPace,
computeEstimate,
difficultyOf,
levelForB,
pickFixedSet,
pickNext,
updateTheta,
type Estimate,
type PaceClass,
type SelectionContext,
} from "./adaptive";
import {
CLAUDE_PROMPT,
buildHandoffMarkdown,
deliverHandoffFile,
handoffFilename,
} from "./handoff";

type Progress = ApiResponse<typeof api, "getProgress">;
type Stat = Progress["stats"][number];
type Card = Progress["cards"][number];
type Mode = "practice" | "exam";
type PoolKind = "smart" | Category | "wrong" | "fav";
type Strategy = "auto" | "easy" | "hard";

const LETTERS = ["A", "B", "C", "D"];
const COUNTS = [10, 20, 30, 50];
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
pool: PoolKind;
count: number;
/** Listening/reading sets are chosen by number of groups, not questions. */
groupCount?: number;
adaptive: boolean;
strategy: Strategy;
/** The 50-question TOEIC-style mock exam (listening 25 + reading 25). */
mock?: boolean;
}

interface QuizResult {
setup: QuizSetup;
questions: Question[];
answers: (number | null)[];
responseMs: (number | null)[];
answerChanges: number[];
audioPlays: number[];
durationSec: number;
thetaBefore: number;
thetaAfter: number;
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
| { name: "home"}
| { name: "quiz"; setup: QuizSetup; candidates: Question[]; total: number; nonce: number}
| { name: "result"; result: QuizResult}
| { name: "browse"}
| { name: "review"; tab: "wrong" | "fav"}
| { name: "cards"};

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
if (pool === "smart") return "智能推薦（Part 5・分散情境）";
if (pool === "wrong") return "錯題本";
if (pool === "fav") return "收藏題";
return CATEGORY_LABELS[pool];
}

function strategyOffset(strategy: Strategy): number {
return strategy === "easy"? -0.65: strategy === "hard"? 0.65: 0;
}

function poolQuestions(pool: PoolKind, statsById: Map<string, Stat>): Question[] {
if (pool === "smart") return PART5_QUESTIONS;
if (pool === "wrong")
return QUESTIONS.filter((q) => statsById.get(q.id)?.inWrongBook);
if (pool === "fav")
return QUESTIONS.filter((q) => statsById.get(q.id)?.favorite);
return QUESTIONS.filter((q) => q.category === pool);
}

/** Number of question groups (a Part 3 conversation, a Part 7 passage set,
 *  or a single Part 1/2 item) in a pool. Grouped pools are counted and
 *  chosen by groups, the way the real test is built. */
function groupCountOf(questions: Question[]): number {
return questionGroups(questions).length;
}

/* ---------- 複習卡內容 ---------- */

function filledStem(q: Question): string {
return q.stem.replace("______", q.options[q.answer]?? "");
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

function withFamily(q: Question, back: string): string {
const fam = familyForQuestion(q);
return fam ? `${back}\n\n${familyText(fam)}` : back;
}

function buildMainCard(q: Question): CardPayload {
const answerText = q.options[q.answer]?? "";
const gloss = q.glosses[q.answer]?? "";
if (q.category === "grammar") {
return {
cardKey: `q:${q.id}`,
questionId: q.id,
kind: "grammar",
front: `[${q.topic}] ${q.stem}`,
back: withFamily(q, `答案 (${LETTERS[q.answer]}) ${answerText}${gloss? `（${gloss}）`: ""}\n${q.keyPoint}\n${q.why}`),
example: `${filledStem(q)}\n${q.translation}`,
};
}
if (q.category === "phrase") {
return {
cardKey: `q:${q.id}`,
questionId: q.id,
kind: "phrase",
front: q.keyPoint,
back: withFamily(q, `${answerText}：${gloss}\n${q.why}`),
example: `${filledStem(q)}\n${q.translation}`,
};
}
if (q.category === "listening" || q.category === "reading") {
return {
cardKey: `q:${q.id}`,
questionId: q.id,
kind: "vocab",
front: q.keyPoint,
back: withFamily(q, `${q.why}\n正確答案 (${LETTERS[q.answer]}) ${answerText}${gloss ? `（${gloss}）` : ""}`),
example: q.translation,
};
}
return {
cardKey: `q:${q.id}`,
questionId: q.id,
kind: "vocab",
front: answerText,
back: withFamily(q, `${gloss}\n${q.keyPoint}`),
example: `${filledStem(q)}\n${q.translation}`,
};
}

function buildOptionCard(q: Question, i: number): CardPayload {
const text = q.options[i]?? "";
const gloss = q.glosses[i]?? "";
const isAnswer = i === q.answer;
const fam = familyForWord(text);
const baseBack = isAnswer
? `${gloss}\n${q.keyPoint}`
: `${gloss}\n注意：${q.id} 這題的正確答案是「${q.options[q.answer]?? ""}」，這個選項不適合該句，別混淆。`;
return {
cardKey: `w:${q.id}:${text.toLowerCase()}`,
questionId: q.id,
kind: cardKindFor(q),
front: text,
back: fam ? `${baseBack}\n\n${familyText(fam)}` : baseBack,
example: `${filledStem(q)}\n${q.translation}`,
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

/** Reading passage with the current Part 6 blank(s) highlighted. */
function StimulusBox({
  question,
  highlightBlanks,
}: {
  question: Question;
  highlightBlanks?: number[];
}) {
  const q = question;
  if (!q.stimulus) return null;
  const parts = q.stimulus.split(/(\(\d\) ______)/g);
  return (
    <div className="rounded-2xl bg-[var(--surface-alt)] px-4 py-3">
      {q.stimulusTitle && (
        <p className="mb-2 inline-flex items-center gap-1.5 text-xs font-bold text-[var(--dim)]">
          <FileText size={13} /> {q.stimulusTitle}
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
          return <span key={i}>{part}</span>;
        })}
      </div>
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

/* ---------- 詳解區塊（含複習卡） ---------- */

function Explanation({
question,
userAnswer,
cardKeys,
onAddCards,
hideAudio = false,
hideStimulus = false,
}: {
question: Question;
userAnswer?: number | null;
cardKeys: Set<string>;
onAddCards: (cards: CardPayload[]) => void;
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
const mainAdded = cardKeys.has(mainCard.cardKey);
return (
<div className="mt-4 space-y-4 border-t border-[var(--border)] pt-4">
<div className="flex flex-wrap items-center gap-x-3 gap-y-2">
<span className="text-sm font-semibold text-[var(--green)]">
正確答案 ({LETTERS[q.answer]}){" "}
<span className="font-exam text-base">{q.options[q.answer]}</span>
</span>
<span className="text-sm text-[var(--dim)]">{q.glosses[q.answer]}</span>
{userAnswer!== undefined && userAnswer!== null && userAnswer!== q.answer && (
<span className="text-sm font-semibold text-[var(--red)]">
你的答案 ({LETTERS[userAnswer]}) {q.options[userAnswer]}
</span>
)}
{userAnswer === null && (
<span className="text-sm font-semibold text-[var(--red)]">未作答</span>
)}
<button
type="button"
disabled={mainAdded}
aria-label={
mainAdded
? `已加入${KIND_LABELS[cardKindFor(q)]}：${q.id}`
: `把 ${q.id} 的重點加入${KIND_LABELS[cardKindFor(q)]}`
}
onClick={() => onAddCards([mainCard])}
className={`ml-auto inline-flex items-center gap-1.5 rounded-full px-3.5 py-2 text-sm font-bold ${
mainAdded
? "bg-[var(--green-bg)] text-[var(--green)]"
: "bg-[var(--accent)] text-[var(--on-accent)]"
}`}
>
{mainAdded? <Check size={15} />: <Layers size={15} />}
{mainAdded? "已加入複習卡": `加入${KIND_LABELS[cardKindFor(q)]}`}
</button>
</div>

{q.image ? (
<img src={q.image} alt="Part 1 照片描述題的照片" className="mx-auto max-h-[360px] w-full rounded-2xl object-contain" />
) : q.part === 1 ? (
<MediaPlaceholder kind="image" status={q.imageStatus} onRetry={() => retryGroupMedia(q.groupId, () => setMediaVersion((v) => v + 1))} />
) : null}
{q.audio && !hideAudio ? (
<AudioPlayer src={q.audio} label={`${q.groupLabel ?? "聽力"}音檔`} />
) : q.category === "listening" && !hideAudio ? (
<MediaPlaceholder kind="audio" status={q.audioStatus} onRetry={() => retryGroupMedia(q.groupId, () => setMediaVersion((v) => v + 1))} />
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

<div>
<p className="text-xs font-semibold tracking-wide text-[var(--dim)]">
選項解析（點 + 可把該字詞也加入複習卡）
</p>
<ul className="mt-2 space-y-1.5">
{q.options.map((opt, i) => {
const isAnswer = i === q.answer;
const isUser = userAnswer === i;
const optCard = buildOptionCard(q, i);
const added = cardKeys.has(optCard.cardKey) || (isAnswer && mainAdded);
return (
<li
key={i}
className={`flex items-center gap-2 rounded-lg px-3 py-2 text-sm ${
isAnswer
? "bg-[var(--green-bg)]"
: isUser
? "bg-[var(--red-bg)]"
: "bg-[var(--surface-alt)]"
}`}
>
<span className="font-bold">({LETTERS[i]})</span>
<span className="font-exam">{opt}</span>
<span className="text-[var(--dim)]">{q.glosses[i]}</span>
{isAnswer && (
<span className="inline-flex items-center gap-1 font-semibold text-[var(--green)]">
<Check size={15} /> 正確
</span>
)}
{!isAnswer && isUser && (
<span className="inline-flex items-center gap-1 font-semibold text-[var(--red)]">
<X size={15} /> 你的答案
</span>
)}
<button
type="button"
disabled={added}
aria-label={
added? `${opt} 已在複習卡中`: `把 ${opt} 加入複習卡`
}
onClick={() => onAddCards([optCard])}
className={`ml-auto inline-flex shrink-0 items-center gap-1 rounded-full px-2.5 py-1 text-xs font-semibold ${
added
? "text-[var(--green)]"
: "border border-[var(--border)] bg-[var(--surface)]"
}`}
>
{added? <Check size={13} />: <Plus size={13} />}
{added? "已加入": "複習卡"}
</button>
</li>
);
})}
</ul>
</div>

<div className="rounded-xl bg-[var(--amber-bg)] px-4 py-3">
<p className="text-xs font-semibold tracking-wide text-[var(--amber)]">記憶點</p>
<p className="font-exam mt-1 text-[15px] font-semibold">{q.keyPoint}</p>
</div>

<WordFamilyBox question={q} />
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

function DifficultyChip({ question}: { question: Question}) {
const d = difficultyOf(question);
return (
<span
className="inline-flex items-center gap-1 rounded-md bg-[var(--surface-alt)] px-2 py-0.5 text-xs font-bold"
title={`系統依考點、選項陷阱與句長估計的難度`}
>
<Gauge size={12} /> Lv{d.level} {d.label}
</span>
);
}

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

function HomeScreen({
  progress,
  estimate,
  onStart,
  onStartMock,
  onBrowse,
  onReview,
  onCards,
  onReset,
}: {
  progress: Progress | undefined;
  estimate: Estimate;
  onStart: (setup: QuizSetup) => void;
  onStartMock: () => void;
  onBrowse: () => void;
  onReview: (tab: "wrong" | "fav") => void;
  onCards: () => void;
  onReset: () => void;
}) {
  const [mode, setMode] = useState<Mode>("practice");
  const [pool, setPool] = useState<PoolKind>("smart");
  const [count, setCount] = useState(20);
  const [adaptive, setAdaptive] = useState(true);
  const [strategy, setStrategy] = useState<Strategy>("auto");
  const [confirmReset, setConfirmReset] = useState(false);
  const [handoffNote, setHandoffNote] = useState("");
  const [handoffBusy, setHandoffBusy] = useState(false);
  // Only shown when sharing, downloading, and copying are all blocked, so
  // the user can still long-press to copy the brief by hand.
  const [handoffFallbackText, setHandoffFallbackText] = useState("");

  const downloadHandoff = async (includeBank: boolean) => {
    if (handoffBusy) return;
    setHandoffBusy(true);
    setHandoffFallbackText("");
    const filename = handoffFilename(includeBank);
    const content = buildHandoffMarkdown({ progress, estimate, includeBank });
    const sizeKb = Math.max(1, Math.round(new Blob([content]).size / 1024));
    const label = includeBank ? "完整版（含全部 1500 題題庫）" : "說明版";
    try {
      const outcome = await deliverHandoffFile(filename, content);
      if (outcome === "shared") {
        setHandoffNote(
          `${label}交接檔已送出（約 ${sizeKb} KB）。若你選了「儲存到檔案」，到 Claude App 開新對話、上傳這個檔案，再貼上開場提示詞；若直接傳給 Claude App，貼上開場提示詞即可。`,
        );
      } else if (outcome === "cancelled") {
        setHandoffNote("已取消分享，檔案還沒送出。再點一次按鈕就能重新開啟分享選單。");
      } else if (outcome === "copied") {
        setHandoffNote(
          `這個畫面擋住了檔案下載，已把${label}交接檔全文複製到剪貼簿（約 ${sizeKb} KB）。到 Claude App 開新對話直接貼上送出即可，不用上傳檔案。`,
        );
      } else if (outcome === "downloaded") {
        setHandoffNote(
          `已開始下載「${filename}」（約 ${sizeKb} KB）。下載完成後到 Claude App 開新對話、上傳這個檔案，再貼上開場提示詞。`,
        );
      } else {
        setHandoffFallbackText(content);
        setHandoffNote(
          `分享、下載和複製都被這個畫面擋住了，下面是${label}交接檔全文（約 ${sizeKb} KB），長按全選複製後貼到 Claude App 即可。`,
        );
      }
    } finally {
      setHandoffBusy(false);
    }
  };
  const copyClaudePrompt = async () => {
    try {
      await navigator.clipboard.writeText(CLAUDE_PROMPT);
      setHandoffNote("開場提示詞已複製，上傳交接檔後貼上送出即可。");
    } catch {
      setHandoffNote("複製失敗，提示詞也寫在交接檔最前面，可以直接從檔案裡複製。");
    }
  };

  const stats = progress?.stats ?? [];
  const sessions = progress?.sessions ?? [];
  const cards = progress?.cards ?? [];
  const totalSeen = stats.reduce((n, s) => n + s.seen, 0);
  const totalCorrect = stats.reduce((n, s) => n + s.correct, 0);
  const practiced = stats.filter((s) => s.seen > 0).length;
  const wrongCount = stats.filter((s) => s.inWrongBook).length;
  const favCount = stats.filter((s) => s.favorite).length;
  const dueCards = cards.filter(isDue).length;
  const accuracy = totalSeen > 0 ? Math.round((totalCorrect / totalSeen) * 100) : null;

  const isGroupedPool = pool === "listening" || pool === "reading";
  // Grouped pools are chosen by number of groups (conversations / talks /
  // passage sets), not by question count.
  const countOptions =
    pool === "reading"
      ? [2, 4, 6, 10]
      : pool === "listening"
        ? [5, 10, 15, 20]
        : COUNTS;
  const selectedCount = countOptions.includes(count)
    ? count
    : (countOptions[1] ?? count);
  const poolSize =
    pool === "smart"
      ? PART5_QUESTIONS.length
      : pool === "wrong"
        ? wrongCount
        : pool === "fav"
          ? favCount
          : isGroupedPool
            ? groupCountOf(QUESTIONS.filter((q) => q.category === pool))
            : QUESTIONS.filter((q) => q.category === pool).length;

  const weakest = [...estimate.categories]
    .filter((c) => c.seen >= 5)
    .sort((a, b) => b.deficit - a.deficit)[0];
  const topWeakTopic = estimate.weakTopics[0];

  const poolOptions: { value: PoolKind; label: string; sub: string }[] = [
    { value: "smart", label: "智能推薦", sub: "Part 5 優先新題・分散考點與情境" },
    { value: "vocab", label: "單字", sub: `Part 5・${QUESTIONS.filter((q) => q.category === "vocab").length} 題` },
    { value: "phrase", label: "片語", sub: `Part 5・${QUESTIONS.filter((q) => q.category === "phrase").length} 題` },
    { value: "grammar", label: "文法", sub: `Part 5・${QUESTIONS.filter((q) => q.category === "grammar").length} 題` },
    { value: "listening", label: "聽力", sub: `Part 1–4・${groupCountOf(LISTENING_QUESTIONS)} 組` },
    { value: "reading", label: "閱讀", sub: `Part 6/7・${groupCountOf(READING_QUESTIONS)} 組` },
    { value: "wrong", label: "錯題本", sub: `${wrongCount} 題` },
    { value: "fav", label: "收藏題", sub: `${favCount} 題` },
  ];

  const smartSetup: QuizSetup = {
    mode: "practice",
    pool: "smart",
    count: 20,
    adaptive: true,
    strategy: "auto",
  };

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <section className="pt-6">
        <p className="inline-flex items-center gap-1.5 text-sm font-semibold text-[var(--red)]">
          <Brain size={16} /> TOEIC 聽力・閱讀智能適應測驗
        </p>
        <h1 className="mt-1 text-3xl font-bold leading-tight">
          多益聽力・單字・片語
          <br />
          文法・閱讀完整詳解題庫
        </h1>
        <p className="mt-2 text-[15px] leading-relaxed text-[var(--dim)]">
          全題庫 {QUESTIONS.length} 題：Part 5 單字／片語／文法 {PART5_QUESTIONS.length} 題、
          聽力 Part 1–4 共 {groupCountOf(LISTENING_QUESTIONS)} 組、閱讀 Part 6/7 共 {groupCountOf(READING_QUESTIONS)} 組
          （題組以「組」計算與選題）。聽力與閱讀依近年多益趨勢加重
          Part 3 對話與 Part 6/7 多篇整合：三人對話、圖表整合、言外之意、
          簡訊與線上聊天、句子插入、雙篇與三篇閱讀，情境涵蓋商務辦公與旅遊、餐飲、購物、交通、健康、
          天氣、日常、娛樂、社區等生活場景，難度 Lv1–Lv5 依你的答題表現自動調整。
          智能推薦優先出沒做過的題、分散考點與情境，弱點只小幅加重，不會一直做到類似題；
          每題都有完整詳解，多數題目附單字家族（原型／變形／相關單字），聽力附逐字稿。
          Part 3/4/6/7 題組整組題目一起顯示，答案一起送出。題目為比照正式多益難度與題型的原創仿真題，非 ETS 真題。
        </p>
      </section>

      {/* 預估多益成績 */}
      <section
        aria-label="預估多益成績"
        className="mt-5 rounded-3xl bg-[var(--accent)] px-5 py-5 text-[var(--on-accent)]"
      >
        <div className="flex flex-wrap items-start gap-x-6 gap-y-4">
          <div className="min-w-[150px]">
            <p className="inline-flex items-center gap-1.5 text-sm font-semibold opacity-85">
              <Sparkles size={15} /> 預估多益成績
            </p>
            {estimate.score !== null ? (
              <>
                <p className="font-exam mt-1 text-6xl font-bold leading-none">
                  {estimate.score}
                </p>
                <p className="mt-2 text-sm opacity-85">
                  預估區間 {estimate.rangeLow}–{estimate.rangeHigh}・
                  {estimate.levelLabel}（約 CEFR {estimate.cefr}）
                </p>
                <p className="mt-1 inline-flex items-center gap-1 text-sm opacity-85">
                  {estimate.trend === "up" ? (
                    <>
                      <TrendingUp size={15} /> 近期狀態上升中
                    </>
                  ) : estimate.trend === "down" ? (
                    <>
                      <TrendingDown size={15} /> 近期狀態下滑，加強弱點可拉回
                    </>
                  ) : estimate.trend === "flat" ? (
                    "近期狀態穩定"
                  ) : (
                    `信心度：${estimate.confidence}`
                  )}
                  {estimate.trend !== null && `・信心度 ${estimate.confidence}`}
                </p>
              </>
            ) : (
              <>
                <p className="font-exam mt-1 text-6xl font-bold leading-none">—</p>
                <p className="mt-2 text-sm opacity-85">
                  完成第一組智能診斷後，這裡會依你的表現即時推估分數。
                </p>
              </>
            )}
          </div>
          <div className="min-w-[200px] flex-1">
            <div className="space-y-3">
              {(
                [
                  ["閱讀 Reading", estimate.reading, 495],
                  [
                    (estimate.categories.find((c) => c.category === "listening")?.seen ?? 0) < 10
                      ? "聽力 Listening（尚無足夠作答，暫以整體能力粗估）"
                      : "聽力 Listening",
                    estimate.listening,
                    495,
                  ],
                ] as const
              ).map(([label, value, max]) => (
                <div key={label}>
                  <div className="flex items-baseline justify-between text-sm">
                    <span className="opacity-85">{label}</span>
                    <span className="font-exam font-bold">
                      {value === null ? "—" : value}
                      <span className="text-xs font-normal opacity-70"> / {max}</span>
                    </span>
                  </div>
                  <div className="mt-1 h-2 overflow-hidden rounded-full bg-white/20">
                    <div
                      className="h-full rounded-full bg-[var(--red)] transition-all"
                      style={{ width: `${value === null ? 0 : (value / max) * 100}%` }}
                    />
                  </div>
                </div>
              ))}
            </div>
            <p className="mt-3 text-xs leading-relaxed opacity-75">
              依五大類答題推估（聽力／閱讀分開計算）：答對難題加權較高、近期表現權重較重
              {estimate.medianSec !== null &&
                `、Part 5 每題中位數 ${Math.round(estimate.medianSec)} 秒`}
              {estimate.pace.n >= 15 &&
                `、答題速度調整 ${estimate.speedAdj >= 0 ? "+" : ""}${estimate.speedAdj} 分（慢但對的題會打折，因為正式考試有時間壓力）`}
              。
              {(estimate.categories.find((c) => c.category === "listening")?.seen ?? 0) < 10 &&
                "聽力做滿 10 題後會依聽力表現分開校準；"}
              非官方成績，僅供練習參考。
            </p>
          </div>
        </div>
        <button
          type="button"
          onClick={() => onStart(smartSetup)}
          className="mt-4 flex w-full items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3.5 text-lg font-bold text-white"
        >
          <Play size={20} />
          {estimate.hasData
            ? `智能練習 20 題（目前目標難度 Lv${estimate.targetLevel}）`
            : "開始智能診斷（20 題，難度自動調整）"}
        </button>
      </section>

      {/* 總模擬考 50 題 */}
      <section
        aria-label="總模擬考 50 題"
        className="mt-5 rounded-3xl border-2 border-[var(--red)] bg-[var(--surface)] px-5 py-5"
      >
        <div className="flex flex-wrap items-center gap-2">
          <h2 className="inline-flex items-center gap-2 text-xl font-bold">
            <Trophy size={22} className="text-[var(--red)]" /> 總模擬考 50 題
          </h2>
          <span className="rounded-full bg-[var(--red-bg)] px-2.5 py-1 text-xs font-bold text-[var(--red)]">
            Part 1–7 全涵蓋・比照多益比例・限時 40 分鐘
          </span>
        </div>
        <div className="mt-4 grid gap-3 sm:grid-cols-2">
          <div className="rounded-2xl bg-[var(--surface-alt)] px-4 py-3">
            <p className="inline-flex items-center gap-1.5 font-bold">
              <Headphones size={17} /> 聽力 25 題
            </p>
            <ul className="mt-1.5 space-y-0.5 text-sm text-[var(--dim)]">
              <li>Part 1 照片描述 ×2（四個敘述只唸不印）</li>
              <li>Part 2 應答問題 ×5（選項只唸不印，依序唸 Option A/B/C）</li>
              <li>Part 3 對話 3 組（含三人對話／圖表／言外之意）</li>
              <li>Part 4 短講 3 組（含圖表／言外之意）</li>
            </ul>
          </div>
          <div className="rounded-2xl bg-[var(--surface-alt)] px-4 py-3">
            <p className="inline-flex items-center gap-1.5 font-bold">
              <BookOpen size={17} /> 閱讀 25 題
            </p>
            <ul className="mt-1.5 space-y-0.5 text-sm text-[var(--dim)]">
              <li>Part 5 單字／片語／文法 ×9（各 3 題，含 Lv5 難題）</li>
              <li>Part 6 段落填空 1 組（含句子插入）</li>
              <li>Part 7 閱讀理解 3–4 組（含雙篇／三篇對照）</li>
            </ul>
          </div>
        </div>
        <p className="mt-3 text-sm leading-relaxed text-[var(--dim)]">
          依正式多益各 Part 題數比例縮小為 50 題：先聽力 Part 1–4、後閱讀 Part 5–7；
          題組整組題目一起顯示、一起作答，交卷後逐題詳解（含聽力逐字稿），並推估本次聽力／閱讀分數與各 Part 正確率。
          每段音檔最多播放 2 次（正式多益只播 1 次）。
        </p>
        <button
          type="button"
          onClick={onStartMock}
          className="mt-4 flex w-full items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3.5 text-lg font-bold text-white"
        >
          <Play size={20} /> 開始總模擬考（50 題・40 分鐘）
        </button>
      </section>

      {/* 能力分析 */}
      <section className="mt-5 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-4">
        <div className="flex flex-wrap items-center gap-2">
          <h2 className="inline-flex items-center gap-2 font-semibold">
            <Target size={18} /> 能力分析
          </h2>
          <span className="ml-auto inline-flex flex-wrap items-center gap-x-3 gap-y-1 text-sm text-[var(--dim)]">
            {estimate.streakDays > 0 && (
              <span className="inline-flex items-center gap-1 font-semibold text-[var(--red)]">
                <Flame size={15} /> 連續 {estimate.streakDays} 天
              </span>
            )}
            <span>今日 {estimate.todayCount} 題</span>
            <span>
              已練習 {practiced} / {QUESTIONS.length} 題
              {accuracy !== null && `・正確率 ${accuracy}%`}
            </span>
          </span>
        </div>

        <div className="mt-4 space-y-3">
          {estimate.categories.map((c) => (
            <div key={c.category}>
              <div className="flex items-baseline gap-2 text-sm">
                <span className="font-semibold">{CATEGORY_LABELS[c.category]}</span>
                <span className="text-xs text-[var(--dim)]">
                  權重 {Math.round(c.weight * 100)}%・智能配題{" "}
                  {Math.round(estimate.desiredMix[c.category] * 100)}%
                </span>
                {c.seen >= 5 && c.deficit > 0.25 && (
                  <span className="rounded-md bg-[var(--red-bg)] px-1.5 py-0.5 text-xs font-bold text-[var(--red)]">
                    弱點加強
                  </span>
                )}
                {c.seen >= 5 && c.deficit < -0.25 && (
                  <span className="rounded-md bg-[var(--green-bg)] px-1.5 py-0.5 text-xs font-bold text-[var(--green)]">
                    相對優勢
                  </span>
                )}
                <span className="ml-auto font-semibold">
                  {c.accuracy === null
                    ? "尚未練習"
                    : `${Math.round(c.accuracy * 100)}%（${c.correct}/${c.seen}）`}
                </span>
              </div>
              <div
                className="mt-1 h-2.5 overflow-hidden rounded-full bg-[var(--surface-alt)]"
                role="progressbar"
                aria-valuenow={c.accuracy === null ? 0 : Math.round(c.accuracy * 100)}
                aria-valuemin={0}
                aria-valuemax={100}
                aria-label={`${CATEGORY_LABELS[c.category]}正確率`}
              >
                <div
                  className={`h-full rounded-full transition-all ${
                    c.seen >= 5 && c.deficit > 0.25
                      ? "bg-[var(--red)]"
                      : "bg-[var(--green)]"
                  }`}
                  style={{ width: `${c.accuracy === null ? 0 : c.accuracy * 100}%` }}
                />
              </div>
            </div>
          ))}
        </div>

        {(topWeakTopic || dueCards > 0 || wrongCount > 0) && (
          <div className="mt-4 rounded-xl bg-[var(--surface-alt)] px-4 py-3 text-sm leading-relaxed">
            <p className="inline-flex items-center gap-1.5 font-bold">
              <Brain size={15} /> 系統建議
            </p>
            <p className="mt-1">
              {dueCards > 0 && `先複習到期的 ${dueCards} 張複習卡；`}
              {weakest && weakest.deficit > 0.15
                ? `智能出題會稍微加重「${CATEGORY_LABELS[weakest.category]}」，但以沒做過的新題為主、考點分散`
                : "智能出題會維持各類均衡，以沒做過的新題為主、考點分散"}
              {topWeakTopic &&
                `；考點「${topWeakTopic.topic}」目前正確率 ${Math.round(topWeakTopic.accuracy * 100)}%，會適量補強`}
              {wrongCount > 0 &&
                `；錯題本 ${wrongCount} 題約一週後才會少量間隔重出，不會馬上重複`}
              。
            </p>
            {estimate.weakTopics.length > 0 && (
              <div className="mt-2 flex flex-wrap gap-1.5">
                {estimate.weakTopics.map((t) => (
                  <span
                    key={t.topic}
                    className="rounded-full bg-[var(--surface)] px-2.5 py-1 text-xs font-semibold"
                  >
                    {CATEGORY_LABELS[t.category]}・{t.topic}{" "}
                    {Math.round(t.accuracy * 100)}%
                  </span>
                ))}
              </div>
            )}
          </div>
        )}

        <details className="mt-3 text-sm text-[var(--dim)]">
          <summary className="cursor-pointer font-semibold">
            預估分數與難度怎麼算？（權重說明）
          </summary>
          <ul className="mt-2 list-disc space-y-1 pl-5 leading-relaxed">
            <li>難度已重新校準：原本的題庫偏基礎到中等，多數標為 Lv1–Lv3；Lv4–Lv5 保留給比照正式多益高分段的仿真題（長句幹、同詞性陷阱選項、聽力間接回應與改寫選項）。答對難題對能力估計的加分比答對簡單題高。</li>
            <li>類別權重：聽力 25%、閱讀 25%、單字 17.5%、文法 17.5%、片語 15%；聽力分數由聽力能力推估，閱讀分數由單字／片語／文法／閱讀推估，各 495 分。資料少的類別會先向整體能力收縮，避免少量題目造成分數暴衝。</li>
            <li>近期表現權重較重（45 天半衰期衰減），模擬考答案權重為練習的 1.15 倍。</li>
            <li>答題速度會影響預估：每題依題型有時間預算（Part 5 約 20–30 秒、Part 7 約 65 秒），「慢但對」表示懂但不熟，在正式考試可能來不及寫完，所以預估分會打折（最多約 −28 分）、區間變寬；「快又對」則小幅加分。作答中系統不會給提示、也不會換下一題，速度只在結算後反應在預估分數、複習建議與之後題組的配題比例。</li>
            <li>只答對簡單題無法證明高分：Lv4–Lv5 作答不足 25 題時，預估區間會維持較寬、信心度最高只到「中」，多做 Lv4–Lv5 題與總模擬考後推估才會收斂。</li>
            <li>練習時目標難度約讓你有六成答對率：連續答對會升難度，答錯會先降難度鞏固再爬回來。</li>
            <li>智能推薦抽題以沒做過的新題為最優先，同一組會分散考點、答案與情境（旅遊／餐飲／購物／交通／健康／天氣／日常／娛樂／社區等，商務辦公題在一組裡最多約占三分之一）、難度取一個區間而不是只挑最接近目標的那幾題；弱點類別與考點只小幅加重，錯題約一週後才少量間隔重出，避免一直做到類似題。</li>
          </ul>
        </details>

        {sessions.length > 0 && (
          <ul className="mt-4 space-y-1.5 border-t border-[var(--border)] pt-3">
            {sessions.slice(0, 5).map((s) => (
              <li key={s.id} className="flex items-center gap-2 text-sm">
                <span className="text-[var(--dim)]">
                  {new Date(s.createdAt).toLocaleDateString("zh-TW", {
                    month: "numeric",
                    day: "numeric",
                  })}
                </span>
                <span>
                  {s.mode === "exam" ? "模擬考" : "練習"}・{s.category}
                </span>
                <span className="ml-auto font-semibold">
                  {s.correct}/{s.total}（{Math.round((s.correct / s.total) * 100)}%）
                </span>
                <span className="inline-flex items-center gap-1 text-[var(--dim)]">
                  <Clock size={13} /> {fmtTime(s.durationSec)}
                </span>
              </li>
            ))}
          </ul>
        )}
      </section>


      {/* 答題速度與熟練度 */}
      <section
        aria-label="答題速度與熟練度"
        className="mt-5 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-4"
      >
        <div className="flex flex-wrap items-center gap-2">
          <h2 className="inline-flex items-center gap-2 font-semibold">
            <Zap size={18} className="text-[var(--red)]" /> 答題速度與熟練度
          </h2>
          <span className="ml-auto text-sm text-[var(--dim)]">
            {estimate.pace.n >= 15
              ? `已分析 ${estimate.pace.n} 題計時作答`
              : `再做 ${Math.max(0, 15 - estimate.pace.n)} 題計時作答，系統開始分析你的節奏`}
          </span>
        </div>
        <p className="mt-2 text-sm leading-relaxed text-[var(--dim)]">
          系統默默記錄每題用時、改答案與聽力重播次數，作答中不打擾你、不給提示、也不換下一題。
          「太久」依題型預算判斷：Part 5 約 20–30 秒、Part 3/4 約 38 秒、Part 7 約 65 秒。
          結算後才反應：慢但對會讓預估分打折並建議加入複習卡，快而錯會在之後用新題確認是粗心還是真不懂。
        </p>
        {estimate.pace.n >= 15 ? (
          <>
            <div className="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-4">
              <div className="rounded-xl bg-[var(--surface-alt)] px-3 py-3 text-center">
                <p className="font-exam text-3xl font-bold text-[var(--green)]">
                  {estimate.pace.fluency === null ? "—" : `${estimate.pace.fluency}%`}
                </p>
                <p className="text-sm font-semibold">熟練度</p>
                <p className="text-xs text-[var(--dim)]">答對題中不慢的比例</p>
              </div>
              <div className="rounded-xl bg-[var(--surface-alt)] px-3 py-3 text-center">
                <p className="font-exam text-3xl font-bold text-[var(--amber)]">
                  {Math.round(estimate.pace.slowCorrectShare * 100)}%
                </p>
                <p className="text-sm font-semibold">慢但對</p>
                <p className="text-xs text-[var(--dim)]">懂但不熟・預估打折中</p>
              </div>
              <div className="rounded-xl bg-[var(--surface-alt)] px-3 py-3 text-center">
                <p className="font-exam text-3xl font-bold text-[var(--red)]">
                  {Math.round(estimate.pace.fastWrongShare * 100)}%
                </p>
                <p className="text-sm font-semibold">快而錯</p>
                <p className="text-xs text-[var(--dim)]">疑似猜測／粗心／陷阱</p>
              </div>
              <div className="rounded-xl bg-[var(--surface-alt)] px-3 py-3 text-center">
                <p className="font-exam text-3xl font-bold">
                  {estimate.pace.medianRatio === null
                    ? "—"
                    : `${Math.round(estimate.pace.medianRatio * 100)}%`}
                </p>
                <p className="text-sm font-semibold">節奏中位數</p>
                <p className="text-xs text-[var(--dim)]">用時佔題型預算比例</p>
              </div>
            </div>
            <div className="mt-4 space-y-2.5">
              {estimate.pace.byCategory
                .filter((c) => c.n >= 5)
                .map((c) => (
                  <div key={c.category} className="flex flex-wrap items-baseline gap-x-2 text-sm">
                    <span className="font-semibold">{CATEGORY_LABELS[c.category]}</span>
                    <span className="text-[var(--dim)]">
                      節奏 {c.medianRatio === null ? "—" : `${Math.round(c.medianRatio * 100)}% 預算`}
                      ・慢但對 {Math.round(c.slowCorrectRate * 100)}%
                      ・快而錯 {Math.round(c.fastWrongRate * 100)}%
                    </span>
                    {c.slowCorrectRate >= 0.25 && (
                      <span className="rounded-md bg-[var(--amber-bg)] px-1.5 py-0.5 text-xs font-bold text-[var(--amber)]">
                        懂但不熟・之後題組會多給一點這類新題練速度
                      </span>
                    )}
                    {c.fastWrongRate >= 0.15 && (
                      <span className="rounded-md bg-[var(--red-bg)] px-1.5 py-0.5 text-xs font-bold text-[var(--red)]">
                        常被陷阱騙或太急
                      </span>
                    )}
                  </div>
                ))}
            </div>
            {(estimate.pace.slowTopics.length > 0 ||
              estimate.pace.fastWrongTopics.length > 0 ||
              estimate.pace.hesitation.changedAccuracy !== null ||
              estimate.pace.replay.avgPlays !== null ||
              (estimate.pace.fatigue.ratioDelta ?? 0) > 0.35) && (
              <div className="mt-4 rounded-xl bg-[var(--surface-alt)] px-4 py-3 text-sm leading-relaxed">
                <p className="inline-flex items-center gap-1.5 font-bold">
                  <Brain size={15} /> 系統學到的事
                </p>
                <ul className="mt-1.5 list-disc space-y-1 pl-5">
                  {estimate.pace.slowTopics.map((t) => (
                    <li key={`slow-${t.topic}`}>
                      「{CATEGORY_LABELS[t.category]}・{t.topic}」常慢但對（{t.slowCorrect}/{t.n} 題）：
                      觀念有、速度還沒跟上，適合加入複習卡並用新題練熟練度。
                    </li>
                  ))}
                  {estimate.pace.fastWrongTopics.map((t) => (
                    <li key={`fast-${t.topic}`}>
                      「{CATEGORY_LABELS[t.category]}・{t.topic}」常快而錯（{t.fastWrong}/{t.n} 題）：
                      可能被陷阱選項騙了，系統之後會用不同題目確認，不會馬上降難度。
                    </li>
                  ))}
                  {estimate.pace.hesitation.changedAccuracy !== null &&
                    estimate.pace.hesitation.keptAccuracy !== null && (
                      <li>
                        你改答案後答對率 {Math.round(estimate.pace.hesitation.changedAccuracy * 100)}%，
                        不改答案時 {Math.round(estimate.pace.hesitation.keptAccuracy * 100)}%
                        {estimate.pace.hesitation.changedAccuracy >=
                        estimate.pace.hesitation.keptAccuracy
                          ? "——改答案對你通常是好事，猶豫時值得再想一次。"
                          : "——改答案常常把對的改錯，第一直覺比較可靠。"}
                      </li>
                    )}
                  {estimate.pace.replay.avgPlays !== null && estimate.pace.replay.n >= 5 && (
                    <li>
                      聽力平均每段播 {estimate.pace.replay.avgPlays.toFixed(1)} 次
                      {estimate.pace.replay.replayAccuracy !== null &&
                      estimate.pace.replay.onceAccuracy !== null
                        ? `；重播後答對率 ${Math.round(estimate.pace.replay.replayAccuracy * 100)}%，只播一次時 ${Math.round(estimate.pace.replay.onceAccuracy * 100)}%。正式多益只播一次，這是之後要練的重點。`
                        : "。正式多益只播一次，之後可以試著只聽一遍就作答。"}
                    </li>
                  )}
                  {(estimate.pace.fatigue.ratioDelta ?? 0) > 0.35 &&
                    estimate.pace.fatigue.sessions >= 2 && (
                      <li>
                        你做長題組時後半段會明顯變慢，像是疲勞；系統會把那段表現打折看待，
                        不當成真實程度。拆成 20 題一組效果可能更好。
                      </li>
                    )}
                </ul>
              </div>
            )}
          </>
        ) : (
          <p className="mt-3 rounded-xl bg-[var(--surface-alt)] px-4 py-3 text-sm leading-relaxed">
            先做一組智能練習，系統就會開始分辨你哪些題是「快又對」（真熟練）、
            哪些是「慢但對」（懂但不熟）、哪些是「快而錯」（猜測或被陷阱騙），
            並據此調整預估分數與複習安排。
          </p>
        )}
      </section>

      {/* 開始練習設定 */}
      <section className="mt-5 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-5">
        <h2 className="inline-flex items-center gap-2 text-lg font-bold">
          <GraduationCap size={20} /> 自訂練習
        </h2>

        <p className="mt-4 text-sm text-[var(--dim)]">模式</p>
        <div className="mt-2 grid grid-cols-2 gap-2">
          {(
            [
              ["practice", "練習模式", "智能適應難度，題組一起送出看詳解"],
              ["exam", "模擬考模式", "依能力配難度，計時交卷檢討"],
            ] as const
          ).map(([value, label, sub]) => (
            <button
              key={value}
              type="button"
              aria-pressed={mode === value}
              onClick={() => setMode(value)}
              className={`rounded-xl px-3 py-3 text-left ${
                mode === value
                  ? "bg-[var(--accent)] text-[var(--on-accent)]"
                  : "bg-[var(--surface-alt)]"
              }`}
            >
              <span className="block font-semibold">{label}</span>
              <span className="block text-xs opacity-75">{sub}</span>
            </button>
          ))}
        </div>

        <p className="mt-4 text-sm text-[var(--dim)]">題目範圍</p>
        <div className="mt-2 grid grid-cols-3 gap-2 sm:grid-cols-4">
          {poolOptions.map((opt) => (
            <button
              key={opt.value}
              type="button"
              aria-pressed={pool === opt.value}
              onClick={() => setPool(opt.value)}
              className={`rounded-xl px-2 py-2.5 text-center ${
                pool === opt.value
                  ? "bg-[var(--accent)] text-[var(--on-accent)]"
                  : "bg-[var(--surface-alt)]"
              }`}
            >
              <span className="block text-sm font-semibold">{opt.label}</span>
              <span className="block text-xs opacity-75">{opt.sub}</span>
            </button>
          ))}
        </div>

        <div className="mt-4 flex items-center justify-between gap-3">
          <span className="text-sm">
            <span className="font-semibold">動態難度</span>
            <span className="block text-xs text-[var(--dim)]">
              {adaptive
                ? "依每題答對／答錯即時升降，優先新題並分散考點，弱點小幅加重"
                : "隨機抽題，優先沒練過的題目"}
            </span>
          </span>
          <button
            type="button"
            role="switch"
            aria-checked={adaptive}
            aria-label="動態難度"
            onClick={() => setAdaptive((v) => !v)}
            className={`relative h-8 w-14 shrink-0 rounded-full transition-colors ${
              adaptive ? "bg-[var(--green)]" : "bg-[var(--surface-alt)]"
            }`}
          >
            <span
              className={`absolute top-1 h-6 w-6 rounded-full bg-white shadow transition-all ${
                adaptive ? "left-7" : "left-1"
              }`}
            />
          </button>
        </div>

        {adaptive && (
          <>
            <p className="mt-4 text-sm text-[var(--dim)]">難度策略</p>
            <div className="mt-2 grid grid-cols-3 gap-2">
              {(
                [
                  ["easy", "鞏固基礎", "比目前能力低一階"],
                  ["auto", "自動適應", "約六成答對率"],
                  ["hard", "挑戰進階", "比目前能力高一階"],
                ] as const
              ).map(([value, label, sub]) => (
                <button
                  key={value}
                  type="button"
                  aria-pressed={strategy === value}
                  onClick={() => setStrategy(value)}
                  className={`rounded-xl px-2 py-2.5 text-center ${
                    strategy === value
                      ? "bg-[var(--accent)] text-[var(--on-accent)]"
                      : "bg-[var(--surface-alt)]"
                  }`}
                >
                  <span className="block text-sm font-semibold">{label}</span>
                  <span className="block text-xs opacity-75">{sub}</span>
                </button>
              ))}
            </div>
          </>
        )}

        <p className="mt-4 text-sm text-[var(--dim)]">
          {isGroupedPool ? "組數（題組整組作答）" : "題數"}
        </p>
        <div className="mt-2 grid grid-cols-4 gap-2">
          {countOptions.map((n) => (
            <button
              key={n}
              type="button"
              aria-pressed={selectedCount === n}
              onClick={() => setCount(n)}
              className={`rounded-xl px-2 py-2.5 text-center font-semibold ${
                selectedCount === n
                  ? "bg-[var(--accent)] text-[var(--on-accent)]"
                  : "bg-[var(--surface-alt)]"
              }`}
            >
              {n} {isGroupedPool ? "組" : "題"}
            </button>
          ))}
        </div>

        {poolSize === 0 ? (
          <p className="mt-4 rounded-xl bg-[var(--surface-alt)] px-3 py-3 text-sm">
            {pool === "wrong"
              ? "錯題本目前是空的，先做一組練習，答錯的題目會自動收進來。"
              : "還沒有收藏題，在題目詳解裡點「收藏」即可加入。"}
          </p>
        ) : (
          <button
            type="button"
            onClick={() =>
              onStart({
                mode,
                pool,
                count: Math.min(selectedCount, poolSize),
                groupCount: isGroupedPool
                  ? Math.min(selectedCount, poolSize)
                  : undefined,
                adaptive,
                strategy,
              })
            }
            className="mt-5 flex w-full items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3.5 text-lg font-bold text-white"
          >
            <Play size={20} />
            開始{mode === "exam" ? "模擬考" : "練習"}（
            {Math.min(selectedCount, poolSize)} {isGroupedPool ? "組" : "題"}
            {mode === "exam"
              ? `・約 ${fmtTime(Math.min(selectedCount, poolSize) * (pool === "reading" ? 250 : pool === "listening" ? 95 : 45))}`
              : ""}
            ）
          </button>
        )}
      </section>

      {/* 入口 */}
      <section className="mt-5 grid grid-cols-2 gap-2 sm:grid-cols-4">
        <button
          type="button"
          onClick={onCards}
          className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-3 py-4 text-left"
        >
          <Layers size={20} className="text-[var(--green)]" />
          <span className="mt-2 block font-semibold">複習卡</span>
          <span className="block text-xs text-[var(--dim)]">
            {cards.length === 0
              ? "從詳解加入單字／片語／文法卡"
              : dueCards > 0
                ? `${dueCards} 張到期・共 ${cards.length} 張`
                : `共 ${cards.length} 張，暫無到期`}
          </span>
        </button>
        <button
          type="button"
          onClick={() => onReview("wrong")}
          className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-3 py-4 text-left"
        >
          <Flame size={20} className="text-[var(--red)]" />
          <span className="mt-2 block font-semibold">錯題本</span>
          <span className="block text-xs text-[var(--dim)]">{wrongCount} 題待複習</span>
        </button>
        <button
          type="button"
          onClick={() => onReview("fav")}
          className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-3 py-4 text-left"
        >
          <Bookmark size={20} className="text-[var(--amber)]" />
          <span className="mt-2 block font-semibold">收藏題</span>
          <span className="block text-xs text-[var(--dim)]">{favCount} 題</span>
        </button>
        <button
          type="button"
          onClick={onBrowse}
          className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-3 py-4 text-left"
        >
          <Library size={20} />
          <span className="mt-2 block font-semibold">題庫瀏覽</span>
          <span className="block text-xs text-[var(--dim)]">搜尋 {QUESTIONS.length} 題・依難度篩選</span>
        </button>
      </section>

      {/* 交給 Claude：下載交接檔，上傳到 Claude App 讓它接手 */}
      <section
        aria-label="交給 Claude"
        className="mt-5 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-4"
      >
        <h2 className="flex items-center gap-2 font-semibold">
          <Download size={18} /> 交給 Claude
        </h2>
        <p className="mt-1.5 text-sm leading-relaxed text-[var(--dim)]">
          點下面按鈕，手機會開啟分享選單：選「儲存到檔案」存檔，或直接傳給 Claude App，
          再貼上開場提示詞，Claude 就能依規格重建或接手這個程式。檔案包含產品規格、
          你的偏好、智能出題邏輯與目前的學習進度快照；完整版另外附全部 {QUESTIONS.length} 題題庫。
        </p>
        <div className="mt-3 flex flex-wrap gap-2">
          <button
            type="button"
            disabled={handoffBusy}
            onClick={() => void downloadHandoff(false)}
            className="inline-flex items-center gap-1.5 rounded-full bg-[var(--accent)] px-4 py-2 text-sm font-semibold text-[var(--on-accent)] disabled:opacity-50"
          >
            <Download size={15} /> {handoffBusy ? "準備中…" : "取得說明版（建議先上傳）"}
          </button>
          <button
            type="button"
            disabled={handoffBusy}
            onClick={() => void downloadHandoff(true)}
            className="inline-flex items-center gap-1.5 rounded-full border border-[var(--border)] px-4 py-2 text-sm font-semibold disabled:opacity-50"
          >
            <Download size={15} /> 取得完整版（含題庫）
          </button>
          <button
            type="button"
            onClick={copyClaudePrompt}
            className="inline-flex items-center gap-1.5 rounded-full border border-[var(--border)] px-4 py-2 text-sm font-semibold"
          >
            <Copy size={15} /> 複製開場提示詞
          </button>
        </div>
        {handoffNote && (
          <p role="status" className="mt-3 text-sm text-[var(--green)]">
            {handoffNote}
          </p>
        )}
        {handoffFallbackText && (
          <textarea
            aria-label="交接檔全文"
            readOnly
            value={handoffFallbackText}
            onFocus={(e) => e.currentTarget.select()}
            className="mt-3 h-48 w-full rounded-xl border border-[var(--border)] bg-[var(--surface-alt)] p-3 text-xs leading-relaxed"
          />
        )}
      </section>

      {totalSeen > 0 && (
        <div className="mt-8 text-center">
          {confirmReset ? (
            <span className="inline-flex flex-wrap items-center justify-center gap-2 text-sm">
              確定要清除全部進度、錯題本、收藏與複習卡？
              <button
                type="button"
                className="rounded-full bg-[var(--red)] px-3 py-1 font-semibold text-white"
                onClick={() => {
                  onReset();
                  setConfirmReset(false);
                }}
              >
                確定清除
              </button>
              <button
                type="button"
                className="rounded-full border border-[var(--border)] px-3 py-1"
                onClick={() => setConfirmReset(false)}
              >
                取消
              </button>
            </span>
          ) : (
            <button
              type="button"
              className="inline-flex items-center gap-1 text-sm text-[var(--dim)]"
              onClick={() => setConfirmReset(true)}
            >
              <Trash2 size={14} /> 重置學習進度
            </button>
          )}
        </div>
      )}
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

/**
 * Reorders a fixed set so questions from the same conversation / passage sit
 * next to each other (stable: groups keep their first-appearance order).
 */
function groupTogether(questions: Question[]): Question[] {
  const emitted = new Set<string>();
  const out: Question[] = [];
  for (const q of questions) {
    if (!q.groupId || q.part === 1 || q.part === 2) {
      out.push(q);
    } else if (!emitted.has(q.groupId)) {
      emitted.add(q.groupId);
      out.push(...questions.filter((x) => x.groupId === q.groupId));
    }
  }
  return out;
}

/** A picked grouped question brings its unpicked siblings along as one block. */
function expandGroup(picked: Question, pool: Question[]): Question[] {
  if (!picked.groupId || picked.part === 1 || picked.part === 2) return [picked];
  const siblings = pool.filter((q) => q.groupId === picked.groupId);
  return siblings.length > 1 ? siblings : [picked];
}

function QuizScreen({
  setup,
  candidates,
  total,
  estimate,
  statsById,
  cardKeys,
  onAddCards,
  onToggleFavorite,
  onFinish,
  onQuit,
}: {
  setup: QuizSetup;
  candidates: Question[];
  total: number;
  estimate: Estimate;
  statsById: Map<string, Stat>;
  cardKeys: Set<string>;
  onAddCards: (cards: CardPayload[]) => void;
  onToggleFavorite: (q: Question, fav: boolean) => void;
  onFinish: (result: QuizResult) => void;
  onQuit: () => void;
}) {
  const adaptivePractice =
    setup.adaptive &&
    setup.mode === "practice" &&
    setup.pool !== "listening" &&
    setup.pool !== "reading" &&
    !setup.mock;
  const ctx: SelectionContext = useMemo(
    () => ({
      estimate,
      statsById,
      strategyOffset: strategyOffset(setup.strategy),
    }),
    [estimate, statsById, setup.strategy],
  );
  const offset = strategyOffset(setup.strategy);

  const [theta, setTheta] = useState(estimate.theta);
  const [selected, setSelected] = useState<Question[]>(() => {
    if (!adaptivePractice) return groupTogether(candidates.slice(0, total));
    const first = pickNext(
      candidates,
      ctx,
      estimate.theta - 0.5 + offset,
      { vocab: 0, phrase: 0, grammar: 0, listening: 0, reading: 0 },
      0,
    );
    return first
      ? expandGroup(first, candidates)
      : groupTogether(candidates.slice(0, 1));
  });
  const [currentBlock, setCurrentBlock] = useState(0);
  const [answers, setAnswers] = useState<(number | null)[]>(() =>
    Array(selected.length).fill(null) as null[],
  );
  const [revealed, setRevealed] = useState<boolean[]>(
    () => Array(selected.length).fill(false) as boolean[],
  );
  const [responseMs, setResponseMs] = useState<(number | null)[]>(() =>
    Array(selected.length).fill(null) as null[],
  );
  // Hesitation signals for the pace analysis: answer changes per question.
  const [answerChanges, setAnswerChanges] = useState<number[]>(() =>
    Array(selected.length).fill(0) as number[],
  );
  const [elapsed, setElapsed] = useState(0);
  const [audioPlays, setAudioPlays] = useState<Record<string, number>>({});
  const [confirmQuit, setConfirmQuit] = useState(false);
  const [confirmSubmit, setConfirmSubmit] = useState(false);
  const finishedRef = useRef(false);
  const startRef = useRef(Date.now());
  const blockStartRef = useRef(Date.now());
  // Incremental per-question timing: time since the previous first answer
  // in this block (or block start), so grouped questions each get their
  // own pace instead of all sharing the block clock.
  const lastFirstAnswerAtRef = useRef(Date.now());
  const sectionRef = useRef<HTMLElement | null>(null);

  // Keeping a group intact can push an adaptive set a few questions past the
  // requested count; the displayed total follows the real set size.
  const totalTarget = Math.max(total, selected.length);
  const timeLimit =
    setup.mode !== "exam"
      ? null
      : setup.mock
        ? 40 * 60
        : total * (setup.pool === "reading" ? 60 : setup.pool === "listening" ? 50 : 45);
  const remaining = timeLimit === null ? null : Math.max(0, timeLimit - elapsed);

  const blocks = blocksOf(selected);
  const block = blocks[currentBlock] ?? blocks[0] ?? { key: "empty", indices: [] };
  const firstIndex = block.indices[0] ?? 0;
  const lastIndex = block.indices[block.indices.length - 1] ?? firstIndex;
  const firstQ = selected[firstIndex] as Question;
  const blockSize = block.indices.length;
  const isGroup = blockSize > 1;
  const answeredCount = answers.filter((a) => a !== null).length;
  const blockAnswered = block.indices.filter((i) => answers[i] !== null).length;
  const blockRevealed =
    setup.mode === "practice" && block.indices.every((i) => revealed[i]);
  const blockCorrect = block.indices.filter(
    (i) => answers[i] === selected[i]?.answer,
  ).length;
  const targetB = theta - 0.5 + offset;
  const targetLevel = levelForB(targetB);
  const atFrontier = currentBlock === blocks.length - 1;
  const poolExhausted = adaptivePractice && selected.length >= candidates.length;
  const isLastOverall =
    atFrontier && (selected.length >= totalTarget || poolExhausted);
  const unanswered = selected.length - answeredCount;
  const groupBaseLabel = firstQ.groupLabel?.replace(/・第 \d+\/\d+ 題$/, "");

  const finish = (finalAnswers: (number | null)[]) => {
    if (finishedRef.current) return;
    finishedRef.current = true;
    let thetaAfter = theta;
    if (setup.mode === "exam") {
      let t = estimate.theta;
      selected.forEach((qq, i) => {
        t = updateTheta(t, difficultyOf(qq).b, finalAnswers[i] === qq.answer, i);
      });
      thetaAfter = t;
    }
    onFinish({
      setup,
      questions: selected,
      answers: finalAnswers,
      responseMs,
      answerChanges,
      audioPlays: selected.map(
        (qq) => audioPlays[qq.groupId ?? qq.id] ?? 0,
      ),
      durationSec: Math.round((Date.now() - startRef.current) / 1000),
      thetaBefore: estimate.theta,
      thetaAfter,
    });
  };

  useEffect(() => {
    const t = setInterval(() => {
      setElapsed(Math.floor((Date.now() - startRef.current) / 1000));
    }, 500);
    return () => clearInterval(t);
  }, []);

  useEffect(() => {
    if (remaining === 0) finish(answers);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [remaining]);

  useEffect(() => {
    blockStartRef.current = Date.now();
    lastFirstAnswerAtRef.current = Date.now();
    // A group page is long; always start it from the audio / passage.
    window.scrollTo({ top: 0 });
  }, [currentBlock]);

  // Listening media comes from database blob storage; generate this
  // group's clip/photo on first use and prefetch the next group so it
  // is ready when the user moves on.
  const [, setMediaVersion] = useState(0);
  useEffect(() => {
    if (questionNeedsMedia(firstQ)) {
      ensureGroupMedia(firstQ.groupId, () =>
        setMediaVersion((v) => v + 1),
      );
    }
    const nextBlock = blocks[currentBlock + 1];
    const nextQ = nextBlock ? selected[nextBlock.indices[0] ?? 0] : undefined;
    if (nextQ && questionNeedsMedia(nextQ)) {
      ensureGroupMedia(nextQ.groupId, () => setMediaVersion((v) => v + 1));
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [currentBlock, firstQ.id, firstQ.audio, firstQ.image]);

  /** Practice mode: reveal a whole block at once and update ability from it. */
  const revealBlock = (
    indices: number[],
    finalAnswers: (number | null)[],
    baseAnswered: number,
  ) => {
    setRevealed((prev) => {
      const next = [...prev];
      for (const i of indices) next[i] = true;
      return next;
    });
    if (setup.adaptive) {
      setTheta((t) => {
        let nt = t;
        indices.forEach((qi, k) => {
          const qq = selected[qi];
          if (qq) {
            nt = updateTheta(
              nt,
              difficultyOf(qq).b,
              finalAnswers[qi] === qq.answer,
              baseAnswered + k,
            );
          }
        });
        return nt;
      });
    }
  };

  const choose = (qIndex: number, optIdx: number) => {
    if (setup.mode === "practice" && revealed[qIndex]) return;
    const isFirstAnswer = answers[qIndex] === null;
    const next = [...answers];
    next[qIndex] = optIdx;
    setAnswers(next);
    if (isFirstAnswer) {
      const now = Date.now();
      const times = [...responseMs];
      times[qIndex] =
        now - Math.max(blockStartRef.current, lastFirstAnswerAtRef.current);
      lastFirstAnswerAtRef.current = now;
      setResponseMs(times);
    } else if (answers[qIndex] !== optIdx) {
      // Changing an answer is a hesitation signal, recorded silently;
      // it never triggers a hint or changes the next question.
      setAnswerChanges((prev) => {
        const nextChanges = [...prev];
        nextChanges[qIndex] = (nextChanges[qIndex] ?? 0) + 1;
        return nextChanges;
      });
    }
    // Single questions reveal instantly as before; a group waits until the
    // whole set is answered and submitted together.
    if (setup.mode === "practice" && !isGroup) {
      revealBlock([qIndex], next, answeredCount);
    }
    setConfirmSubmit(false);
  };

  const submitBlock = () => {
    if (blockAnswered < blockSize) return;
    revealBlock(block.indices, answers, answeredCount - blockSize);
    requestAnimationFrame(() => {
      sectionRef.current?.scrollIntoView({ block: "start" });
    });
  };

  const goNext = () => {
    if (!atFrontier) {
      setCurrentBlock((c) => c + 1);
      window.scrollTo({ top: 0 });
      return;
    }
    if (selected.length >= totalTarget) return;
    // Adaptive practice: choose the next question (or whole group) now,
    // based on the ability estimate updated by the block just submitted.
    // The per-slot difficulty offset cycles around the target so a set
    // samples a band of difficulties instead of only the narrow slice of
    // the bank sitting exactly at the target; `selected` lets the picker
    // avoid repeating the same topic / answer within the set.
    const slotOffsets = [0, -0.35, 0.35, -0.15, 0.6, -0.5, 0.15, -0.25];
    const slotOffset = slotOffsets[selected.length % slotOffsets.length] ?? 0;
    const counts: Record<Category, number> = { vocab: 0, phrase: 0, grammar: 0, listening: 0, reading: 0 };
    for (const s of selected) counts[s.category]++;
    const chosenIds = new Set(selected.map((s) => s.id));
    const rest = candidates.filter((c) => !chosenIds.has(c.id));
    const nextQ =
      pickNext(rest, ctx, targetB + slotOffset, counts, selected.length, selected) ??
      rest[0];
    if (!nextQ) return;
    const groupQs = expandGroup(nextQ, rest);
    setSelected((prev) => [...prev, ...groupQs]);
    setAnswers((prev) => [...prev, ...groupQs.map(() => null)]);
    setRevealed((prev) => [...prev, ...groupQs.map(() => false)]);
    setResponseMs((prev) => [...prev, ...groupQs.map(() => null)]);
    setAnswerChanges((prev) => [...prev, ...groupQs.map(() => 0)]);
    setCurrentBlock(blocks.length);
    window.scrollTo({ top: 0 });
  };

  const unitLabel = isGroup ? "組" : "題";

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <div className="flex flex-wrap items-center gap-2 pt-4">
        {confirmQuit ? (
          <>
            <span className="text-sm font-semibold">結束測驗？未交卷的作答不會記錄。</span>
            <button
              type="button"
              className="rounded-full bg-[var(--red)] px-3 py-1 text-sm font-semibold text-white"
              onClick={onQuit}
            >
              結束
            </button>
            <button
              type="button"
              className="rounded-full border border-[var(--border)] px-3 py-1 text-sm"
              onClick={() => setConfirmQuit(false)}
            >
              繼續作答
            </button>
          </>
        ) : (
          <>
            <button
              type="button"
              aria-label="結束測驗"
              className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] bg-[var(--surface)] px-3 py-1.5 text-sm"
              onClick={() => setConfirmQuit(true)}
            >
              <X size={15} /> 結束
            </button>
            <span className="text-sm text-[var(--dim)]">
              {setup.mock
                ? `總模擬考・${firstQ.category === "listening" ? "聽力" : "閱讀"}`
                : `${setup.mode === "exam" ? "模擬考" : "練習"}・${poolLabel(setup.pool)}`}
            </span>
            {setup.adaptive && (
              <span className="inline-flex items-center gap-1 rounded-full bg-[var(--green-bg)] px-2.5 py-1 text-xs font-bold text-[var(--green)]">
                <Brain size={13} />
                {adaptivePractice
                  ? `智能適應中・目標 Lv${targetLevel} ${DIFFICULTY_LABELS[targetLevel - 1]}`
                  : "已依能力配難度"}
              </span>
            )}
            <span
              className={`ml-auto inline-flex items-center gap-1 rounded-full px-3 py-1.5 text-sm font-semibold ${
                remaining !== null && remaining <= 60
                  ? "bg-[var(--red-bg)] text-[var(--red)]"
                  : "bg-[var(--surface)]"
              }`}
            >
              <Timer size={15} />
              {remaining !== null ? fmtTime(remaining) : fmtTime(elapsed)}
            </span>
          </>
        )}
      </div>

      <div className="mt-4 flex items-center gap-3">
        <span className="text-sm font-semibold">
          {setup.pool === "listening" || setup.pool === "reading"
            ? `第 ${currentBlock + 1} / ${blocks.length} 組`
            : `第 ${firstIndex + 1}${isGroup ? `–${lastIndex + 1}` : ""} / ${totalTarget} 題`}
        </span>
        <div
          className="h-2 flex-1 overflow-hidden rounded-full bg-[var(--surface-alt)]"
          role="progressbar"
          aria-valuenow={answeredCount}
          aria-valuemin={0}
          aria-valuemax={totalTarget}
          aria-label="作答進度"
        >
          <div
            className="h-full rounded-full bg-[var(--accent)] transition-all"
            style={{ width: `${(answeredCount / totalTarget) * 100}%` }}
          />
        </div>
        <span className="text-sm text-[var(--dim)]">
          {setup.pool === "listening" || setup.pool === "reading"
            ? `已完成 ${blocks.filter((b) => b.indices.every((i) => answers[i] !== null)).length} 組`
            : `已答 ${answeredCount}`}
        </span>
      </div>

      <section
        ref={sectionRef}
        className="mt-4 scroll-mt-4 rounded-3xl border border-[var(--border)] bg-[var(--surface)] px-5 py-5"
      >
        {isGroup && (
          <div className="flex flex-wrap items-center gap-2">
            <span className="inline-flex items-center gap-1.5 rounded-full bg-[var(--red-bg)] px-3 py-1 text-xs font-bold text-[var(--red)]">
              <Layers size={13} />
              題組{groupBaseLabel ? `・${groupBaseLabel}` : ""}・本組 {blockSize} 題
            </span>
            <span className="text-xs text-[var(--dim)]">
              {setup.mode === "practice"
                ? blockRevealed
                  ? "本組答案已一起送出，詳解在每題下方"
                  : "整組題目一起顯示，全部填完後一起送出答案"
                : "整組題目一起顯示，可自由修改本組答案"}
            </span>
            <span className="ml-auto text-xs font-semibold text-[var(--dim)]">
              本組已答 {blockAnswered} / {blockSize}
            </span>
          </div>
        )}

        {firstQ.category === "listening" && !firstQ.audio && (
          <div className={isGroup ? "mt-4" : ""}>
            <MediaPlaceholder
              kind="audio"
              status={firstQ.audioStatus}
              onRetry={() =>
                retryGroupMedia(firstQ.groupId, () =>
                  setMediaVersion((v) => v + 1),
                )
              }
            />
          </div>
        )}
        {firstQ.audio && (
          <div className={isGroup ? "mt-4" : ""}>
            <AudioPlayer
              key={firstQ.groupId ?? firstQ.id}
              src={firstQ.audio}
              label={
                firstQ.part === 1
                  ? "聽四個敘述"
                  : firstQ.part === 2
                    ? "聽問題與三個回應"
                    : firstQ.part === 3
                      ? `聽對話（本組 ${blockSize} 題共用）`
                      : `聽短講（本組 ${blockSize} 題共用）`
              }
              playLimit={setup.mock ? 2 : null}
              playsUsed={audioPlays[firstQ.groupId ?? firstQ.id] ?? 0}
              onPlayStart={() =>
                setAudioPlays((prev) => ({
                  ...prev,
                  [firstQ.groupId ?? firstQ.id]:
                    (prev[firstQ.groupId ?? firstQ.id] ?? 0) + 1,
                }))
              }
            />
          </div>
        )}
        {firstQ.part === 1 && !firstQ.image && (
          <div className="mt-4">
            <MediaPlaceholder
              kind="image"
              status={firstQ.imageStatus}
              onRetry={() =>
                retryGroupMedia(firstQ.groupId, () =>
                  setMediaVersion((v) => v + 1),
                )
              }
            />
          </div>
        )}
        {firstQ.image && (
          <div className="mt-4">
            <img
              src={firstQ.image}
              alt="Part 1 照片描述題的照片"
              className="mx-auto max-h-[420px] w-full rounded-2xl object-contain"
            />
          </div>
        )}
        {firstQ.graphic && (
          <div className="mt-4">
            <GraphicBox question={firstQ} />
          </div>
        )}
        {firstQ.category === "reading" && firstQ.stimulus && (
          <div className={isGroup ? "mt-4" : ""}>
            <StimulusBox
              question={firstQ}
              highlightBlanks={block.indices
                .map((i) => selected[i]?.blankIndex)
                .filter((n): n is number => n !== undefined)}
            />
          </div>
        )}

        {blockRevealed && isGroup && (
          <div className="mt-4 rounded-2xl bg-[var(--surface-alt)] px-4 py-3">
            <p
              className={`text-lg font-bold ${
                blockCorrect === blockSize
                  ? "text-[var(--green)]"
                  : "text-[var(--text)]"
              }`}
              role="status"
            >
              本組答對 {blockCorrect} / {blockSize} 題
              {blockCorrect === blockSize
                ? "，全對！"
                : "，看每題下方詳解複習一下"}
            </p>
            {adaptivePractice && !isLastOverall && (
              <p className="mt-1 text-sm text-[var(--dim)]">
                系統已依本組表現調整，下一題目標難度 Lv{targetLevel}{" "}
                {DIFFICULTY_LABELS[targetLevel - 1]}。
              </p>
            )}
            {firstQ.category === "listening" && firstQ.stimulus && (
              <div className="mt-3">
                <StimulusBox question={firstQ} />
              </div>
            )}
          </div>
        )}

        {block.indices.map((qIndex, posInBlock) => {
          const q = selected[qIndex] as Question;
          const qRevealed = setup.mode === "practice" && (revealed[qIndex] ?? false);
          const fav = statsById.get(q.id)?.favorite ?? false;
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
              <div className="flex flex-wrap items-center gap-2">
                {isGroup && (
                  <span className="rounded-md bg-[var(--accent)] px-2 py-0.5 text-xs font-bold text-[var(--on-accent)]">
                    第 {qIndex + 1} 題
                  </span>
                )}
                <span className="rounded-md bg-[var(--surface-alt)] px-2 py-0.5 text-xs font-bold">
                  {q.id}
                </span>
                <span className="text-xs font-semibold text-[var(--dim)]">
                  {!isGroup && q.groupLabel ? `${q.groupLabel}・` : ""}
                  {CATEGORY_LABELS[q.category]}・{q.topic}
                </span>
                <DifficultyChip question={q} />
                <button
                  type="button"
                  aria-label={fav ? `取消收藏 ${q.id}` : `收藏 ${q.id}`}
                  className="ml-auto inline-flex items-center gap-1 rounded-full border border-[var(--border)] px-3 py-1 text-sm"
                  onClick={() => onToggleFavorite(q, !fav)}
                >
                  <Star size={15} className={fav ? "fill-[var(--amber)] text-[var(--amber)]" : ""} />
                  {fav ? "已收藏" : "收藏"}
                </button>
              </div>

              {(q.part === 1 || q.part === 2) && !qRevealed ? (
                <p className="mt-4 text-lg leading-relaxed">
                  {q.part === 1
                    ? "看照片，聽四個敘述，選出最符合照片的一個。"
                    : "聽問題與三個回應，選出最適合的回答。"}
                  <span className="block text-sm text-[var(--dim)]">
                    {q.part === 1
                      ? "比照多益 Part 1：四個敘述只會唸出，不會印在題目上。音檔會依序唸 Option A、Option B、Option C、Option D，每個敘述之間有停頓區隔。"
                      : "比照多益 Part 2：問題與選項只會唸出，不會印在題目上。音檔會依序唸 Option A、Option B、Option C，每個選項之間有停頓區隔。"}
                  </span>
                </p>
              ) : (
                <p className="font-exam mt-4 text-xl leading-relaxed">{q.stem}</p>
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
                      aria-label={
                        (q.part === 1 || q.part === 2) && !qRevealed
                          ? `第 ${qIndex + 1} 題 Option ${LETTERS[i]}（聽音檔中的敘述）`
                          : `第 ${qIndex + 1} 題選項 ${LETTERS[i]} ${opt}`
                      }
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
                        {qRevealed && i === q.answer ? (
                          <Check size={16} />
                        ) : qRevealed && selectedOpt ? (
                          <X size={16} />
                        ) : (
                          LETTERS[i]
                        )}
                      </span>
                      <span className={`font-exam ${opt.length > 40 ? "text-[15px] leading-snug" : "text-lg"}`}>
                        {(q.part === 1 || q.part === 2) && !qRevealed ? `Option ${LETTERS[i]}` : opt}
                      </span>
                    </button>
                  );
                })}
              </div>

              {qRevealed && (
                <>
                  <p
                    className={`mt-4 text-lg font-bold ${
                      answers[qIndex] === q.answer ? "text-[var(--green)]" : "text-[var(--red)]"
                    }`}
                    role="status"
                  >
                    {answers[qIndex] === q.answer ? "答對了！" : "答錯了，看詳解複習一下"}
                    {!isGroup && adaptivePractice && !isLastOverall && (
                      <span className="ml-2 text-sm font-semibold text-[var(--dim)]">
                        {answers[qIndex] === q.answer
                          ? `下一題難度將提升（目標 Lv${targetLevel}）`
                          : `下一題先降一點難度鞏固（目標 Lv${targetLevel}）`}
                      </span>
                    )}
                  </p>
                  <Explanation
                    question={q}
                    userAnswer={answers[qIndex] ?? null}
                    cardKeys={cardKeys}
                    onAddCards={onAddCards}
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
          onClick={() => {
            setCurrentBlock((c) => Math.max(0, c - 1));
            window.scrollTo({ top: 0 });
          }}
          className="inline-flex items-center gap-1 rounded-xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3 font-semibold disabled:opacity-40"
        >
          <ChevronLeft size={18} /> 上一{unitLabel}
        </button>
        {setup.mode === "exam" ? (
          !isLastOverall ? (
            <button
              type="button"
              onClick={goNext}
              className="inline-flex flex-1 items-center justify-center gap-1 rounded-xl bg-[var(--accent)] px-4 py-3 font-bold text-[var(--on-accent)]"
            >
              下一{unitLabel} <ChevronRight size={18} />
            </button>
          ) : confirmSubmit ? (
            <button
              type="button"
              onClick={() => finish(answers)}
              className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3 font-bold text-white"
            >
              {unanswered > 0 ? `還有 ${unanswered} 題未答，確定交卷` : "確定交卷"}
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
            {blockAnswered < blockSize
              ? `本組還剩 ${blockSize - blockAnswered} 題未答，填完一起送出`
              : `送出本組答案（${blockSize} 題一起送出）`}
          </button>
        ) : !isLastOverall ? (
          <button
            type="button"
            disabled={!blockRevealed}
            onClick={goNext}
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

      {setup.mode === "exam" && (
        <div className="mt-5">
          <p className="text-xs font-semibold text-[var(--dim)]">
            題號導航（點選跳到該題所在的題組）
          </p>
          <div className="mt-2 flex flex-wrap gap-1.5">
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
                    if (target >= 0) setCurrentBlock(target);
                    window.scrollTo({ top: 0 });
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
        </div>
      )}
    </div>
  );
}

/* ---------- 結果與詳解 ---------- */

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
  estimate,
  statsById,
  cardKeys,
  onAddCards,
  onToggleFavorite,
  onRetryWrong,
  onAgain,
  onHome,
  onCards,
}: {
  result: QuizResult;
  estimate: Estimate;
  statsById: Map<string, Stat>;
  cardKeys: Set<string>;
  onAddCards: (cards: CardPayload[]) => void;
  onToggleFavorite: (q: Question, fav: boolean) => void;
  onRetryWrong: (wrong: Question[]) => void;
  onAgain: () => void;
  onHome: () => void;
  onCards: () => void;
}) {
  const [filter, setFilter] = useState<"all" | "wrong">("all");
  const [openIds, setOpenIds] = useState<Set<string>>(
    () =>
      new Set(
        result.questions
          .filter((q, i) => result.answers[i] !== q.answer)
          .map((q) => q.id),
      ),
  );
  const total = result.questions.length;
  const correct = result.questions.filter(
    (q, i) => result.answers[i] === q.answer,
  ).length;
  const wrongQuestions = result.questions.filter(
    (q, i) => result.answers[i] !== q.answer,
  );
  const pct = Math.round((correct / total) * 100);
  const avgLevel =
    result.questions.reduce((n, q) => n + difficultyOf(q).level, 0) / total;
  const paceSec = total > 0 ? Math.round(result.durationSec / total) : 0;
  const wrongCardsToAdd = wrongQuestions
    .map(buildMainCard)
    .filter((c) => !cardKeys.has(c.cardKey));
  const sessionPace = analyzeSessionPace(
    result.questions.map((q, i) => ({
      question: q,
      correct: result.answers[i] === q.answer,
      responseMs: result.responseMs[i] ?? null,
      answerChanges: result.answerChanges[i] ?? 0,
      audioPlays: result.audioPlays[i] ?? 0,
    })),
  );
  const slowCardsToAdd = sessionPace.slowCorrectQuestions
    .map(buildMainCard)
    .filter((c) => !cardKeys.has(c.cardKey));

  const catBreakdown = (Object.keys(CATEGORY_LABELS) as Category[])
    .map((cat) => {
      const idx = result.questions
        .map((q, i) => ({ q, i }))
        .filter(({ q }) => q.category === cat);
      const c = idx.filter(({ q, i }) => result.answers[i] === q.answer).length;
      return { cat, total: idx.length, correct: c };
    })
    .filter((c) => c.total > 0);

  const shown = result.questions
    .map((q, i) => ({ q, i }))
    .filter(({ q, i }) => filter === "all" || result.answers[i] !== q.answer);

  const toggleOpen = (id: string) =>
    setOpenIds((prev) => {
      const next = new Set(prev);
      if (next.has(id)) next.delete(id);
      else next.add(id);
      return next;
    });

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-10">
      <section className="mt-6 rounded-3xl bg-[var(--accent)] px-5 py-6 text-center text-[var(--on-accent)]">
        <Trophy size={28} className="mx-auto" />
        <p className="font-exam mt-2 text-5xl font-bold">{pct}%</p>
        <p className="mt-1 text-sm opacity-85">
          答對 {correct} / {total} 題・
          {result.setup.mock
            ? "總模擬考 50 題"
            : `${result.setup.mode === "exam" ? "模擬考" : "練習"}・${poolLabel(result.setup.pool)}`}
          ・用時 {fmtTime(result.durationSec)}
          （平均每題 {paceSec} 秒）・平均難度 Lv{avgLevel.toFixed(1)}
        </p>
        {estimate.score !== null && (
          <p className="mx-auto mt-3 inline-flex items-center gap-2 rounded-full bg-white/10 px-4 py-1.5 text-sm font-semibold">
            <Sparkles size={15} />
            預估多益成績更新為 {estimate.score} 分（區間 {estimate.rangeLow}–
            {estimate.rangeHigh}）
          </p>
        )}
        <div className="mx-auto mt-4 flex max-w-lg flex-wrap justify-center gap-2">
          {catBreakdown.map(({ cat, total: t, correct: c }) => (
            <div key={cat} className="min-w-[72px] flex-1 rounded-xl bg-white/10 px-2 py-2">
              <p className="text-xs opacity-80">{CATEGORY_LABELS[cat]}</p>
              <p className="font-semibold">
                {c}/{t}
              </p>
            </div>
          ))}
        </div>
        {result.setup.mock &&
          (() => {
            const section = (cats: Category[]) => {
              const idx = result.questions
                .map((q, i) => ({ q, i }))
                .filter(({ q }) => cats.includes(q.category));
              const c = idx.filter(({ q, i }) => result.answers[i] === q.answer).length;
              return { correct: c, total: idx.length, score: mockSectionScore(c, idx.length) };
            };
            const listening = section(["listening"]);
            const reading = section(["vocab", "phrase", "grammar", "reading"]);
            const parts = [1, 2, 3, 4, 5, 6, 7].map((part) => {
              const idx = result.questions
                .map((q, i) => ({ q, i }))
                .filter(({ q }) => (q.part ?? 5) === part);
              const c = idx.filter(({ q, i }) => result.answers[i] === q.answer).length;
              return { part, correct: c, total: idx.length };
            });
            return (
              <div className="mx-auto mt-4 max-w-lg">
                <div className="grid grid-cols-3 gap-2">
                  {(
                    [
                      ["聽力 Listening", listening],
                      ["閱讀 Reading", reading],
                    ] as const
                  ).map(([label, sec]) => (
                    <div key={label} className="rounded-xl bg-white/10 px-2 py-3">
                      <p className="text-xs opacity-80">{label}</p>
                      <p className="font-exam text-3xl font-bold">{sec.score}</p>
                      <p className="text-xs opacity-80">
                        答對 {sec.correct}/{sec.total}・/ 495
                      </p>
                    </div>
                  ))}
                  <div className="rounded-xl bg-[var(--red)] px-2 py-3 text-white">
                    <p className="text-xs opacity-85">總分推估</p>
                    <p className="font-exam text-3xl font-bold">
                      {listening.score + reading.score}
                    </p>
                    <p className="text-xs opacity-85">/ 990・僅供參考</p>
                  </div>
                </div>
                <div className="mt-2 flex flex-wrap justify-center gap-1.5">
                  {parts.map(({ part, correct: c, total: t }) => (
                    <span
                      key={part}
                      className="rounded-full bg-white/10 px-2.5 py-1 text-xs font-semibold"
                    >
                      Part {part}：{c}/{t}
                    </span>
                  ))}
                </div>
              </div>
            );
          })()}
        <p className="mt-4 text-sm opacity-85">
          {pct >= 90
            ? "非常出色，接近滿分水準！下一組系統會再拉高難度。"
            : pct >= 70
              ? "表現不錯，把錯題詳解看完會更穩。"
              : pct >= 50
                ? "有基礎了，錯題已收進錯題本，系統會間隔重出幫你鞏固。"
                : "別灰心，先把下面每一題詳解看懂，再重練錯題；下一組難度會先降一點。"}
        </p>
      </section>

      <div className="mt-4 flex flex-wrap gap-2">
        {wrongQuestions.length > 0 && (
          <button
            type="button"
            onClick={() => onRetryWrong(wrongQuestions)}
            className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[var(--red)] px-4 py-3 font-bold text-white"
          >
            <RotateCcw size={18} /> 重練錯題（{wrongQuestions.length} 題）
          </button>
        )}
        <button
          type="button"
          onClick={onAgain}
          className="inline-flex flex-1 items-center justify-center gap-2 rounded-xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3 font-bold"
        >
          <Play size={18} /> 再來一組
        </button>
        <button
          type="button"
          onClick={onHome}
          className="inline-flex items-center justify-center gap-2 rounded-xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3 font-bold"
        >
          <Home size={18} /> 首頁
        </button>
      </div>

      {wrongCardsToAdd.length > 0 && (
        <button
          type="button"
          onClick={() => onAddCards(wrongCardsToAdd)}
          className="mt-2 flex w-full items-center justify-center gap-2 rounded-xl bg-[var(--green-bg)] px-4 py-3 font-bold text-[var(--green)]"
        >
          <Layers size={18} />
          把 {wrongCardsToAdd.length} 道錯題重點加入複習卡（間隔複習）
        </button>
      )}
      {wrongQuestions.length > 0 && wrongCardsToAdd.length === 0 && (
        <button
          type="button"
          onClick={onCards}
          className="mt-2 flex w-full items-center justify-center gap-2 rounded-xl bg-[var(--green-bg)] px-4 py-3 font-bold text-[var(--green)]"
        >
          <Layers size={18} /> 錯題重點已在複習卡中，前往複習
        </button>
      )}


      {/* 系統觀察：答題速度與猶豫（不打擾作答，結算後才反應） */}
      {sessionPace.timed >= 5 && (
        <section
          aria-label="系統觀察：答題速度分析"
          className="mt-5 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-4"
        >
          <h2 className="inline-flex items-center gap-2 font-bold">
            <Hourglass size={18} className="text-[var(--red)]" /> 系統觀察：這組的答題節奏
          </h2>
          <p className="mt-1 text-sm leading-relaxed text-[var(--dim)]">
            系統默默記錄了每題用時、改答案與重播次數，作答中不給提示、也不換下一題；
            結算後才用來調整預估分數與複習安排。每題的「太久」是依題型預算判斷
            （Part 5 約 20–30 秒、Part 7 約 65 秒），不是固定秒數。
          </p>
          <div className="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-4">
            {(
              [
                ["fluent", "快又對", "熟練", "var(--green)"],
                ["slowCorrect", "慢但對", "懂但不熟", "var(--amber)"],
                ["fastWrong", "快而錯", "疑似猜測／粗心", "var(--red)"],
                ["slowWrong", "慢又錯", "觀念缺口", "var(--red)"],
              ] as [PaceClass, string, string, string][]
            ).map(([cls, label, sub, color]) => (
              <div key={cls} className="rounded-xl bg-[var(--surface-alt)] px-3 py-3 text-center">
                <p className="font-exam text-3xl font-bold" style={{ color }}>
                  {sessionPace.counts[cls]}
                </p>
                <p className="text-sm font-semibold">{label}</p>
                <p className="text-xs text-[var(--dim)]">{sub}</p>
              </div>
            ))}
          </div>
          <ul className="mt-3 list-disc space-y-1.5 pl-5 text-sm leading-relaxed">
            {sessionPace.counts.slowCorrect > 0 && (
              <li>
                有 {sessionPace.counts.slowCorrect} 題「慢但對」：觀念懂、但還沒變成反射。
                正式多益有時間壓力，這類題在預估分數裡會被打折；建議把這些題的重點加入複習卡，
                之後系統也會在新的題組裡用同考點的新題驗證你有沒有變快（不會換掉下一題）。
              </li>
            )}
            {sessionPace.counts.fastWrong > 0 && (
              <li>
                有 {sessionPace.counts.fastWrong} 題「快而錯」：可能是猜的、粗心，或被選項陷阱騙了。
                系統不會馬上降難度，而是之後用不同題目確認你是不是真的不懂。
              </li>
            )}
            {sessionPace.counts.slowWrong > 0 && (
              <li>
                有 {sessionPace.counts.slowWrong} 題「慢又錯」：比較像觀念或單字真的有缺口，
                先把下面詳解看懂，錯題已進錯題本，約一週後間隔重出。
              </li>
            )}
            {sessionPace.counts.fluent >= Math.max(3, total / 3) && (
              <li>
                「快又對」有 {sessionPace.counts.fluent} 題，熟練度不錯，預估分數的可信度因此提高。
              </li>
            )}
            {sessionPace.changedCount > 0 && (
              <li>
                你改了 {sessionPace.changedCount} 題的答案。系統會長期追蹤「改答案後答對率」，
                之後在首頁告訴你改答案對你到底是好是壞。
              </li>
            )}
            {sessionPace.totalReplays > 0 && (
              <li>
                聽力共重播 {sessionPace.totalReplays} 次。正式多益只播一次，
                系統會把重播後才答對的題目在預估時看得保守一點。
              </li>
            )}
            {sessionPace.fatigue && sessionPace.fatigue.ratioDelta > 0.35 && (
              <li>
                後半段明顯變慢（用時約多 {Math.round(sessionPace.fatigue.ratioDelta * 100)}% 的預算）
                {sessionPace.fatigue.accuracyDelta < -0.1
                  ? "、正確率也下滑，像是疲勞了"
                  : ""}
                。這段表現系統會打折看待，不會當成你的真實程度扣分；下次可以拆成兩組做。
              </li>
            )}
          </ul>
          {slowCardsToAdd.length > 0 && (
            <button
              type="button"
              onClick={() => onAddCards(slowCardsToAdd)}
              className="mt-3 flex w-full items-center justify-center gap-2 rounded-xl bg-[var(--amber-bg)] px-4 py-3 font-bold text-[var(--amber)]"
            >
              <Layers size={18} />
              把 {slowCardsToAdd.length} 道「慢但對」的重點加入複習卡（練熟練度）
            </button>
          )}
        </section>
      )}

      <div className="mt-6 flex items-center gap-2">
        <h2 className="inline-flex items-center gap-2 text-lg font-bold">
          <BookOpen size={19} /> 逐題詳解
        </h2>
        <div className="ml-auto flex rounded-full border border-[var(--border)] bg-[var(--surface)] p-1">
          {(
            [
              ["all", `全部 ${total}`],
              ["wrong", `只看錯題 ${wrongQuestions.length}`],
            ] as const
          ).map(([value, label]) => (
            <button
              key={value}
              type="button"
              aria-pressed={filter === value}
              onClick={() => setFilter(value)}
              className={`rounded-full px-3 py-1.5 text-sm font-semibold ${
                filter === value
                  ? "bg-[var(--accent)] text-[var(--on-accent)]"
                  : "text-[var(--dim)]"
              }`}
            >
              {label}
            </button>
          ))}
        </div>
      </div>

      {shown.length === 0 ? (
        <p className="mt-6 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-8 text-center text-[var(--dim)]">
          全部答對，沒有錯題！
        </p>
      ) : (
        <div className="mt-3 space-y-2.5">
          {shown.map(({ q, i }) => {
            const isCorrect = result.answers[i] === q.answer;
            const open = openIds.has(q.id);
            const fav = statsById.get(q.id)?.favorite ?? false;
            return (
              <div
                key={q.id}
                className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-3"
              >
                <button
                  type="button"
                  aria-expanded={open}
                  aria-label={`第 ${i + 1} 題 ${q.id} ${isCorrect ? "答對" : "答錯"}，${open ? "收合" : "展開"}詳解`}
                  className="flex w-full items-start gap-3 text-left"
                  onClick={() => toggleOpen(q.id)}
                >
                  <span
                    className={`mt-0.5 flex h-7 w-7 shrink-0 items-center justify-center rounded-full text-white ${
                      isCorrect ? "bg-[var(--green)]" : "bg-[var(--red)]"
                    }`}
                  >
                    {isCorrect ? <Check size={15} /> : <X size={15} />}
                  </span>
                  <span className="min-w-0 flex-1">
                    <span className="font-exam block text-[15px] leading-snug">
                      {i + 1}. {q.stem}
                    </span>
                    <span className="mt-1 block text-xs text-[var(--dim)]">
                      {q.id}・{q.groupLabel ? `${q.groupLabel}・` : ""}{CATEGORY_LABELS[q.category]}・{q.topic}・Lv
                      {difficultyOf(q).level}・正確答案 ({LETTERS[q.answer]}){" "}
                      {q.options[q.answer]}
                      {!isCorrect &&
                        (result.answers[i] === null
                          ? "・未作答"
                          : `・你的答案 (${LETTERS[result.answers[i] as number]}) ${q.options[result.answers[i] as number]}`)}
                      {(() => {
                        const v = sessionPace.verdicts[i];
                        if (!v || v.sec === null) return null;
                        return (
                          <>
                            {" "}・用時 {Math.round(v.sec)} 秒（預算 {v.budgetSec} 秒）・
                            {PACE_LABELS[v.cls]}
                            {(result.answerChanges[i] ?? 0) > 0 &&
                              `・改答案 ${result.answerChanges[i]} 次`}
                            {(result.audioPlays[i] ?? 0) > 1 &&
                              `・重播 ${(result.audioPlays[i] ?? 0) - 1} 次`}
                          </>
                        );
                      })()}
                    </span>
                  </span>
                  <ChevronDown
                    size={18}
                    className={`mt-1 shrink-0 text-[var(--dim)] transition-transform ${open ? "rotate-180" : ""}`}
                  />
                </button>
                {open && (
                  <div>
                    <div className="mt-2 flex justify-end">
                      <button
                        type="button"
                        aria-label={fav ? `取消收藏 ${q.id}` : `收藏 ${q.id}`}
                        className="inline-flex items-center gap-1 rounded-full border border-[var(--border)] px-3 py-1 text-sm"
                        onClick={() => onToggleFavorite(q, !fav)}
                      >
                        <Star
                          size={15}
                          className={fav ? "fill-[var(--amber)] text-[var(--amber)]" : ""}
                        />
                        {fav ? "已收藏" : "收藏"}
                      </button>
                    </div>
                    <Explanation
                      question={q}
                      userAnswer={result.answers[i] ?? null}
                      cardKeys={cardKeys}
                      onAddCards={onAddCards}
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

function ReviewScreen({
  tab,
  statsById,
  cardKeys,
  onAddCards,
  onToggleFavorite,
  onStartQuiz,
  onClearWrong,
  onBack,
}: {
  tab: "wrong" | "fav";
  statsById: Map<string, Stat>;
  cardKeys: Set<string>;
  onAddCards: (cards: CardPayload[]) => void;
  onToggleFavorite: (q: Question, fav: boolean) => void;
  onStartQuiz: (setup: QuizSetup) => void;
  onClearWrong: () => void;
  onBack: () => void;
}) {
  const [activeTab, setActiveTab] = useState(tab);
  const [confirmClear, setConfirmClear] = useState(false);
  const wrongQs = QUESTIONS.filter((q) => statsById.get(q.id)?.inWrongBook);
  const favQs = QUESTIONS.filter((q) => statsById.get(q.id)?.favorite);
  const list = activeTab === "wrong" ? wrongQs : favQs;
  const cardsToAdd = list
    .map(buildMainCard)
    .filter((c) => !cardKeys.has(c.cardKey));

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
        <h1 className="text-lg font-bold">{activeTab === "wrong" ? "錯題本" : "收藏題"}</h1>
      </div>

      <div className="mt-4 grid grid-cols-2 gap-2">
        <button
          type="button"
          aria-pressed={activeTab === "wrong"}
          onClick={() => setActiveTab("wrong")}
          className={`rounded-xl px-3 py-3 font-semibold ${
            activeTab === "wrong"
              ? "bg-[var(--red)] text-white"
              : "border border-[var(--border)] bg-[var(--surface)]"
          }`}
        >
          錯題本（{wrongQs.length}）
        </button>
        <button
          type="button"
          aria-pressed={activeTab === "fav"}
          onClick={() => setActiveTab("fav")}
          className={`rounded-xl px-3 py-3 font-semibold ${
            activeTab === "fav"
              ? "bg-[var(--accent)] text-[var(--on-accent)]"
              : "border border-[var(--border)] bg-[var(--surface)]"
          }`}
        >
          收藏題（{favQs.length}）
        </button>
      </div>

      {list.length > 0 ? (
        <>
          <button
            type="button"
            onClick={() =>
              onStartQuiz({
                mode: "practice",
                pool: activeTab,
                count: Math.min(20, list.length),
                adaptive: true,
                strategy: "auto",
              })
            }
            className="mt-4 flex w-full items-center justify-center gap-2 rounded-xl bg-[var(--accent)] px-4 py-3.5 font-bold text-[var(--on-accent)]"
          >
            <Play size={18} />
            {activeTab === "wrong" ? "智能重練錯題" : "練習收藏題"}（
            {Math.min(20, list.length)} 題）
          </button>
          {cardsToAdd.length > 0 && (
            <button
              type="button"
              onClick={() => onAddCards(cardsToAdd.slice(0, 60))}
              className="mt-2 flex w-full items-center justify-center gap-2 rounded-xl bg-[var(--green-bg)] px-4 py-3 font-bold text-[var(--green)]"
            >
              <Layers size={18} />
              把這 {Math.min(cardsToAdd.length, 60)} 題重點加入複習卡
            </button>
          )}
          <p className="mt-2 text-center text-xs text-[var(--dim)]">
            {activeTab === "wrong"
              ? "答對後題目會自動移出錯題本；智能出題會先出較久沒複習的錯題"
              : "在詳解中可取消收藏"}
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
                  <button
                    type="button"
                    className="rounded-full border border-[var(--border)] px-3 py-1"
                    onClick={() => setConfirmClear(false)}
                  >
                    取消
                  </button>
                </span>
              ) : (
                <button
                  type="button"
                  className="inline-flex items-center gap-1 text-sm text-[var(--dim)]"
                  onClick={() => setConfirmClear(true)}
                >
                  <Trash2 size={14} /> 清空錯題本
                </button>
              )}
            </div>
          )}
        </>
      ) : (
        <div className="mt-6 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-10 text-center">
          <p className="font-semibold">
            {activeTab === "wrong" ? "錯題本是空的" : "還沒有收藏題"}
          </p>
          <p className="mt-1 text-sm text-[var(--dim)]">
            {activeTab === "wrong"
              ? "做練習時答錯的題目會自動收進這裡，方便集中複習。"
              : "作答或看詳解時點「收藏」，就能把重點題收進這裡。"}
          </p>
          <button
            type="button"
            onClick={onBack}
            className="mt-4 rounded-xl bg-[var(--accent)] px-5 py-2.5 font-bold text-[var(--on-accent)]"
          >
            回首頁開始練習
          </button>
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
  const [kindFilter, setKindFilter] = useState<"all" | CardKind>("all");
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
    (c) => kindFilter === "all" || c.kind === kindFilter,
  );
  const kindCounts = (Object.keys(KIND_LABELS) as CardKind[]).map((k) => ({
    kind: k,
    n: cards.filter((c) => c.kind === k).length,
  }));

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
        間隔複習：記得的卡間隔會拉長（1 天 → 3 天 → 依熟練度倍增），忘記的卡 10
        分鐘後再出現。多數卡片背面附單字家族（原型／變形／相關單字／搭配），
        一次複習一整組字。在每題詳解點「加入單字／片語／文法卡」即可收卡。
      </p>

      {cards.length === 0 ? (
        <div className="mt-6 rounded-2xl border border-[var(--border)] bg-[var(--surface)] px-4 py-10 text-center">
          <Layers size={32} className="mx-auto text-[var(--dim)]" />
          <p className="mt-3 font-semibold">還沒有複習卡</p>
          <p className="mx-auto mt-1 max-w-md text-sm leading-relaxed text-[var(--dim)]">
            做練習時，每題詳解都有「加入單字卡／片語卡／文法卡」按鈕；選項旁的
            + 也能把單一字詞收進來。答錯的題目在結果頁可以一鍵全部加入。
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

              <button
                type="button"
                aria-label={
                  flipped
                    ? `複習卡背面：${current.back}`
                    : `複習卡正面：${current.front}，點一下看答案`
                }
                aria-expanded={flipped}
                onClick={() => setFlipped((v) => !v)}
                className={`mt-4 block w-full rounded-3xl border-2 px-5 py-6 text-left ${
                  flipped
                    ? "border-[var(--green)] bg-[var(--surface)]"
                    : "border-[var(--border)] bg-[var(--surface)]"
                }`}
              >
                <span className="flex flex-wrap items-center gap-2">
                  <span className="rounded-md bg-[var(--accent)] px-2 py-0.5 text-xs font-bold text-[var(--on-accent)]">
                    {KIND_LABELS[current.kind]}
                  </span>
                  <span className="text-xs text-[var(--dim)]">
                    來源 {current.questionId}
                    {QUESTION_BY_ID.get(current.questionId) &&
                      `・${QUESTION_BY_ID.get(current.questionId)?.topic}`}
                    ・已複習 {current.reps} 次
                    {current.lapses > 0 && `・忘記 ${current.lapses} 次`}
                  </span>
                </span>
                {!flipped ? (
                  <>
                    <span
                      className={`font-exam mt-5 block whitespace-pre-line font-bold leading-relaxed ${
                        current.front.length > 60
                          ? "text-lg"
                          : current.front.length > 25
                            ? "text-2xl"
                            : "text-4xl"
                      }`}
                    >
                      {current.front}
                    </span>
                    <span className="mt-6 block text-sm text-[var(--dim)]">
                      先在心裡想意思與用法，再點卡片看答案
                    </span>
                  </>
                ) : (
                  <>
                    <span className="font-exam mt-4 block whitespace-pre-line text-lg font-semibold leading-relaxed">
                      {current.back}
                    </span>
                    {current.example && (
                      <span className="mt-4 block whitespace-pre-line rounded-xl bg-[var(--surface-alt)] px-4 py-3 text-[15px] leading-relaxed">
                        {current.example}
                      </span>
                    )}
                    {!current.back.includes("單字家族") &&
                      (() => {
                        const fam =
                          familyForWord(current.front) ??
                          (() => {
                            const q = QUESTION_BY_ID.get(current.questionId);
                            return q ? familyForQuestion(q) : null;
                          })();
                        return fam ? (
                          <span className="mt-4 block whitespace-pre-line rounded-xl border border-[var(--border)] px-4 py-3 text-[15px] leading-relaxed">
                            {familyText(fam)}
                          </span>
                        ) : null;
                      })()}
                    <span className="mt-4 block text-sm text-[var(--dim)]">
                      點卡片可翻回正面；下方選你的記憶程度
                    </span>
                  </>
                )}
              </button>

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
            <div className="ml-auto flex gap-1.5">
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
                  {KIND_LABELS[kind]} {n}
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
                <span className="shrink-0 rounded-md bg-[var(--surface-alt)] px-2 py-0.5 text-xs font-bold">
                  {KIND_LABELS[card.kind]}
                </span>
                <span className="min-w-0 flex-1">
                  <span className="font-exam block truncate font-semibold">
                    {card.front}
                  </span>
                  <span className="block truncate text-xs text-[var(--dim)]">
                    {card.back.split("\n")[0]}・{card.questionId}・複習 {card.reps} 次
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

/* ---------- App ---------- */

export function App() {
  const queryClient = useQueryClient();
  const [screen, setScreen] = useState<Screen>({ name: "home" });
  const [notice, setNotice] = useState("");
  const [localCardKeys, setLocalCardKeys] = useState<Set<string>>(new Set());
  const nonceRef = useRef(0);

  // Start every screen at the top after it renders; scrolling in the click
  // handler happens before the new screen exists, so a long reading passage
  // would otherwise begin above the fold.
  useEffect(() => {
    window.scrollTo({ top: 0 });
    document.scrollingElement?.scrollTo({ top: 0 });
    document
      .querySelector<HTMLElement>("[data-generated-space-root]")
      ?.scrollTo({ top: 0 });
  }, [screen]);

  // The question bank lives in the database; load it once and populate
  // the shared collections before any screen renders.
  const bank = useQuery({
    queryKey: ["bank"],
    queryFn: () => api.getQuestionBank({}),
    staleTime: Infinity,
  });
  const bankReady = useMemo(() => {
    if (bank.data) {
      initBank(bank.data);
      return true;
    }
    return isBankLoaded();
  }, [bank.data]);

  // Background media seeding: any listening clip / Part 1 photo not yet
  // generated into blob storage is produced in batches after load, so
  // practice rarely waits on first-use generation. No UI entry point;
  // failures simply leave the lazy per-group path in place.
  const seedStartedRef = useRef(false);
  useEffect(() => {
    if (!bank.data || seedStartedRef.current) return;
    if (!bank.data.media.some((m) => m.status !== "ready")) return;
    seedStartedRef.current = true;
    void (async () => {
      try {
        // One modest batch per load; the post-submit seed covers the
        // bulk, and getMedia covers any group opened before its turn.
        await api.seedMedia({ limit: 8 });
        const fresh = await api.getQuestionBank({});
        applyMedia(fresh.media);
      } catch {
        seedStartedRef.current = false;
      }
    })();
  }, [bank.data]);

  const progress = useQuery({
    queryKey: ["progress"],
    queryFn: () => api.getProgress({}),
  });
  const statsById = useMemo(
    () => new Map((progress.data?.stats ?? []).map((s) => [s.questionId, s])),
    [progress.data],
  );
  const estimate = useMemo(
    () =>
      computeEstimate(
        progress.data?.stats ?? [],
        progress.data?.events ?? [],
        progress.data?.sessions ?? [],
      ),
    // bankReady: the ability model looks questions up in the bank.
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [progress.data, bankReady],
  );
  const cardKeys = useMemo(() => {
    const keys = new Set((progress.data?.cards ?? []).map((c) => c.cardKey));
    for (const k of localCardKeys) keys.add(k);
    return keys;
  }, [progress.data, localCardKeys]);

  const invalidate = () =>
    queryClient.invalidateQueries({ queryKey: ["progress"] });

  const record = useMutation({
    mutationFn: (result: QuizResult) =>
      api.recordSession({
        mode: result.setup.mode,
        category: result.setup.mock ? "總模擬考50題" : poolLabel(result.setup.pool),
        durationSec: result.durationSec,
        results: result.questions.map((q, i) => ({
          questionId: q.id,
          correct: result.answers[i] === q.answer,
          responseMs: result.responseMs[i] ?? null,
          difficultyB100: Math.round(difficultyOf(q).b * 100),
          answerChanges: result.answerChanges[i] ?? 0,
          audioPlays: result.audioPlays[i] ?? 0,
        })),
      }),
    onError: () => setNotice("成績儲存失敗，進度可能沒有更新，請檢查網路後再試。"),
    onSettled: invalidate,
  });

  const favorite = useMutation({
    mutationFn: (args: { questionId: string; favorite: boolean }) =>
      api.toggleFavorite(args),
    onError: () => setNotice("收藏儲存失敗，請再試一次。"),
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
    onSuccess: () => setLocalCardKeys(new Set()),
    onError: () => setNotice("重置進度失敗，請再試一次。"),
    onSettled: invalidate,
  });

  // Listening/reading sets keep each conversation/passage group together.
  // Groups are ordered least-seen first, then longest-ago-seen, so the
  // same conversation/passage does not keep coming back while others in
  // the (small) grouped pool are still untouched.
  const sortGroupsByFreshness = (groups: Question[][]): Question[][] => {
    const seenOf = (g: Question[]) =>
      g.reduce((n, q) => n + (statsById.get(q.id)?.seen ?? 0), 0);
    const lastSeenOf = (g: Question[]) =>
      Math.max(
        0,
        ...g.map((q) => {
          const at = statsById.get(q.id)?.updatedAt;
          return at ? new Date(at).getTime() : 0;
        }),
      );
    return groups.sort(
      (a, b) => seenOf(a) - seenOf(b) || lastSeenOf(a) - lastSeenOf(b),
    );
  };
  // Reorder freshness-sorted groups so a set spreads real-life scenes
  // (travel / dining / health / community...) instead of stacking
  // business groups, while unseen groups still come first overall.
  const orderGroupsByScene = (groups: Question[][]): Question[][] => {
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
        if (
          scene === "business" &&
          ordered.length > 0 &&
          businessGroups / ordered.length >= 0.34
        ) {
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
  };
  // Grouped pools are chosen by number of groups: pick whole conversations /
  // talks / passage sets, never a partial group.
  const pickGroupedSet = (pool: Question[], groupCount: number): Question[] => {
    const groups = orderGroupsByScene(sortGroupsByFreshness(shuffle(questionGroups(pool))));
    return groups.slice(0, groupCount).flat();
  };

  const startQuiz = (setup: QuizSetup) => {
    const pool = poolQuestions(setup.pool, statsById);
    if (pool.length === 0) return;
    let count = Math.min(setup.count, pool.length);
    let candidates: Question[];
    if (setup.pool === "listening" || setup.pool === "reading") {
      candidates = pickGroupedSet(pool, setup.groupCount ?? count);
      count = candidates.length;
    } else if (setup.adaptive && setup.mode === "practice") {
      // Whole pool stays available; each next question is chosen live.
      candidates = pool;
    } else if (setup.adaptive && setup.mode === "exam") {
      candidates = pickFixedSet(pool, count, {
        estimate,
        statsById,
        strategyOffset: strategyOffset(setup.strategy),
      });
    } else {
      const shuffled = shuffle(pool);
      const lastSeen = (q: Question) => {
        const at = statsById.get(q.id)?.updatedAt;
        return at ? new Date(at).getTime() : 0;
      };
      shuffled.sort(
        (a, b) =>
          (statsById.get(a.id)?.seen ?? 0) - (statsById.get(b.id)?.seen ?? 0) ||
          lastSeen(a) - lastSeen(b),
      );
      candidates = shuffled.slice(0, count);
    }
    setNotice("");
    nonceRef.current += 1;
    setScreen({
      name: "quiz",
      setup: { ...setup, count },
      candidates,
      total: count,
      nonce: nonceRef.current,
    });
    requestAnimationFrame(() => window.scrollTo({ top: 0 }));
  };

  // 50-question TOEIC-style mock covering every part, scaled from the real
  // 200-question proportions: Listening 25 (Part 1 x2, Part 2 x5, Part 3 x9,
  // Part 4 x9) then Reading 25 (Part 5 x9, Part 6 x4, Part 7 x12).
  // Groups stay together; unseen groups first.
  const startMock = () => {
    const byPart = (part: number) =>
      LISTENING_QUESTIONS.concat(READING_QUESTIONS).filter((q) => q.part === part);
    const pickGroups = (part: number, groupCount: number): Question[] => {
      const groups = orderGroupsByScene(
        sortGroupsByFreshness(shuffle(questionGroups(byPart(part)))),
      );
      return groups.slice(0, groupCount).flat();
    };
    // Part 7 groups vary in size (3-5 questions); pick a fresh-first
    // combination that totals exactly 12, like the real proportions.
    const pickPart7 = (): Question[] => {
      const groups = orderGroupsByScene(
        sortGroupsByFreshness(shuffle(questionGroups(byPart(7)))),
      );
      const picked: Question[][] = [];
      let total = 0;
      for (const g of groups) {
        if (total + g.length <= 12) {
          picked.push(g);
          total += g.length;
        }
        if (total === 12) break;
      }
      if (total < 12) {
        // Fill with the smallest remaining group even if it overshoots,
        // rather than leaving the mock short.
        const rest = groups
          .filter((g) => !picked.includes(g))
          .sort((a, b) => a.length - b.length);
        if (rest[0]) picked.push(rest[0]);
      }
      return picked.flat();
    };
    const part5: Question[] = (
      ["vocab", "phrase", "grammar"] as Category[]
    ).flatMap((cat) =>
      pickFixedSet(
        PART5_QUESTIONS.filter((q) => q.category === cat),
        3,
        { estimate, statsById, strategyOffset: 0 },
      ),
    );
    const questions = [
      ...pickGroups(1, 2),
      ...pickGroups(2, 5),
      ...pickGroups(3, 3),
      ...pickGroups(4, 3),
      ...shuffle(part5),
      ...pickGroups(6, 1),
      ...pickPart7(),
    ];
    setNotice("");
    nonceRef.current += 1;
    setScreen({
      name: "quiz",
      setup: {
        mode: "exam",
        pool: "smart",
        count: questions.length,
        adaptive: false,
        strategy: "auto",
        mock: true,
      },
      candidates: questions,
      total: questions.length,
      nonce: nonceRef.current,
    });
    requestAnimationFrame(() => window.scrollTo({ top: 0 }));
  };

  const handleFinish = (result: QuizResult) => {
    record.mutate(result);
    setScreen({ name: "result", result });
    window.scrollTo({ top: 0 });
  };

  const goHome = () => {
    setScreen({ name: "home" });
    window.scrollTo({ top: 0 });
  };

  const toggleFavorite = (q: Question, fav: boolean) =>
    favorite.mutate({ questionId: q.id, favorite: fav });
  const handleAddCards = (cards: CardPayload[]) => {
    if (cards.length > 0) addCards.mutate(cards);
  };

  return (
    <div className="min-h-screen bg-[var(--bg)] text-[var(--text)]">
      <SafeAreaTopScrim backgroundColor="var(--bg)" />
      {notice && (
        <div
          role="status"
          className="mx-auto mt-3 flex w-[calc(100%-2rem)] max-w-3xl items-center gap-2 rounded-xl bg-[var(--red-bg)] px-4 py-2.5 text-sm text-[var(--red)]"
        >
          <span className="flex-1">{notice}</span>
          <button type="button" aria-label="關閉通知" onClick={() => setNotice("")}>
            <X size={16} />
          </button>
        </div>
      )}
      {!bankReady ? (
        bank.isError ? (
          <div className="px-4 py-16 text-center">
            <p className="text-[var(--red)]">題庫載入失敗，請檢查網路後再試一次。</p>
            <button
              type="button"
              onClick={() => void bank.refetch()}
              aria-label="重新載入題庫"
              className="mt-4 rounded-full bg-[var(--accent)] px-5 py-2.5 font-bold text-[var(--on-accent)]"
            >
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
          onStart={startQuiz}
          onStartMock={startMock}
          onBrowse={() => setScreen({ name: "browse" })}
          onReview={(tab) => setScreen({ name: "review", tab })}
          onCards={() => setScreen({ name: "cards" })}
          onReset={() => reset.mutate()}
        />
      ) : screen.name === "quiz" ? (
        <QuizScreen
          key={screen.nonce}
          setup={screen.setup}
          candidates={screen.candidates}
          total={screen.total}
          estimate={estimate}
          statsById={statsById}
          cardKeys={cardKeys}
          onAddCards={handleAddCards}
          onToggleFavorite={toggleFavorite}
          onFinish={handleFinish}
          onQuit={goHome}
        />
      ) : screen.name === "result" ? (
        <ResultScreen
          result={screen.result}
          estimate={estimate}
          statsById={statsById}
          cardKeys={cardKeys}
          onAddCards={handleAddCards}
          onToggleFavorite={toggleFavorite}
          onRetryWrong={(wrong) => {
            nonceRef.current += 1;
            setScreen({
              name: "quiz",
              setup: {
                mode: "practice",
                pool: "wrong",
                count: wrong.length,
                adaptive: true,
                strategy: "auto",
              },
              candidates: wrong,
              total: wrong.length,
              nonce: nonceRef.current,
            });
            window.scrollTo({ top: 0 });
          }}
          onAgain={() => (screen.result.setup.mock ? startMock() : startQuiz(screen.result.setup))}
          onHome={goHome}
          onCards={() => setScreen({ name: "cards" })}
        />
      ) : screen.name === "browse" ? (
        <BrowseScreen
          statsById={statsById}
          cardKeys={cardKeys}
          onAddCards={handleAddCards}
          onToggleFavorite={toggleFavorite}
          onBack={goHome}
        />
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
          onStartQuiz={startQuiz}
          onClearWrong={() => clearWrong.mutate()}
          onBack={goHome}
        />
      )}
    </div>
  );
}
