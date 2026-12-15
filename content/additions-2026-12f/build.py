#!/usr/bin/env python3
"""第六批：重寫 Part 7 的 20 組雙篇、三篇閱讀（R7-28 到 R7-47，共 100 題）。

讀取 double*.txt、triple*.txt，同時更新 client/public/bank.json 並產生要在資料庫
執行的 SQL（兩邊內容一致）。格式或字數不對時會直接報錯。

    python3 content/additions-2026-12f/build.py
"""
import json
import random
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
BANK = HERE.parents[1] / "client" / "public" / "bank.json"
OUT = HERE / "toeic-multi-passage-rewrite.sql"
MIN_WORDS = 300


def sql(v):
    return "'" + v.replace("'", "''") + "'"


def words(text):
    return len(re.findall(r"[A-Za-z0-9$][\w$.,:'’%-]*", text))


def fixed_order(texts):
    """金額、時刻、日期和 [1]–[4] 由小到大排列；其他選項回傳 None。"""
    keys = []
    for t in texts:
        if m := re.fullmatch(r"\$(\d+)|\[(\d)\]", t):
            keys.append(int(m[1] or m[2]))
        elif m := re.fullmatch(r"(?:At )?(\d+):(\d\d) A\.M\.", t):
            keys.append(int(m[1]) * 60 + int(m[2]))
        elif m := re.fullmatch(r"On (April|May) (\d+)", t):
            keys.append((m[1] == "May") * 31 + int(m[2]))
        else:
            return None
    return sorted(range(4), key=keys.__getitem__)


def parse():
    for name in ("double1.txt", "double2.txt", "triple1.txt", "triple2.txt"):
        for block in re.split(r"(?m)^### ", (HERE / name).read_text(encoding="utf-8"))[1:]:
            head, body = block.split("\n", 1)
            passage, items = body.split("\n---\n")
            questions = []
            for item in re.split(r"(?m)^Q ", items)[1:]:
                lines = item.strip().splitlines()
                tag, stem, zh = (p.strip() for p in lines[0].split(" | "))
                level, topic = tag.split(" ", 1)
                assert [x[0] for x in lines[1:]] == list("=xxxWK"), f"{head}: {stem}"
                opts = [tuple(p.strip() for p in x[2:].split(" ~ ")) for x in lines[1:5]]
                assert all(len(o) == 2 for o in opts), f"{head}: {stem}"
                questions.append((int(level), topic, stem, zh, opts, lines[5][2:], lines[6][2:]))
            yield head.strip(), passage.strip(), questions


def main():
    bank = json.loads(BANK.read_text(encoding="utf-8"))
    by_id = {q["id"]: q for q in bank["questions"]}
    groups = {g["id"]: g for g in bank["groups"]}
    sets = list(parse())
    assert [s[0] for s in sets] == [f"R7-{n}" for n in range(28, 48)]

    # 答案位置平均分配；種子固定，重跑結果相同。
    rng = random.Random(2026)
    count = [0, 0, 0, 0]
    for _, _, qs in sets:
        for q in qs:
            if order := fixed_order([o[0] for o in q[4]]):
                count[order.index(0)] += 1

    out = []
    for n, (gid, passage, qs) in enumerate(sets):
        assert len(qs) == 5, gid
        size = words(passage)
        assert size >= MIN_WORDS, f"{gid}: 只有 {size} 字"
        assert len(re.findall(r"(?m)^\[[A-Z][^\]\d]+\]$", passage)) == (2 if n < 12 else 3), gid
        groups[gid]["stimulus"] = passage
        out.append(f"UPDATE question_groups SET stimulus = {sql(passage)} WHERE id = {sql(gid)};")
        for i, (level, topic, stem, zh, opts, why, key) in enumerate(qs):
            q = by_id[f"R7{95 + n * 5 + i}"]
            assert q["groupId"] == gid and q["groupLabel"].endswith(f"第 {i + 1}/5 題"), q["id"]
            order = fixed_order([o[0] for o in opts])
            if order is None:
                low = min(count)
                at = rng.choice([p for p in range(4) if count[p] == low])
                count[at] += 1
                order = rng.sample([1, 2, 3], 3)
                order.insert(at, 0)
            picked = [opts[o] for o in order]
            q.update(topic=f"Part 7・{topic}", stem=stem, options=[o[0] for o in picked],
                     glosses=[o[1] for o in picked], answer=order.index(0), level=level,
                     translation=f"問：{zh}答：{opts[0][1]}" + ("" if opts[0][1].endswith("。") else "。"),
                     why=why, keyPoint=key)
            if not zh.endswith(("？", "。")):
                q["translation"] = f"問：{zh}哪個字？答：{opts[0][1]}。"
            out.append("UPDATE questions SET " + ", ".join(
                f"{col} = {sql(q[k])}" for col, k in (("topic", "topic"), ("stem", "stem"),
                ("translation", "translation"), ("why", "why"), ("key_point", "keyPoint")))
                + f", answer = {q['answer']}, level = {level} WHERE id = {sql(q['id'])};")
            out += [f"UPDATE question_options SET text = {sql(t)}, gloss = {sql(g)} "
                    f"WHERE question_id = {sql(q['id'])} AND idx = {k};" for k, (t, g) in enumerate(picked)]
        print(f"{gid}: {size} 字")

    head = ("-- Rewrite 20 short double/triple passage sets in Part 7 (R7-28 to R7-47, 100 questions).\n"
            "-- Ids are kept, but passages, questions and answers are new.\n"
            "-- Run after batches 1-5, together with the matching bank.json. Safe to run more than once.\nBEGIN;\n")
    OUT.write_text(head + "\n".join(out) + "\nCOMMIT;\n", encoding="utf-8", newline="\n")
    BANK.write_text(json.dumps(bank, ensure_ascii=False, separators=(",", ":")), encoding="utf-8", newline="\n")
    print("答案位置", count)


if __name__ == "__main__":
    main()
