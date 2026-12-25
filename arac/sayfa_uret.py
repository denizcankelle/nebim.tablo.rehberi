"""Arama motorları için her tabloya ayrı bir sayfa, tablo dizini ve site haritası üretir.

Kullanım: python arac/sayfa_uret.py  (önce arac/veri_uret.py, İngilizcesi varsa arac/en_uret.py çalıştırılmalı)
Ayarlar: arac/ayar.json. Bu dosya bütün rehberlerde aynıdır.
"""
import html
import json
import re
from pathlib import Path
from urllib.parse import quote

KOK = Path(__file__).resolve().parent.parent
DOCS = KOK / "docs"
A = json.loads((KOK / "arac" / "ayar.json").read_text(encoding="utf-8"))
SITE, DEPO = A["site"], A["depo"]
PORTAL = "https://denizcankelle.github.io/erp.tablo.rehberi/"
EN = (DOCS / "en" / "veri.json").exists()
METIN = {
    "tr": dict(tablosu="{} tablosu", yer="{program} veritabanında, {modul} modülünde yer alır.", ozet="{program} {ad} tablosu: {ac}. {n} alanın Türkçe açıklaması ve tipi: {one}.",
               donem="Tablo adındaki <code>XXX</code> firma, <code>XX</code> dönem numarasıdır. Örneğin 001 numaralı firmada ve 01 döneminde {} olur.",
               firma="Tablo adındaki <code>XXX</code> firma numarasıdır. Örneğin 001 numaralı firmada {} olur.",
               anahtar="Birincil anahtar", alanlar="Alanlar", alan="Alan", aciklama="Açıklama", tip="Tip", sistem="Sistem alanları",
               bag="Bağlandığı tablolar", tablo="Tablo", kosul="Koşul", gelen="Bu tabloya bağlanan tablolar", kullanan="Bu tabloyu kullanan hazır sorgular", kac="Bu tabloyu kullanan {} hazır sorgu var", indeksler="İndeksler", indeks="İndeks", benzersiz="benzersiz",
               cds="Yayımlanmış CDS görünümü", github="GitHub'da aç", bildir="hatalı açıklama bildir", butun="Bütün tablolar",
               ara="Tablo ve alan ara", hepsi="bütün tablolar", kars="programlar arası tablo karşılıkları", depo="GitHub deposu", diger="English",
               tablolari="{} tabloları", dizin="Alan listesi bulunan {} tablo, modüllere göre. Bir tabloyu açınca alanlarını ve Türkçe açıklamalarını görürsünüz.",
               dizin_baslik="{program} tabloları: {n} tablonun Türkçe listesi", dizin_ozet="{program} veritabanındaki {n} tablonun modüllere göre Türkçe açıklamalı listesi."),
    "en": dict(tablosu="{} table", yer="Part of the {modul} module in the {program} database.", ozet="{program} table {ad}: {ac}. Descriptions and types of its {n} fields: {one}.",
               donem="In the table name, <code>XXX</code> is the company number and <code>XX</code> is the period number. For company 001 and period 01 the name is {}.",
               firma="In the table name, <code>XXX</code> is the company number. For company 001 the name is {}.",
               anahtar="Primary key", alanlar="Fields", alan="Field", aciklama="Description", tip="Type", sistem="System fields",
               bag="Related tables", tablo="Table", kosul="Condition", gelen="Tables that refer to this table", kullanan="Ready queries that use this table", kac="Ready queries that use this table: {}", indeksler="Indexes", indeks="Index", benzersiz="unique",
               cds="Released CDS view", github="Open on GitHub", bildir="report a wrong description", butun="All tables",
               ara="Search tables and fields", hepsi="all tables", kars="table equivalents across programs", depo="GitHub repository", diger="Türkçe",
               tablolari="{} tables", dizin="{} tables with field lists, grouped by module. Open a table to see its fields with English descriptions.",
               dizin_baslik="{program} tables: list of {n} tables with descriptions", dizin_ozet="List of {n} {program} database tables with English descriptions, grouped by module."),
}
DIL, L = "tr", METIN["tr"]
ISARET = re.compile(r"\s*[*†‡]$")

