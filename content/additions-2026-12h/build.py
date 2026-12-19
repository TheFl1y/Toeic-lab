#!/usr/bin/env python3
"""第八批：Part 6 句子插入題重寫，Part 3、4、7 選項長度調整。

讀取 sentences.txt、lengths.txt，同時更新 client/public/bank.json 並產生
要在資料庫執行的 SQL（兩邊內容一致）。重複執行結果相同。

    python3 content/additions-2026-12h/build.py
"""
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
BANK = HERE.parents[1] / "client" / "public" / "bank.json"
OUT = HERE / "toeic-option-length-fixes.sql"
COLUMNS = {"stem": "stem", "translation": "translation", "why": "why", "keyPoint": "key_point", "topic": "topic", "answer": "answer"}
ASK = "哪一句最適合放在此處？"


def sql(v):
    return str(v) if isinstance(v, int) else "'" + v.replace("'", "''") + "'"


def blocks(name):
    """@id | 參數，接著數行內容。"""
    out = []
    path = HERE / name
    for line in path.read_text(encoding="utf-8").splitlines() if path.exists() else []:
        if line.startswith("@"):
            out.append((*[x.strip() for x in line[1:].split("|", 1)], []))
        elif line.strip() and not line.startswith("#"):
            out[-1][2].append(line.strip())
    return out


def place(text, k, mode):
    """把獨立成段的空格接回上下文。"""
    blank = f"({k}) ______"
    text = text.replace(blank + ".", blank)
    alone = f"\n\n{blank}\n\n"
    if mode == "keep" or alone not in text:
        assert mode == "keep" or blank in text
        return text
    if mode == "prev":
        return text.replace(alone, f" {blank}\n\n")
    kind, lead = mode.split(":", 1)
    return text.replace(alone, f"\n\n{lead.strip()} {blank}" + ("\n\n" if kind == "new" else " "))


def fitlife(g, q):
    """R6-07 原本有三題句子插入，其中兩題改成單字與文法題。"""
    t = g["stimulus"]
    for old, new in (
        ("We have also added several new services this year. (2) ______ These include early-morning yoga classes",
         "We have (2) ______ added several new services, including early-morning yoga classes"),
        ("(3) ______ We value your membership and hope to see you continue your fitness journey with us.\n\n(4) ______\n",
         "(3) ______ we value your membership and hope to see you (4) ______ your fitness journey with us.\n"),
    ):
        assert old in t or new in t, old
        t = t.replace(old, new)
    g["stimulus"] = t
    q["R626"].update(topic="Part 6・單字", stem="空格 (2)：We have ______ added several new services, including early-morning yoga classes.",
                     options=["nearly", "rarely", "recently", "shortly"], glosses=["幾乎", "很少", "最近", "不久後"], answer=2,
                     translation="我們最近新增了多項服務，包括清晨瑜伽課。",
                     why="have added 是現在完成式，表示剛完成的事，搭配 recently（最近）。shortly 指「不久後」，要配未來式；nearly 是「幾乎」、rarely 是「很少」，都和後面列出的新服務不合。",
                     keyPoint="have recently + p.p. = 最近已經…；shortly 配未來式")
    q["R627"].update(stem="空格 (3)：______ we value your membership and hope to see you continue your fitness journey with us.")
    q["R628"].update(topic="Part 6・文法", stem="空格 (4)：We hope to see you ______ your fitness journey with us.",
                     options=["continue", "continues", "continued", "continuation"], glosses=["繼續（原形）", "繼續（第三人稱單數）", "繼續（過去式／過去分詞）", "繼續（名詞）"], answer=0,
                     translation="我們希望看到您和我們一起繼續健身之路。",
                     why="see 是感官動詞，句型是 see + 人 + 原形動詞，所以用 continue。continues 是現在式動詞，不能放在受詞後；continued 表被動，後面不能再接受詞 your fitness journey；continuation 是名詞。",
                     keyPoint="see + 人 + 原形動詞 = 看到某人做某事")


def main():
    bank = json.loads(BANK.read_text(encoding="utf-8"))
    questions = {q["id"]: q for q in bank["questions"]}
    groups = {g["id"]: g for g in bank["groups"]}
    touched, regrouped = {}, set()

    fitlife(groups["R6-07"], questions)
    regrouped.add("R6-07")
    for qid in ("R626", "R627", "R628"):
        touched[qid] = None
    for gid, mode, lines in blocks("sentences.txt"):
        assert len(lines) == 5 and lines[4].startswith("= "), gid
        found = [q for q in bank["questions"] if q["groupId"] == gid and "句子插入" in q["topic"]]
        assert len(found) == 1, (gid, [q["topic"] for q in found])
        q, g = found[0], groups[gid]
        k = q["blankIndex"]
        g["stimulus"] = place(g["stimulus"], k, mode)
        right = [i for i, x in enumerate(lines[:4]) if x.startswith("*")]
        assert len(right) == 1, gid
        pairs = [x.lstrip("*").split(" ~ ") for x in lines[:4]]
        q.update(stem=f"空格 ({k})：{ASK}", options=[p[0] for p in pairs], glosses=[p[1] for p in pairs], answer=right[0],
                 translation=pairs[right[0]][1], why=lines[4][2:], keyPoint="句子插入：看代名詞、轉折詞與前後句是否銜接")
        touched[q["id"]] = None
        regrouped.add(gid)

    partial = {}
    for qid, _, lines in blocks("lengths.txt"):
        q = questions[qid]
        for line in lines:
            idx, rest = line.split(":", 1)
            idx = "ABCD".index(idx)
            assert idx != q["answer"], f"{qid}: 不可改到正解"
            q["options"][idx], q["glosses"][idx] = (x.strip() for x in rest.split(" ~ "))
            partial.setdefault(qid, set()).add(idx)

    out = []
    for qid in [*touched, *partial]:
        q = questions[qid]
        assert len({o.lower() for o in q["options"]}) == 4, f"{qid}: 選項重複"
        for i in sorted(partial.get(qid, range(4))):
            out.append(f"UPDATE question_options SET text = {sql(q['options'][i])}, gloss = {sql(q['glosses'][i])} WHERE question_id = {sql(qid)} AND idx = {i};")
        if qid in touched:
            out.append("UPDATE questions SET " + ", ".join(f"{c} = {sql(q[f])}" for f, c in COLUMNS.items()) + f" WHERE id = {sql(qid)};")
    for gid in sorted(regrouped):
        out.append(f"UPDATE question_groups SET stimulus = {sql(groups[gid]['stimulus'])} WHERE id = {sql(gid)};")
    head = ("-- Part 6 sentence-insertion items rewritten with real context clues; wrong options in\n"
            "-- Parts 3, 4 and 7 lengthened so the answer no longer stands out by length.\n"
            "-- Run after batches 1-7. Safe to run more than once. No audio changes.\nBEGIN;\n")
    OUT.write_text(head + "\n".join(out) + "\nCOMMIT;\n", encoding="utf-8", newline="\n")
    BANK.write_text(json.dumps(bank, ensure_ascii=False, separators=(",", ":")), encoding="utf-8", newline="\n")
    print(f"Part 6：{len(touched)} 題；選項長度：{len(partial)} 題、{sum(map(len, partial.values()))} 個選項")


if __name__ == "__main__":
    main()
