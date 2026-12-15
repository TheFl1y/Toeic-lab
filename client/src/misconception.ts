// 誤選分析：把「選了哪個錯誤選項」轉成具體的錯誤類型。
//
// trapTypeOf (mastery.ts) 只分五大類；這裡再細分成像「該用副詞，選成形容詞」
// 「主動／被動選反」「介系詞和連接詞混淆」這樣可以直接拿來練的錯誤。
// 只看 Part 5 單句題的選項文字，不需要額外資料。

import { familyForWord } from "./bank";

export interface Misconception {
  /** Stable key for counting, e.g. "pos:adv>adj". */
  key: string;
  /** Short label, e.g. "該用副詞，選成形容詞". */
  label: string;
}

interface QLike {
  part?: number | null;
  topic?: string;
  options: string[];
  answer: number;
}

type Pos = "n" | "v" | "adj" | "adv";
const POS_ZH: Record<Pos, string> = { n: "名詞", v: "動詞", adj: "形容詞", adv: "副詞" };

const LY_ADJECTIVES = new Set([
  "costly", "friendly", "likely", "unlikely", "lively", "timely", "orderly", "elderly", "lonely",
  "lovely", "early", "daily", "weekly", "monthly", "yearly", "quarterly", "hourly", "only", "silly", "ugly",
]);

const clean = (s: string) => s.trim().toLowerCase();
const isSingleWord = (s: string) => /^[a-z][a-z-]*$/.test(clean(s));

function posFromFamily(word: string): Pos | null {
  const fam = familyForWord(word);
  if (!fam) return null;
  const w = clean(word);
  const tag = w === fam.base.toLowerCase()
    ? fam.basePos
    : fam.forms.find((f) => f.word.toLowerCase() === w)?.pos ?? null;
  if (!tag) return null;
  if (tag.startsWith("adv")) return "adv";
  if (tag.startsWith("adj")) return "adj";
  if (tag.startsWith("n")) return "n";
  if (tag.startsWith("v")) return "v";
  return null;
}

function posFromSuffix(word: string): Pos | null {
  const w = clean(word);
  if (LY_ADJECTIVES.has(w)) return "adj";
  if (/ly$/.test(w)) return "adv";
  if (/(tion|sion|ment|ness|ity|ance|ence|ship|ism|ist|ee|age|ure|ery|cy)$/.test(w)) return "n";
  if (/(ive|ful|able|ible|ous|ic|less|ary|ish|ent|ant|al)$/.test(w)) return "adj";
  if (/(ize|ise|ify|ate)$/.test(w)) return "v";
  return null;
}

/** Part of speech of a single-word option, when it can be told reliably. */
export function posOfWord(word: string): Pos | null {
  if (!isSingleWord(word)) return null;
  return posFromFamily(word) ?? posFromSuffix(word);
}

/* ---------- verb forms ---------- */

const BE = /\b(am|is|are|was|were|be|been|being)\b/;
const PARTICIPLE = /\b[a-z]+(ed|en|wn|lt|pt|nt|ft|ght|ne|un|ung|uck|ade|id)\b/;

interface VerbShape {
  passive: boolean;
  toV: boolean;
  ing: boolean;
  tense: "future" | "perfect" | "pastPerfect" | "past" | "present" | null;
  plural: boolean | null;
}

function verbShape(opt: string): VerbShape {
  const s = clean(opt);
  const words = s.split(/\s+/);
  const passive = BE.test(s) && words.length >= 2 && PARTICIPLE.test(words[words.length - 1] ?? "");
  const toV = /^to\s/.test(s);
  const ing = !toV && words.length === 1 && /ing$/.test(s);
  let tense: VerbShape["tense"] = null;
  if (/\bwill\b/.test(s)) tense = "future";
  else if (/\bhad\b/.test(s)) tense = "pastPerfect";
  else if (/\b(has|have)\b/.test(s)) tense = "perfect";
  else if (/\b(was|were)\b/.test(s) || (words.length === 1 && /ed$/.test(s))) tense = "past";
  else if (/\b(is|are|am)\b/.test(s) || (words.length === 1 && !/ing$/.test(s))) tense = "present";
  let plural: boolean | null = null;
  if (/\b(will|would|can|could|may|might|must|should|shall)\b/.test(s)) plural = null;
  else if (/\b(is|was|has)\b/.test(s)) plural = false;
  else if (/\b(are|were|have)\b/.test(s)) plural = true;
  return { passive, toV, ing, tense, plural };
}

const TENSE_ZH = { future: "未來式", perfect: "現在完成式", pastPerfect: "過去完成式", past: "過去式", present: "現在式" };

function stem(w: string): string {
  return clean(w).replace(/(ing|ed|es|s|d)$/, "").replace(/e$/, "");
}

/** Same verb in two forms: last words share a stem (build / built is not caught; fine). */
function sameVerb(a: string, b: string): boolean {
  const la = clean(a).split(/\s+/).pop() ?? "";
  const lb = clean(b).split(/\s+/).pop() ?? "";
  const sa = stem(la);
  const sb = stem(lb);
  return sa.length >= 3 && sa === sb;
}

