#!/usr/bin/env python3
"""Regenerates client/public/bank.json from an exported copy of the database.

Use this when the question bank in the live database (Muse or Turso) is newer
than the SQL seed in drizzle/0005. Download the database as a .db file, then:

    python3 scripts/build_bank_from_db.py path/to/toeic-lab.db
"""
import json
import sqlite3
import sys
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "client" / "public" / "bank.json"


def main(db_path: str) -> None:
    c = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True)
    c.row_factory = sqlite3.Row
    groups = c.execute("SELECT * FROM question_groups ORDER BY sort_order").fetchall()
    questions = c.execute("SELECT * FROM questions ORDER BY sort_order").fetchall()
    opts: dict[str, dict[str, list]] = {}
    for o in c.execute("SELECT * FROM question_options ORDER BY question_id, idx"):
        e = opts.setdefault(o["question_id"], {"options": [], "glosses": []})
        e["options"].append(o["text"])
        e["glosses"].append(o["gloss"])
    families = c.execute("SELECT * FROM word_families ORDER BY sort_order").fetchall()
    entries = c.execute("SELECT * FROM word_family_entries ORDER BY base, kind, sort_order").fetchall()

    def fam(f):
        es = [e for e in entries if e["base"] == f["base"]]
        pick = lambda k: [{"word": e["word"], "pos": e["pos"], "gloss": e["gloss"]} for e in es if e["kind"] == k]
        return {"base": f["base"], "basePos": f["base_pos"], "baseGloss": f["base_gloss"],
                "forms": pick("form"), "related": pick("related"),
                "collocations": [e["word"] for e in es if e["kind"] == "collocation"]}

    bank = {
        "groups": [{"id": g["id"], "part": g["part"], "category": g["category"], "title": g["title"],
                    "stimulus": g["stimulus"], "stimulusTitle": g["stimulus_title"], "graphic": g["graphic"],
                    "graphicTitle": g["graphic_title"], "scene": g["scene"]} for g in groups],
        "questions": [{"id": q["id"], "groupId": q["group_id"], "category": q["category"], "topic": q["topic"],
                       "stem": q["stem"], "options": opts.get(q["id"], {}).get("options", []),
                       "glosses": opts.get(q["id"], {}).get("glosses", []), "answer": q["answer"],
                       "translation": q["translation"], "why": q["why"], "keyPoint": q["key_point"],
                       "part": q["part"], "groupLabel": q["group_label"], "blankIndex": q["blank_index"],
                       "level": q["level"], "scene": q["scene"]} for q in questions],
        "families": [fam(f) for f in families],
    }
    OUT.write_text(json.dumps(bank, ensure_ascii=False, separators=(",", ":")))
    print(f"bank.json: {len(bank['questions'])} questions, {len(bank['groups'])} groups, {len(bank['families'])} families")


if __name__ == "__main__":
    main(sys.argv[1])
