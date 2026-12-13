// Cloudflare Pages Function: POST /api/<action>, GET /api/health.
import { handleAction, handleHealth, type Env } from "../../server/core/router";

interface PagesContext {
  request: Request;
  env: Env;
  params: { action?: string | string[] };
}

export const onRequestPost = (ctx: PagesContext): Promise<Response> =>
  handleAction(String(ctx.params.action ?? ""), ctx.request, ctx.env);

export const onRequestGet = (ctx: PagesContext): Promise<Response> =>
  String(ctx.params.action) === "health"
    ? handleHealth(ctx.env)
    : Promise.resolve(new Response("Use POST", { status: 405 }));
