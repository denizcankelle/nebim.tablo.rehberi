"""Türkçe veriden İngilizce sürümü üretir: docs/en/veri.json ve en/modules/*.md.

Kullanım: python arac/en_uret.py            çeviri sözlüğünü uygular
          python arac/en_uret.py --eksik    çevirisi olmayan metinleri JSON olarak yazar
Sözlük: ceviri/en.json  {"Türkçe metin": "English text"}. Sondaki *, †, ‡ işaretleri sözlüğe yazılmaz.
Raporlar: en/reports/README.md ve aynı adlı .sql dosyaları. Bu dosya bütün rehberlerde aynıdır.
"""
import json
import re
import sys
from pathlib import Path

KOK = Path(__file__).resolve().parent.parent
A = json.loads((KOK / "arac" / "ayar.json").read_text(encoding="utf-8"))
NETSIS = A["tur"] == "netsis"
TIGER = A["tur"] == "tiger"
YOL = KOK / "ceviri" / "en.json"
SOZLUK = json.loads(YOL.read_text(encoding="utf-8")) if YOL.exists() else {}
ISARET = re.compile(r"\s*([*†‡](?:\s*[*†‡])*)$")
# Yalnızca alan adı, sayı ve işleçten oluşan metin çevrilmez: "A.B = C, D = 2"
KOD = re.compile(r"[A-Z0-9_/.$]+|[a-z]+_[a-z0-9_.]*")


def kod_mu(s):
    parcalar = re.split(r"[-=<>!+*/%&|(),:;'\s]+", re.sub(r"`[^`]*`", " ", s))
    return all(KOD.fullmatch(x) for x in parcalar if x.strip("."))
eksik = {}


def iliskiler(t):
    return (t[6] if len(t) > 6 else []) if NETSIS else t[4]


def cevir(s):
    m = ISARET.search(s)
    cekirdek, son = (s[:m.start()], " " + m.group(1)) if m else (s, "")
    if not cekirdek.strip():
        return s
    if cekirdek in SOZLUK:
        return SOZLUK[cekirdek] + son
    if not kod_mu(cekirdek):
        eksik[cekirdek] = ""
    return s


def raporlar(tr):
    dizin = KOK / "en" / "reports"
    if not (dizin / "README.md").exists():
        return []
    sonuc = []
    for ad, dosya, ozet in re.findall(r"^\| \[(.+?)\]\((.+?\.sql)\) \| (.+?) \|$", (dizin / "README.md").read_text(encoding="utf-8"), re.M):
        d = [dosya] + [x for x in (dosya.replace(".sql", "-hana.sql"),) if (dizin / x).exists()]
        sonuc.append([ad, ozet] + [(dizin / x).read_text(encoding="utf-8").strip() for x in d])
    if len(sonuc) != len(tr):
        print(f"UYARI: {len(tr)} rapordan {len(sonuc)} tanesinin İngilizcesi var")
    return sonuc


def modul_sayfalari(v):
    hedef = KOK / "en" / "modules"
    hedef.mkdir(parents=True, exist_ok=True)
    yer, gruplar = {}, {}
    for t in v["t"]:
        dosya = t[3] if NETSIS else v["m"][t[1]][1]
        yer[t[0]] = dosya
        gruplar.setdefault((t[1], dosya), []).append(t)
    capa = lambda ad: re.sub(r"[^\w-]", "", ad.lower().replace(" ", "-"))
    h = lambda s: str(s).replace("|", "\\|").replace("\n", " ")
    yazilan = set()
    for (no, dosya), l in gruplar.items():
        ad = v["m"][no] if NETSIS else v["m"][no][0]
        s = [f"# {ad}", "", f"[← Home](../README.md) · [Türkçe](../../moduller/{dosya}) · {len(l)} tables", "", "| Table | Description |", "|---|---|"]
        s += [f"| [`{t[0]}`](#{capa(t[0])}) | {h(t[2])} |" for t in l]
        for t in l:
            alan = [(a[0], a[1], a[2], a[5]) for a in t[4]] if NETSIS else t[3]
            s += ["", f"## {t[0]}", "", t[2]]
            if not NETSIS and not TIGER:
                for n in t[6]:
                    s += ["", f"> {n}"]
                if t[5]:
                    s += ["", f"**Primary key:** `{t[5]}`"]
            if alan:
                s += ["", "**Fields**", "", "| Field | Type | Length | Description |", "|---|---|---|---|"]
                s += [f"| `{a[0]}` | {h(a[1])} | {h(a[2])} | {h(a[3])} |" for a in alan]
            if TIGER and t[6]:
                s += ["", f"System fields: `{t[6]}`"]
            if iliskiler(t):
                s += ["", "**Related tables**", "", "| Field | Table | Condition |", "|---|---|---|"]
                for a, hd, k in iliskiler(t):
                    bag = "" if yer.get(hd) == dosya else yer.get(hd, "")
                    s.append(f"| `{h(a)}` | [`{hd}`]({bag}#{capa(hd)}) | {h(k)} |")
        (hedef / dosya).write_text("\n".join(s) + "\n", encoding="utf-8", newline="\n")
        yazilan.add(dosya)
    for p in hedef.glob("*.md"):
        if p.name not in yazilan:
            p.unlink()


def main():
    v = json.loads((KOK / "docs" / "veri.json").read_text(encoding="utf-8"))
    v["m"] = [cevir(m) for m in v["m"]] if NETSIS else [[cevir(m[0]), *m[1:]] for m in v["m"]]
    for t in v["t"]:
        t[2] = cevir(t[2])
        for a in t[4] if NETSIS else t[3]:
            i = 5 if NETSIS else 3
            a[i] = cevir(a[i])
        for r in iliskiler(t):
            r[2] = cevir(r[2])
        if not NETSIS:
            if TIGER:
                t[5] = cevir(t[5]) if t[5] else t[5]
            else:
                t[5] = SOZLUK.get(t[5], t[5])
                t[6] = [cevir(n) for n in t[6]]
    if "--eksik" in sys.argv:
        json.dump(eksik, sys.stdout, ensure_ascii=False, indent=0)
        return
    v["r"] = raporlar(v.get("r", []))
    v["eksik"] = len(eksik)
    (KOK / "docs" / "en").mkdir(exist_ok=True)
    (KOK / "docs" / "en" / "veri.json").write_text(json.dumps(v, ensure_ascii=False, separators=(",", ":")), encoding="utf-8", newline="\n")
    modul_sayfalari(v)
    print(f"İngilizce veri yazıldı, çevirisi eksik metin: {len(eksik)}")


if __name__ == "__main__":
    main()
