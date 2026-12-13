#!/usr/bin/env python3
"""Turns the hand-written source files in src/ into rows for the TOEIC bank.

Source formats (one item per line, fields split by " | "):

P5 lines (src/p5_*.txt):
  topic | level | scene | stem | opt~gloss ; opt~gloss ; ... | translation | why | key
  The FIRST option is the correct one; options are shuffled here.

P2 lines (src/p2.txt):
  topic | level | scene | W/M (asker) | stem | opt~gloss ; opt~gloss ; opt~gloss | translation | why | key

Group blocks (src/p3.txt, p4.txt, p6.txt, p7*.txt):
  ### scene | title | graphic title (optional)
  SPK: Woman, Man          (listening only; labels in speaking order)
  STIM:
  ...passage / transcript lines...
  GRAPHIC:
  ...table lines...
  Q: topic | level | stem | opt~gloss ; ... | ans | translation | why | key
  ans "S" = first option is correct (shuffle); a digit 1-4 = fixed order, that option correct.
"""
import json, random, re, sqlite3, sys
from pathlib import Path

SRC = Path(__file__).parent / "src"
SCENES = {"business", "travel", "technology", "education", "entertainment", "shopping",
          "transport", "daily", "weather", "community", "health", "dining"}
FEMALE = ["MAI_01", "isabella", "melody", "vdc_5"]
MALE = ["MAI_03", "magnus", "conor", "chip"]
rng = random.Random(20261213)
errors = []


def err(msg):
    errors.append(msg)


def split(line, n, where):
    parts = [p.strip() for p in line.split(" | ")]
    if len(parts) != n:
        err(f"{where}: expected {n} fields, got {len(parts)}: {line[:90]}")
        return None
    return parts


def parse_opts(s, where, count):
    opts = []
    for chunk in s.split(" ; "):
        if "~" not in chunk:
            err(f"{where}: option without gloss: {chunk}")
            return None
        t, g = chunk.split("~", 1)
        opts.append((t.strip(), g.strip()))
    if len(opts) != count:
        err(f"{where}: expected {count} options, got {len(opts)}")
        return None
    if len({o[0].lower() for o in opts}) != count:
        err(f"{where}: duplicate options")
    return opts


def order(opts, ans, where):
    """Returns (options, answer index)."""
    if ans == "S":
        idx = list(range(len(opts)))
        rng.shuffle(idx)
        return [opts[i] for i in idx], idx.index(0)
    if ans.isdigit() and 1 <= int(ans) <= len(opts):
        return opts, int(ans) - 1
    err(f"{where}: bad answer field {ans}")
    return opts, 0


def check_level(lv, where):
    if lv not in {"2", "3", "4", "5"}:
        err(f"{where}: bad level {lv}")
        return 3
    return int(lv)


def check_scene(sc, where):
    if sc not in SCENES:
        err(f"{where}: bad scene {sc}")
    return sc


groups, questions, media = [], [], []


def add_q(qid, gid, part, category, topic, stem, opts, ans, tr, why, key, label, blank, level, scene):
    questions.append(dict(id=qid, group_id=gid, category=category, topic=topic, stem=stem,
                          options=opts, answer=ans, translation=tr, why=why, key_point=key,
                          part=part, group_label=label, blank_index=blank, level=level, scene=scene))


def voices(labels):
    used, out = set(), []
    fi, mi = rng.randrange(4), rng.randrange(4)
    for lb in labels:
        female = bool(re.match(r"(Woman|Ms\.|Mrs\.|Miss)", lb))
        pool = FEMALE if female else MALE
        start = fi if female else mi
        for k in range(4):
            v = pool[(start + k) % 4]
            if v not in used:
                break
        used.add(v)
        out.append({"label": lb, "voice": f"avocado_v2:{v}"})
    return out


def add_media(gid, labels, gap, first):
    media.append(dict(id=f"audio:{gid}", group_id=gid, kind="audio", file_name=f"{gid}.mp3",
                      speakers_json=json.dumps(voices(labels), ensure_ascii=False),
                      speed=105, gap_ms=gap, first_gap_ms=first))


# ---------------------------------------------------------------- Part 5
def load_p5():
    n = 0
    for f in sorted(SRC.glob("p5_*.txt")):
        category = {"wordform": "grammar", "pronoun": "grammar", "grammar": "grammar",
                    "vocab": "vocab", "phrase": "phrase"}[f.stem.split("_", 1)[1].rstrip("0123456789")]
        for ln, line in enumerate(f.read_text().splitlines(), 1):
            if not line.strip() or line.startswith("#"):
                continue
            where = f"{f.name}:{ln}"
            p = split(line, 8, where)
            if not p:
                continue
            topic, lv, sc, stem, o, tr, why, key = p
            if stem.count("______") != 1:
                err(f"{where}: stem needs exactly one blank")
            opts = parse_opts(o, where, 4)
            if not opts:
                continue
            opts, ans = order(opts, "S", where)
            n += 1
            add_q(f"N5{n:03d}", None, 5, category, topic, stem, opts, ans, tr, why, key,
                  None, None, check_level(lv, where), check_scene(sc, where))