CSS = """:root{--bg:#f4f6f9;--fg:#18212e;--mut:#556274;--line:#d3dae4;--card:#fff;--ac:%s}
@media(prefers-color-scheme:dark){:root{--bg:#11161d;--fg:#e4e9f0;--mut:#9aa7b8;--line:#2b3543;--card:#19202a;--ac:%s}}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--fg);font:16px/1.5 system-ui,sans-serif}
main{max-width:960px;margin:0 auto;padding:24px 16px 64px}
h1{font-size:1.5rem;line-height:1.25;margin:16px 0 4px;overflow-wrap:anywhere}
h2{font-size:1.1rem;margin:28px 0 6px}
p{margin:.5rem 0;max-width:75ch}
nav,footer,.mut{color:var(--mut)}
footer{margin-top:32px;border-top:1px solid var(--line);padding-top:12px;font-size:.92rem}
a{color:var(--ac)}
:focus-visible{outline:2px solid var(--ac);outline-offset:1px}
code{font-family:ui-monospace,Consolas,monospace;font-size:.92em;overflow-wrap:anywhere}
.not{border-left:3px solid var(--ac);padding-left:10px}
table{border-collapse:collapse;width:100%%;font-size:.92rem}
th,td{text-align:left;padding:6px 10px 6px 0;border-top:1px solid var(--line);vertical-align:top;overflow-wrap:anywhere}
th{color:var(--mut);font-weight:500}
.al td:nth-child(3){color:var(--mut);white-space:nowrap}
@media(min-width:601px){td:first-child code{white-space:nowrap}}
@media(max-width:600px){thead{display:none}tr{display:block;border-top:1px solid var(--line);padding:8px 0}td{display:block;border:0;padding:0}.al td:nth-child(3){font-size:.85rem}}
"""


def e(s):
    return html.escape(str(s), quote=True)


def duz(s):
    """Açıklamanın sonundaki *, †, ‡ işaretini atar (başlık ve özet için)."""
    return ISARET.sub("", s)


def ters_tirnak(s):
    return re.sub(r"`(.+?)`", r"<code>\1</code>", e(s))


def dosya_adi(tablo):
    return re.sub(r"\W+", "_", tablo.strip("/")) + ".html"


def tablolar(v):
    """Üç rehberin farklı veri biçimlerini tek biçime çevirir. Alanı olmayan tablolar atlanır."""
    for t in v["t"]:
        if A["tur"] == "netsis":
            ad, m, ac, dosya, alan, *ix = t
            anahtar = ", ".join(a[0] for a in alan if "PK" in a[4])
            kayit = dict(alan=[(a[0], a[5], a[1], a[2]) for a in alan], iliski=ix[1] if len(ix) > 1 else [], notlar=[], cds="", sistem="",
                         anahtar=anahtar, indeks=[(i[0], i[1], i[2] == "evet") for i in (ix[0] if ix else [])])
            modul = v["m"][m]
        else:
            ad, m, ac, alan, iliski, bes, alti, *yedi = t
            modul, dosya = v["m"][m]
            tiger = A["tur"] == "tiger"
            kayit = dict(alan=[(a[0], a[3], a[1], a[2]) for a in alan], iliski=iliski,
                         anahtar="" if tiger else bes, indeks=bes if tiger else [],
                         sistem=alti if tiger else "", notlar=[] if tiger else alti, cds="" if tiger else yedi[0])
        if kayit["alan"]:
            yield dict(kayit, ad=ad, aciklama=ac, modul=modul, dosya=dosya, no=m)


def ayar(k):
    """İngilizce sayfada ayarın _en ile biten karşılığı kullanılır."""
    return A.get(k + "_en", A[k]) if DIL == "en" else A[k]


def taban(dil):
    return SITE + ("en/" if dil == "en" else "")


