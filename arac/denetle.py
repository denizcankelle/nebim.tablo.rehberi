"""Depoyu denetler: kırık bağlantı, yinelenen tablo veya alan, boş açıklama, yanlış sayı.

Kullanım: python arac/denetle.py   (hata bulursa 1 ile çıkar)
Bu dosya bütün rehberlerde aynıdır.
"""
import json
import re
import sys
from collections import Counter
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote

KOK = Path(__file__).resolve().parent.parent
DOCS = KOK / "docs"
A = json.loads((KOK / "arac" / "ayar.json").read_text(encoding="utf-8"))
hatalar = []


def hata(yer, ne):
    hatalar.append(f"{yer}: {ne}")


def capa(baslik):
    """GitHub'ın başlıktan ürettiği bağlantı adı."""
    b = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", baslik.strip()).lower().replace("i̇", "i")
    return re.sub(r"[^\w\- ]", "", b).replace(" ", "-")


def markdown():
    dosyalar = {p: p.read_text(encoding="utf-8") for p in KOK.rglob("*.md") if ".git" not in p.parts}
    capalar = {}
    for p, m in dosyalar.items():
        say, hepsi = Counter(), set()
        for b in re.findall(r"^#+ (.+)$", re.sub(r"```.*?```", "", m, flags=re.S), re.M):
            c = capa(b)
            hepsi.add(f"{c}-{say[c]}" if say[c] else c)
            say[c] += 1
        capalar[p.resolve()] = hepsi
    for p, m in dosyalar.items():
        for l in re.findall(r"\]\(([^)\s]+)\)", re.sub(r"```.*?```", "", m, flags=re.S)):
            if l.startswith(A["depo"] + "/blob/main/"):
                yol, _, c = l[len(A["depo"] + "/blob/main/"):].partition("#")
                hedef = (KOK / unquote(yol)).resolve()
            elif re.match(r"[a-z]+:", l):
                continue
            else:
                yol, _, c = l.partition("#")
                hedef = (p.parent / unquote(yol)).resolve() if yol else p.resolve()
            if not hedef.exists():
                hata(p.relative_to(KOK), f"kırık bağlantı {l}")
            elif c and hedef in capalar and unquote(c) not in capalar[hedef]:
                hata(p.relative_to(KOK), f"olmayan başlığa bağlantı {l}")
    return len(dosyalar)


class Bag(HTMLParser):
    def __init__(self):
        super().__init__()
        self.b, self.id = [], set()

    def handle_starttag(self, etiket, oz):
        oz = dict(oz)
        if oz.get("id"):
            self.id.add(oz["id"])
        for k in ("href", "src"):
            if oz.get(k):
                self.b.append(oz[k])


def site():
    sayfalar = {}
    for p in DOCS.rglob("*.html"):
        b = Bag()
        b.feed(re.sub(r"<script>.*?</script>", "", p.read_text(encoding="utf-8"), flags=re.S))
        sayfalar[p.resolve()] = b
    for p, b in sayfalar.items():
        for l in b.b:
            if l.startswith(A["site"]):
                l = "/" + l[len(A["site"]):]
            elif l.startswith(A["depo"] + "/blob/main/"):
                if not (KOK / l[len(A["depo"] + "/blob/main/"):].partition("#")[0]).exists():
                    hata(p.relative_to(KOK), f"kırık bağlantı {l}")
                continue
            elif re.match(r"[a-z]+:", l):
                continue
            yol, _, c = l.partition("#")
            yol = yol.partition("?")[0]
            hedef = (DOCS / yol[1:] if yol.startswith("/") else p.parent / yol).resolve() if yol else p
            if hedef.is_dir():
                hedef = hedef / "index.html"
            if not hedef.exists():
                hata(p.relative_to(KOK), f"kırık bağlantı {l}")
            elif c and hedef in sayfalar and c not in sayfalar[hedef].id:
                hata(p.relative_to(KOK), f"olmayan bölüme bağlantı {l}")
    for a in re.findall(r"<loc>(.*?)</loc>", (DOCS / "sitemap.xml").read_text(encoding="utf-8")):
        y = a[len(A["site"]):] or "index.html"
        if not a.startswith(A["site"]) or not (DOCS / y).exists():
            hata("docs/sitemap.xml", f"olmayan sayfa {a}")
    return len(sayfalar)


