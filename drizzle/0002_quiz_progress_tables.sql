DROP TABLE IF EXISTS entries;
--> statement-breakpoint
DROP TABLE IF EXISTS entry_details;
--> statement-breakpoint
CREATE TABLE question_stats (
  question_id TEXT PRIMARY KEY,
  seen INTEGER NOT NULL DEFAULT 0,
  correct INTEGER NOT NULL DEFAULT 0,
  wrong INTEGER NOT NULL DEFAULT 0,
  favorite INTEGER NOT NULL DEFAULT 0,
  in_wrong_book INTEGER NOT NULL DEFAULT 0,
  last_correct INTEGER,
  updated_at INTEGER NOT NULL
);
--> statement-breakpoint
CREATE TABLE sessions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  mode TEXT NOT NULL,
  category TEXT NOT NULL,
  total INTEGER NOT NULL,
  correct INTEGER NOT NULL,
  duration_sec INTEGER NOT NULL,
  created_at INTEGER NOT NULL
);
