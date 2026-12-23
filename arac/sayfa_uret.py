"""Arama motorları için her tabloya ayrı bir sayfa, tablo dizini ve site haritası üretir.

Kullanım: python arac/sayfa_uret.py  (önce arac/veri_uret.py çalıştırılmalı)
Ayarlar: arac/ayar.json. Bu dosya üç rehberde de aynıdır.
"""
import html
import json
import re
from pathlib import Path

KOK = Path(__file__).resolve().parent.parent
DOCS = KOK / "docs"
A = json.loads((KOK / "arac" / "ayar.json").read_text(encoding="utf-8"))
SITE, DEPO = A["site"], A["depo"]
PORTAL = "https://denizcankelle.github.io/erp.tablo.rehberi/"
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
            kayit = dict(alan=[(a[0], a[5], a[1], a[2]) for a in alan], iliski=[], notlar=[], cds="", sistem="",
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


def sayfa(baslik, ozet, yol, govde, kok, veri=None):
    ld = f'<script type="application/ld+json">{json.dumps(veri, ensure_ascii=False).replace("</", "<\\/")}</script>\n' if veri else ""
    return f"""<!doctype html>
<html lang="tr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>{e(baslik)}</title>
<meta name="description" content="{e(ozet)}">
<link rel="canonical" href="{SITE}{yol}">
<link rel="icon" href="data:,">
<link rel="stylesheet" href="{kok}sayfa.css">
{ld}</head>
<body>
<main>
{govde}
<footer>
<p>{A['uyari']}</p>
<p><a href="{kok}">Tablo ve alan ara</a>, <a href="{kok}tablolar.html">bütün tablolar</a>, <a href="{PORTAL}karsilastirma.html">programlar arası tablo karşılıkları</a>, <a href="{DEPO}">GitHub deposu</a></p>
</footer>
</main>
</body>
</html>
"""


def tablo_sayfasi(t, adlar, gelen):
    ad, ac = t["ad"], duz(t["aciklama"])
    yol = "tablo/" + dosya_adi(ad)
    one = ", ".join(a[0] for a in t["alan"][:6])
    ozet = f"{A['program']} {ad} tablosu: {ac}. {len(t['alan'])} alanın Türkçe açıklaması ve tipi: {one}."
    ek = {"tiger": ("<p>Tablo adındaki <code>XXX</code> firma, <code>XX</code> dönem numarasıdır. Örneğin 001 numaralı firmada ve 01 döneminde " if "XXX_XX" in ad else
                   "<p>Tablo adındaki <code>XXX</code> firma numarasıdır. Örneğin 001 numaralı firmada ")
                   + f"<code>{e(ad.replace('XXX_XX', '001_01').replace('XXX', '001'))}</code> olur.</p>" if "XXX" in ad else ""}.get(A["tur"], "")
    g = [f'<nav><a href="../">{A["ad"]}</a> / <a href="../tablolar.html#m{t["no"]}">{e(t["modul"])}</a></nav>',
         f"<h1><code>{e(ad)}</code> tablosu</h1>", f"<p>{ters_tirnak(t['aciklama'])}. {A['program']} veritabanında, {e(t['modul'])} modülünde yer alır.</p>", ek]
    g += [f'<p class="not">{ters_tirnak(n)}</p>' for n in t["notlar"]]
    if t["anahtar"]:
        g.append(f"<p>Birincil anahtar: <code>{e(t['anahtar'])}</code></p>")
    g.append("<h2>Alanlar</h2>\n<table class=\"al\"><thead><tr><th>Alan</th><th>Açıklama</th><th>Tip</th></tr></thead><tbody>")
    g += [f"<tr><td><code>{e(x)}</code></td><td>{ters_tirnak(d)}</td><td>{e(tip)}{f' ({e(u)})' if u else ''}</td></tr>" for x, d, tip, u in t["alan"]]
    g.append("</tbody></table>")
    if t["sistem"]:
        g.append(f"<p>Sistem alanları: <code>{e(t['sistem'])}</code></p>")
    if t["iliski"]:
        g.append("<h2>Bağlandığı tablolar</h2>\n<table><thead><tr><th>Alan</th><th>Tablo</th><th>Koşul</th></tr></thead><tbody>")
        g += [f"<tr><td><code>{e(x)}</code></td><td>{bag(h, adlar)}</td><td>{ters_tirnak(k)}</td></tr>" for x, h, k in t["iliski"]]
        g.append("</tbody></table>")
    if gelen:
        g.append(f"<h2>Bu tabloya bağlanan tablolar</h2>\n<p>{', '.join(bag(x, adlar) for x in gelen)}</p>")
    if t["indeks"]:
        g.append("<h2>İndeksler</h2>")
        if isinstance(t["indeks"], str):
            g.append(f"<p>{ters_tirnak(t['indeks'])}</p>")
        else:
            g.append("<table><thead><tr><th>İndeks</th><th>Alanlar</th></tr></thead><tbody>")
            g += [f"<tr><td><code>{e(i)}</code></td><td>{e(x)}{' (benzersiz)' if b else ''}</td></tr>" for i, x, b in t["indeks"]]
            g.append("</tbody></table>")
    if t["cds"]:
        g.append(f"<h2>Yayımlanmış CDS görünümü</h2>\n<p><code>{e(t['cds'])}</code></p>")
    capa = re.sub(r"[^\w-]", "", ad.lower().replace(" ", "-"))
    g.append(f'<p><a href="{DEPO}/blob/main/moduller/{t["dosya"]}#{capa}">GitHub\'da aç</a>, '
             f'<a href="{DEPO}/issues/new?template=aciklama-duzeltme.yml">hatalı açıklama bildir</a></p>')
    veri = {"@context": "https://schema.org", "@type": "BreadcrumbList", "itemListElement": [
        {"@type": "ListItem", "position": 1, "name": A["ad"], "item": SITE},
        {"@type": "ListItem", "position": 2, "name": "Bütün tablolar", "item": SITE + "tablolar.html"},
        {"@type": "ListItem", "position": 3, "name": ad, "item": SITE + yol}]}
    return yol, sayfa(f"{ad} tablosu: {ac} | {A['program']}", ozet, yol, "\n".join(x for x in g if x), "../", veri)


def bag(ad, adlar):
    return f'<a href="{dosya_adi(ad)}"><code>{e(ad)}</code></a>' if ad in adlar else f"<code>{e(ad)}</code>"


def main():
    v = json.loads((DOCS / "veri.json").read_text(encoding="utf-8"))
    T = list(tablolar(v))
    adlar = {t["ad"] for t in T}
    dosyalar = [dosya_adi(a).lower() for a in adlar]
    if len(set(dosyalar)) != len(T):
        raise SystemExit("Aynı ada denk gelen tablo sayfaları var; önce arac/denetle.py ile yinelenen tabloları bulun.")
    gelen = {}
    for t in T:
        for _, h, _ in t["iliski"]:
            if h != t["ad"] and t["ad"] not in gelen.setdefault(h, []):
                gelen[h].append(t["ad"])
    cikti = {"sayfa.css": CSS % tuple(A["renk"])}
    for t in T:
        yol, metin = tablo_sayfasi(t, adlar, gelen.get(t["ad"], []))
        cikti[yol] = metin
    modul = {}
    for t in T:
        modul.setdefault((t["no"], t["modul"]), []).append(t)
    g = [f'<nav><a href="./">{A["ad"]}</a></nav>', f"<h1>{A['program']} tabloları</h1>",
         f"<p>Alan listesi bulunan {len(T)} tablo, modüllere göre. Bir tabloyu açınca alanlarını ve Türkçe açıklamalarını görürsünüz.</p>",
         "<p>" + ", ".join(f'<a href="#m{n}">{e(m)}</a>' for n, m in modul) + "</p>"]
    for (n, m), l in modul.items():
        g.append(f'<h2 id="m{n}">{e(m)}</h2>\n<table><thead><tr><th>Tablo</th><th>Açıklama</th></tr></thead><tbody>')
        g += [f'<tr><td><a href="tablo/{dosya_adi(t["ad"])}"><code>{e(t["ad"])}</code></a></td><td>{ters_tirnak(t["aciklama"])}</td></tr>' for t in l]
        g.append("</tbody></table>")
    cikti["tablolar.html"] = sayfa(f"{A['program']} tabloları: {len(T)} tablonun Türkçe listesi",
                                   f"{A['program']} veritabanındaki {len(T)} tablonun modüllere göre Türkçe açıklamalı listesi.", "tablolar.html", "\n".join(g), "./")
    adres = [SITE, SITE + "tablolar.html"] + [SITE + y for y in cikti if y.startswith("tablo/")]
    cikti["sitemap.xml"] = ('<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n'
                            + "".join(f"<url><loc>{a}</loc></url>\n" for a in adres) + "</urlset>\n")
    (DOCS / "tablo").mkdir(exist_ok=True)
    for eski in (DOCS / "tablo").glob("*.html"):
        if "tablo/" + eski.name not in cikti:
            eski.unlink()
    for yol, metin in cikti.items():
        (DOCS / yol).write_text(metin, encoding="utf-8", newline="\n")
    print(f"{len(T)} tablo sayfası, dizin ve site haritası yazıldı.")


if __name__ == "__main__":
    main()
