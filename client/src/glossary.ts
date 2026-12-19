// 查單字的中文：課程單字、變形、單字家族、補充字典（content/vocab/glossary.txt）
// 和題庫選項的中文。認得 -s、-ed、-ing 等變化，會找回原形。

export interface Gloss {
  /** Dictionary form: what is saved and reviewed. */
  base: string;
  pos: string;
  zh: string;
}
interface FormLike {
  w: string;
  pos: string;
  zh: string;
}
export interface GlossSources {
  words: (FormLike & { forms: FormLike[] })[];
  gloss: Record<string, string>;
  families: { base: string; basePos: string; baseGloss: string; forms: { word: string; pos: string; gloss: string }[]; related: { word: string; pos: string; gloss: string }[] }[];
  options: { options: string[]; glosses: string[] }[];
}

/** Possible dictionary forms of an inflected word, most likely first. */
export function baseForms(w: string): string[] {
  const out: string[] = [];
  const cut = (n: number, add = "") => {
    if (w.length - n >= 2) out.push(w.slice(0, w.length - n) + add);
  };
  const doubled = (n: number) => {
    const s = w.slice(0, w.length - n);
    if (/([bdfgklmnprtv])\1$/.test(s)) out.push(s.slice(0, -1));
  };
  if (w.endsWith("'s")) cut(2);
  if (w.endsWith("s'")) cut(1);
  if (w.endsWith("ies")) cut(3, "y");
  if (w.endsWith("s") && !/(ss|us|is)$/.test(w)) cut(1);
  if (/(s|x|z|ch|sh|o)es$/.test(w)) cut(2);
  if (w.endsWith("ied")) cut(3, "y");
  if (w.endsWith("ed")) {
    doubled(2);
    cut(1);
    cut(2);
  }
  if (w.endsWith("ing")) {
    doubled(3);
    cut(3, "e");
    cut(3);
  }
  if (/i(er|est)$/.test(w)) out.push(w.replace(/i(er|est)$/, "y"));
  if (w.endsWith("er")) {
    doubled(2);
    cut(1);
    cut(2);
  }
  if (w.endsWith("est")) {
    doubled(3);
    cut(2);
    cut(3);
  }
  if (w.endsWith("ily")) cut(3, "y");
  if (w.endsWith("ly")) cut(2);
  return [...new Set(out)];
}

export function buildGlossary(src: GlossSources): (word: string) => Gloss | null {
  const exact = new Map<string, Gloss>();
  const put = (w: string, pos: string, zh: string) => {
    const k = w.toLowerCase();
    if (zh && !exact.has(k)) exact.set(k, { base: w, pos, zh });
  };
  for (const w of src.words) put(w.w, w.pos, w.zh);
  const irregular = new Map<string, string>();
  for (const [w, zh] of Object.entries(src.gloss)) {
    // "went" -> "=go"
    if (zh.startsWith("=")) irregular.set(w.toLowerCase(), zh.slice(1));
    else put(w, "", zh);
  }
  for (const w of src.words) for (const f of w.forms) put(f.w, f.pos, f.zh);
  for (const f of src.families) {
    put(f.base, f.basePos, f.baseGloss);
    for (const x of [...f.forms, ...f.related]) put(x.word, x.pos, x.gloss);
  }
  const fromOptions = new Map<string, string>();
  for (const q of src.options) {
    q.options.forEach((o, i) => {
      const w = o.trim().toLowerCase();
      // Notes such as （動詞） explain the question, not the word.
      const g = (q.glosses[i] ?? "").replace(/（[^）]*）/g, "").trim();
      if (/^[a-z][a-z-]*$/.test(w) && g && !/^(名詞|動詞|形容詞|副詞|原級|比較級|最高級)$/.test(g) && !fromOptions.has(w)) fromOptions.set(w, g);
    });
  }
  const find = (w: string): Gloss | null => {
    const irr = irregular.get(w);
    const hit = exact.get(irr ?? w);
    if (hit) return hit;
    for (const b of baseForms(w)) {
      const g = exact.get(b);
      if (g) return g;
    }
    const o = fromOptions.get(w);
    return o ? { base: w, pos: "", zh: o } : null;
  };
  return (word) => {
    const w = word.toLowerCase().replace(/’/g, "'").replace(/^[-']+|[-']+$/g, "");
    const hit = find(w) ?? (w.endsWith("'s") ? find(w.slice(0, -2)) : null);
    if (hit || !w.includes("-")) return hit;
    // "ten-dollar": no entry of its own, so show what each part means.
    const parts = w.split("-").filter(Boolean).map(find);
    if (parts.length < 2 || parts.some((p) => !p)) return null;
    return { base: w, pos: "", zh: parts.map((p) => p!.zh.split(/[；（]/)[0]).join("＋") };
  };
}
