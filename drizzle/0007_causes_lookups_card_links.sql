ALTER TABLE answer_events ADD COLUMN cause text;
--> statement-breakpoint
ALTER TABLE answer_events ADD COLUMN cause_confidence text;
--> statement-breakpoint
ALTER TABLE answer_events ADD COLUMN cause_override text;
--> statement-breakpoint
ALTER TABLE review_cards ADD COLUMN last_grade integer;
--> statement-breakpoint
ALTER TABLE review_cards ADD COLUMN last_reviewed_at integer;
--> statement-breakpoint
CREATE TABLE word_lookups (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  word TEXT NOT NULL,
  question_id TEXT,
  created_at INTEGER NOT NULL
);
