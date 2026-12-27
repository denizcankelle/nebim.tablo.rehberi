# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Depo stoğu](01-depo-stogu.sql) | Ürün, renk ve beden bazında, istenen tarihteki stok |
| [Eldeki ve kullanılabilir stok](02-kullanilabilir-stok.sql) | Bir deponun bugünkü stoğu, ayrılmış miktarı ve barkodu |
| [Açık siparişler](03-acik-siparisler.sql) | Sevk edilmemiş kalan miktar ve teslim gecikmesi |
| [Aylık satış](04-aylik-satis.sql) | Ay bazında satış, iade ve net satış |
| [En çok satan ürünler](05-en-cok-satan-urunler.sql) | İadeler düşülmüş miktara göre ilk 50 ürün |
| [Hareketsiz stok](06-hareketsiz-stok.sql) | Uzun süredir satılmayan ürün ve renkler |
| [Mağaza satışı ve iade oranı](07-magaza-satis-ve-iade.sql) | Mağaza bazında satış, iade yüzdesi ve net tutar |
| [Onay bekleyen transferler](08-onay-bekleyen-transferler.sql) | Yolda olan, alan mağazanın henüz kabul etmediği mal |
| [Aylık net ciro](09-net-ciro.sql) | İskontolar düşülmüş satış, iade ve net tutar, para birimi bazında |
| [Eksi stoklar](10-eksi-stoklar.sql) | Sıfırın altına düşen ürün, renk ve bedenler |
| [Barkodsuz varyantlar](11-barkodsuz-varyantlar.sql) | Barkodu olmadığı için okutulamayan renk ve bedenler |
| [Sipariş karşılama oranı](12-siparis-karsilama.sql) | Ay bazında sipariş, iptal, sevk miktarı ve yüzde |
| [Transfer farkları](13-transfer-farklari.sql) | Onaylanan transferlerde eksik ve fazla gelen ürünler |
| [Winner: depo stoğu](14-winner-depo-stogu.sql) | Nebim Winner'da depo ve stok kartı bazında, istenen tarihteki stok |
| [Winner: mağaza cirosu](15-winner-magaza-cirosu.sql) | Nebim Winner'da mağaza ve ay bazında satış, iade ve net ciro |
| [Winner: mizan](16-winner-mizan.sql) | Nebim Winner'da hesap bazında borç, alacak ve bakiye |
| [Stok devir hızı](17-stok-devir-hizi.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](18-satinalma-performansi.sql) | Satıcı bazında zamanında teslim, gecikme ve karşılama oranı |
| [Açık satınalma siparişleri](19-acik-satinalma-siparisleri.sql) | Satıcıdan gelmemiş kalan miktar ve gecikme |
| [Satış elemanı cirosu](20-satis-elemani-cirosu.sql) | Satış elemanı bazında satış, iade ve net tutar |
| [Saatlik satış yoğunluğu](21-saatlik-satis.sql) | Mağaza ve saat bazında fiş sayısı ve tutar |
| [Barkod sorgulama](22-barkod-sorgulama.sql) | Barkoddan ürün, renk, beden ve depo bazında stok |

## Neden cari yaşlandırma ve mizan yok?

V3 raporlarında yalnızca işaretsiz, yani doğrulanmış tablo ve alanlar kullanıldı. Cari hareket tabloları tek bir kaynakta görüldüğü için işaretlidir, V3'ün muhasebe fişi tabloları ise hiç bulunamadı. Yanlış bakiye gösteren bir rapor, hiç rapor olmamasından kötüdür. Bu tabloları biliyorsanız [düzeltme formundan](https://github.com/denizcankelle/nebim.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) yazın, raporlar eklensin.

## Çalıştırmadan önce

- Sorgular **SQL Server (T-SQL)** içindir. Şirketinizin Nebim V3 veritabanında çalıştırın, `NebimV3Master` içinde değil. Adı Winner ile başlayanlar yalnızca Nebim Winner veritabanında çalışır; kullandıkları bazı alanlar tek kaynakta görüldü.
- Tarih, depo ve süreç değerlerini her sorgunun başındaki `P` bölümünden değiştirin.
- `R` ve `WS` dışındaki satış süreçlerini (ihracat, konsinye, taksitli gibi) kullanıyorsanız `ProcessCode` listesine ekleyin. Kodlar [ayrı sayfadadır](../tablolar.md#süreç-kodları-processcode).
- 4, 5 ve 7 numaralı raporlarda tutar `Qty1 * Price` çarpımıdır: iskontolar düşülmez, farklı para birimleri çevrilmez. İskontolu ciro için 9 numaralı raporu kullanın.
- Yoğun saatlerde büyük tarih aralığı seçmeyin, mağaza kasaları aynı tablolara yazar.
- Sorgular yalnızca okuma yapar.
- Sorgular gerçek bir Nebim veritabanında değil, uydurma örnek veriyle DuckDB üzerinde sınandı. Sonuçları Nebim'in kendi raporlarıyla karşılaştırmadan kullanmayın.
