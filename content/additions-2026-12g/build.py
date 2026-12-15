#!/usr/bin/env python3
"""第七批：新增 120 題 Part 5 單字題（W5001–W5120），每題考一個單字題沒考過的字。

讀取 nouns.txt、verbs.txt、modifiers.txt，更新 client/public/bank.json 並產生
要在資料庫執行的 SQL（兩邊內容一致）。重跑時會取代同一批題目。

    python3 content/additions-2026-12g/build.py
"""
import json
import random
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
BANK = HERE.parents[1] / "client" / "public" / "bank.json"
OUT = HERE / "toeic-vocab-120-questions.sql"


def sql(v):
    return "NULL" if v is None else str(v) if isinstance(v, int) else "'" + v.replace("'", "''") + "'"


def parse():
    for name, topic in (("nouns.txt", "名詞"), ("verbs.txt", "動詞"), ("modifiers.txt", None)):
        for block in re.split(r"\n\s*\n", (HERE / name).read_text(encoding="utf-8")):
            for line in re.findall(r"(?m)^## (.+)$", block):
                topic = line.strip()
            lines = [x for x in block.splitlines() if x.strip() and not x.startswith("#")]
            if not lines:
                continue
            assert [x[:2] for x in lines[1:]] == ["o ", "t ", "w ", "k "], block
            level, scene, stem = (p.strip() for p in lines[0].split("|"))
            opts = [tuple(o.strip().split("~")) for o in lines[1][2:].split(";")]
            assert len(opts) == 4 and all(len(o) == 2 for o in opts), block
            assert stem.count("______") == 1 and topic, block
            yield int(level), scene, topic, stem, opts, *(x[2:].strip() for x in lines[2:])


def main():
    bank = json.loads(BANK.read_text(encoding="utf-8"))
    bank["questions"] = [q for q in bank["questions"] if not re.fullmatch(r"W5\d{3}", q["id"])]
    items = list(parse())
    assert len(items) == 120, len(items)
    used = {q["options"][q["answer"]].lower() for q in bank["questions"] if q["part"] == 5 and q["category"] == "vocab"}
    rng = random.Random(2027)
    places = [0, 1, 2, 3] * 30
    rng.shuffle(places)
    out = []
    for n, ((level, scene, topic, stem, opts, zh, why, key), at) in enumerate(zip(items, places), 1):
        word = opts[0][0].lower()
        assert word not in used, f"{word} 已經考過"
        used.add(word)
        wrong = rng.sample(opts[1:], 3)
        picked = wrong[:at] + [opts[0]] + wrong[at:]
        q = {"id": f"W5{n:03d}", "groupId": None, "category": "vocab", "topic": topic, "stem": stem,
             "options": [o[0] for o in picked], "glosses": [o[1] for o in picked], "answer": at,
             "translation": zh, "why": why, "keyPoint": key, "part": 5, "groupLabel": None,
             "blankIndex": None, "level": level, "scene": scene}
        bank["questions"].append(q)
        values = [q[k] for k in ("id", "groupId", "category", "topic", "stem", "answer", "translation", "why",
                                 "keyPoint", "part", "groupLabel", "blankIndex", "level", "scene")]
        out.append("INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, "
                   "key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ("
                   + ", ".join(map(sql, values)) + f", {70000 + n});")
        out += [f"INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES "
                f"({sql(q['id'])}, {i}, {sql(t)}, {sql(g)});" for i, (t, g) in enumerate(picked)]
    head = ("-- Add 120 Part 5 vocabulary questions (W5001-W5120) on words not tested before.\n"
            "-- Run after batches 1-6, together with the matching bank.json. Safe to run more than once.\nBEGIN;\n")
    OUT.write_text(head + "\n".join(out) + "\nCOMMIT;\n", encoding="utf-8", newline="\n")
    BANK.write_text(json.dumps(bank, ensure_ascii=False, separators=(",", ":")), encoding="utf-8", newline="\n")
    print(f"新增 {len(items)} 題，題庫共 {len(bank['questions'])} 題")


if __name__ == "__main__":
    main()
