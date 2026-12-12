ALTER TABLE answer_events ADD COLUMN first_action_ms integer;
--> statement-breakpoint
ALTER TABLE answer_events ADD COLUMN first_choice_correct integer;
--> statement-breakpoint
ALTER TABLE answer_events ADD COLUMN chosen_option integer;
--> statement-breakpoint
ALTER TABLE answer_events ADD COLUMN guessed integer;
--> statement-breakpoint
ALTER TABLE answer_events ADD COLUMN explain_ms integer;
--> statement-breakpoint
ALTER TABLE answer_events ADD COLUMN grade text;
--> statement-breakpoint
ALTER TABLE answer_events ADD COLUMN substitute_for text;
--> statement-breakpoint
ALTER TABLE question_stats ADD COLUMN flagged integer NOT NULL DEFAULT 0;
--> statement-breakpoint
CREATE TABLE settings (
  key TEXT PRIMARY KEY NOT NULL,
  value TEXT NOT NULL,
  updated_at INTEGER NOT NULL
);
