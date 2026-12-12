import {
  integer,
  primaryKey,
  real,
  sqliteTable,
  text,
} from "drizzle-orm/sqlite-core";

// Per-question learning state: how often seen, correct/wrong counts,
// whether it sits in the wrong-question book, and favorite flag.
export const questionStats = sqliteTable("question_stats", {
  questionId: text("question_id").primaryKey(),
  seen: integer("seen").notNull().default(0),
  correct: integer("correct").notNull().default(0),
  wrong: integer("wrong").notNull().default(0),
  favorite: integer("favorite").notNull().default(0),
  inWrongBook: integer("in_wrong_book").notNull().default(0),
  lastCorrect: integer("last_correct"),
  // User marked this item as suspicious (wrong key, unclear explanation).
  flagged: integer("flagged").notNull().default(0),
  updatedAt: integer("updated_at", { mode: "timestamp_ms" })
    .notNull()
    .$defaultFn(() => new Date()),
});

// One row per finished quiz session.
export const sessions = sqliteTable("sessions", {
  id: integer("id").primaryKey({ autoIncrement: true }),
  mode: text("mode").notNull(),
  category: text("category").notNull(),
  total: integer("total").notNull(),
  correct: integer("correct").notNull(),
  durationSec: integer("duration_sec").notNull(),
  createdAt: integer("created_at", { mode: "timestamp_ms" })
    .notNull()
    .$defaultFn(() => new Date()),
});

// One row per answered question, timestamped, so the ability model can
// weight recent performance more heavily and factor in answering speed.
export const answerEvents = sqliteTable("answer_events", {
  id: integer("id").primaryKey({ autoIncrement: true }),
  questionId: text("question_id").notNull(),
  correct: integer("correct").notNull(),
  mode: text("mode").notNull(),
  responseMs: integer("response_ms"),
  difficultyB100: integer("difficulty_b100"),
  // Hesitation signals: how often the answer was changed before submitting,
  // and how many times the listening audio was played. Null on old rows.
  answerChanges: integer("answer_changes"),
  audioPlays: integer("audio_plays"),
  // Richer process signals (migration 0006). Null on older rows.
  // response_ms is active time to the final choice (hidden / idle time
  // excluded); first_action_ms is active time to the first choice.
  firstActionMs: integer("first_action_ms"),
  // Whether the first choice was already the correct one (change direction).
  firstChoiceCorrect: integer("first_choice_correct"),
  chosenOption: integer("chosen_option"),
  // User tapped "猜的" for this answer.
  guessed: integer("guessed"),
  // Time spent on the explanation after the answer was revealed.
  explainMs: integer("explain_ms"),
  // Answer grade at answer time: stable / shaky / guess / wrong.
  grade: text("grade"),
  // When a same-topic sibling replaced a due question, the original id.
  substituteFor: text("substitute_for"),
  // Why a miss happened (migration 0007): the engine's guess, its
  // confidence, and the user's correction when they changed it.
  // Values: time / trap / concept / vocab / misread / careless / unknown.
  cause: text("cause"),
  causeConfidence: text("cause_confidence"),
  causeOverride: text("cause_override"),
  createdAt: integer("created_at", { mode: "timestamp_ms" })
    .notNull()
    .$defaultFn(() => new Date()),
});

// Spaced-repetition review cards (vocabulary / phrase / grammar) saved
// from question explanations. SM-2-lite scheduling fields.
export const reviewCards = sqliteTable("review_cards", {
  id: integer("id").primaryKey({ autoIncrement: true }),
  cardKey: text("card_key").notNull().unique(),
  questionId: text("question_id").notNull(),
  kind: text("kind", { enum: ["vocab", "phrase", "grammar"] }).notNull(),
  front: text("front").notNull(),
  back: text("back").notNull(),
  example: text("example").notNull().default(""),
  ease: real("ease").notNull().default(2.5),
  intervalDays: real("interval_days").notNull().default(0),
  reps: integer("reps").notNull().default(0),
  lapses: integer("lapses").notNull().default(0),
  dueAt: integer("due_at", { mode: "timestamp_ms" })
    .notNull()
    .$defaultFn(() => new Date()),
  // Last review result (0 forgot / 1 fuzzy / 2 remembered) and when, so a
  // forgotten card can pull its source question forward (migration 0007).
  lastGrade: integer("last_grade"),
  lastReviewedAt: integer("last_reviewed_at", { mode: "timestamp_ms" }),
  createdAt: integer("created_at", { mode: "timestamp_ms" })
    .notNull()
    .$defaultFn(() => new Date()),
  updatedAt: integer("updated_at", { mode: "timestamp_ms" })
    .notNull()
    .$defaultFn(() => new Date()),
});

