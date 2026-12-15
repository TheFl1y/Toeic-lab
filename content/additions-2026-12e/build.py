#!/usr/bin/env python3
"""第五批：Part 2 選項長度與多重正解修正。

讀取 part2.txt、ambiguous.txt、text.txt、why.txt，同時更新
client/public/bank.json 並產生要在資料庫執行的 SQL（兩邊內容一致）。

    python3 content/additions-2026-12e/build.py
"""
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
BANK = HERE.parents[1] / "client" / "public" / "bank.json"
OUT = HERE / "toeic-answer-quality-fixes.sql"
FIELDS = {"stem": "stem", "translation": "translation", "why": "why", "key_point": "keyPoint"}


def rows(name, n):
    for line in (HERE / name).read_text(encoding="utf-8").splitlines():
        if line.strip() and not line.startswith("#"):
            parts = [p.strip() for p in line.split("|", n - 1)]
            assert len(parts) == n and all(parts), line
            yield parts


def sql(v):
    return "'" + v.replace("'", "''") + "'"


def main():
    bank = json.loads(BANK.read_text(encoding="utf-8"))
    questions = {q["id"]: q for q in bank["questions"]}
    groups = {g["id"]: g for g in bank["groups"]}
    options, texts = {}, {}

    for qid, idx, text, zh in rows("part2.txt", 4):
        options[qid, int(idx)] = (text, zh)
    for qid, changes in rows("ambiguous.txt", 2):
        for change in changes.split(" ; "):
            idx, rest = change.strip().split(":", 1)
            text, zh = rest.split("~", 1)
            options[qid, int(idx)] = (text, zh)
    for qid, field, value in rows("text.txt", 3):
        texts[qid, field] = value
    for qid, value in rows("why.txt", 2):
        texts[qid, "why"] = value

    out, regroup = [], {}
    for (qid, idx), (text, zh) in options.items():
        q = questions[qid]
        assert idx != q["answer"], f"{qid}: 不可改到正解"
        q["options"][idx], q["glosses"][idx] = text, zh
        assert len(set(q["options"])) == len(q["options"]), f"{qid}: 選項重複"
        out.append(f"UPDATE question_options SET text = {sql(text)}, gloss = {sql(zh)} "
                   f"WHERE question_id = {sql(qid)} AND idx = {idx};")
        if q["part"] == 2:
            g = groups[q["groupId"]]
            g["stimulus"], n = re.subn(rf"(?m)^([^:\n]+: Option {'ABC'[idx]}\. ).*$",
                                       lambda m: m[1] + text, g["stimulus"])
            assert n == 1, f"{qid}: 逐字稿找不到選項"
            regroup[g["id"]] = g["stimulus"]
    for (qid, field), value in texts.items():
        questions[qid][FIELDS[field]] = value
        out.append(f"UPDATE questions SET {field} = {sql(value)} WHERE id = {sql(qid)};")
    for gid, stimulus in regroup.items():
        out.append(f"UPDATE question_groups SET stimulus = {sql(stimulus)} WHERE id = {sql(gid)};")
        # 換檔名，讓舊音檔（含瀏覽器與 CDN 快取）不再被使用；只會重置一次。
        out.append("UPDATE media_assets SET status = 'pending', blob_key = NULL, error = NULL, "
                   "file_name = replace(file_name, '.mp3', '') || '-v2.mp3' "
                   f"WHERE group_id = {sql(gid)} AND kind = 'audio' AND file_name NOT LIKE '%-v2.mp3';")

    head = ("-- Fix questions with more than one defensible answer, and Part 2 items whose\n"
            "-- correct answer was almost always the longest option. Correct answers and their\n"
            "-- positions are unchanged. Audio of edited Part 2 groups is generated again.\n"
            "-- Run after batches 1-4. Safe to run more than once.\nBEGIN;\n")
    OUT.write_text(head + "\n".join(out) + "\nCOMMIT;\n", encoding="utf-8", newline="\n")
    BANK.write_text(json.dumps(bank, ensure_ascii=False, separators=(",", ":")), encoding="utf-8", newline="\n")
    print(f"{len({q for q, _ in options} | {q for q, _ in texts})} 題、{len(options)} 個選項、{len(regroup)} 段聽力")


if __name__ == "__main__":
    main()
