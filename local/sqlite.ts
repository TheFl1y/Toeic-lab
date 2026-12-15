// Runs the app's database calls against a local SQLite file instead of
// Turso. server/core/sql.ts speaks Turso's HTTP JSON through an injectable
// fetch, so this only has to answer that one request.
import { existsSync, mkdirSync, readFileSync, readdirSync, renameSync, rmSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import initSqlJs, { type Database, type SqlValue } from "sql.js";

interface WireValue { type: string; value?: string; base64?: string }
interface WireRequest { type: string; stmt?: { sql: string; args: WireValue[] } }

const fromWire = (v: WireValue): SqlValue =>
  v.type === "null" ? null
    : v.type === "integer" ? Number(v.value)
    : v.type === "blob" ? new Uint8Array(Buffer.from(v.base64 ?? "", "base64"))
    : v.value ?? "";

const toWire = (v: SqlValue) =>
  v === null ? { type: "null" }
    : typeof v === "number" ? { type: Number.isInteger(v) ? "integer" : "float", value: String(v) }
    : typeof v === "string" ? { type: "text", value: v }
    : { type: "blob", base64: Buffer.from(v).toString("base64") };

const BACKUPS = 7;

export class LocalDatabase {
  private constructor(private db: Database, private file: string) {}

  static async open(file: string, wasm: Buffer): Promise<LocalDatabase> {
    const SQL = await initSqlJs({ wasmBinary: new Uint8Array(wasm).buffer });
    mkdirSync(dirname(file), { recursive: true });
    const db = existsSync(file) ? new SQL.Database(readFileSync(file)) : new SQL.Database();
    if (existsSync(file)) {
      const check = db.exec("PRAGMA quick_check")[0]?.values[0]?.[0];
      if (check !== "ok") throw new Error(`學習紀錄檔損壞：${file}。可用 data\\backup 裡的檔案還原。`);
    }
    return new LocalDatabase(db, file);
  }

  run(sql: string): void {
    this.db.exec(sql);
  }

  /** Writes to a temporary file first, so a crash cannot leave half a file. */
  save(): void {
    const tmp = `${this.file}.tmp`;
    writeFileSync(tmp, this.db.export());
    renameSync(tmp, this.file);
  }

  /** Keeps one copy per day, for the last few days. */
  backup(today: string): void {
    if (!existsSync(this.file)) return;
    const dir = join(dirname(this.file), "backup");
    mkdirSync(dir, { recursive: true });
    const target = join(dir, `${today}.db`);
    if (!existsSync(target)) writeFileSync(target, readFileSync(this.file));
    const old = readdirSync(dir).filter((f) => /^\d{4}-\d{2}-\d{2}\.db$/.test(f)).sort().slice(0, -BACKUPS);
    for (const f of old) rmSync(join(dir, f));
  }

  readonly fetch = (async (_url: unknown, init?: { body?: unknown }) => {
    const { requests } = JSON.parse(String(init?.body)) as { requests: WireRequest[] };
    const results: unknown[] = [];
    let failed = false;
    let wrote = false;
    let inTransaction = false;
    for (const { type, stmt } of requests) {
      if (type !== "execute" || !stmt) {
        results.push({ type: "ok", response: { type } });
        continue;
      }
      if (failed) {
        results.push({ type: "error", error: { message: "前一個步驟失敗，未執行" } });
        continue;
      }
      try {
        results.push({ type: "ok", response: { type, result: this.execute(stmt.sql, stmt.args.map(fromWire)) } });
        if (stmt.sql === "BEGIN") inTransaction = true;
        else if (stmt.sql === "COMMIT") inTransaction = false;
        else if (!/^\s*SELECT/i.test(stmt.sql)) wrote = true;
      } catch (e) {
        failed = true;
        if (inTransaction) this.db.exec("ROLLBACK");
        results.push({ type: "error", error: { message: e instanceof Error ? e.message : String(e) } });
      }
    }
    if (wrote && !(failed && inTransaction)) this.save();
    return new Response(JSON.stringify({ results }));
  }) as unknown as typeof fetch;

  private execute(sql: string, args: SqlValue[]) {
    const st = this.db.prepare(sql);
    try {
      st.bind(args);
      const rows: unknown[][] = [];
      while (st.step()) rows.push(st.get().map(toWire));
      return {
        cols: st.getColumnNames().map((name) => ({ name })),
        rows,
        affected_row_count: this.db.getRowsModified(),
        last_insert_rowid: null,
      };
    } finally {
      st.free();
    }
  }
}
