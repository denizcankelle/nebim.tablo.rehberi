[English](en/README.md)

# Nebim V3 Tablo Rehberi

Nebim V3 veritabanının (SQL Server) en çok kullanılan tabloları için modüllere ayrılmış Türkçe başvuru kaynağı. 188 tablo ve 1.014 alan; açıklamaları ve ilişkileriyle burada. Ayrıca 19 tablonun adı ve ne işe yaradığı listelenir. Eski program Nebim Winner'ın 33 tablosu da ayrı bir modüldedir.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje Nebim'in resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme ve kuruluma göre değişir; kullanmadan önce kendi veritabanınızda kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/nebim.tablo.rehberi/)** (telefonda da çalışır)

## Kapsam sınırlı

Nebim V3'ün tablo yapısı herkese açık olarak yayımlanmıyor. Bu rehber yalnızca açık projelerde ve forumlarda gerçekten kullanılmış adlardan oluşuyor:

- **48 tablo ve 362 alan** lisansı açık bir projede ya da birbirinden bağımsız en az iki yerde görüldü. Bunlar işaretsizdir.
- **Kalan 140 tablo ve 652 alan** tek bir yerde görüldü ve `*` ile işaretlendi. Tahsilat ve cari hareket tablolarının tamamı böyledir. Kullanmadan önce mutlaka kontrol edin.
- V3'ün muhasebe fişi, hesap planı, çek, kampanya, üretim ve personel tabloları **yok**, çünkü kullanılabilir açık kaynak bulunamadı. Tahmin yazılmadı. Bu konularda programın beklediği bilgiler [Integrator modelleri](nebim/integrator-modelleri.md) sayfasındadır.

Nebim V3 veritabanına erişiminiz varsa [doğrulama sorgusunu](dogrulama/README.md) çalıştırıp sonucu [düzeltme formuyla](https://github.com/denizcankelle/nebim.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) bildirebilirsiniz. İşaretlerin kalkması ve eksik tabloların eklenmesi buna bağlı.

## Modüller

| Modül | Tablo sayısı | İşaretsiz |
|---|---|---|
| [Cari Hesap](moduller/01-cari-hesap.md) | 18 | 6 |
| [Ürün ve Varyant](moduller/02-urun.md) | 31 | 8 |
| [Fiyat](moduller/03-fiyat.md) | 3 | 1 |
| [Sipariş](moduller/04-siparis.md) | 13 | 3 |
| [Sevkiyat ve Dahili İşlemler](moduller/05-sevkiyat.md) | 9 | 7 |
| [Fatura](moduller/06-fatura.md) | 11 | 3 |
| [Stok ve Depo](moduller/07-stok-ve-depo.md) | 5 | 4 |
| [Genel Tanımlar ve Sistem](moduller/08-genel.md) | 13 | 6 |
| [Tahsilat ve Cari Hareket](moduller/09-tahsilat-ve-cari-hareket.md) | 25 | 0 |
| [Nebim Winner](moduller/10-nebim-winner.md) | 33 | 10 |
| [Kod ve Tanım Tabloları](moduller/11-kod-ve-tanim.md) | 46 | 0 |

Her tabloda doğrulanabilen alanlar bulunur, alanların tamamı değil.

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/nebim.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, adlandırma düzeni ve kod listeleri](nebim/tablolar.md)
- [Hazır raporlar](nebim/raporlar/README.md): stok, açık siparişler, aylık satış, en çok satanlar, hareketsiz stok, mağaza satışı, bekleyen transferler, net ciro, eksi stok, sipariş karşılama, stok devir hızı, satınalma performansı ve daha fazlası
- Nasıl yapılır? [Nebim V3 renk ve beden bazında stok sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/nebim-v3-stok-renk-beden.html)
- [Integrator modelleri](nebim/integrator-modelleri.md): dışarıdan kayıt açmak için kullanılan modeller ve alanları
- [Tablo ilişki şeması](nebim/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/nebim-v3.html))
- [Sık yapılan hatalar](nebim/sik-yapilan-hatalar.md): varyant anahtarı, dil, iade, süreç kodu, para birimi, yoldaki transfer
- [Kendi veritabanınızla doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Başka programlar: [Logo Tiger](https://github.com/denizcankelle/tiger.tablo.rehberi), [Logo Netsis](https://github.com/denizcankelle/netsis.tablo.rehberi), [SAP S/4HANA](https://github.com/denizcankelle/sap.hana.tablo.rehberi)

Programlarda birlikte arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- Sonunda `*` olan tablo, alan veya kod tek bir kaynakta görüldü. Birkaç alan yalnızca aynı belgenin Integrator modelinde görüldü; onlar da işaretlidir.
- Tipler ve uzunluklar veritabanından okunmadı. Açık projelerdeki değişken tanımlarından, aynı adlı alanların tümüne uygulanarak alındı; gerçek uzunluk farklı olabilir. Bilinmeyenlerde `-` yazar.
- Birincil anahtarlar doğrulanamadığı için ayrı satır olarak yazılmadı. Kaydı hangi alanların tanımladığı bilinen tablolarda notta belirtildi.
- `bsReportQuery` ortak `NebimV3Master` veritabanında, diğer tablolar şirket veritabanındadır.
- `AllInvoices`, `AllOrders`, `ItemInventory`, `ProductAttributes` ve `ProductColorAttributes` tablo değil görünümdür (view).
- `ItemAttribute('TR')` gibi hazır işlevler [ayrı bölümdedir](nebim/tablolar.md#hazır-işlevler-ve-yordamlar).
- Örnek sorgular yalnızca okuma yapar.
- Nebim Winner, V3'ten önceki programdır. `tb` ile başlayan tabloları [ayrı modüldedir](moduller/10-nebim-winner.md); V3 veritabanında aramayın.

## Kaynaklar

İşaretsiz tablo ve alan adlarının çoğu şu açık lisanslı projelere dayanır. Açıklamalar bu rehber için Türkçe yazıldı, kaynaklardan metin ya da kod alınmadı.

- [Sem-h/nebim-v3-magaza-transfer](https://github.com/Sem-h/nebim-v3-magaza-transfer), MIT: sipariş, sevkiyat, stok, depo ve transfer alanları, değişken tipleri
- [Aytacinel/PythonDashboard](https://github.com/Aytacinel/PythonDashboard), MIT: fatura alanları
- [cemyeten/nebim-v3-integrator-docs](https://github.com/cemyeten/nebim-v3-integrator-docs), MIT: süreç kodları, cari ve madde tipleri, Integrator modelleri
- [tunr-dev/tunr](https://github.com/tunr-dev/tunr), Apache 2.0: karşılaştırma ve üç alan için ek kanıt; kalanı aynı kaynaklardan derlendiği için ayrı sayılmadı

Birkaç nesne adı Nebim'in herkese açık sürüm notlarından alındı. Bunların dışında, lisansı belirtilmemiş herkese açık depolar ve ÇözümPark, R10 gibi forumlardaki sorgular bir adın var olup olmadığını görmek için kullanıldı. `*` işaretli adların çoğu yalnızca bu tür yerlerde görüldü; ad, kod değeri ve bağlantı bilgisi dışında içerik alınmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/nebim.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın; Nebim dokümanından metin kopyalamayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır. Değişikliği [DEGISIKLIKLER.md](DEGISIKLIKLER.md) dosyasına yazın.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

Nebim ve Nebim V3, Nebim Neyir Bilgisayar Sanayii ve Hizmetleri A.Ş.'nin markalarıdır. Bu proje şirketle bağlantılı değildir.