def sayfa(baslik, ozet, yol, govde, kok, veri=None):
    ld = f'<script type="application/ld+json">{json.dumps(veri, ensure_ascii=False).replace("</", "<\\/")}</script>\n' if veri else ""
    diger = "tr" if DIL == "en" else "en"
    es = "".join(f'<link rel="alternate" hreflang="{x}" href="{taban(x)}{yol}">\n' for x in ("tr", "en")) if EN else ""
    # Aynı sayfanın öbür dildeki adresi
    cevir = (kok + "../" + yol if DIL == "en" else kok + "en/" + yol) if EN else ""
    dil_bag = f', <a href="{cevir}" hreflang="{diger}" lang="{diger}">{L["diger"]}</a>' if EN else ""
    css = kok + ("../" if DIL == "en" else "")
    return f"""<!doctype html>
<html lang="{DIL}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>{e(baslik)}</title>
<meta name="description" content="{e(ozet)}">
<link rel="canonical" href="{taban(DIL)}{yol}">
{es}<link rel="icon" href="data:,">
<link rel="stylesheet" href="{css}sayfa.css">
{ld}</head>
<body>
<main>
{govde}
<footer>
<p>{ayar('uyari')}</p>
<p><a href="{kok}">{L['ara']}</a>, <a href="{kok}tablolar.html">{L['hepsi']}</a>, <a href="{PORTAL}{'en/' if DIL == 'en' else ''}karsilastirma.html">{L['kars']}</a>, <a href="{DEPO}">{L['depo']}</a>{dil_bag}</p>
</footer>
</main>
</body>
</html>
"""


def kisa_ozet(ad, ac, alanlar, sinir=158):
    """Arama sonucunda kesilmeyecek uzunlukta özet: önce örnek alanlar azalır, yetmezse açıklama kısalır."""
    yaz = lambda ac, k: L["ozet"].format(program=A["program"], ad=ad, ac=ac, n=len(alanlar), one=", ".join(alanlar[:k]))
    for k in range(6, 0, -1):
        if len(yaz(ac, k)) <= sinir:
            return yaz(ac, k)
    sozcuk = ac.split(" ")
    while len(sozcuk) > 1 and len(yaz(" ".join(sozcuk) + "...", 1)) > sinir:
        sozcuk.pop()
    return yaz(" ".join(sozcuk).rstrip(",;:( ") + ("..." if len(sozcuk) < len(ac.split(" ")) else ""), 1)


