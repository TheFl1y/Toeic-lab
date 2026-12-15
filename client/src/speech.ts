// Listening fallback when no audio clip is available: transcripts are read aloud by the browser's built-in
// English voices, so no audio files are needed. Note that voices marked as
// online by the browser send the transcript text to Google or Microsoft.

export interface Chunk {
  text: string;
  speaker: string;
  /** Silence after this chunk, in ms. */
  pauseMs: number;
}

/** The speaker labels used in a transcript, in order of appearance. */
export function speakersIn(transcript: string): string[] {
  const found = transcript.matchAll(/^(Woman|Man|Narrator|(?:Mr|Ms|Mrs|Dr)\. [A-Z][A-Za-z]+):\s/gm);
  return [...new Set([...found].map((m) => m[1] ?? ""))];
}

/** "Woman: ..." lines become speaker turns; other lines continue the previous turn. */
export function speechChunks(transcript: string, speakers: string[], part: number): Chunk[] {
  const turns: { speaker: string; text: string }[] = [];
  for (const raw of transcript.split("\n")) {
    const line = raw.trim();
    if (!line) continue;
    const match = line.match(/^([^:]{1,40}):\s*(.*)$/);
    const last = turns[turns.length - 1];
    if (match && speakers.includes(match[1] ?? "")) {
      turns.push({ speaker: match[1] ?? "", text: match[2] ?? "" });
    } else if (last) {
      last.text += ` ${line}`;
    } else {
      turns.push({ speaker: speakers[0] ?? "Woman", text: line });
    }
  }
  // Part 1/2 options are only heard, so they need a clear gap between them.
  const turnGap = part <= 2 ? 850 : 300;
  return turns.flatMap(({ speaker, text }) => {
    // Short sentences: some browsers cut off utterances longer than ~15 seconds.
    const sentences = text.split(/(?<=[.!?])\s+(?=[A-Z"'])/).filter((s) => s.trim());
    // Keep "Option A." together with its sentence, and titles with the name after them.
    const merged: string[] = [];
    for (const sentence of sentences) {
      const previous = merged[merged.length - 1];
      if (previous !== undefined && /(^Option [A-D]|\b(Mr|Ms|Mrs|Dr|St|a\.m|p\.m|[A-Z]))\.$/.test(previous)) {
        merged[merged.length - 1] = `${previous} ${sentence}`;
      } else merged.push(sentence);
    }
    return merged.map((sentence, i) => ({
      text: sentence,
      speaker,
      pauseMs: i === merged.length - 1 ? turnGap : 0,
    }));
  });
}

const FEMALE = /female|zira|jenny|aria|ava\b|emma|clara|michelle|libby|sonia|susan|hazel|samantha|karen|moira|tessa|natasha|google us english/i;
const MALE = /\bmale|david|mark|guy|christopher|eric|ryan|thomas|george|daniel|alex|james|william|liam|andrew|brian|roger|steffan/i;

const isMale = (speaker: string) => /^(man|mr\.)/i.test(speaker);

export interface VoiceChoice {
  voice: SpeechSynthesisVoice | null;
  pitch: number;
}

/** One voice per speaker, matching gender where the system offers it; pitch separates the rest. */
export function assignVoices(
  speakers: string[],
  voices: SpeechSynthesisVoice[],
): Map<string, VoiceChoice> {
  const anyEnglish = voices.filter((v) => /^en[-_]/i.test(v.lang));
  // The TOEIC uses US, UK, Canadian and Australian accents.
  const exam = anyEnglish.filter((v) => /^en[-_](US|GB|CA|AU)/i.test(v.lang));
  const english = exam.length > 0 ? exam : anyEnglish;
  const female = english.filter((v) => FEMALE.test(v.name));
  const male = english.filter((v) => MALE.test(v.name) && !FEMALE.test(v.name));
  const used = { male: 0, female: 0 };
  return new Map(
    speakers.map((speaker) => {
      const kind = isMale(speaker) ? "male" : "female";
      const matching = kind === "male" ? male : female;
      const index = used[kind]++;
      const voice = matching.length
        ? matching[index % matching.length]
        : english[(kind === "male" ? 1 : 0) % Math.max(1, english.length)];
      const base = matching.length ? 1 : kind === "male" ? 0.75 : 1.15;
      const repeated = matching.length ? Math.floor(index / matching.length) : index;
      return [speaker, { voice: voice ?? null, pitch: base + repeated * 0.2 }];
    }),
  );
}

/** Voices load asynchronously in most browsers. */
export function loadVoices(): Promise<SpeechSynthesisVoice[]> {
  if (!("speechSynthesis" in window)) return Promise.resolve([]);
  const ready = speechSynthesis.getVoices();
  if (ready.length > 0) return Promise.resolve(ready);
  return new Promise((resolve) => {
    const done = () => {
      clearTimeout(timer);
      speechSynthesis.removeEventListener("voiceschanged", done);
      resolve(speechSynthesis.getVoices());
    };
    const timer = setTimeout(done, 2000);
    speechSynthesis.addEventListener("voiceschanged", done);
  });
}
