#!/usr/bin/env python3
"""第九批：新增 Part 5 題目（Z1001– 片語、Z2001– 易混淆字、Z3001– 單字、Z4001– 文法）。

讀取 phrases.txt、confusables.txt、vocab.txt、grammar.txt，更新 client/public/bank.json，
並產生要在資料庫執行的 SQL（兩邊內容一致）。重跑時會取代同一批題目。

每塊格式：
    等級 | 情境 | 類別/topic | 題幹（含一個 ______）
    o 正解~中文;錯誤~中文;錯誤~中文;錯誤~中文
    t 翻譯
    w 解析
    k 考點

    PYTHONUTF8=1 python content/additions-2026-12i/build.py
"""
import json
import random
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
BANK = HERE.parents[1] / "client" / "public" / "bank.json"
OUT = HERE / "toeic-part5-concepts.sql"
FILES = (("phrases.txt", "Z1"), ("confusables.txt", "Z2"), ("vocab.txt", "Z3"), ("grammar.txt", "Z4"))
SCENES = {"business", "travel", "technology", "shopping", "education", "transport", "community", "health",
          "entertainment", "dining", "daily", "weather"}


def sql(v):
    return "NULL" if v is None else str(v) if isinstance(v, int) else "'" + v.replace("'", "''") + "'"


def parse(name):
    for block in re.split(r"\n\s*\n", (HERE / name).read_text(encoding="utf-8")):
        lines = [x for x in block.splitlines() if x.strip() and not x.startswith("#")]
        if not lines:
            continue
        assert [x[:2] for x in lines[1:]] == ["o ", "t ", "w ", "k "], block
        level, scene, kind, stem = (p.strip() for p in lines[0].split(" | "))
        category, topic = kind.split("/")
        opts = [tuple(x.strip() for x in o.split("~")) for o in lines[1][2:].split(";")]
        assert len(opts) == 4 and all(len(o) == 2 and o[0] for o in opts), block
        assert len({o[0].lower() for o in opts}) == 4, block
        assert stem.count("______") == 1 and scene in SCENES and category in ("phrase", "vocab", "grammar"), block
        assert 1 <= int(level) <= 5, block
        yield int(level), scene, category, topic, stem, opts, *(x[2:].strip() for x in lines[2:])


def main():
    bank = json.loads(BANK.read_text(encoding="utf-8"))
    bank["questions"] = [q for q in bank["questions"] if not re.fullmatch(r"Z\d{4}", q["id"])]
    stems = {q["stem"] for q in bank["questions"]}
    rng = random.Random(2029)
    out, total = [], 0
    for fi, (name, prefix) in enumerate(FILES):
        items = list(parse(name))
        places = [0, 1, 2, 3] * (len(items) // 4 + 1)
        rng.shuffle(places)
        for n, ((level, scene, category, topic, stem, opts, zh, why, key), at) in enumerate(zip(items, places), 1):
            assert stem not in stems, stem
            stems.add(stem)
            wrong = rng.sample(opts[1:], 3)
            picked = wrong[:at] + [opts[0]] + wrong[at:]
            q = {"id": f"{prefix}{n:03d}",
                 "groupId": None, "category": category, "topic": topic, "stem": stem,
                 "options": [o[0] for o in picked], "glosses": [o[1] for o in picked], "answer": at,
                 "translation": zh, "why": why, "keyPoint": key, "part": 5, "groupLabel": None,
                 "blankIndex": None, "level": level, "scene": scene}
            bank["questions"].append(q)
            total += 1
            values = [q[k] for k in ("id", "groupId", "category", "topic", "stem", "answer", "translation", "why",
                                     "keyPoint", "part", "groupLabel", "blankIndex", "level", "scene")]
            out.append("INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, "
                       "why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES ("
                       + ", ".join(map(sql, values)) + f", {80000 + fi * 1000 + n});")
            out += [f"INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES "
                    f"({sql(q['id'])}, {i}, {sql(t)}, {sql(g)});" for i, (t, g) in enumerate(picked)]
        print(f"{name}: {len(items)} 題")
    head = ("-- Add Part 5 questions grouped by knowledge point: phrases (Z1xxx), confusable words (Z2xxx),\n"
            "-- vocabulary (Z3xxx) and grammar (Z4xxx). Run after batch 12h, together with the matching\n"
            "-- bank.json. Safe to run more than once.\nBEGIN;\n")
    OUT.write_text(head + "\n".join(out) + "\nCOMMIT;\n", encoding="utf-8", newline="\n")
    BANK.write_text(json.dumps(bank, ensure_ascii=False, separators=(",", ":")), encoding="utf-8", newline="\n")
    print(f"新增 {total} 題，題庫共 {len(bank['questions'])} 題")


if __name__ == "__main__":
    main()