def tablo_sayfasi(t, adlar, gelen):
    ad, ac = t["ad"], duz(t["aciklama"])
    yol = "tablo/" + dosya_adi(ad)
    ozet = kisa_ozet(ad, ac, [a[0] for a in t["alan"]])
    ek = ""
    if A["tur"] == "tiger" and "XXX" in ad:
        ornek = f"<code>{e(ad.replace('XXX_XX', '001_01').replace('XXX', '001'))}</code>"
        ek = "<p>" + L["donem" if "XXX_XX" in ad else "firma"].format(ornek) + "</p>"
    g = [f'<nav><a href="../">{ayar("ad")}</a> / <a href="../tablolar.html#m{t["no"]}">{e(t["modul"])}</a></nav>',
         "<h1>" + L["tablosu"].format(f"<code>{e(ad)}</code>") + "</h1>",
         f"<p>{ters_tirnak(t['aciklama'])}. {L['yer'].format(program=A['program'], modul=e(t['modul']))}</p>", ek]
    if ad in KULLANAN:
        g.append(f'<p><a href="#sorgular">{L["kac"].format(len(KULLANAN[ad]))}</a></p>')
    g += [f'<p class="not">{ters_tirnak(n)}</p>' for n in t["notlar"]]
    if t["anahtar"]:
        g.append(f"<p>{L['anahtar']}: <code>{e(t['anahtar'])}</code></p>")
    g.append(f'<h2>{L["alanlar"]}</h2>\n<table class="al"><thead><tr><th>{L["alan"]}</th><th>{L["aciklama"]}</th><th>{L["tip"]}</th></tr></thead><tbody>')
    g += [f"<tr><td><code>{e(x)}</code></td><td>{ters_tirnak(d)}</td><td>{e(tip)}{f' ({e(u)})' if u else ''}</td></tr>" for x, d, tip, u in t["alan"]]
    g.append("</tbody></table>")
    if t["sistem"]:
        g.append(f"<p>{L['sistem']}: <code>{e(t['sistem'])}</code></p>")
    if t["iliski"]:
        g.append(f"<h2>{L['bag']}</h2>\n<table><thead><tr><th>{L['alan']}</th><th>{L['tablo']}</th><th>{L['kosul']}</th></tr></thead><tbody>")
        g += [f"<tr><td><code>{e(x)}</code></td><td>{bag(h, adlar)}</td><td>{ters_tirnak(k)}</td></tr>" for x, h, k in t["iliski"]]
        g.append("</tbody></table>")
    if t["ad"] in KULLANAN:
        g.append(f"<h2 id=\"sorgular\">{L['kullanan']}</h2>\n<ul>" + "".join(f'<li><a href="{e(h)}">{e(x)}</a></li>' for x, h in KULLANAN[t["ad"]]) + "</ul>")
    if gelen:
        g.append(f"<h2>{L['gelen']}</h2>\n<p>{', '.join(bag(x, adlar) for x in gelen)}</p>")
    if t["indeks"]:
        g.append(f"<h2>{L['indeksler']}</h2>")
        if isinstance(t["indeks"], str):
            g.append(f"<p>{ters_tirnak(t['indeks'])}</p>")
        else:
            g.append(f"<table><thead><tr><th>{L['indeks']}</th><th>{L['alanlar']}</th></tr></thead><tbody>")
            g += [f"<tr><td><code>{e(i)}</code></td><td>{e(x)}{' (' + L['benzersiz'] + ')' if b else ''}</td></tr>" for i, x, b in t["indeks"]]
            g.append("</tbody></table>")
    if t["cds"]:
        g.append(f"<h2>{L['cds']}</h2>\n<p><code>{e(t['cds'])}</code></p>")
    capa = re.sub(r"[^\w-]", "", ad.lower().replace(" ", "-"))
    g.append(f'<p><a href="{DEPO}/blob/main/{"en/modules" if DIL == "en" else "moduller"}/{t["dosya"]}#{capa}">{L["github"]}</a>, '
             f'<a href="{DEPO}/issues/new?template={"fix-description" if DIL == "en" else "aciklama-duzeltme"}.yml">{L["bildir"]}</a></p>')
    veri = {"@context": "https://schema.org", "@type": "BreadcrumbList", "itemListElement": [
        {"@type": "ListItem", "position": 1, "name": ayar("ad"), "item": taban(DIL)},
        {"@type": "ListItem", "position": 2, "name": L["butun"], "item": taban(DIL) + "tablolar.html"},
        {"@type": "ListItem", "position": 3, "name": ad, "item": taban(DIL) + yol}]}
    return yol, sayfa(f"{L['tablosu'].format(ad)}: {ac} | {A['program']}", ozet, yol, "\n".join(x for x in g if x), "../", veri)


def bag(ad, adlar):
    return f'<a href="{dosya_adi(ad)}"><code>{e(ad)}</code></a>' if ad in adlar else f"<code>{e(ad)}</code>"


