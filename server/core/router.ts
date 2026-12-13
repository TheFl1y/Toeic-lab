// Request handling shared by the Pages Functions: picks the action,
// validates its arguments, makes sure the database schema is current,
// and returns JSON.

import { actions, type ActionName } from "./actions";
import type { AiBinding } from "./media";
import { REQUIRED_TABLES, SetupError, ensureSchema } from "./schema";
import { turso, fromBase64, str, type Sql } from "./sql";

export interface Env {
  TURSO_DATABASE_URL?: string;
  TURSO_AUTH_TOKEN?: string;
  /** Optional: when set, every API call must carry it (x-app-key). */
  APP_PASSWORD?: string;
  AI?: AiBinding;
}

/** Constant-time comparison, so the password can't be guessed by timing. */
function samePassword(a: string, b: string): boolean {
  if (a.length !== b.length) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return diff === 0;
}

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store" },
  });

function database(env: Env, fetchImpl?: typeof fetch): Sql {
  if (!env.TURSO_DATABASE_URL || !env.TURSO_AUTH_TOKEN) {
    throw new SetupError("還沒設定資料庫：請在 Cloudflare Pages 的設定裡加入 TURSO_DATABASE_URL 和 TURSO_AUTH_TOKEN（見 docs/DEPLOY.md）。");
  }
  return turso(env.TURSO_DATABASE_URL, env.TURSO_AUTH_TOKEN, fetchImpl);
}

export async function handleAction(name: string, request: Request, env: Env, fetchImpl?: typeof fetch): Promise<Response> {
  if (!Object.prototype.hasOwnProperty.call(actions, name)) return json({ error: `沒有這個動作：${name}` }, 404);
  if (env.APP_PASSWORD && !samePassword(request.headers.get("x-app-key") ?? "", env.APP_PASSWORD)) {
    return json({ error: "需要密碼", auth: true }, 401);
  }
  const def = actions[name as ActionName];
  let body: unknown = {};
  try {
    const text = await request.text();
    body = text ? JSON.parse(text) : {};
  } catch {
    return json({ error: "請求格式錯誤" }, 400);
  }
  const parsed = def.request.safeParse(body);
  if (!parsed.success) return json({ error: "參數不正確", issues: parsed.error.issues.slice(0, 5) }, 400);
  try {
    const db = database(env, fetchImpl);
    await ensureSchema(db);
    // eslint-disable-next-line @typescript-eslint/no-explicit-any
    const result = await (def.handler as (ctx: { db: Sql; ai?: AiBinding }, args: any) => Promise<unknown>)(
      { db, ai: env.AI },
      parsed.data,
    );
    return json(result);
  } catch (e) {
    const msg = e instanceof Error ? e.message : String(e);
    return json({ error: msg }, e instanceof SetupError ? 503 : 500);
  }
}

/** GET /api/health: what the deployment can see, for setup checks. */
export async function handleHealth(env: Env, fetchImpl?: typeof fetch): Promise<Response> {
  const out: Record<string, unknown> = {
    database: Boolean(env.TURSO_DATABASE_URL && env.TURSO_AUTH_TOKEN),
    speech: Boolean(env.AI),
  };
  try {
    const db = database(env, fetchImpl);
    const t = await db.execute("SELECT name FROM sqlite_master WHERE type = 'table'");
    const names = new Set(t.rows.map((r) => str(r.name)));
    out.missingTables = REQUIRED_TABLES.filter((x) => !names.has(x));
    if ((out.missingTables as string[]).length === 0) {
      await ensureSchema(db);
      const [q, a, e] = await db.batch([
        { sql: "SELECT COUNT(*) AS n FROM question_groups" },
        { sql: "SELECT status, COUNT(*) AS n FROM media_assets WHERE kind = 'audio' GROUP BY status" },
        { sql: "SELECT COUNT(*) AS n FROM answer_events" },
      ]);
      out.questionGroups = q?.rows[0]?.n ?? 0;
      out.audio = Object.fromEntries((a?.rows ?? []).map((r) => [str(r.status), r.n]));
      out.answers = e?.rows[0]?.n ?? 0;
    }
    out.ok = (out.missingTables as string[]).length === 0;
  } catch (e) {
    out.ok = false;
    out.error = e instanceof Error ? e.message : String(e);
  }
  return json(out);
}

/** GET /media/<key>: a stored audio clip, cached at the edge afterwards. */
export async function handleMedia(key: string, env: Env, fetchImpl?: typeof fetch): Promise<Response> {
  try {
    const db = database(env, fetchImpl);
    const r = await db.execute("SELECT content_type, data FROM media_blobs WHERE key = ?", [key]);
    const row = r.rows[0];
    if (!row) return new Response("not found", { status: 404 });
    const bytes = fromBase64(str(row.data));
    return new Response(bytes.buffer as ArrayBuffer, {
      headers: {
        "content-type": str(row.content_type) || "application/octet-stream",
        "cache-control": "public, max-age=31536000, immutable",
      },
    });
  } catch (e) {
    return new Response(e instanceof Error ? e.message : "error", { status: 500 });
  }
}
