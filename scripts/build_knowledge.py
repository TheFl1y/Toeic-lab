#!/usr/bin/env python3
"""Builds client/public/knowledge.json: the knowledge points used by the review
feature (phrases, grammar rules, paraphrase pairs, extra words), plus a map
from each question to the knowledge points it tests.

Inputs: client/public/bank.json, client/public/vocab.json,
        content/knowledge/grammar.txt (hand-written grammar rule cards).
Run after rebuilding bank.json:  python3 scripts/build_knowledge.py
"""
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PUB = ROOT / "client" / "public"
CJK = re.compile(r"[㐀-鿿]")
PARTICLES = {"in", "out", "up", "down", "off", "over", "on", "back", "away", "around", "through", "into"}
LATIN = re.compile(r"^[A-Za-z][A-Za-z'’ /\-.,!?]*$")


def filled(q):
    s = q["stem"] or ""
    ans = q["options"][q["answer"]] if q["options"] else ""
    if "______" in s:
        s = s.replace("______", ans, 1)
        if s[:1].islower():
            s = s[:1].upper() + s[1:]
    return s


def clean_zh(g):
    g = re.sub(r"（[^）]*[A-Za-z][^）]*）", "", g or "")
    g = re.sub(r"\([^)]*\)", "", g)
    return g.strip(" ；;。")


def norm(p):
    return re.sub(r"\s+", " ", p.strip().lower().rstrip(".!?"))


def phrase_core(left):
    """'on behalf of + 人／組織' -> ('on behalf of', 'on behalf of + 人／組織')."""
    pattern = left.strip()
    core = re.split(r"\s*\+\s*", pattern)[0]
    core = core.split(" / ")[0].split("/")[0] if "/" in core and " " not in core.split("/")[0][-1:] else core.split(" / ")[0]
    core = re.sub(r"\s+(someone|something|sb|sth|人|事)$", "", core.strip())
    return core.strip(" ,"), pattern


def build_phrases(questions):
    items = {}
    qmap = defaultdict(list)
    for q in questions:
        if q["category"] != "phrase":
            continue
        kp = (q.get("keyPoint") or "").split("；")[0].split(";")[0].strip()
        ans = q["options"][q["answer"]]
        gloss = q["glosses"][q["answer"]] if q.get("glosses") else ""
        left, right = (kp.split(" = ", 1) + [""])[:2] if " = " in kp else (kp, "")
        if "：" in left or ":" in left:
            parts = [x.strip() for x in re.split(r"[：:]", left) if x.strip()]
            eng = [x for x in parts if re.search(r"[A-Za-z]{2}", x) and not CJK.search(x)]
            if eng:
                after = parts[parts.index(eng[0]) + 1:]
                chi = [x for x in after if CJK.search(x) and not re.search(r"[A-Za-z]{2}", x)]
                left = eng[0]
                if not right and chi:
                    right = chi[-1]
        if CJK.search(left) and not re.search(r"[A-Za-z]{2}", left):
            left = ans
        # Drop Chinese notes inside the left side, e.g. "in the end / at the end of" stays.
        left = re.sub(r"[（(][^）)]*[㐀-鿿][^）)]*[）)]", "", left).strip()
        core, pattern = phrase_core(left)
        if not core or len(core) < 2:
            core, pattern = ans, ans
        # The blank must belong to the phrase; otherwise fall back to the answer.
        if ans.lower() not in core.lower() and core.lower() not in ans.lower():
            if not re.search(r"\b" + re.escape(ans.lower().split()[0]) + r"\b", core.lower()):
                core, pattern = ans, ans
        ws = core.split()
        if q.get("topic") == "動詞片語" and len(ws) >= 3 and ws[1].lower() in PARTICLES and ws[2].lower() not in ("of", "with", "to", "on", "for", "from"):
            pattern, core = core, " ".join(ws[:2])
        zh = clean_zh(right) if CJK.search(right) else clean_zh(gloss)
        syn = right.strip() if right and not CJK.search(right) else ""
        key = norm(core)
        it = items.setdefault(key, {"id": f"p:{key}", "phrase": core, "pattern": pattern if pattern != core else "",
                                    "zh": zh, "syn": syn, "examples": [], "qids": []})
        if not it["zh"] and zh:
            it["zh"] = zh
        if not it["syn"] and syn:
            it["syn"] = syn
        it["qids"].append(q["id"])
        it["examples"].append({"en": filled(q), "zh": q.get("translation") or "", "q": q["id"]})
        qmap[q["id"]].append(it["id"])
    # More examples: other bank sentences that contain the phrase.
    sentences = [(filled(q), q.get("translation") or "", q["id"]) for q in questions if q["part"] in (5, 6) and q["stem"]]
    for it in items.values():
        have = {e["q"] for e in it["examples"]}
        pat = re.compile(r"\b" + re.escape(it["phrase"].lower()) + r"\b")
        for en, zh, qid in sentences:
            if len(it["examples"]) >= 3:
                break
            if qid not in have and len(it["phrase"].split()) >= 2 and pat.search(en.lower()):
                it["examples"].append({"en": en, "zh": zh, "q": qid})
    return list(items.values()), qmap