def kullananlar(v, adlar):
    """{tablo: [(başlık, adres)]}: tabloyu kullanan hazır raporlar ve portaldaki "Nasıl yapılır?" soruları.
    Sorular arac/sorular.json dosyasındadır: [[sayfa adı, Türkçe soru, İngilizce soru, [tablolar]], ...]"""
    sade = lambda x: re.sub(r"[.\"\\/'%\]\[]", "_", re.sub(r"^(L[GVH])_001_01_", r"\1_XXX_XX_", re.sub(r"^(L[GVH])_001_(?!01_)", r"\1_XXX_", x))).lower()
    ad = {sade(a): a for a in adlar}
    sonuc = {}
    for r in v.get("r", []):
        sql = re.sub(r"--.*", "", r[2])
        ham = [next(filter(None, x)) for x in re.findall(r"(?i)\b(?:FROM|JOIN)\s+(?:\w+\.)?(?:\[CRONUS\$([^$]+)\$[^\]]+\]|`([^`]+)`|\"([^\"]+)\"|\[([^\]]+)\]|(\w+))", sql)]
        for a in dict.fromkeys(ad[sade(x)] for x in ham if sade(x) in ad):
            sonuc.setdefault(a, []).append((r[0], "../?g=sorgular&q=" + quote(" ".join(re.sub(r"[^\w/]", " ", r[0]).split()))))
    yol = KOK / "arac" / "sorular.json"
    for s, tr, en, tablo in json.loads(yol.read_text(encoding="utf-8")) if yol.exists() else []:
        for a in tablo:
            if a in adlar:
                sonuc.setdefault(a, []).append((en if DIL == "en" else tr, f"{PORTAL}{'en/' if DIL == 'en' else ''}nasil/{s}.html"))
    return sonuc


def uret(dil):
    """Bir dilin bütün sayfalarını yazar, adreslerini döndürür."""
    global DIL, L, KULLANAN
    DIL, L = dil, METIN[dil]
    hedef = DOCS / "en" if dil == "en" else DOCS
    v = json.loads((hedef / "veri.json").read_text(encoding="utf-8"))
    T = list(tablolar(v))
    adlar = {t["ad"] for t in T}
    if len({dosya_adi(a).lower() for a in adlar}) != len(T):
        raise SystemExit("Aynı ada denk gelen tablo sayfaları var; önce arac/denetle.py ile yinelenen tabloları bulun.")
    KULLANAN = kullananlar(v, adlar)
    gelen = {}
    for t in T:
        for _, h, _ in t["iliski"]:
            if h != t["ad"] and t["ad"] not in gelen.setdefault(h, []):
                gelen[h].append(t["ad"])
    cikti = dict(tablo_sayfasi(t, adlar, gelen.get(t["ad"], [])) for t in T)
    modul = {}
    for t in T:
        modul.setdefault((t["no"], t["modul"]), []).append(t)
    g = [f'<nav><a href="./">{ayar("ad")}</a></nav>', f"<h1>{L['tablolari'].format(A['program'])}</h1>", f"<p>{L['dizin'].format(len(T))}</p>",
         "<p>" + ", ".join(f'<a href="#m{n}">{e(m)}</a>' for n, m in modul) + "</p>"]
    for (n, m), l in modul.items():
        g.append(f'<h2 id="m{n}">{e(m)}</h2>\n<table><thead><tr><th>{L["tablo"]}</th><th>{L["aciklama"]}</th></tr></thead><tbody>')
        g += [f'<tr><td><a href="tablo/{dosya_adi(t["ad"])}"><code>{e(t["ad"])}</code></a></td><td>{ters_tirnak(t["aciklama"])}</td></tr>' for t in l]
        g.append("</tbody></table>")
    b = dict(program=A["program"], n=len(T))
    cikti["tablolar.html"] = sayfa(L["dizin_baslik"].format(**b), L["dizin_ozet"].format(**b), "tablolar.html", "\n".join(g), "./")
    (hedef / "tablo").mkdir(parents=True, exist_ok=True)
    for eski in (hedef / "tablo").glob("*.html"):
        if "tablo/" + eski.name not in cikti:
            eski.unlink()
    for yol, metin in cikti.items():
        (hedef / yol).write_text(metin, encoding="utf-8", newline="\n")
    print(f"{dil}: {len(T)} tablo sayfası ve dizin yazıldı.")
    return [taban(dil), taban(dil) + "tablolar.html"] + [taban(dil) + y for y in cikti if y.startswith("tablo/")]


def main():
    adres = uret("tr") + (uret("en") if EN else [])
    (DOCS / "sayfa.css").write_text(CSS % tuple(A["renk"]), encoding="utf-8", newline="\n")
    (DOCS / "sitemap.xml").write_text(
        '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n'
        + "".join(f"<url><loc>{a}</loc></url>\n" for a in adres) + "</urlset>\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