# ---------------------------------------------------------------- Part 2
def load_p2():
    f = SRC / "p2.txt"
    n = 0
    for ln, line in enumerate(f.read_text().splitlines(), 1):
        if not line.strip() or line.startswith("#"):
            continue
        where = f"p2.txt:{ln}"
        p = split(line, 9, where)
        if not p:
            continue
        topic, lv, sc, who, stem, o, tr, why, key = p
        opts = parse_opts(o, where, 3)
        if not opts:
            continue
        opts, ans = order(opts, "S", where)
        n += 1
        gid = f"N2-{n:03d}"
        asker, answerer = ("Woman", "Man") if who == "W" else ("Man", "Woman")
        stim = [f"{asker}: {stem}"] + [f"{answerer}: Option {'ABC'[i]}. {t}" for i, (t, _) in enumerate(opts)]
        groups.append(dict(id=gid, part=2, category="listening", title="Part 2 應答問題",
                           stimulus="\n".join(stim), stimulus_title="Part 2 應答問題・逐字稿",
                           graphic=None, graphic_title=None, scene=check_scene(sc, where)))
        add_q(f"N2{n:03d}", gid, 2, "listening", f"Part 2・{topic}", stem, opts, ans, tr, why, key,
              "Part 2 應答", None, check_level(lv, where), sc)
        add_media(gid, [asker, answerer], 850, 600)


# ---------------------------------------------------------------- grouped parts
PART_META = {
    3: ("listening", "Part 3 對話", "Part 3 對話・第 {i}/{n} 題"),
    4: ("listening", "Part 4 短講", "Part 4 短講・第 {i}/{n} 題"),
    6: ("reading", "Part 6 段落填空", "Part 6 段落填空・第 {i}/{n} 題"),
    7: ("reading", "Part 7 閱讀", "Part 7 閱讀理解・第 {i}/{n} 題"),
}


def blocks(text):
    cur = None
    for line in text.splitlines():
        if line.startswith("### "):
            if cur:
                yield cur
            cur = {"head": line[4:], "spk": None, "stim": [], "graphic": [], "qs": [], "mode": None}
        elif cur is None or (not line.strip() and cur["mode"] is None):
            continue
        elif line.startswith("SPK:"):
            cur["spk"] = [s.strip() for s in line[4:].split(",")]
        elif line.strip() == "STIM:":
            cur["mode"] = "stim"
        elif line.strip() == "GRAPHIC:":
            cur["mode"] = "graphic"
        elif line.startswith("Q:"):
            cur["mode"] = "q"
            cur["qs"].append(line[2:].strip())
        elif cur["mode"] in ("stim", "graphic"):
            cur[cur["mode"]].append(line)
    if cur:
        yield cur


def load_groups(part, files):
    category, title_prefix, label = PART_META[part]
    gn = qn = 0
    for f in files:
        for b in blocks(f.read_text()):
            head = [h.strip() for h in b["head"].split(" | ")]
            sc, title = head[0], head[1]
            gtitle = head[2] if len(head) > 2 else None
            gn += 1
            gid = f"N{part}-{gn:02d}"
            where = f"{f.name}:{gid}"
            stim = "\n".join(b["stim"]).strip("\n")
            stim = re.sub(r"\n{3,}", "\n\n", stim)
            graphic = "\n".join(l for l in b["graphic"] if l.strip()) or None
            if graphic and not gtitle:
                gtitle = "圖表（作答時對照音檔）" if part in (3, 4) else "圖表"
            full_title = f"{title_prefix}・{title}"
            groups.append(dict(id=gid, part=part, category=category, title=full_title, stimulus=stim,
                               stimulus_title=full_title + ("・逐字稿" if category == "listening" else ""),
                               graphic=graphic, graphic_title=gtitle if graphic else None,
                               scene=check_scene(sc, where)))
            if category == "listening":
                labels = b["spk"] or []
                found = list(dict.fromkeys(re.findall(r"^([A-Z][\w. ]*?):", stim, re.M)))
                if part == 3 and set(found) != set(labels):
                    err(f"{where}: speakers {found} vs SPK {labels}")
                if not labels:
                    err(f"{where}: missing SPK")
                add_media(gid, labels, 0, 0)
            n = len(b["qs"])
            if part in (3, 4) and n != 3:
                err(f"{where}: Part {part} group needs 3 questions, has {n}")
            if part == 6 and n != 4:
                err(f"{where}: Part 6 group needs 4 questions, has {n}")
            if part == 7 and not 2 <= n <= 5:
                err(f"{where}: Part 7 group has {n} questions")
            for i, ql in enumerate(b["qs"], 1):
                w2 = f"{where}#{i}"
                p = split(ql, 8, w2)
                if not p:
                    continue
                topic, lv, stem, o, ans, tr, why, key = p
                opts = parse_opts(o, w2, 4)
                if not opts:
                    continue
                opts, a = order(opts, ans, w2)
                blank = None
                if part == 6:
                    m = re.match(r"空格 \((\d)\)", stem)
                    if not m:
                        err(f"{w2}: Part 6 stem must start with 空格 (n)")
                    else:
                        blank = int(m.group(1))
                        if f"({blank}) ______" not in stim:
                            err(f"{w2}: blank ({blank}) not in passage")
                if part == 7 and "[1]" in stem and not all(f"[{k}]" in stim for k in range(1, 5)):
                    err(f"{w2}: insertion markers missing in passage")
                qn += 1
                add_q(f"N{part}{qn:03d}", gid, part, category, f"Part {part}・{topic}", stem, opts, a,
                      tr, why, key, label.format(i=i, n=n), blank, check_level(lv, w2), sc)


