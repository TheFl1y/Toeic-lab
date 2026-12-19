#!/usr/bin/env python3
"""檢查 client/public/bank.json。有任何錯誤時以代碼 1 結束。

    python3 scripts/check_bank.py

檢查格式、選項、逐字稿是否與選項一致，以及「正解是唯一最長選項」的比例。
比例上限以目前題庫為準，修好一個 Part 後請把上限往下調，不要往上調。
"""
import json
import re
import sys
from collections import Counter
from pathlib import Path

BANK = Path(__file__).resolve().parent.parent / "client" / "public" / "bank.json"
# 隨機值：Part 2 約 33%，其他約 25%。Part 1 仍偏高，尚待改寫。
MAX_LONGEST = {1: 0.64, 2: 0.36, 3: 0.28, 4: 0.28, 5: 0.26, 6: 0.26, 7: 0.28}
# Part 6 句子插入題另外計算，避免被同一 Part 的單字題稀釋。
MAX_LONGEST_SENTENCE = 0.34


def longest(q):
    size = [len(o) for o in q["options"]]
    return size[q["answer"]] == max(size) and size.count(max(size)) == 1


def main():
    bank = json.loads(BANK.read_text(encoding="utf-8"))
    groups = {g["id"]: g for g in bank["groups"]}
    errors = []
    for kind in ("questions", "groups"):
        errors += [f"{i}: id 重複" for i, n in Counter(x["id"] for x in bank[kind]).items() if n > 1]
    stems = Counter(re.sub(r"\W+", " ", q["stem"].lower()) for q in bank["questions"] if q["part"] == 5)
    for q in bank["questions"]:
        i, opts = q["id"], q["options"]
        if len(opts) != (3 if q["part"] == 2 else 4):
            errors.append(f"{i}: 選項數不對")
        if len({o.strip().lower() for o in opts}) != len(opts):
            errors.append(f"{i}: 選項重複")
        if not 0 <= q["answer"] < len(opts) or len(q["glosses"]) != len(opts):
            errors.append(f"{i}: 答案或選項中文有誤")
        if not (q["why"] or "").strip() or not all(o.strip() for o in opts):
            errors.append(f"{i}: 缺少解析或選項")
        if q["part"] == 5 and (q["stem"].count("______") != 1 or stems[re.sub(r"\W+", " ", q["stem"].lower())] > 1):
            errors.append(f"{i}: 空格數不對或題幹重複")
        if q["part"] != 5 and q["groupId"] not in groups:
            errors.append(f"{i}: 找不到題組")
        elif q["part"] == 2:
            spoken = re.findall(r"(?m)^[^:\n]+: Option [ABC]\. (.*)$", groups[q["groupId"]]["stimulus"])
            if spoken != opts:
                errors.append(f"{i}: 逐字稿與選項不一致")
    sentences = [q for q in bank["questions"] if q["part"] == 6 and "句子插入" in q["topic"]]
    for q in sentences:
        size = [len(o) for o in q["options"]]
        if size[q["answer"]] > 1.2 * max(n for i, n in enumerate(size) if i != q["answer"]):
            errors.append(f"{q['id']}: 句子插入題的正解明顯比其他選項長")
        if re.search(r"(?m)^\s*\(%d\) _+\W*$" % q["blankIndex"], groups[q["groupId"]]["stimulus"]):
            errors.append(f"{q['id']}: 句子插入的空格獨立成段，缺少前後文")
    checks = [(f"Part {part}", [q for q in bank["questions"] if q["part"] == part], cap) for part, cap in MAX_LONGEST.items()]
    for name, qs, cap in [*checks, ("Part 6 句子插入", sentences, MAX_LONGEST_SENTENCE)]:
        rate = sum(map(longest, qs)) / len(qs)
        print(f"{name}: {len(qs)} 題，正解最長 {rate:.0%}（上限 {cap:.0%}）")
        if rate > cap:
            errors.append(f"{name}: 正解最長的比例 {rate:.0%} 超過上限 {cap:.0%}")
    print("\n".join(errors) or "題庫檢查通過")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
