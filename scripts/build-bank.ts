// Regenerates client/public/bank.json from the SQL seed (drizzle/0005).
// The question bank is static, so the site serves it as a file instead of
// building it from the database on every load (free Workers have a 10 ms
// CPU budget per request). Run with: bun scripts/build-bank.ts
import { Database } from "bun:sqlite";
import { readFileSync, writeFileSync } from "node:fs";

const dir = new URL("../drizzle/", import.meta.url).pathname;
const db = new Database(":memory:");
for (const f of ["0002_quiz_progress_tables", "0005_question_bank_tables_and_seed"]) {
  for (const stmt of readFileSync(`${dir}${f}.sql`, "utf8").split("--> statement-breakpoint")) {
    if (stmt.trim()) db.run(stmt);
  }
}
type R = Record<string, any>;
const groups = db.query("SELECT * FROM question_groups ORDER BY sort_order").all() as R[];
const questions = db.query("SELECT * FROM questions ORDER BY sort_order").all() as R[];
const options = db.query("SELECT * FROM question_options ORDER BY question_id, idx").all() as R[];
const families = db.query("SELECT * FROM word_families ORDER BY sort_order").all() as R[];
const entries = db.query("SELECT * FROM word_family_entries ORDER BY base, kind, sort_order").all() as R[];
const opt = new Map<string, { options: string[]; glosses: string[] }>();
for (const o of options) {
  const e = opt.get(o.question_id) ?? { options: [], glosses: [] };
  e.options[o.idx] = o.text;
  e.glosses[o.idx] = o.gloss;
  opt.set(o.question_id, e);
}
const bank = {
  groups: groups.map((g) => ({ id: g.id, part: g.part, category: g.category, title: g.title, stimulus: g.stimulus, stimulusTitle: g.stimulus_title, graphic: g.graphic, graphicTitle: g.graphic_title, scene: g.scene })),
  questions: questions.map((q) => ({ id: q.id, groupId: q.group_id, category: q.category, topic: q.topic, stem: q.stem, options: opt.get(q.id)?.options ?? [], glosses: opt.get(q.id)?.glosses ?? [], answer: q.answer, translation: q.translation, why: q.why, keyPoint: q.key_point, part: q.part, groupLabel: q.group_label, blankIndex: q.blank_index, level: q.level, scene: q.scene })),
  families: families.map((f) => {
    const es = entries.filter((e) => e.base === f.base);
    const pick = (k: string) => es.filter((e) => e.kind === k).map((e) => ({ word: e.word, pos: e.pos, gloss: e.gloss }));
    return { base: f.base, basePos: f.base_pos, baseGloss: f.base_gloss, forms: pick("form"), related: pick("related"), collocations: es.filter((e) => e.kind === "collocation").map((e) => e.word) };
  }),
};
writeFileSync(new URL("../client/public/bank.json", import.meta.url).pathname, JSON.stringify(bank));
console.log(`bank.json: ${bank.questions.length} questions, ${bank.groups.length} groups, ${bank.families.length} families`);