def main(out_sql, db_path=None):
    load_p2()
    load_groups(3, [SRC / "p3.txt"])
    load_groups(4, [SRC / "p4.txt"])
    load_p5()
    load_groups(6, sorted(SRC.glob("p6*.txt")))
    load_groups(7, sorted(SRC.glob("p7*.txt")))
    ids = [q["id"] for q in questions]
    if len(ids) != len(set(ids)):
        err("duplicate question ids")
    if errors:
        print("\n".join(errors[:80]))
        print(f"{len(errors)} errors")
        sys.exit(1)

    base_q, base_g = 1800, 393
    if db_path:
        c = sqlite3.connect(db_path)
        base_q = c.execute("select coalesce(max(sort_order),-1)+1 from questions").fetchone()[0]
        base_g = c.execute("select coalesce(max(sort_order),-1)+1 from question_groups").fetchone()[0]
        clash = c.execute(f"select id from questions where id in ({','.join('?'*len(ids))})", ids).fetchall()
        if clash:
            sys.exit(f"id clash: {clash[:5]}")

    def lit(v):
        if v is None:
            return "NULL"
        if isinstance(v, int):
            return str(v)
        return "'" + str(v).replace("'", "''") + "'"

    out = ["-- TOEIC bank additions: %d questions in %d groups (seed_version 3)" % (len(questions), len(groups)),
           "-- Safe to run once on a bank at seed_version 2; INSERT OR IGNORE skips rows that already exist.",
           "BEGIN;"]
    for i, g in enumerate(groups):
        out.append("INSERT OR IGNORE INTO question_groups (id, part, category, title, stimulus, stimulus_title, graphic, graphic_title, scene, sort_order) VALUES (%s);"
                   % ", ".join(lit(x) for x in [g["id"], g["part"], g["category"], g["title"], g["stimulus"], g["stimulus_title"], g["graphic"], g["graphic_title"], g["scene"], base_g + i]))
    for i, q in enumerate(questions):
        out.append("INSERT OR IGNORE INTO questions (id, group_id, category, topic, stem, answer, translation, why, key_point, part, group_label, blank_index, level, scene, sort_order) VALUES (%s);"
                   % ", ".join(lit(x) for x in [q["id"], q["group_id"], q["category"], q["topic"], q["stem"], q["answer"], q["translation"], q["why"], q["key_point"], q["part"], q["group_label"], q["blank_index"], q["level"], q["scene"], base_q + i]))
        for k, (t, gl) in enumerate(q["options"]):
            out.append("INSERT OR IGNORE INTO question_options (question_id, idx, text, gloss) VALUES (%s, %d, %s, %s);" % (lit(q["id"]), k, lit(t), lit(gl)))
    for m in media:
        out.append("INSERT OR IGNORE INTO media_assets (id, group_id, kind, file_name, speakers_json, speed, gap_ms, first_gap_ms, status, updated_at) VALUES (%s, %s, 'audio', %s, %s, %d, %d, %d, 'pending', 0);"
                   % (lit(m["id"]), lit(m["group_id"]), lit(m["file_name"]), lit(m["speakers_json"]), m["speed"], m["gap_ms"], m["first_gap_ms"]))
    out.append("UPDATE bank_meta SET value = '3' WHERE key = 'seed_version';")
    out.append("UPDATE bank_meta SET value = CAST((SELECT count(*) FROM questions) AS TEXT) WHERE key = 'seeded_questions';")
    out.append("UPDATE bank_meta SET value = CAST((SELECT count(*) FROM question_groups) AS TEXT) WHERE key = 'seeded_groups';")
    out.append("COMMIT;")
    Path(out_sql).write_text("\n".join(out) + "\n")
    from collections import Counter
    print("questions", len(questions), "groups", len(groups), "media", len(media))
    print("by part", sorted(Counter(q["part"] for q in questions).items()))
    print("answers", sorted(Counter((q["part"], q["answer"]) for q in questions).items()))
    print("topics", Counter(q["topic"] for q in questions).most_common())


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else None)
