// Builds release/TOEIC-Lab-local: the site, a one-file server and a
// double-click launcher. Run with: npm run package:local
// An existing data/ folder (the learner's progress) is never touched.
import { build } from "esbuild";
import { cpSync, existsSync, mkdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { fileURLToPath } from "node:url";

const root = fileURLToPath(new URL("..", import.meta.url));
const out = `${root}release/TOEIC-Lab-local`;
mkdirSync(out, { recursive: true });
rmSync(`${out}/site`, { recursive: true, force: true });
cpSync(`${root}dist`, `${out}/site`, { recursive: true });

await build({
  entryPoints: [`${root}local/server.ts`],
  outfile: `${out}/server.mjs`,
  bundle: true,
  platform: "node",
  target: "node20",
  format: "esm",
  logLevel: "warning",
  banner: { js: 'import { createRequire } from "node:module"; import { fileURLToPath as __f } from "node:url"; const require = createRequire(import.meta.url); const __filename = __f(import.meta.url); const __dirname = __f(new URL(".", import.meta.url));' },
});
cpSync(`${root}node_modules/sql.js/dist/sql-wasm.wasm`, `${out}/sql-wasm.wasm`);

// Photo addresses come from the SQL in this repo. Part 1 items without one
// (added directly in the online database) are left out of the local copy.
const read = (f) => readFileSync(`${root}${f}`, "utf8");
const photos = new Map(
  [...read("drizzle/0005_question_bank_tables_and_seed.sql").matchAll(/\('image:[^']+', '([^']+)', 'image', '([^']+)', NULL, NULL, NULL, '(https:[^']+)'/g)]
    .map((m) => [m[1], { file: m[2], url: m[3] }]),
);
const bankFile = `${out}/site/bank.json`;
const bank = JSON.parse(readFileSync(bankFile, "utf8"));
const keep = (part, groupId) => part !== 1 || photos.has(groupId);
bank.questions = bank.questions.filter((q) => keep(q.part, q.groupId));
bank.groups = bank.groups.filter((g) => keep(g.part, g.id));
// Clips made by scripts/build_audio.py; groups without one use browser speech.
let clips = 0;
for (const g of bank.groups) {
  if (g.part <= 4 && existsSync(`${out}/site/audio/${g.id}.mp3`)) {
    g.audio = `/audio/${g.id}.mp3`;
    clips++;
  }
}
writeFileSync(bankFile, JSON.stringify(bank));

const ifMissing = (sql) => sql.replace(/CREATE TABLE (?!IF)/g, "CREATE TABLE IF NOT EXISTS ").replace(/CREATE INDEX (?!IF)/g, "CREATE INDEX IF NOT EXISTS ");
const base = [...`${read("drizzle/0002_quiz_progress_tables.sql")}\n${read("drizzle/0003_review_cards_and_answer_events.sql")}\n${read("drizzle/0005_question_bank_tables_and_seed.sql")}`
  .matchAll(/CREATE TABLE (question_stats|sessions|review_cards|answer_events|question_groups|media_assets) \([\s\S]*?\n\);/g)].map((m) => m[0]);
if (base.length !== 6) throw new Error(`expected 6 tables, found ${base.length}`);
const q = (v) => `'${v.replaceAll("'", "''")}'`;
const media = bank.groups.filter((g) => g.part <= 4).flatMap((g) => {
  const photo = photos.get(g.id);
  return [
    ...(g.audio ? [] : [`(${q(`audio:${g.id}`)}, ${q(g.id)}, 'audio', ${q(`${g.id}.mp3`)}, NULL, 'pending', 0)`]),
    ...(photo ? [`(${q(`image:${g.id}`)}, ${q(g.id)}, 'image', ${q(photo.file)}, ${q(photo.url)}, 'pending', 0)`] : []),
  ];
});
writeFileSync(`${out}/setup.sql`, `${ifMissing(base.join("\n"))}
DELETE FROM media_assets;
INSERT INTO media_assets (id, group_id, kind, file_name, source_url, status, updated_at) VALUES
${media.join(",\n")};
`);

// Plain ASCII with CRLF: cmd.exe misreads UTF-8 batch files.
writeFileSync(`${out}/Start-TOEIC-Lab.cmd`, [
  "@echo off",
  "chcp 65001 >nul",
  "title TOEIC Lab",
  'cd /d "%~dp0"',
  "where node >nul 2>nul",
  "if errorlevel 1 (",
  "  echo Node.js 20 or newer is required: https://nodejs.org",
  "  pause",
  "  exit /b 1",
  ")",
  "node server.mjs",
  "if errorlevel 1 pause",
  "",
].join("\r\n"));
writeFileSync(`${out}/使用說明.txt`, `﻿多益練習（本機版）

開啟：點兩下 Start-TOEIC-Lab.cmd，會自動用 Edge 打開 http://127.0.0.1:5190
結束：關閉黑色的命令視窗。使用時請保持視窗開著。
需要：Node.js 20 以上。

學習紀錄存在 data\\toeic-lab.db，每天第一次開啟會自動備份到 data\\backup（保留 7 天）。
更新版本時請保留 data 資料夾。搬到別台電腦時，整個資料夾一起複製即可。

聽力音檔由開源語音模型 Kokoro（Apache 2.0）合成，存在 site\\audio，不需要網路。
單字發音仍由瀏覽器的英文語音朗讀。
Part 1 照片從原始網站載入，也需要網路。
`.replaceAll("\n", "\r\n"));
console.log(`${out}\n${bank.questions.length} 題，聽力音檔 ${clips} 組`);
