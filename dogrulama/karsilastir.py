"""Şema sorgusunun çıktısını (CSV) rehberle karşılaştırır.
Kullanım: python dogrulama/karsilastir.py sema.csv"""
import csv
import io
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "arac"))
from veri_uret import oku

# Hem hazır sorgunun hem INFORMATION_SCHEMA dışa aktarımının başlıkları kabul edilir.
BASLIK = {"TABLO": "TABLE_NAME", "ALAN": "COLUMN_NAME", "TIP": "DATA_TYPE",
          "UZUNLUK": "CHARACTER_MAXIMUM_LENGTH", "ONDALIK": "NUMERIC_SCALE"}


def csv_oku(yol):
    ham = Path(yol).read_bytes()
    kodlar = ["utf-8-sig", "cp1254", "latin-1"]
    if ham[:2] in (b"\xff\xfe", b"\xfe\xff"):
        kodlar = ["utf-16"]
    for kod in kodlar:
        try:
            metin = ham.decode(kod)
            break
        except UnicodeDecodeError:
            pass
    ayrac = max(",;\t|", key=metin.split("\n", 1)[0].count)
    satirlar = []
    for s in csv.DictReader(io.StringIO(metin), delimiter=ayrac):
        s = {(k or "").strip().upper(): (v or "").strip() for k, v in s.items() if not isinstance(v, list)}
        satirlar.append({a: s.get(a, s.get(b, "")) for a, b in BASLIK.items()})
    if not satirlar or not satirlar[0]["TABLO"] or not satirlar[0]["ALAN"]:
        sys.exit("CSV'de TABLO ve ALAN (veya TABLE_NAME ve COLUMN_NAME) başlıkları bulunamadı.")
    return satirlar


def uzunluk(leng, ondalik):
    try:
        n, o = int(leng), int(ondalik or 0)
    except ValueError:
        return ""
    return f"{n},{o}"


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    sizde = {}
    for s in csv_oku(sys.argv[1]):
        sizde.setdefault(s["TABLO"].upper(), {})[s["ALAN"].upper()] = s
    rehber = {t[0].upper(): t for _, _, liste in oku() for t in liste}
    ortak = [t for t in rehber if t in sizde]
    yok = [t for t in rehber if t not in sizde]
    tamam, detay = 0, []
    for t in ortak:
        ad, _, alanlar = rehber[t][:3]
        eksik = [a[0] for a in alanlar if a[0].upper() not in sizde[t]]
        tip = []
        for a, r_tip, r_uz, _ in alanlar:
            g = sizde[t].get(a.upper())
            if not g or not g["TIP"] or r_tip == "-":
                continue
            g_uz = uzunluk(g["UZUNLUK"], g["ONDALIK"]) if "," in r_uz else g["UZUNLUK"]
            if g["TIP"].lower() != r_tip or (r_uz and g_uz and r_uz != g_uz):
                tip.append(f"`{a}` (rehber {r_tip} {r_uz}, sizde {g['TIP']} {g_uz})")
        if not (eksik or tip):
            tamam += 1
            continue
        detay += [f"## {ad}", ""]
        if eksik:
            detay += ["Sizde olmayan alanlar: " + ", ".join(f"`{a}`" for a in eksik), ""]
        if tip:
            detay += ["Tipi veya uzunluğu farklı: " + ", ".join(tip), ""]
    ozet = [f"- Karşılaştırılan tablo: {len(ortak)}", f"- Tamamen uyuşan: {tamam}",
            f"- Farklı: {len(ortak) - tamam}", f"- Çıktıda bulunmayan tablo: {len(yok)}"]
    o = ["# Fark Raporu", ""] + ozet + [""]
    if yok:
        o += ["## Çıktıda bulunmayan tablolar", "", ", ".join(f"`{rehber[t][0]}`" for t in yok), ""]
    Path("fark-raporu.md").write_text("\n".join(o + detay), encoding="utf-8")
    print("\n".join(ozet) + "\nAyrıntı: fark-raporu.md")


if __name__ == "__main__":
    main()