def build_grammar(questions):
    rules = []
    for ln, line in enumerate((ROOT / "content" / "knowledge" / "grammar.txt").read_text(encoding="utf-8").splitlines(), 1):
        if not line.strip() or line.startswith("#"):
            continue
        p = [x.strip() for x in line.split(" | ")]
        if len(p) != 13:
            sys.exit(f"grammar.txt:{ln}: expected 13 fields, got {len(p)}")
        rid, title, topics, kp, rule, signals, e1, z1, e2, z2, bad, good, why = p
        rules.append({"id": rid, "title": title, "topics": topics.split(","), "kp": re.compile(kp, re.I) if kp else None,
                      "rule": rule, "signals": signals,
                      "examples": [{"en": e1, "zh": z1}, {"en": e2, "zh": z2}],
                      "wrong": {"bad": bad, "good": good, "why": why}, "qids": []})
    qmap = defaultdict(list)
    for q in questions:
        if q["category"] != "grammar":
            continue
        topic = (q.get("topic") or "").replace("Part 6・", "")
        text = f"{q.get('keyPoint') or ''} {q.get('why') or ''}"
        cands = [r for r in rules if topic in r["topics"]]
        hit = next((r for r in cands if r["kp"] and r["kp"].search(text)), None) or next((r for r in cands if not r["kp"]), None)
        hit = hit or next(r for r in rules if r["id"] == "g-misc")
        hit["qids"].append(q["id"])
        qmap[q["id"]].append(hit["id"])
    out = [{k: v for k, v in r.items() if k not in ("kp", "topics")} for r in rules]
    return out, qmap


def build_confusables(questions):
    """易混淆字組：選項裡有同一組兩個以上成員、而且正解是成員的題目。"""
    sets = []
    for ln, line in enumerate((ROOT / "content" / "knowledge" / "confusables.txt").read_text(encoding="utf-8").splitlines(), 1):
        if not line.strip() or line.startswith("#"):
            continue
        p = [x.strip() for x in line.split(" | ")]
        if len(p) != 4:
            sys.exit(f"confusables.txt:{ln}: expected 4 fields, got {len(p)}")
        cid, title, members, rule = p
        sets.append({"id": f"c:{cid[2:]}", "title": title, "members": [norm(m) for m in members.split(",")],
                     "rule": rule, "qids": []})
    qmap = defaultdict(list)
    for q in questions:
        if q["part"] not in (5, 6) or not q["options"]:
            continue
        opts = [norm(o) for o in q["options"]]
        for s in sets:
            if opts[q["answer"]] in s["members"] and sum(o in s["members"] for o in opts) >= 2:
                s["qids"].append(q["id"])
                qmap[q["id"]].append(s["id"])
    return sets, qmap


