// Host-side media generation for the question bank.
//
// The bank itself (questions, groups, options, explanations, word
// families) lives in the database; listening audio and Part 1 photos are
// stored as blobs whose keys are recorded in the `media_assets` table.
// Audio bytes are not shipped as files: they are synthesized on demand
// from the transcript + speaker/voice settings stored in the database
// (the same voices and pacing the original recordings used), then saved
// into blob storage so each clip is generated only once. Part 1 photos
// are fetched once from their recorded source URL and likewise stored
// as blobs. This module runs on the host (it shells out to the bundled
// speech tool and ffmpeg), so actions reach it only through the
// privileged contracts below.

import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import { join } from "node:path";
import {
  definePrivilegedContracts,
  definePrivilegedHandlers,
  z,
} from "@hatch/space-sdk";

// NOTE: the build copies this definePrivilegedContracts(...) argument into
// the generated descriptor module, so it must be self-contained (no
// references to local consts).
export const mediaPrivileged = definePrivilegedContracts({
  synthesizeAudio: {
    request: z.object({
      part: z.number().int().min(1).max(4),
      transcript: z.string().min(1).max(8000),
      speakers: z
        .array(
          z.object({
            label: z.string().min(1).max(40),
            voice: z.string().min(1).max(80),
          }),
        )
        .min(1)
        .max(4),
      speed: z.number().int().min(50).max(200),
      gapMs: z.number().int().min(0).max(3000),
      firstGapMs: z.number().int().min(0).max(3000),
    }),
    response: z.object({
      base64: z.string(),
      contentType: z.string(),
      bytes: z.number(),
    }),
    timeoutMs: 240000,
  },
  fetchPhoto: {
    request: z.object({ url: z.string().url().max(2000) }),
    response: z.object({
      base64: z.string(),
      contentType: z.string(),
      bytes: z.number(),
    }),
    timeoutMs: 90000,
  },
});

interface Turn {
  label: string;
  text: string;
}

/** Splits a stored transcript into speaker turns ("Woman: ..." lines). */
function parseTurns(
  transcript: string,
  speakers: { label: string; voice: string }[],
): Turn[] {
  const labels = new Set(speakers.map((s) => s.label));
  const turns: Turn[] = [];
  for (const rawLine of transcript.split("\n")) {
    const line = rawLine.trim();
    if (!line) continue;
    const m = line.match(/^([^:]{1,40}):\s*(.*)$/);
    if (m && labels.has(m[1] ?? "")) {
      turns.push({ label: m[1] ?? "", text: m[2] ?? "" });
    } else if (turns.length > 0) {
      const last = turns[turns.length - 1];
      if (last) last.text = `${last.text} ${line}`;
    } else {
      turns.push({ label: speakers[0]?.label ?? "Narrator", text: line });
    }
  }
  return turns.filter((t) => t.text.trim().length > 0);
}

async function run(
  cmd: string[],
  stdin?: string,
): Promise<{ stdout: string; stderr: string }> {
  const proc = Bun.spawn(cmd, {
    stdin: stdin === undefined ? "ignore" : "pipe",
    stdout: "pipe",
    stderr: "pipe",
  });
  if (stdin !== undefined && proc.stdin) {
    proc.stdin.write(stdin);
    await proc.stdin.end();
  }
  const [stdout, stderr, exitCode] = await Promise.all([
    new Response(proc.stdout).text(),
    new Response(proc.stderr).text(),
    proc.exited,
  ]);
  if (exitCode !== 0) {
    throw new Error(
      `${cmd[0]} failed (${exitCode}): ${(stderr || stdout).slice(0, 400)}`,
    );
  }
  return { stdout, stderr };
}

const TTS = "/opt/hatch/bin/tts";

async function synthesizeSegment(
  text: string,
  voice: string,
  speed: number,
  outPath: string,
): Promise<void> {
  await run(
    [
      TTS,
      "speak",
      "--voice",
      voice,
      "--speed",
      String(speed),
      "--language",
      "en",
      "--format",
      "mp3",
      "--output",
      outPath,
      "--text-stdin",
    ],
    text,
  );
}

async function makeSilence(ms: number, outPath: string): Promise<void> {
  await run([
    "ffmpeg",
    "-y",
    "-v",
    "error",
    "-f",
    "lavfi",
    "-i",
    "anullsrc=r=24000:cl=mono",
    "-t",
    String(ms / 1000),
    "-codec:a",
    "libmp3lame",
    "-b:a",
    "64k",
    outPath,
  ]);
}

/**
 * Part 1 / Part 2: the options are only heard, never printed, so each
 * turn is recorded as its own segment and joined with a clear silence
 * gap — the separation the original recordings had.
 */
