// Question bank: the static file /bank.json (generated from the SQL seed
// in drizzle/0005, see scripts/build-bank.ts) plus media status from the
// listMedia action. The bank used to ship as authored data files plus mp3/jpg
// assets in the client bundle; it now lives in database tables
// (question_groups / questions / question_options / word_families /
// media_assets), and listening audio + Part 1 photos are stored as
// blobs generated from the stored transcripts/settings.
//
// App.tsx fetches the bank once on load and calls initBank() before
// rendering any screen, so the exported collections below are populated
// for the adaptive engine, handoff export, and every screen. Media
// URLs arrive with the bank when already generated; applyMedia()
// fills in the rest as getMedia/seedMedia produce them.

import type { MediaInfo } from "../../server/core/actions";

export interface BankPayload {
  groups: {
    id: string;
    part: number;
    category: string;
    title: string;
    stimulus: string;
    stimulusTitle: string;
    graphic: string | null;
    graphicTitle: string | null;
    scene: string | null;
  }[];
  questions: {
    id: string;
    groupId: string | null;
    category: Category;
    topic: string;
    stem: string;
    options: string[];
    glosses: string[];
    answer: number;
    translation: string;
    why: string;
    keyPoint: string;
    part: number | null;
    groupLabel: string | null;
    blankIndex: number | null;
    level: number | null;
    scene: string | null;
  }[];
  families: WordFamily[];
  media: BankMedia[];
}
export type BankMedia = MediaInfo;

export type Category = "vocab" | "phrase" | "grammar" | "listening" | "reading";

/** Real-life setting of a question (stored per question in the DB). */
export type Scene =
| "business"
| "travel"
| "dining"
| "shopping"
| "transport"
| "health"
| "weather"
| "daily"
| "entertainment"
| "community"
| "education"
| "technology";

/** Review-card kinds stored server-side (listening/reading key points become vocab cards). */
export type CardKind = "vocab" | "phrase" | "grammar";

export interface Question {
id: string;
category: Category;
topic: string;
stem: string;
options: string[];
glosses: string[];
answer: number;
translation: string;
why: string;
keyPoint: string;
/** TOEIC part 1-7. */
part?: number;
/** Questions sharing a conversation / talk / passage share a groupId. */
groupId?: string;
/** e.g. "Part 3 對話・第 2/3 題" */
groupLabel?: string;
/** Reading passage, or listening transcript (shown after answering). */
stimulus?: string;
stimulusTitle?: string;
/** Part 3/4 graphic (table / schedule / price list) shown before answering. */
graphic?: string;
graphicTitle?: string;
/** Blob URL of the listening audio, once generated and stored. */
audio?: string;
/** Blob URL of the Part 1 photo, once fetched and stored. */
image?: string;
/** Media generation state, for the loading placeholder in the player. */
audioStatus?: "pending" | "ready" | "failed";
audioError?: string;
imageStatus?: "pending" | "ready" | "failed";
/** Part 6: which blank (1-4) this question asks about. */
blankIndex?: number;
/** Authored difficulty 1-5; undefined for the original Part 5 bank. */
level?: number;
scene?: Scene;
}

export const CATEGORY_LABELS: Record<Category, string> = {
vocab: "單字",
phrase: "片語",
grammar: "文法",
listening: "聽力",
reading: "閱讀",
};

export const SCENE_LABELS: Record<Scene, string> = {
business: "商務辦公",
travel: "旅遊住宿",
dining: "餐飲美食",
shopping: "購物消費",
transport: "交通出行",
health: "健康醫療",
weather: "天氣環境",
daily: "居家日常",
entertainment: "娛樂休閒",
community: "社區活動",
education: "教育學習",
technology: "科技生活",
};

export const SCENE_ORDER: Scene[] = [
"travel",
"dining",
"shopping",
"transport",
"health",
"weather",
"daily",
"entertainment",
"community",
"education",
"technology",
"business",
];

export function sceneOf(q: Question): Scene {
return q.scene?? "business";
}

/** Counts per scene over a pool, in display order (life scenes first). */
export function sceneCounts(
questions: Question[],
): { scene: Scene; label: string; count: number}[] {
const counts = new Map<Scene, number>();
for (const q of questions) {
const s = sceneOf(q);
counts.set(s, (counts.get(s)?? 0) + 1);
}
return SCENE_ORDER.map((scene) => ({
scene,
label: SCENE_LABELS[scene],
count: counts.get(scene)?? 0,
})).filter((row) => row.count > 0);
}

/** Groups of questions that share a conversation / talk / passage, in order. */
export function questionGroups(questions: Question[]): Question[][] {
const groups = new Map<string, Question[]>();
for (const q of questions) {
const key = q.groupId?? q.id;
const arr = groups.get(key)?? [];
arr.push(q);
groups.set(key, arr);
}
return [...groups.values()];
}

/* ---------------- word families ---------------- */

export interface WordForm {
word: string;
pos: string;
gloss: string;
}

export interface WordFamily {
base: string;
basePos: string;
baseGloss: string;
forms: WordForm[];
related: WordForm[];
collocations: string[];
}

export const WORD_FAMILIES: WordFamily[] = [];

// Index by base and every inflected form so "decisive" / "decided" /
// "decisions" all resolve to the decide family.
const FAMILY_INDEX = new Map<string, WordFamily>();

function rebuildFamilyIndex(): void {
FAMILY_INDEX.clear();
for (const fam of WORD_FAMILIES) {
FAMILY_INDEX.set(fam.base.toLowerCase(), fam);
for (const f of fam.forms) {
const key = f.word.toLowerCase();
if (!FAMILY_INDEX.has(key)) FAMILY_INDEX.set(key, fam);
}
}
}

