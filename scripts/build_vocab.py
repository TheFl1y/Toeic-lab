#!/usr/bin/env python3
"""Builds client/public/vocab.json from the word lists in content/vocab/*.txt.

Line format (fields split by " | "):
  word | KK | pos | 中文 | 變形 | 片語 | 例句 | 例句中文
  變形: "decision n. 決定 ; decisive adj. 果斷的" (also "chose 過去式")
  片語: "make a decision = 做決定 ; decide on = 決定某事"
"## 情境" lines start a scene; each scene is cut into lessons of about 10 words.
Files are read in name order; the tier comes from the file name prefix
(core / advanced / expert).

Run: python3 scripts/build_vocab.py
"""
import json
import math
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "content" / "vocab"
OUT = ROOT / "client" / "public" / "vocab.json"
POS = r"(n\./v\.|v\./n\.|adj\./n\.|n\./adj\.|adj\./adv\.|adj\./v\.|v\./adj\.|n\.|v\.|adj\.|adv\.|prep\.|conj\.|pron\.|phr\.|過去式|過去分詞|現在分詞)"
FORM_RE = re.compile(rf"^(.+?)\s+{POS}(?:\s+(.*))?$")
TIERS = ("core", "advanced", "expert")
LESSON_SIZE = 10


def natural(f):
    """core2.txt sorts before core10.txt, so lesson ids stay stable as files are added."""
    return [int(t) if t.isdigit() else t for t in re.split(r"(\d+)", f.name)]


def main() -> None:
    errors: list[str] = []
    words: list[dict] = []
    seen: dict[str, str] = {}
    scenes: dict[tuple[str, str], list[str]] = {}
    for f in sorted(SRC.glob("*.txt"), key=natural):
        if f.stem.startswith("extra"):
            continue
        tier = next((t for t in TIERS if f.stem.startswith(t)), None)
        if not tier:
            errors.append(f"{f.name}: file name must start with core/advanced/expert")
            continue
        scene = None
        for ln, line in enumerate(f.read_text().splitlines(), 1):
            where = f"{f.name}:{ln}"
            if not line.strip() or line.startswith("# "):
                continue
            if line.startswith("## "):
                scene = line[3:].strip()
                continue
            parts = [p.strip() for p in re.split(r"\s*\|\s*", line)]
            if len(parts) != 8:
                errors.append(f"{where}: expected 8 fields, got {len(parts)}")
                continue
            if scene is None:
                errors.append(f"{where}: word before any ## scene line")
                continue
            w, kk, pos, zh, forms_s, phr_s, ex, ex_zh = parts
            key = w.lower()
            if key in seen:
                errors.append(f"{where}: duplicate '{w}' (first in {seen[key]})")
                continue
            seen[key] = where
            forms = []
            for chunk in filter(None, (c.strip() for c in forms_s.split(" ; "))):
                m = FORM_RE.match(chunk)
                if not m:
                    errors.append(f"{where}: cannot read form '{chunk}'")
                    continue
                forms.append({"w": m.group(1).strip(), "pos": m.group(2), "zh": (m.group(3) or "").strip()})
            phrases = []
            for chunk in filter(None, (c.strip() for c in phr_s.split(" ; "))):
                if " = " not in chunk:
                    errors.append(f"{where}: phrase without ' = ': '{chunk}'")
                    continue
                p, pz = chunk.split(" = ", 1)
                phrases.append({"p": p.strip(), "zh": pz.strip()})
            if not kk or not zh or not ex or not ex_zh:
                errors.append(f"{where}: empty required field")
            words.append({"w": w, "kk": kk, "pos": pos, "zh": zh, "forms": forms, "phr": phrases,
                          "ex": ex, "exZh": ex_zh, "scene": scene, "tier": tier})
            scenes.setdefault((tier, scene), []).append(w)
    # Supplements: "word | 補充變形 | 補充片語" lines add forms and phrases to existing words.
    by_key = {w["w"].lower(): w for w in words}
    for f in sorted(SRC.glob("extra*.txt"), key=natural):
        for ln, line in enumerate(f.read_text().splitlines(), 1):
            if not line.strip() or line.startswith("#"):
                continue
            where = f"{f.name}:{ln}"
            parts = [p.strip() for p in re.split(r"\s*\|\s*", line)]
            if len(parts) != 3:
                errors.append(f"{where}: expected 3 fields, got {len(parts)}")
                continue
            word = by_key.get(parts[0].lower())
            if not word:
                errors.append(f"{where}: unknown word '{parts[0]}'")
                continue
            have_f = {x["w"].lower() for x in word["forms"]} | {word["w"].lower()}
            for chunk in filter(None, (c.strip() for c in parts[1].split(" ; "))):
                m = FORM_RE.match(chunk)
                if not m:
                    errors.append(f"{where}: cannot read form '{chunk}'")
                elif m.group(1).strip().lower() not in have_f:
                    word["forms"].append({"w": m.group(1).strip(), "pos": m.group(2), "zh": (m.group(3) or "").strip()})
                    have_f.add(m.group(1).strip().lower())
            have_p = {x["p"].lower() for x in word["phr"]}
            for chunk in filter(None, (c.strip() for c in parts[2].split(" ; "))):
                if " = " not in chunk:
                    errors.append(f"{where}: phrase without ' = ': '{chunk}'")
                    continue
                pp, pz = chunk.split(" = ", 1)
                if pp.strip().lower() not in have_p:
                    word["phr"].append({"p": pp.strip(), "zh": pz.strip()})
                    have_p.add(pp.strip().lower())
    if errors:
        print("\n".join(errors))
        sys.exit(f"{len(errors)} problems")

    lessons = []
    for (tier, scene), ws in scenes.items():
        n = max(1, math.ceil(len(ws) / LESSON_SIZE))
        size = math.ceil(len(ws) / n)
        chunks = [ws[i * size:(i + 1) * size] for i in range(n)]
        if len(chunks) > 1 and len(chunks[-1]) < 6:
            # A tiny last lesson makes a thin quiz: spread the words evenly instead.
            base, extra = divmod(len(ws), n)
            chunks, at = [], 0
            for i in range(n):
                k = base + (1 if i < extra else 0)
                chunks.append(ws[at:at + k]); at += k
        for i, chunk in enumerate(chunks):
            if chunk:
                lessons.append({"id": f"{tier}-{len(lessons) + 1:03d}", "tier": tier, "scene": scene,
                                "part": i + 1, "parts": n, "words": chunk})
    OUT.write_text(json.dumps({"version": 1, "lessons": lessons, "words": words},
                              ensure_ascii=False, separators=(",", ":")))
    print(f"vocab.json: {len(words)} words, {len(lessons)} lessons, {len(scenes)} scenes")


if __name__ == "__main__":
    main()
