// Brings an existing database up to date. The base tables and the
// question bank (drizzle/0001-0005) are expected to be loaded already
// (see docs/DEPLOY.md); the later additions are applied here on first use,
// only where missing, so it is safe on a database copied from Muse at
// any stage.

import type { Sql, Stmt } from "./sql";

const ADD_COLUMNS: { table: string; column: string; type: string }[] = [
  { table: "answer_events", column: "answer_changes", type: "integer" },
  { table: "answer_events", column: "audio_plays", type: "integer" },
  { table: "answer_events", column: "first_action_ms", type: "integer" },
  { table: "answer_events", column: "first_choice_correct", type: "integer" },
  { table: "answer_events", column: "chosen_option", type: "integer" },
  { table: "answer_events", column: "guessed", type: "integer" },
  { table: "answer_events", column: "explain_ms", type: "integer" },
  { table: "answer_events", column: "grade", type: "text" },
  { table: "answer_events", column: "substitute_for", type: "text" },
  { table: "answer_events", column: "cause", type: "text" },
  { table: "answer_events", column: "cause_confidence", type: "text" },
  { table: "answer_events", column: "cause_override", type: "text" },
  { table: "question_stats", column: "flagged", type: "integer NOT NULL DEFAULT 0" },
  { table: "review_cards", column: "last_grade", type: "integer" },
  { table: "review_cards", column: "last_reviewed_at", type: "integer" },
];

const CREATE_TABLES: Stmt[] = [
  { sql: "CREATE TABLE IF NOT EXISTS settings (key TEXT PRIMARY KEY NOT NULL, value TEXT NOT NULL, updated_at INTEGER NOT NULL)" },
  { sql: "CREATE TABLE IF NOT EXISTS word_lookups (id INTEGER PRIMARY KEY AUTOINCREMENT, word TEXT NOT NULL, question_id TEXT, created_at INTEGER NOT NULL)" },
  { sql: "CREATE TABLE IF NOT EXISTS vocab_progress (word TEXT PRIMARY KEY NOT NULL, box INTEGER NOT NULL, due_at INTEGER NOT NULL, reps INTEGER NOT NULL DEFAULT 0, lapses INTEGER NOT NULL DEFAULT 0, learned_at INTEGER, updated_at INTEGER NOT NULL)" },
  { sql: "CREATE TABLE IF NOT EXISTS knowledge_progress (item_id TEXT PRIMARY KEY NOT NULL, box INTEGER NOT NULL, due_at INTEGER NOT NULL, reps INTEGER NOT NULL DEFAULT 0, lapses INTEGER NOT NULL DEFAULT 0, streak INTEGER NOT NULL DEFAULT 0, status TEXT NOT NULL DEFAULT 'active', added_at INTEGER NOT NULL, updated_at INTEGER NOT NULL)" },
  { sql: "CREATE TABLE IF NOT EXISTS vocab_lessons (id TEXT PRIMARY KEY NOT NULL, completed_at INTEGER NOT NULL, best_score INTEGER NOT NULL, attempts INTEGER NOT NULL DEFAULT 1)" },
  { sql: "CREATE TABLE IF NOT EXISTS media_blobs (key TEXT PRIMARY KEY NOT NULL, content_type TEXT NOT NULL, data BLOB NOT NULL, created_at INTEGER NOT NULL)" },
];

export const REQUIRED_TABLES = ["question_stats", "sessions", "answer_events", "review_cards", "media_assets", "question_groups"];

let ready: Promise<void> | null = null;

export class SetupError extends Error {}

async function migrate(db: Sql): Promise<void> {
  const tables = await db.execute("SELECT name FROM sqlite_master WHERE type = 'table'");
  const names = new Set(tables.rows.map((r) => String(r.name)));
  const missing = REQUIRED_TABLES.filter((t) => !names.has(t));
  if (missing.length > 0) {
    throw new SetupError(
      `資料庫缺少資料表：${missing.join("、")}。請依 docs/DEPLOY.md 把 drizzle/0002–0005 的 SQL 匯入 Turso。`,
    );
  }
  const cols = await db.batch(
    [...new Set(ADD_COLUMNS.map((c) => c.table))].map((t) => ({ sql: `SELECT name FROM pragma_table_info('${t}')` })),
  );
  const tableOrder = [...new Set(ADD_COLUMNS.map((c) => c.table))];
  const have = new Map<string, Set<string>>();
  tableOrder.forEach((t, i) => have.set(t, new Set((cols[i]?.rows ?? []).map((r) => String(r.name)))));
  const stmts: Stmt[] = [...CREATE_TABLES];
  for (const c of ADD_COLUMNS) {
    if (!have.get(c.table)?.has(c.column)) {
      stmts.push({ sql: `ALTER TABLE ${c.table} ADD COLUMN ${c.column} ${c.type}` });
    }
  }
  await db.batch(stmts);
}

/** Runs once per worker instance; a failure is retried on the next call. */
export function ensureSchema(db: Sql): Promise<void> {
  if (!ready) {
    ready = migrate(db).catch((e) => {
      ready = null;
      throw e;
    });
  }
  return ready;
}