// Words the user tapped in a passage to look up (migration 0007). Used as
// evidence for vocabulary gaps and to bring those words back in later sets.
export const wordLookups = sqliteTable("word_lookups", {
  id: integer("id").primaryKey({ autoIncrement: true }),
  word: text("word").notNull(),
  questionId: text("question_id"),
  createdAt: integer("created_at", { mode: "timestamp_ms" })
    .notNull()
    .$defaultFn(() => new Date()),
});

// Study settings: target score, exam date, daily minutes, onboarding flag.
export const settings = sqliteTable("settings", {
  key: text("key").primaryKey(),
  value: text("value").notNull(),
  updatedAt: integer("updated_at", { mode: "timestamp_ms" })
    .notNull()
    .$defaultFn(() => new Date()),
});

/* ------------------------------------------------------------------ */
/* Question bank. The bank used to ship as client data files; it now    */
/* lives in the database (seeded by migration 0005) and the client     */
/* reads it through the getQuestionBank action. Learning-progress      */
/* tables above are untouched by bank seeding or resets.               */
/* ------------------------------------------------------------------ */

// One conversation / talk / passage set. Listening groups carry the
// transcript as stimulus; reading groups carry the passage.
export const questionGroups = sqliteTable("question_groups", {
  id: text("id").primaryKey(),
  part: integer("part").notNull(),
  category: text("category", { enum: ["listening", "reading"] }).notNull(),
  title: text("title").notNull(),
  stimulus: text("stimulus").notNull(),
  stimulusTitle: text("stimulus_title").notNull(),
  // Part 3/4 printed graphic (table/schedule) combined with the audio.
  graphic: text("graphic"),
  graphicTitle: text("graphic_title"),
  scene: text("scene").notNull(),
  sortOrder: integer("sort_order").notNull(),
});

export const questions = sqliteTable("questions", {
  id: text("id").primaryKey(),
  groupId: text("group_id"),
  category: text("category", {
    enum: ["vocab", "phrase", "grammar", "listening", "reading"],
  }).notNull(),
  topic: text("topic").notNull(),
  stem: text("stem").notNull(),
  answer: integer("answer").notNull(),
  translation: text("translation").notNull(),
  why: text("why").notNull(),
  keyPoint: text("key_point").notNull(),
  part: integer("part").notNull(),
  groupLabel: text("group_label"),
  blankIndex: integer("blank_index"),
  // Authored difficulty 1-5; null for the original Part 5 bank, whose
  // difficulty the adaptive model derives from category/topic/options.
  level: integer("level"),
  scene: text("scene").notNull(),
  sortOrder: integer("sort_order").notNull(),
});

export const questionOptions = sqliteTable(
  "question_options",
  {
    questionId: text("question_id").notNull(),
    idx: integer("idx").notNull(),
    text: text("text").notNull(),
    gloss: text("gloss").notNull().default(""),
  },
  (t) => [primaryKey({ columns: [t.questionId, t.idx] })],
);

// Word families shown in explanations and review cards: base form plus
// inflected forms, related words, and collocations as entry rows.
export const wordFamilies = sqliteTable("word_families", {
  base: text("base").primaryKey(),
  basePos: text("base_pos").notNull(),
  baseGloss: text("base_gloss").notNull(),
  sortOrder: integer("sort_order").notNull(),
});

export const wordFamilyEntries = sqliteTable(
  "word_family_entries",
  {
    base: text("base").notNull(),
    kind: text("kind", { enum: ["form", "related", "collocation"] }).notNull(),
    sortOrder: integer("sort_order").notNull(),
    word: text("word").notNull(),
    pos: text("pos").notNull().default(""),
    gloss: text("gloss").notNull().default(""),
  },
  (t) => [primaryKey({ columns: [t.base, t.kind, t.sortOrder] })],
);

// Listening audio and Part 1 photos. Bytes live in blob storage
// (blob_key); this row records how to (re)produce them: audio from the
// group transcript + speaker voices/speed/gaps, photos from source_url.
// status: pending (not generated yet) / ready (blob stored) / failed.
export const mediaAssets = sqliteTable("media_assets", {
  id: text("id").primaryKey(),
  groupId: text("group_id").notNull(),
  kind: text("kind", { enum: ["audio", "image"] }).notNull(),
  fileName: text("file_name").notNull(),
  blobKey: text("blob_key"),
  contentType: text("content_type"),
  byteSize: integer("byte_size"),
  sourceUrl: text("source_url"),
  speakersJson: text("speakers_json"),
  speed: integer("speed"),
  gapMs: integer("gap_ms"),
  firstGapMs: integer("first_gap_ms"),
  status: text("status", { enum: ["pending", "ready", "failed"] })
    .notNull()
    .default("pending"),
  error: text("error"),
  updatedAt: integer("updated_at", { mode: "timestamp_ms" })
    .notNull()
    .$defaultFn(() => new Date()),
});

export const bankMeta = sqliteTable("bank_meta", {
  key: text("key").primaryKey(),
  value: text("value").notNull(),
});
