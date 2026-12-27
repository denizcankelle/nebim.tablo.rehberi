# Değişiklikler

Sürüm numarası: ilk sayı yapı değişince, ikinci sayı içerik eklenince, üçüncü sayı küçük düzeltmelerde artar.

## 1.5.0 (2026-12-27)

- 4 yeni hazır sorgu: açık satınalma siparişleri, satış elemanı cirosu, saatlik satış yoğunluğu, barkod sorgulama. Toplam 22
- `lgV3EventLog` tablosu eklendi
- Tablo sayfalarına 10 yeni "Nasıl yapılır?" sorusunun bağlantısı eklendi

## 1.4.1 (2026-12-25)

- Tablo sayfalarında o tabloyu kullanan hazır sorgular ve "Nasıl yapılır?" soruları listeleniyor
- Ana sayfaya en çok kullanılan kodların bağlantısı eklendi

## 1.4.0 (2026-12-24)

- 77 tablo eklendi: ödeme, kasa, banka, dekont, süreç ve cari tipi kodları, KDV grupları, rezervasyon, banka fişi, ürün ve cari özellikleri, yıkama talimatı gibi
- 12 kod listesinin anlamları yazıldı (`ProcessCode`, `InnerProcessCode`, `PaymentTypeCode`, `CurrAccTypeCode` gibi)
- Fatura, sipariş ve cari tablolarına eksik alanlar eklendi. Şimdi alan listesi olan 188 tablo ve 1.014 alan var; 19 tablonun yalnızca adı biliniyor

## 1.3.0 (2026-12-23)

- 2 yeni rapor: stok devir hızı, satınalma performansı

## 1.2.0 (2026-12-23)

- Nebim Winner modülü eklendi: 33 tablo ve 117 alan (stok, mağaza satışı, ödeme, firma hareketi, çek, hesap planı ve muhasebe fişi). Şimdi 130 tablo ve 860 alan var
- Nebim Winner için 3 rapor: depo stoğu, mağaza cirosu, mizan
- V3'ün muhasebe, çek ve personel tabloları için açık kaynaklar yeniden arandı, kullanılabilir yeni kaynak bulunamadı

## 1.1.0 (2026-12-23)

- Şimdi 97 tablo ve 743 alan var. Kaynaklar yeniden denetlendi; yalnızca tek yerde görülen tablo ve alanlar `*` ile işaretlendi, doğrulanamayan alanlar çıkarıldı
- İngilizce sürüm eklendi (`/en/`)
- 4 yeni görünüm eklendi: perakende müşteri hareketleri ve taksitleri, ürün özellikleri ve renkleri; `AllInvoices` görünümünün tutar alanları tamamlandı
- 5 yeni rapor: net ciro, eksi stoklar, barkodsuz varyantlar, sipariş karşılama oranı, transfer farkları
- Integrator modelleri sayfası ile hazır işlev ve yordam listesi eklendi

## 1.0.0 (2026-12-23)

- İlk sürüm: 9 modülde 93 tablo ve 751 alan, 8 hazır rapor, arama sayfası
- Yalnızca tek kaynakta görülen adlar `*` ile işaretlendi
