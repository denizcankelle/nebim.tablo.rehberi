# Kendi Veritabanınızla Doğrulama

[← Ana sayfa](../README.md)

Bu rehberdeki alanların yaklaşık üçte biri yalnızca tek bir kaynakta görüldü. Hangilerinin sizde bulunduğunu birkaç dakikada öğrenebilirsiniz.

1. [semayi-listele.sql](semayi-listele.sql) sorgusunu SQL Server Management Studio'da, şirketinizin Nebim V3 veritabanında çalıştırın.
2. Sonucu başlıklarıyla CSV olarak kaydedin.
3. Python 3.9 veya üstü yüklüyse karşılaştırın:

```
python dogrulama/karsilastir.py sema.csv
```

Araç; sizde olmayan tablo ve alanları, farklı tip ve uzunlukları `fark-raporu.md` dosyasına yazar. Adları doğrular, açıklamaların doğruluğunu göstermez.

Tek tablo için `sp_help 'dbo.trStock'` komutu yeterlidir.

## Sonucu paylaşın

İşaretli (`*`) bir ad sizde varsa ya da rehberdeki bir ad sizde yoksa [düzeltme formunu](https://github.com/denizcankelle/nebim.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun. Nebim sürümünüzü yazmanız yeterlidir.

> Sorgu kayıt içeriği okumaz ama firmanıza özel alan adları çıktıda görünebilir. CSV dosyasını herkese açık paylaşmayın.