async function synthesizeSegmented(
  turns: Turn[],
  voiceOf: Map<string, string>,
  speed: number,
  gapMs: number,
  firstGapMs: number,
  dir: string,
): Promise<string> {
  const segPaths = turns.map((_, i) => join(dir, `seg-${i}.mp3`));
  // At most two speech sessions at once: wider parallelism trips the
  // speech service's rate limit and the whole clip fails.
  for (let start = 0; start < turns.length; start += 2) {
    await Promise.all(
      turns.slice(start, start + 2).map((turn, j) => {
        const i = start + j;
        return synthesizeSegment(
          turn.text,
          voiceOf.get(turn.label) ?? [...voiceOf.values()][0] ?? "default",
          speed,
          segPaths[i] ?? join(dir, `seg-${i}.mp3`),
        );
      }),
    );
  }
  const parts: string[] = [];
  for (let i = 0; i < segPaths.length; i++) {
    const seg = segPaths[i];
    if (seg) parts.push(seg);
    if (i < segPaths.length - 1) {
      const gap = i === 0 ? firstGapMs : gapMs;
      if (gap > 0) {
        const silencePath = join(dir, `silence-${i}.mp3`);
        await makeSilence(gap, silencePath);
        parts.push(silencePath);
      }
    }
  }
  const listPath = join(dir, "concat.txt");
  await writeFile(
    listPath,
    parts.map((p) => `file '${p.replace(/'/g, "'\\''")}'`).join("\n"),
    "utf8",
  );
  const outPath = join(dir, "out.mp3");
  await run([
    "ffmpeg",
    "-y",
    "-v",
    "error",
    "-f",
    "concat",
    "-safe",
    "0",
    "-i",
    listPath,
    "-codec:a",
    "libmp3lame",
    "-b:a",
    "64k",
    "-ac",
    "1",
    "-ar",
    "24000",
    outPath,
  ]);
  return outPath;
}

/** Part 3: multi-speaker conversation script with per-speaker voices. */
async function synthesizeConversation(
  turns: Turn[],
  speakers: { label: string; voice: string }[],
  speed: number,
  dir: string,
): Promise<string> {
  const scriptPath = join(dir, "script.txt");
  await writeFile(
    scriptPath,
    turns.map((t) => `${t.label}: ${t.text}`).join("\n"),
    "utf8",
  );
  const outPath = join(dir, "out.mp3");
  const speakerArgs = speakers.flatMap((s) => [
    "--speaker",
    `${s.label}=${s.voice}`,
  ]);
  await run([
    TTS,
    "synthesize-script",
    "--script",
    scriptPath,
    ...speakerArgs,
    "--speed",
    String(speed),
    "--language",
    "en",
    "--format",
    "mp3",
    "--output",
    outPath,
  ]);
  return outPath;
}

export const privilegedHandlers = definePrivilegedHandlers(mediaPrivileged, {
  async synthesizeAudio(args) {
    const dir = await mkdtemp(join(tmpdir(), "toeic-audio-"));
    try {
      const turns = parseTurns(args.transcript, args.speakers);
      if (turns.length === 0) throw new Error("逐字稿是空的，無法產生音檔。");
      const voiceOf = new Map(args.speakers.map((s) => [s.label, s.voice]));
      let outPath: string;
      if (args.part === 1 || args.part === 2) {
        outPath = await synthesizeSegmented(
          turns,
          voiceOf,
          args.speed,
          args.gapMs,
          args.firstGapMs,
          dir,
        );
      } else if (args.part === 3 && args.speakers.length > 1) {
        outPath = await synthesizeConversation(
          turns,
          args.speakers,
          args.speed,
          dir,
        );
      } else {
        // Part 4 talk: one speaker, plain narration.
        outPath = join(dir, "out.mp3");
        await synthesizeSegment(
          turns.map((t) => t.text).join("\n"),
          args.speakers[0]?.voice ?? "default",
          args.speed,
          outPath,
        );
      }
      const bytes = await readFile(outPath);
      return {
        base64: bytes.toString("base64"),
        contentType: "audio/mpeg",
        bytes: bytes.length,
      };
    } finally {
      await rm(dir, { recursive: true, force: true });
    }
  },

  async fetchPhoto(args) {
    const res = await fetch(args.url, {
      headers: {
        "user-agent":
          "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15",
        accept: "image/jpeg,image/png,image/webp,*/*",
      },
      redirect: "follow",
    });
    if (!res.ok) throw new Error(`照片來源回應 ${res.status}，無法下載。`);
    const contentType = (res.headers.get("content-type") ?? "")
      .split(";")[0]
      ?.trim();
    if (!contentType || !contentType.startsWith("image/")) {
      throw new Error("照片來源回傳的不是圖片。");
    }
    const buf = Buffer.from(await res.arrayBuffer());
    if (buf.length === 0 || buf.length > 12 * 1024 * 1024) {
      throw new Error("照片檔案大小不合理，已取消儲存。");
    }
    return {
      base64: buf.toString("base64"),
      contentType,
      bytes: buf.length,
    };
  },
});
