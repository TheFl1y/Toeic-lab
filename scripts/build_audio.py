"""用本機的 Kokoro 語音模型（Apache 2.0）把聽力文字稿做成 MP3，不需連網。

用法：python scripts/build_audio.py <模型資料夾> <輸出資料夾> [題組 id ...]
不指定題組就做全部；已經存在的檔案會跳過，所以中斷後可以接著做。
需要：pip install kokoro-onnx lameenc "onnxruntime==1.20.1"（較新版在 Windows 11 21H2 會當掉）
"""
import json, re, sys, time, zlib
from pathlib import Path
import lameenc
import numpy as np
from kokoro_onnx import Kokoro

ROOT = Path(__file__).resolve().parent.parent
WOMEN = ["af_heart", "bf_emma", "af_bella", "af_sarah", "bf_isabella"]
MEN = ["am_michael", "bm_george", "am_fenrir", "bm_fable", "am_puck"]
LABEL = re.compile(r"^(Woman|Man|Narrator|(?:Mr|Ms|Mrs|Dr)\. [A-Z][A-Za-z]+|FreshMart):\s*(.*)$")
RATE = 24000


def turns_of(text):
    out = []
    for line in filter(None, (x.strip() for x in text.split("\n"))):
        m = LABEL.match(line)
        if m:
            out.append([m[1], m[2]])
        elif out:
            out[-1][1] += " " + line
        else:
            out.append(["Narrator", line])
    return out


def voices_for(group_id, labels):
    """每個說話的人固定一個聲音；同一組題每次產生的結果相同。"""
    seed, used, out = zlib.crc32(group_id.encode()), {"m": 0, "f": 0}, {}
    for label in labels:
        if label in ("Narrator", "FreshMart"):
            kind = "fm"[seed % 2]
        else:
            kind = "m" if re.match(r"Man|Mr\.", label) else "f"
        pool = MEN if kind == "m" else WOMEN
        out[label] = pool[(seed + used[kind]) % len(pool)]
        used[kind] += 1
    return out


DIGITS = "oh one two three four five six seven eight nine".split()
# 數字照口語唸（電話、帳號、房號逐字唸；年份兩位一組）。
SPOKEN = [
    (re.compile(r"\b(19|20)(\d\d)(?=[.,?!]|$)"), lambda m: f"{m[1]} {m[2]}"),
    (re.compile(r"\b\d{3}-\d{4}\b"), lambda m: ", ".join(" ".join(DIGITS[int(c)] for c in x) for x in m[0].split("-"))),
    (re.compile(r"\b\d{4}\b"), lambda m: " ".join(DIGITS[int(c)] for c in m[0])),
    (re.compile(r"\b(?<=[Rr]oom )(\d)(\d\d)\b|(?<=Flight )(\d)(\d\d)\b"), lambda m: f"{m[1] or m[3]} " + ((m[2] or m[4]) if (m[2] or m[4])[0] != "0" else f"oh {(m[2] or m[4])[1]}")),
    (re.compile(r"\bDr\. "), lambda m: "Doctor "),
    (re.compile(r"\s+—\s+"), lambda m: ", "),
]


def spoken(text):
    for pattern, repl in SPOKEN:
        text = pattern.sub(repl, text)
    return text


# 同形異音字：模型在這些句子會唸錯，直接改音標。
SOUNDS = [
    ("goes live", {"lˈɪv": "lˈaɪv"}),
    ("team presents", {"pɹˈɛzənts": "pɹᵻzˈɛnts"}),
    ("fresh produce", {"pɹədˈuːs": "pɹˈoʊduːs", "pɹədjˈuːs": "pɹˈɒdjuːs"}),
    ("pharmacy close on", {"klˈoʊs": "klˈoʊz", "klˈəʊs": "klˈəʊz"}),
]


def silence(sec):
    return np.zeros(int(RATE * sec), dtype=np.float32)


def trim(a):
    loud = np.flatnonzero(np.abs(a) > 0.01)
    return a[max(0, loud[0] - 600): loud[-1] + 1800] if len(loud) else a


def say(tts, text, voice):
    lang = "en-gb" if voice[0] == "b" else "en-us"
    text = spoken(text)
    for phrase, sounds in SOUNDS:
        if phrase not in text:
            continue
        ph = tts.tokenizer.phonemize(text, lang)
        hits = [k for k in sounds if k in ph]
        assert hits, f"找不到要改的發音：{phrase}"
        for k in hits:
            ph = ph.replace(k, sounds[k])
        return trim(tts.create(ph, voice=voice, speed=1.0, lang=lang, is_phonemes=True)[0])
    return trim(tts.create(text, voice=voice, speed=1.0, lang=lang)[0])


def synth(tts, group):
    turns = turns_of(group["stimulus"])
    cast = voices_for(group["id"], list(dict.fromkeys(t[0] for t in turns)))
    parts = [silence(0.4)]
    for label, text in turns:
        voice = cast[label]
        option = re.match(r"^Option ([A-D])\.\s*(.*)$", text)
        if option:  # 正式考試只唸字母，字母後稍停
            parts += [say(tts, f"{option[1]}.", voice), silence(0.35)]
            text = option[2]
        parts += [say(tts, text, voice), silence(1.0 if group["part"] <= 2 else 0.35)]
    audio = np.concatenate(parts)
    audio = audio / max(1e-6, float(np.abs(audio).max())) * 0.9
    return audio, cast


def mp3(audio):
    enc = lameenc.Encoder()
    enc.set_bit_rate(48)
    enc.set_in_sample_rate(RATE)
    enc.set_channels(1)
    enc.set_quality(2)
    return bytes(enc.encode((audio * 32767).astype(np.int16).tobytes()) + enc.flush())


def main():
    model, out, only = Path(sys.argv[1]), Path(sys.argv[2]), set(sys.argv[3:])
    out.mkdir(parents=True, exist_ok=True)
    bank = json.loads((ROOT / "client/public/bank.json").read_text(encoding="utf8"))
    groups = [g for g in bank["groups"] if g["part"] <= 4 and g["stimulus"] and (not only or g["id"] in only)]
    tts = Kokoro(str(model / "kokoro-v1.0.int8.onnx"), str(model / "voices-v1.0.bin"))
    for i, g in enumerate(groups, 1):
        path = out / f"{g['id']}.mp3"
        if path.exists():
            continue
        t = time.time()
        audio, cast = synth(tts, g)
        path.write_bytes(mp3(audio))
        print(f"{i}/{len(groups)} {g['id']} P{g['part']} {len(audio)/RATE:.1f}s made in {time.time()-t:.1f}s {path.stat().st_size//1024}KB {cast}", flush=True)


if __name__ == "__main__":
    main()
