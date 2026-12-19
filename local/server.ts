// Local version: serves the built site and the same API as the Cloudflare
// deployment, with progress in data/toeic-lab.db next to this program.
// Only reachable from this computer.
import { exec } from "node:child_process";
import { readFileSync } from "node:fs";
import { createServer, type IncomingMessage } from "node:http";
import { extname, join, resolve, sep } from "node:path";
import { fileURLToPath } from "node:url";
import { handleAction, handleHealth, type Env } from "../server/core/router";
import { LocalDatabase } from "./sqlite";

const HERE = fileURLToPath(new URL(".", import.meta.url));
const SITE = join(HERE, "site");
const PORT = Number(process.env.PORT ?? 5190);
const ORIGIN = `http://127.0.0.1:${PORT}`;
const ALLOWED_HOSTS = new Set([`127.0.0.1:${PORT}`, `localhost:${PORT}`]);
const MAX_BODY = 5_000_000;
const TYPES: Record<string, string> = {
  ".html": "text/html; charset=utf-8",
  ".js": "text/javascript; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".json": "application/json; charset=utf-8",
  ".svg": "image/svg+xml",
  ".mp3": "audio/mpeg",
};

// The database address is a placeholder: LocalDatabase answers every query.
const env: Env = { TURSO_DATABASE_URL: "http://local", TURSO_AUTH_TOKEN: "local" };

function openBrowser(): void {
  if (process.env.NO_OPEN) return;
  if (process.platform === "win32") exec(`start "" msedge "${ORIGIN}" || start "" "${ORIGIN}"`);
  else exec(`${process.platform === "darwin" ? "open" : "xdg-open"} "${ORIGIN}"`);
}

async function readBody(req: IncomingMessage): Promise<string> {
  const chunks: Buffer[] = [];
  let size = 0;
  for await (const c of req) {
    size += (c as Buffer).length;
    if (size > MAX_BODY) throw new Error("too large");
    chunks.push(c as Buffer);
  }
  return Buffer.concat(chunks).toString("utf8");
}

const file = process.env.TOEIC_DB ?? join(HERE, "data", "toeic-lab.db");

const server = createServer(async (req, res) => {
  const send = (status: number, type: string, body: string | Buffer) => {
    res.writeHead(status, { "content-type": type, "cache-control": "no-cache" });
    res.end(body);
  };
  try {
    // Other websites must not be able to reach the learner's data.
    const origin = req.headers.origin;
    if (!ALLOWED_HOSTS.has(req.headers.host ?? "") || (origin && !ALLOWED_HOSTS.has(origin.replace(/^http:\/\//, "")))) {
      return send(403, "text/plain", "forbidden");
    }
    const path = decodeURIComponent(new URL(req.url ?? "/", ORIGIN).pathname);
    if (path.startsWith("/api/")) {
      const name = path.slice(5);
      const r = req.method === "POST"
        ? await handleAction(name, new Request(`${ORIGIN}${path}`, { method: "POST", body: await readBody(req) }), env, db.fetch)
        : name === "health" ? await handleHealth(env, db.fetch) : new Response("Use POST", { status: 405 });
      return send(r.status, r.headers.get("content-type") ?? "text/plain", Buffer.from(await r.arrayBuffer()));
    }
    const target = resolve(SITE, `.${path === "/" ? "/index.html" : path}`);
    if (!target.startsWith(SITE + sep)) return send(403, "text/plain", "forbidden");
    try {
      const body = readFileSync(target);
      const type = TYPES[extname(target)] ?? "application/octet-stream";
      // Browsers ask for parts of an audio file when replaying or seeking.
      const range = type === "audio/mpeg" ? /^bytes=(\d+)-(\d*)$/.exec(req.headers.range ?? "") : null;
      if (!range) return send(200, type, body);
      const start = Number(range[1]);
      const end = Math.min(range[2] ? Number(range[2]) : body.length - 1, body.length - 1);
      if (start > end) return send(416, "text/plain", "bad range");
      res.writeHead(206, { "content-type": type, "cache-control": "no-cache", "accept-ranges": "bytes", "content-range": `bytes ${start}-${end}/${body.length}` });
      return void res.end(body.subarray(start, end + 1));
    } catch {
      return send(404, "text/plain", "not found");
    }
  } catch (e) {
    return send(500, "application/json; charset=utf-8", JSON.stringify({ error: e instanceof Error ? e.message : String(e) }));
  }
});

let db: LocalDatabase;

server.on("error", (e: NodeJS.ErrnoException) => {
  if (e.code === "EADDRINUSE") {
    console.log("多益練習已經在執行，直接開啟網頁。");
    openBrowser();
  } else {
    console.error(e.message);
    process.exitCode = 1;
  }
});

// The port is taken before the database is opened, so two copies can never
// write to the same file.
server.listen(PORT, "127.0.0.1", async () => {
  try {
    db = await LocalDatabase.open(file, readFileSync(join(HERE, "sql-wasm.wasm")));
    db.backup(new Date().toLocaleDateString("sv-SE"));
    db.run(readFileSync(join(HERE, "setup.sql"), "utf8"));
    db.save();
  } catch (e) {
    console.error(e instanceof Error ? e.message : e);
    process.exit(1);
  }
  console.log(`多益練習已啟動：${ORIGIN}\n學習紀錄：${file}\n使用時請保持這個視窗開著，關閉視窗即結束。`);
  openBrowser();
});
