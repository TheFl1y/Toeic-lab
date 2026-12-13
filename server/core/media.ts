// Listening audio for the Cloudflare deployment.
//
// On Muse, clips came from a speech tool on Muse's own servers. Here they
// are synthesized with Workers AI (Deepgram Aura, which has 12 English
// voices) from the transcript and speaker settings stored in the
// database, once per group, then stored in the `media_blobs` table and
// served from /media/<key>.
//
// Free Workers AI covers about 10,000 "neurons" a day; Aura costs about
// 1,364 per 1,000 characters, so roughly 10-12 listening groups a day can
// be generated. Clips are only generated for groups the user actually
// opens, and each is generated once. When the daily allowance runs out the
// client falls back to the browser's own speech until the next day.

export interface AiBinding {
  run(model: string, input: Record<string, unknown>): Promise<unknown>;
}

const FEMALE = ["asteria", "luna", "athena", "stella", "hera"];
const MALE = ["orion", "arcas", "angus", "perseus", "orpheus", "helios", "zeus"];

// The Muse voices stored in media_assets.speakers_json, mapped to Aura
// voices of the same gender so a group keeps distinct speakers.
const VOICE_MAP: Record<string, string> = {
  MAI_01: "asteria",
  vdc_5: "luna",
  isabella: "athena",
  melody: "stella",
  magnus: "orion",
  MAI_03: "arcas",
  conor: "angus",
  chip: "perseus",
};

export interface Speaker {
  label: string;
  voice: string;
}

function auraVoice(s: Speaker, used: Set<string>): string {
  const key = s.voice.split(":").pop() ?? s.voice;
  const mapped = VOICE_MAP[key];
  if (mapped && !used.has(mapped)) return mapped;
  const female = /woman|ms\.|mrs\.|miss|female/i.test(s.label);
  const pool = female ? FEMALE : MALE;
  return pool.find((v) => !used.has(v)) ?? pool[0] ?? "asteria";
}

export interface Turn {
  speaker: string;
  text: string;
}

/** Splits a stored transcript into speaker turns ("Woman: ..." lines). */
export function parseTurns(transcript: string, speakers: Speaker[]): Turn[] {
  const labels = new Set(speakers.map((s) => s.label));
  const fallback = speakers[0]?.label ?? "Narrator";
  const turns: Turn[] = [];
  for (const raw of transcript.split("\n")) {
    const line = raw.trim();
    if (!line) continue;
    const m = line.match(/^([^:]{1,40}):\s*(.*)$/);
    if (m && labels.has(m[1] ?? "")) turns.push({ speaker: m[1] ?? fallback, text: m[2] ?? "" });
    else turns.push({ speaker: fallback, text: line });
  }
  return turns.filter((t) => t.text.length > 0);
}

export function voicesFor(speakers: Speaker[]): Map<string, string> {
  const used = new Set<string>();
  const out = new Map<string, string>();
  for (const s of speakers) {
    const v = auraVoice(s, used);
    used.add(v);
    out.set(s.label, v);
  }
  return out;
}

async function toBytes(out: unknown): Promise<Uint8Array> {
  if (out instanceof Uint8Array) return out;
  if (out instanceof ArrayBuffer) return new Uint8Array(out);
  if (out && typeof (out as ReadableStream).getReader === "function") {
    return new Uint8Array(await new Response(out as ReadableStream).arrayBuffer());
  }
  if (out && typeof out === "object" && "audio" in out) {
    const a = (out as { audio: unknown }).audio;
    if (typeof a === "string") {
      const bin = atob(a);
      const u = new Uint8Array(bin.length);
      for (let i = 0; i < bin.length; i++) u[i] = bin.charCodeAt(i);
      return u;
    }
    return toBytes(a);
  }
  throw new Error("語音服務回傳了無法辨識的格式");
}

/** Synthesizes one clip: each turn in its speaker's voice, joined as MP3
 *  (MP3 frames can be concatenated directly). */
export async function synthesize(ai: AiBinding, transcript: string, speakers: Speaker[]): Promise<Uint8Array> {
  const voices = voicesFor(speakers);
  const turns = parseTurns(transcript, speakers);
  if (turns.length === 0) throw new Error("這組聽力沒有逐字稿");
  const parts: Uint8Array[] = [];
  for (const t of turns) {
    try {
      const out = await ai.run("@cf/deepgram/aura-1", {
        text: t.text,
        speaker: voices.get(t.speaker) ?? "asteria",
        encoding: "mp3",
      });
      parts.push(await toBytes(out));
    } catch (e) {
      const msg = e instanceof Error ? e.message : String(e);
      if (/4006|daily|allocation|neuron|quota|limit/i.test(msg)) {
        throw new Error("QUOTA: 今天的免費語音額度用完了，明天會自動補上");
      }
      throw new Error(`語音合成失敗：${msg.slice(0, 200)}`);
    }
  }
  const total = parts.reduce((n, p) => n + p.length, 0);
  const out = new Uint8Array(total);
  let at = 0;
  for (const p of parts) {
    out.set(p, at);
    at += p.length;
  }
  return out;
}