def context_sentence(stimulus, phrase):
    """The sentence of the passage / transcript where the original wording appears."""
    lines = [re.sub(r"^(Woman|Man|[A-Z][a-z]+\.? ?[A-Z]?[a-z]*|Option [A-C]\.)\s*:\s*", "", l) for l in stimulus.splitlines()]
    sentences = [x.strip() for l in lines for x in re.split(r"(?<=[.!?])\s+", l) if x.strip()]
    low = phrase.lower()
    hit = next((x for x in sentences if low in x.lower()), None)
    if hit:
        return hit
    words = set(re.findall(r"[a-z]+", low))
    return max(sentences, key=lambda x: len(words & set(re.findall(r"[a-z]+", x.lower()))), default="")


def build_paraphrases(questions):
    items = {}
    qmap = defaultdict(list)
    for q in questions:
        if q["part"] not in (2, 3, 4, 6, 7):
            continue
        for seg in re.split(r"[；;]", q.get("keyPoint") or ""):
            if " = " not in seg:
                continue
            a, b = [x.strip(" 。") for x in seg.split(" = ", 1)]
            a = re.sub(r"^.*[：:]\s*", "", a)
            if not (LATIN.match(a) and LATIN.match(b)) or a.lower() == b.lower():
                continue
            key = f"{norm(a)}={norm(b)}"
            it = items.setdefault(key, {"id": f"x:{key}", "a": a, "b": b, "examples": [], "qids": []})
            it["qids"].append(q["id"])
            if len(it["examples"]) < 2:
                it["examples"].append({"en": context_sentence(q.get("stimulus") or "", a), "zh": "", "q": q["id"]})
            qmap[q["id"]].append(it["id"])
    return list(items.values()), qmap


def build_words(questions, vocab_words):
    known = {w["w"].lower() for w in vocab_words}
    extra = {}
    qmap = defaultdict(list)
    examples = defaultdict(list)
    for q in questions:
        if q["category"] != "vocab" or q["part"] != 5:
            continue
        w = q["options"][q["answer"]].strip()
        key = w.lower()
        qmap[q["id"]].append(f"w:{key}")
        if len(examples[key]) < 3:
            examples[key].append({"en": filled(q), "zh": q.get("translation") or "", "q": q["id"]})
        if key not in known and key not in extra:
            extra[key] = {"w": w, "zh": clean_zh(q["glosses"][q["answer"]]), "note": q.get("keyPoint") or ""}
    return list(extra.values()), dict(examples), qmap


def main():
    bank = json.loads((PUB / "bank.json").read_text(encoding="utf-8"))
    vocab = json.loads((PUB / "vocab.json").read_text(encoding="utf-8"))
    groups = {g["id"]: g for g in bank["groups"]}
    questions = bank["questions"]
    for q in questions:
        q["stimulus"] = groups.get(q.get("groupId") or "", {}).get("stimulus")
    phrases, pm = build_phrases(questions)
    grammar, gm = build_grammar(questions)
    paras, xm = build_paraphrases(questions)
    words, wex, wm = build_words(questions, vocab["words"])
    confusables, cm = build_confusables(questions)
    qmap = defaultdict(list)
    for m in (cm, pm, gm, xm, wm):
        for k, v in m.items():
            qmap[k] += [x for x in v if x not in qmap[k]]
    out = {"version": 1, "phrases": phrases, "grammar": grammar, "paraphrases": paras,
           "words": words, "wordExamples": wex, "confusables": confusables, "qmap": qmap}
    (PUB / "knowledge.json").write_text(json.dumps(out, ensure_ascii=False, separators=(",", ":")), encoding="utf-8", newline="\n")
    print(f"knowledge.json: {len(phrases)} phrases, {len(grammar)} grammar rules, {len(paras)} paraphrases, "
          f"{len(words)} extra words, {len(confusables)} confusable sets, {len(qmap)} questions mapped")


if __name__ == "__main__":
    main()
