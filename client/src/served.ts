// 最近看過的題目（存在這台裝置）。沒做完就離開的題目不會有作答紀錄，
// 沒有這份清單的話，下一組又會拿到同一批題目。

const KEY = "toeic-lab-served";
const KEEP_MS = 14 * 86400000;
const MAX = 1500;

function read(): Record<string, number> {
  try {
    const v: unknown = JSON.parse(localStorage.getItem(KEY) ?? "{}");
    if (!v || typeof v !== "object") return {};
    const since = Date.now() - KEEP_MS;
    return Object.fromEntries(Object.entries(v).filter((x): x is [string, number] => typeof x[1] === "number" && x[1] >= since));
  } catch {
    return {};
  }
}

/** Ids of questions shown in the last 14 days, answered or not. */
export function servedIds(): Set<string> {
  return new Set(Object.keys(read()));
}

export function markServed(ids: string[]): void {
  try {
    const all = read();
    const now = Date.now();
    for (const id of ids) all[id] = now;
    const kept = Object.entries(all).sort((a, b) => b[1] - a[1]).slice(0, MAX);
    localStorage.setItem(KEY, JSON.stringify(Object.fromEntries(kept)));
  } catch {
    /* private mode: repeats are only avoided for answered questions */
  }
}
