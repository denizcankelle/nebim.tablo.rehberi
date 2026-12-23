# Nebim V3 Tablo Rehberi

Nebim V3 veritabanının (SQL Server) en çok kullanılan tabloları için modüllere ayrılmış Türkçe başvuru kaynağı. 93 tablo ve 751 alan; açıklamaları ve ilişkileriyle burada.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje Nebim'in resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme ve kuruluma göre değişir; kullanmadan önce kendi veritabanınızda kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/nebim.tablo.rehberi/)** (telefonda da çalışır)

## Kapsam sınırlı

Nebim V3'ün tablo yapısı herkese açık olarak yayımlanmıyor. Bu rehber yalnızca açık projelerde ve forumlarda gerçekten kullanılmış adlardan oluşuyor:

- **43 tablo ve 359 alan** (alanların yüzde 48'i) lisansı açık bir projede ya da birbirinden bağımsız en az iki yerde görüldü. Bunlar işaretsizdir.
- **Kalan 50 tablo ve 392 alan** tek bir yerde görüldü ve `*` ile işaretlendi. Kullanmadan önce mutlaka kontrol edin.
- Muhasebe fişi, hesap planı, banka, çek, üretim ve personel tabloları **yok**, çünkü güvenilir açık kaynak bulunamadı. Tahmin yazılmadı.

Nebim V3 veritabanına erişiminiz varsa [doğrulama sorgusunu](dogrulama/README.md) çalıştırıp sonucu [düzeltme formuyla](https://github.com/denizcankelle/nebim.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) bildirebilirsiniz. İşaretlerin kalkması ve eksik tabloların eklenmesi buna bağlı.

## Modüller

| Modül | Tablo sayısı | İşaretsiz |
|---|---|---|
| [Cari Hesap](moduller/01-cari-hesap.md) | 11 | 8 |
| [Ürün ve Varyant](moduller/02-urun.md) | 15 | 10 |
| [Fiyat](moduller/03-fiyat.md) | 3 | 2 |
| [Sipariş](moduller/04-siparis.md) | 11 | 3 |
| [Sevkiyat ve Dahili İşlemler](moduller/05-sevkiyat.md) | 8 | 7 |
| [Fatura](moduller/06-fatura.md) | 9 | 3 |
| [Stok ve Depo](moduller/07-stok-ve-depo.md) | 4 | 4 |
| [Tahsilat ve Cari Hareket](moduller/08-tahsilat-ve-cari-hareket.md) | 20 | 0 |
| [Genel Tanımlar ve Sistem](moduller/09-genel.md) | 12 | 6 |

Her tabloda doğrulanabilen alanlar bulunur, alanların tamamı değil.

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/nebim.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, adlandırma düzeni ve kod listeleri](nebim/tablolar.md)
- [Hazır raporlar](nebim/raporlar/README.md): stok, açık siparişler, aylık satış, en çok satanlar, hareketsiz stok, mağaza satışı, bekleyen transferler
- [Tablo ilişki şeması](nebim/iliski-semasi.md)
- [Sık yapılan hatalar](nebim/sik-yapilan-hatalar.md): varyant anahtarı, dil, iade, süreç kodu, döviz satırları
- [Kendi veritabanınızla doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Başka programlar: [Logo Tiger](https://github.com/denizcankelle/tiger.tablo.rehberi), [Logo Netsis](https://github.com/denizcankelle/netsis.tablo.rehberi), [SAP S/4HANA](https://github.com/denizcankelle/sap.hana.tablo.rehberi)

Programlarda birlikte arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

## Okuma notları

- Sonunda `*` olan tablo, alan veya kod tek bir kaynakta görüldü.
- Tipler ve uzunluklar veritabanından okunmadı. Açık projelerdeki değişken tanımlarından, aynı adlı alanların tümüne uygulanarak alındı; gerçek uzunluk farklı olabilir. Bilinmeyenlerde `-` yazar.
- Birincil anahtarlar doğrulanamadığı için ayrı satır olarak yazılmadı. Kaydı hangi alanların tanımladığı bilinen tablolarda notta belirtildi.
- `cdUser` ve `bsReportQuery` ortak `NebimV3Master` veritabanında, diğer tablolar şirket veritabanındadır.
- `AllInvoices`, `AllOrders` ve `ItemInventory` tablo değil görünümdür (view).
- `ItemAttribute('TR')` gibi dil parametresi alan hazır işlevler de vardır; rehbere alınmadı.
- Örnek sorgular yalnızca okuma yapar.
- Nebim Winner farklı bir programdır, tabloları bu rehberdekilere benzemez.

## Kaynaklar

İşaretsiz tablo ve alan adlarının çoğu şu açık lisanslı projelere dayanır. Açıklamalar bu rehber için Türkçe yazıldı, kaynaklardan metin ya da kod alınmadı.

- [Sem-h/nebim-v3-magaza-transfer](https://github.com/Sem-h/nebim-v3-magaza-transfer), MIT: sipariş, sevkiyat, stok, depo ve transfer alanları, değişken tipleri
- [Aytacinel/PythonDashboard](https://github.com/Aytacinel/PythonDashboard), MIT: fatura alanları
- [cemyeten/nebim-v3-integrator-docs](https://github.com/cemyeten/nebim-v3-integrator-docs), MIT: süreç kodları, cari ve madde tipleri
- [berkayakcay/NebimV3-Printer-Listener](https://github.com/berkayakcay/NebimV3-Printer-Listener), GPL-3.0: yalnızca sipariş numarası alanının varlığı
- [tunr-dev/tunr](https://github.com/tunr-dev/tunr), Apache 2.0: yalnızca karşılaştırma; aynı kaynaklardan derlendiği için ayrı kaynak sayılmadı

Bunların dışında, lisansı belirtilmemiş herkese açık depolar ve ÇözümPark, R10 gibi forumlardaki sorgular bir adın var olup olmadığını görmek için kullanıldı. `*` işaretli adların çoğu yalnızca bu tür yerlerde görüldü; ad, kod değeri ve bağlantı bilgisi dışında içerik alınmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/nebim.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın; Nebim dokümanından metin kopyalamayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır. Değişikliği [DEGISIKLIKLER.md](DEGISIKLIKLER.md) dosyasına yazın.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

Nebim ve Nebim V3, Nebim Neyir Bilgisayar Sanayii ve Hizmetleri A.Ş.'nin markalarıdır. Bu proje şirketle bağlantılı değildir.