/** Same word family: listed together, or a long shared beginning. */
function related(a: string, b: string): boolean {
  const fa = familyForWord(a);
  if (fa && fa === familyForWord(b)) return true;
  const x = clean(a);
  const y = clean(b);
  let i = 0;
  while (i < x.length && i < y.length && x[i] === y[i]) i++;
  return i >= 5 && i >= 0.6 * Math.min(x.length, y.length);
}

/* ---------- function words ---------- */

const PREPOSITIONS = new Set([
  "despite", "in spite of", "because of", "due to", "owing to", "during", "without", "except", "like",
  "regarding", "following", "prior to", "instead of", "according to", "throughout", "within", "upon",
  "notwithstanding", "thanks to", "aside from", "in addition to", "as of",
]);
const CONJUNCTIONS = new Set([
  "although", "though", "even though", "because", "since", "while", "whereas", "unless", "if", "once",
  "as soon as", "so that", "in case", "provided that", "now that", "as long as", "whether", "until", "before", "after",
]);
const CONNECTIVE_ADVERBS = new Set([
  "however", "therefore", "moreover", "furthermore", "nevertheless", "nonetheless", "otherwise",
  "consequently", "meanwhile", "instead", "thus", "hence", "besides", "accordingly",
]);
const PRONOUN_CASES: Record<string, string> = {
  i: "主格", he: "主格", she: "主格", we: "主格", they: "主格",
  me: "受格", him: "受格", us: "受格", them: "受格",
  my: "所有格", his: "所有格", her: "所有格／受格", our: "所有格", their: "所有格", its: "所有格", your: "所有格",
  mine: "所有格代名詞", hers: "所有格代名詞", ours: "所有格代名詞", theirs: "所有格代名詞", yours: "所有格代名詞",
  myself: "反身代名詞", himself: "反身代名詞", herself: "反身代名詞", ourselves: "反身代名詞",
  themselves: "反身代名詞", itself: "反身代名詞", yourself: "反身代名詞", yourselves: "反身代名詞",
};
const RELATIVES = new Set(["who", "whom", "whose", "which", "that", "where", "when", "what", "whoever", "whichever"]);
const COMPARE = (s: string): "comp" | "sup" | "base" | null => {
  const w = clean(s);
  if (/^(the\s+)?most\s/.test(w) || /^(the\s+)?[a-z]+est$/.test(w)) return "sup";
  if (/^more\s/.test(w) || /^[a-z]{3,}er$/.test(w) && !/(ter|der|ver|ner|per)$/.test(w)) return "comp";
  return null;
};

function connectiveKind(s: string): "prep" | "conj" | "adv" | null {
  const w = clean(s);
  if (PREPOSITIONS.has(w)) return "prep";
  if (CONJUNCTIONS.has(w)) return "conj";
  if (CONNECTIVE_ADVERBS.has(w)) return "adv";
  return null;
}
const CONNECTIVE_ZH = { prep: "介系詞（接名詞）", conj: "連接詞（接子句）", adv: "連接副詞（前後要有句號或分號）" };

/**
 * The specific mistake behind choosing `chosen` instead of the answer, or
 * null when the options do not show a clear pattern (e.g. two unrelated
 * vocabulary words).
 */