function stemCandidates(word: string): string[] {
const w = word.toLowerCase().replace(/[^a-z-]/g, "");
const out = [w];
if (w.endsWith("ies") && w.length > 4) out.push(`${w.slice(0, -3)}y`);
if (w.endsWith("es") && w.length > 3) out.push(w.slice(0, -2));
if (w.endsWith("s") && w.length > 3) out.push(w.slice(0, -1));
if (w.endsWith("ing") && w.length > 5) {
out.push(w.slice(0, -3), `${w.slice(0, -3)}e`);
const stem = w.slice(0, -3);
if (stem.length > 2 && stem[stem.length - 1] === stem[stem.length - 2]) {
out.push(stem.slice(0, -1));
}
}
if (w.endsWith("ed") && w.length > 4) {
out.push(w.slice(0, -2), w.slice(0, -1));
const stem = w.slice(0, -2);
if (stem.length > 2 && stem[stem.length - 1] === stem[stem.length - 2]) {
out.push(stem.slice(0, -1));
}
}
if (w.endsWith("ly") && w.length > 4) out.push(w.slice(0, -2));
if (w.endsWith("ily") && w.length > 5) out.push(`${w.slice(0, -3)}y`);
return out;
}

/** Looks up the word family for a word (any inflected form). */
export function familyForWord(word: string): WordFamily | null {
const clean = word.trim().toLowerCase();
if (!clean || clean.includes(" ")) {
// Phrases: try the head word (e.g. "in charge of" -> charge).
const head = clean.split(/\s+/).find((t) => FAMILY_INDEX.has(t));
return head? (FAMILY_INDEX.get(head)?? null): null;
}
for (const cand of stemCandidates(clean)) {
const fam = FAMILY_INDEX.get(cand);
if (fam) return fam;
}
return null;
}

/** Plain-text family block embedded into review-card backs. */
export function familyText(fam: WordFamily): string {
const lines: string[] = [
`原型 ${fam.base}（${fam.basePos} ${fam.baseGloss}）`,
];
if (fam.forms.length > 0) {
lines.push(
`變形：${fam.forms.map((f) => `${f.word} ${f.pos} ${f.gloss}`).join("；")}`,
);
}
if (fam.related.length > 0) {
lines.push(
`相關：${fam.related.map((f) => `${f.word} ${f.pos} ${f.gloss}`).join("；")}`,
);
}
if (fam.collocations.length > 0) {
lines.push(`搭配：${fam.collocations.join("；")}`);
}
return lines.join("\n");
}

/* ---------------- bank collections ---------------- */

export const QUESTIONS: Question[] = [];
export const PART5_QUESTIONS: Question[] = [];
export const LISTENING_QUESTIONS: Question[] = [];
export const READING_QUESTIONS: Question[] = [];
export const QUESTION_BY_ID = new Map<string, Question>();

let bankLoaded = false;
export function isBankLoaded(): boolean {
return bankLoaded;
}

/** Fills in audio/photo URLs (and generation status) on question objects. */
export function applyMedia(media: BankMedia[]): void {
const byGroup = new Map<string, BankMedia[]>();
for (const m of media) {
const arr = byGroup.get(m.groupId)?? [];
arr.push(m);
byGroup.set(m.groupId, arr);
}
for (const q of QUESTIONS) {
if (!q.groupId) continue;
const rows = byGroup.get(q.groupId);
if (!rows) continue;
for (const m of rows) {
if (m.kind === "audio") {
q.audioStatus = m.status;
q.audioError = m.error ?? undefined;
if (m.url) q.audio = m.url;
} else {
q.imageStatus = m.status;
if (m.url) q.image = m.url;
}
}
}
}

/** Populates the exported collections from the database payload. */
export function initBank(data: BankPayload): void {
const groupById = new Map(data.groups.map((g) => [g.id, g]));
const questions: Question[] = data.questions.map((q) => {
const group = q.groupId? groupById.get(q.groupId): undefined;
return {
id: q.id,
category: q.category,
topic: q.topic,
stem: q.stem,
options: q.options,
glosses: q.glosses,
answer: q.answer,
translation: q.translation,
why: q.why,
keyPoint: q.keyPoint,
part: q.part ?? undefined,
groupId: q.groupId?? undefined,
groupLabel: q.groupLabel?? undefined,
stimulus: group?.stimulus,
stimulusTitle: group?.stimulusTitle,
graphic: group?.graphic?? undefined,
graphicTitle: group?.graphicTitle?? undefined,
blankIndex: q.blankIndex?? undefined,
level: q.level?? undefined,
scene: (q.scene as Scene)?? undefined,
};
});
QUESTIONS.splice(0, QUESTIONS.length,...questions);
PART5_QUESTIONS.splice(
0,
PART5_QUESTIONS.length,
...questions.filter((q) => q.part === 5),
);
LISTENING_QUESTIONS.splice(
0,
LISTENING_QUESTIONS.length,
...questions.filter((q) => q.category === "listening"),
);
READING_QUESTIONS.splice(
0,
READING_QUESTIONS.length,
...questions.filter((q) => q.category === "reading"),
);
QUESTION_BY_ID.clear();
for (const q of questions) QUESTION_BY_ID.set(q.id, q);
WORD_FAMILIES.splice(0, WORD_FAMILIES.length,...data.families);
rebuildFamilyIndex();
applyMedia(data.media);
bankLoaded = true;
}
