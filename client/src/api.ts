// Typed client for the server actions in server/core/actions.ts. Each call
// POSTs its arguments as JSON to /api/<action> (a Cloudflare Pages
// Function) and returns the typed response. Types come straight from the
// server module; `import type` keeps server code out of the bundle.

import type { z } from "zod";
import type { Actions } from "../../server/core/actions";

type Client = {
  [K in keyof Actions]: (
    args: z.input<Actions[K]["request"]>,
  ) => ReturnType<Actions[K]["handler"]>;
};

export class ApiError extends Error {
  constructor(
    message: string,
    readonly needsPassword = false,
  ) {
    super(message);
  }
}

const KEY_STORAGE = "toeic-lab-key";

export function savedPassword(): string {
  try {
    return localStorage.getItem(KEY_STORAGE) ?? "";
  } catch {
    return "";
  }
}

export function savePassword(value: string): void {
  try {
    localStorage.setItem(KEY_STORAGE, value);
  } catch {
    /* private mode: the password is asked again next visit */
  }
}

async function call(name: string, args: unknown): Promise<unknown> {
  const res = await fetch(`/api/${name}`, {
    method: "POST",
    headers: { "content-type": "application/json", "x-app-key": savedPassword() },
    body: JSON.stringify(args ?? {}),
  });
  const body = (await res.json().catch(() => ({}))) as { error?: string; auth?: boolean };
  if (!res.ok) throw new ApiError(body.error ?? `伺服器錯誤（${res.status}）`, res.status === 401 && !!body.auth);
  return body;
}

export const api = new Proxy({} as Client, {
  get: (_t, name) => (args: unknown) => call(String(name), args),
});

export type ApiResponse<C, K extends keyof C> = C[K] extends (...a: never[]) => Promise<infer R> ? R : never;
export type ApiRequest<C, K extends keyof C> = C[K] extends (a: infer A) => unknown ? A : never;