def veri():
    v = json.loads((DOCS / "veri.json").read_text(encoding="utf-8"))
    netsis = A["tur"] == "netsis"
    for ad, n in Counter(t[0].upper() for t in v["t"]).items():
        if n > 1:
            hata("moduller", f"{ad} tablosu {n} kez yazılmış")
    adlar = {t[0] for t in v["t"]}
    alan_say = 0
    for t in v["t"]:
        alanlar = t[4 if netsis else 3]
        alan_say += len(alanlar)
        if A["tur"] == "tiger":  # "X1 … X7" satırı 7 alandır; sistem alanları tek satırda yazılır
            alan_say += len(re.findall(r"\w+", t[6]))
            for x in (re.match(r"\D*(\d+) … \D*(\d+)$", re.sub(r"^.*?(\d+ … )", r"\1", y[0])) for y in alanlar):
                alan_say += int(x.group(2)) - int(x.group(1)) if x else 0
        if not t[2].strip():
            hata(t[0], "tablo açıklaması boş")
        for ad, n in Counter(a[0] for a in alanlar).items():
            if n > 1:
                hata(t[0], f"{ad} alanı {n} kez yazılmış")
        for a in alanlar:
            if not a[5 if netsis else 3].strip(" *†‡"):
                hata(t[0], f"{a[0]} alanının açıklaması boş")
        alan_ad = {a[0] for a in alanlar}
        for alan, hedef, _ in (t[6] if len(t) > 6 else []) if netsis else t[4]:
            if hedef not in adlar:
                hata(t[0], f"{alan} ilişkisi olmayan {hedef} tablosunu gösteriyor")
            if netsis and not set(alan.split(", ")) <= alan_ad:
                hata(t[0], f"{alan} ilişkisindeki alan tabloda yok")
    # Modül sayfasının başındaki "N tablo" ve README'deki sayılar gerçekle aynı mı?
    readme = (KOK / "README.md").read_text(encoding="utf-8")
    for p in sorted((KOK / "moduller").glob("*.md")):
        m = p.read_text(encoding="utf-8")
        n = len(re.findall(r"^## ", m, re.M))
        for kaynak, yer in ((re.search(r"· (\d+) tablo", m), p.name),
                            (re.search(rf"\(moduller/{re.escape(p.name)}\) \| (\d+)", readme), "README.md")):
            if kaynak and not p.name.startswith("99-") and int(kaynak.group(1)) != n:
                hata(yer, f"{p.name} için {kaynak.group(1)} yazıyor, gerçekte {n} tablo var")
    dolu = sum(1 for t in v["t"] if t[4 if netsis else 3])
    ilk = readme.split("\n## ", 1)[0].replace(".", "")
    for sayi, dogru in ((re.search(r"(\d+) tablo", ilk), dolu), (re.search(r"(\d+) alan\b", ilk), alan_say)):
        if sayi and int(sayi.group(1)) != dogru:
            hata("README.md", f"'{sayi.group(0)}' yazıyor, gerçekte {dogru}")
    m = re.search(r'name="description" content="[^"]*?(\d+) tablo', (DOCS / "index.html").read_text(encoding="utf-8"))
    if m and int(m.group(1)) != dolu:
        hata("docs/index.html", f"{m.group(1)} tablo yazıyor, gerçekte {dolu}")
    s = re.search(r"^## (\d+\.\d+\.\d+)", (KOK / "DEGISIKLIKLER.md").read_text(encoding="utf-8"), re.M)
    if not s or v.get("s") != s.group(1):
        hata("DEGISIKLIKLER.md", "sürüm numarası sitedekiyle aynı değil, arac/veri_uret.py çalıştırın")
    return len(v["t"]), alan_say


def ingilizce():
    """İngilizce sürüm varsa: eksik çeviri uyarıdır, Türkçe kalmış metin hatadır."""
    yol = KOK / "ceviri" / "en.json"
    if not yol.exists():
        return
    v = json.loads((DOCS / "en" / "veri.json").read_text(encoding="utf-8"))
    if v["eksik"]:
        print(f"UYARI {v['eksik']} metnin İngilizcesi yok: python arac/en_uret.py --eksik")
    for tr, en in json.loads(yol.read_text(encoding="utf-8")).items():
        if not en.strip():
            hata("ceviri/en.json", f"boş çeviri: {tr[:60]}")
        elif re.search(r"[ğışĞİŞ]", re.sub(r"`[^`]*`|'[^']*'|\"[^\"]*\"", "", en)):
            hata("ceviri/en.json", f"Türkçe harf kalmış: {en[:80]}")


if __name__ == "__main__":
    md, (tablo, alan), html_ = markdown(), veri(), site()
    ingilizce()
    print(f"{md} belge, {html_} sayfa, {tablo} tablo, {alan} alan denetlendi.")
    for h in hatalar[:100]:
        print("HATA", h)
    if len(hatalar) > 100:
        print(f"... ve {len(hatalar) - 100} hata daha")
    sys.exit(f"{len(hatalar)} sorun bulundu." if hatalar else 0)
