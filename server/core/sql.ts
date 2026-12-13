// Minimal SQL client for Turso / libSQL over HTTP (the "Hrana over HTTP"
// pipeline API), using fetch only: no driver package, so it runs on
// Cloudflare Workers and can be exercised locally against any server that
// speaks the same JSON.
//
// One `batch()` call is one HTTP request. Free Workers allow 50
// subrequests per invocation, so handlers group their writes into a batch
// instead of awaiting one statement at a time.

export type Value = null | number | string | Uint8Array;

export interface Stmt {
  sql: string;
  args?: Value[];
}

export type Row = Record<string, Value>;

export interface Result {
  rows: Row[];
  rowsAffected: number;
  lastInsertRowid: number | null;
}

export interface Sql {
  execute(sql: string, args?: Value[]): Promise<Result>;
  /** Runs the statements in order in one round trip, inside a
   *  transaction; throws the first error. */
  batch(stmts: Stmt[]): Promise<Result[]>;
}

type WireValue =
  | { type: "null" }
  | { type: "integer"; value: string }
  | { type: "float"; value: number | string }
  | { type: "text"; value: string }
  | { type: "blob"; base64: string };

function toBase64(bytes: Uint8Array): string {
  let bin = "";
  const chunk = 0x8000;
  for (let i = 0; i < bytes.length; i += chunk) {
    bin += String.fromCharCode(...bytes.subarray(i, i + chunk));
  }
  return btoa(bin);
}

export function fromBase64(b64: string): Uint8Array {
  const bin = atob(b64);
  const out = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
  return out;
}

function encode(v: Value): WireValue {
  if (v === null) return { type: "null" };
  if (typeof v === "number") {
    // Integers travel as strings (no precision loss). Fractions are sent as
    // text: REAL columns convert them on storage, which sidesteps any
    // ambiguity in how floats are encoded on the wire.
    return Number.isInteger(v) ? { type: "integer", value: String(v) } : { type: "text", value: String(v) };
  }
  if (typeof v === "string") return { type: "text", value: v };
  return { type: "blob", base64: toBase64(v) };
}

function decode(v: WireValue): Value {
  switch (v.type) {
    case "null":
      return null;
    case "integer":
    case "float":
      return Number(v.value);
    case "text":
      return v.value;
    case "blob":
      return v.base64; // kept as base64; callers decode when serving bytes
  }
}

interface WireResult {
  cols: { name: string }[];
  rows: WireValue[][];
  affected_row_count: number;
  last_insert_rowid: string | number | null;
}

type WireResponse =
  | { type: "ok"; response: { type: string; result?: WireResult } }
  | { type: "error"; error: { message: string; code?: string } };

export class SqlError extends Error {}

function toResult(r: WireResult): Result {
  const names = r.cols.map((c) => c.name);
  return {
    rows: r.rows.map((row) => {
      const o: Row = {};
      row.forEach((v, i) => {
        o[names[i] ?? String(i)] = decode(v);
      });
      return o;
    }),
    rowsAffected: r.affected_row_count,
    lastInsertRowid: r.last_insert_rowid === null ? null : Number(r.last_insert_rowid),
  };
}

export function turso(url: string, authToken: string, fetchImpl: typeof fetch = fetch): Sql {
  const base = url.replace(/^libsql:\/\//, "https://").replace(/\/+$/, "");
  const run = async (stmts: Stmt[]): Promise<Result[]> => {
    const requests = [
      ...stmts.map((s) => ({ type: "execute", stmt: { sql: s.sql, args: (s.args ?? []).map(encode) } })),
      { type: "close" },
    ];
    const res = await fetchImpl(`${base}/v2/pipeline`, {
      method: "POST",
      headers: { authorization: `Bearer ${authToken}`, "content-type": "application/json" },
      body: JSON.stringify({ requests }),
    });
    if (!res.ok) {
      const text = await res.text().catch(() => "");
      throw new SqlError(`資料庫連線失敗（HTTP ${res.status}）${text ? `：${text.slice(0, 200)}` : ""}`);
    }
    const body = (await res.json()) as { results: WireResponse[] };
    const out: Result[] = [];
    for (let i = 0; i < stmts.length; i++) {
      const r = body.results[i];
      if (!r) throw new SqlError("資料庫回應不完整");
      if (r.type === "error") throw new SqlError(`${r.error.message}（${stmts[i]?.sql.slice(0, 80)}）`);
      out.push(r.response.result ? toResult(r.response.result) : { rows: [], rowsAffected: 0, lastInsertRowid: null });
    }
    return out;
  };
  return {
    async execute(sql, args = []) {
      const [r] = await run([{ sql, args }]);
      return r ?? { rows: [], rowsAffected: 0, lastInsertRowid: null };
    },
    async batch(stmts) {
      if (stmts.length === 0) return [];
      // BEGIN/COMMIT in the same pipeline run on one connection, so the
      // batch is applied together.
      const results = await run([{ sql: "BEGIN" }, ...stmts, { sql: "COMMIT" }]);
      return results.slice(1, -1);
    },
  };
}

export const num = (v: Value | undefined): number => (typeof v === "number" ? v : Number(v ?? 0));
export const str = (v: Value | undefined): string => (v === null || v === undefined ? "" : String(v));
export const strOrNull = (v: Value | undefined): string | null =>
  v === null || v === undefined ? null : String(v);
export const numOrNull = (v: Value | undefined): number | null =>
  v === null || v === undefined ? null : Number(v);
export const iso = (ms: Value | undefined): string => new Date(num(ms)).toISOString();
