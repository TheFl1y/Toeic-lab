// Cloudflare Pages Function: GET /media/<key> serves stored audio clips,
// cached at the edge after the first request.
import { handleMedia, type Env } from "../../server/core/router";

interface PagesContext {
  request: Request;
  env: Env;
  params: { path?: string | string[] };
  waitUntil(p: Promise<unknown>): void;
}

export const onRequestGet = async (ctx: PagesContext): Promise<Response> => {
  const parts = Array.isArray(ctx.params.path) ? ctx.params.path : [ctx.params.path ?? ""];
  const key = parts.map((p) => decodeURIComponent(p)).join("/");
  const cache = (globalThis as unknown as { caches?: { default?: Cache } }).caches?.default;
  if (cache) {
    const hit = await cache.match(ctx.request);
    if (hit) return hit;
  }
  const res = await handleMedia(key, ctx.env);
  if (cache && res.ok) ctx.waitUntil(cache.put(ctx.request, res.clone()));
  return res;
};