export function misconceptionOf(q: QLike, chosen: number): Misconception | null {
  if ((q.part ?? 5) !== 5 || chosen === q.answer) return null;
  const ans = q.options[q.answer] ?? "";
  const ch = q.options[chosen] ?? "";
  if (!ans || !ch) return null;

  // 1. Function words: preposition / conjunction / connective adverb.
  const ka = connectiveKind(ans);
  const kc = connectiveKind(ch);
  if (ka && kc && ka !== kc) {
    return { key: `link:${ka}>${kc}`, label: `該用${CONNECTIVE_ZH[ka]}，選成${CONNECTIVE_ZH[kc].replace(/（.*）/, "")}` };
  }

  // 2. Pronoun case.
  const pa = PRONOUN_CASES[clean(ans)];
  const pc = PRONOUN_CASES[clean(ch)];
  if (pa && pc && pa !== pc) return { key: `pron:${pa}>${pc}`, label: `代名詞格位：該用${pa}，選成${pc}` };

  // 3. Relative words.
  if (RELATIVES.has(clean(ans)) && RELATIVES.has(clean(ch))) {
    return { key: `rel:${clean(ans)}>${clean(ch)}`, label: `關係詞：該用 ${clean(ans)}，選成 ${clean(ch)}` };
  }

  // 4. Comparatives of the same adjective/adverb.
  const base = (x: string) => clean(x).replace(/^(the\s+)?(more|most)\s+/, "").replace(/(est|er|st|r)$/, "").replace(/(i|y)$/, "");
  const ca = COMPARE(ans);
  const cc = COMPARE(ch);
  if ((ca || cc) && ca !== cc && base(ans).length >= 3 && base(ans) === base(ch)) {
    const zh = { comp: "比較級", sup: "最高級", base: "原級" } as const;
    return { key: `cmp:${ca ?? "base"}>${cc ?? "base"}`, label: `該用${zh[ca ?? "base"]}，選成${zh[cc ?? "base"]}` };
  }

  // 5. Word form first when the chosen word is clearly a noun, adjective or adverb.
  const single = isSingleWord(ans) && isSingleWord(ch);
  const pa2 = single ? posOfWord(ans) : null;
  const pc2 = single ? posOfWord(ch) : null;
  const rel = single && related(ans, ch);
  if (rel && pa2 && pc2 && pa2 !== pc2 && (pa2 !== "v" || pc2 !== "v")) {
    return { key: `pos:${pa2}>${pc2}`, label: `詞性：該用${POS_ZH[pa2]}，選成${POS_ZH[pc2]}` };
  }
  const AUX = /^(to|will|would|has|have|had|is|are|was|were|be|been|being|can|could|may|might|must|should)\s/;
  if (!single && AUX.test(clean(ans)) && isSingleWord(ch) && ["n", "adj", "adv"].includes(posOfWord(ch) ?? "") && related(clean(ans).split(/\s+/).pop() ?? "", ch)) {
    return { key: `pos:v>${posOfWord(ch)}`, label: `詞性：該用動詞，選成${POS_ZH[posOfWord(ch)!]}` };
  }

  // 6. Participles used as adjectives: -ing (令人…) vs -ed (感到…／被…).
  const topic = q.topic ?? "";
  if (single && sameVerb(ans, ch) && /(ing)$/.test(clean(ans)) !== /(ing)$/.test(clean(ch)) && (/(ed|en)$/.test(clean(ans)) || /(ed|en)$/.test(clean(ch)))) {
    const ing = /ing$/.test(clean(ans));
    if (topic.includes("動名詞")) return { key: "verb:gerund", label: "該用動名詞 V-ing，選成過去式／過去分詞" };
    return { key: `part:${ing ? "ing" : "ed"}`, label: ing ? "分詞：該用 -ing（主動／令人…），選成 -ed" : "分詞：該用 -ed（被動／感到…），選成 -ing" };
  }

  // 7. Verb forms of the same verb. Single words like "work / working" can be
  // nouns, so they only count on verb topics; with an auxiliary or "to" it is clear.
  const VERB_TOPIC = /(時態|語態|主謂一致|主詞動詞|不定詞|動名詞|分詞|假設|條件|動詞|使役|情態)/.test(topic);
  const multi = clean(ans).includes(" ") || clean(ch).includes(" ");
  if (sameVerb(ans, ch) && (multi || VERB_TOPIC)) {
    if (/(主謂一致|主詞動詞)/.test(topic)) return { key: "verb:agree", label: "主詞動詞單複數沒對上" };
    const a = verbShape(ans);
    const c = verbShape(ch);
    if (a.passive !== c.passive) {
      return { key: `verb:voice:${a.passive ? "passive" : "active"}`, label: a.passive ? "該用被動，選成主動" : "該用主動，選成被動" };
    }
    if ((a.toV || a.ing) && (c.toV || c.ing) && a.toV !== c.toV) {
      return { key: `verb:toV-ing:${a.toV ? "to" : "ing"}`, label: a.toV ? "該用 to V，選成 V-ing" : "該用 V-ing，選成 to V" };
    }
    if (a.plural !== null && c.plural !== null && a.plural !== c.plural) {
      return { key: "verb:agree", label: `主詞動詞單複數：該用${a.plural ? "複數" : "單數"}動詞` };
    }
    if (a.tense && c.tense && a.tense !== c.tense && !clean(ans).includes(" would ") && !/^(would|could|might|must|should)\b/.test(clean(ans))) {
      return { key: `verb:tense:${a.tense}>${c.tense}`, label: `時態：該用${TENSE_ZH[a.tense]}，選成${TENSE_ZH[c.tense]}` };
    }
    if ((a.toV || a.ing) !== (c.toV || c.ing)) {
      return (a.toV || a.ing)
        ? { key: "verb:nonfinite", label: `該用${a.toV ? " to V" : " V-ing"}，選成一般動詞形式` }
        : { key: "verb:finite", label: `這裡需要主要動詞，選成了${c.toV ? " to V" : " V-ing"}` };
    }
  }

  // 8. Same family, both nouns: person vs thing, countable vs not.
  if (single && pa2 === "n" && pc2 === "n" && familyForWord(ans) && familyForWord(ans) === familyForWord(ch)) {
    return { key: "pos:n>n", label: "詞性對了但選錯名詞（人或物、可數或不可數）" };
  }
  return null;
}

/** Whether any wrong option of q sets up the given misconception (for drills). */
export function hasMisconception(q: QLike, key: string): boolean {
  return q.options.some((_, i) => i !== q.answer && misconceptionOf(q, i)?.key === key);
}
