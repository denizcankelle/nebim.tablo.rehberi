# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

`*` işaretli bilgiler tek bir kaynakta görüldü; kendi veritabanınızda kontrol edin.

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri, tedarikçi, mağaza kartı | [`cdCurrAcc`](../moduller/01-cari-hesap.md#cdcurracc), adı [`cdCurrAccDesc`](../moduller/01-cari-hesap.md#cdcurraccdesc) |
| Adres, telefon, e-posta | [`prCurrAccPostalAddress`](../moduller/01-cari-hesap.md#prcurraccpostaladdress), [`prCurrAccCommunication`](../moduller/01-cari-hesap.md#prcurracccommunication) |
| Ürün kartı ve adı | [`cdItem`](../moduller/02-urun.md#cditem), [`cdItemDesc`](../moduller/02-urun.md#cditemdesc) |
| Renk ve beden varyantı | [`prItemVariant`](../moduller/02-urun.md#pritemvariant), [`cdColorDesc`](../moduller/02-urun.md#cdcolordesc), [`cdItemDim1`](../moduller/02-urun.md#cditemdim1) * |
| Barkod | [`prItemBarcode`](../moduller/02-urun.md#pritembarcode) |
| Marka, sezon gibi ürün özellikleri | [`prItemAttribute`](../moduller/02-urun.md#pritemattribute), [`cdItemAttributeDesc`](../moduller/02-urun.md#cditemattributedesc) |
| Temel fiyat ve fiyat listesi | [`prItemBasePrice`](../moduller/03-fiyat.md#pritembaseprice) *, [`trPriceListLine`](../moduller/03-fiyat.md#trpricelistline) |
| Sipariş | [`trOrderHeader`](../moduller/04-siparis.md#trorderheader), [`trOrderLine`](../moduller/04-siparis.md#trorderline) |
| Açık sipariş miktarı | [`stOrder`](../moduller/04-siparis.md#storder) |
| İrsaliye ve mağazaya transfer | [`trShipmentHeader`](../moduller/05-sevkiyat.md#trshipmentheader), [`trShipmentLine`](../moduller/05-sevkiyat.md#trshipmentline) |
| Ofis depoları arası transfer, sayım | [`trInnerHeader`](../moduller/05-sevkiyat.md#trinnerheader), [`trInnerLine`](../moduller/05-sevkiyat.md#trinnerline) |
| Fatura | [`trInvoiceHeader`](../moduller/06-fatura.md#trinvoiceheader), [`trInvoiceLine`](../moduller/06-fatura.md#trinvoiceline) |
| Fatura net tutarı | [`AllInvoices`](../moduller/06-fatura.md#allinvoices) görünümü |
| Stok hareketi | [`trStock`](../moduller/07-stok-ve-depo.md#trstock) |
| Bugünkü stok | [`ItemInventory`](../moduller/07-stok-ve-depo.md#iteminventory) |
| Depo ve ofis | [`cdWarehouse`](../moduller/07-stok-ve-depo.md#cdwarehouse), [`cdOffice`](../moduller/08-genel.md#cdoffice) |
| Onaylanan transferdeki eksik ve fazla | [`rpTransferApproved`](../moduller/05-sevkiyat.md#rptransferapproved) |
| Cari hareket ve ödeme | [`trCurrAccBook`](../moduller/09-tahsilat-ve-cari-hareket.md#trcurraccbook) *, [`trPaymentHeader`](../moduller/09-tahsilat-ve-cari-hareket.md#trpaymentheader) * |
| Perakende müşterinin borcu ve taksitleri | [`RetailCustomerTransactions`](../moduller/01-cari-hesap.md#retailcustomertransactions) *, [`RetailInstallments`](../moduller/01-cari-hesap.md#retailinstallments) * |
| Toptan cari bakiyesi | [Hazır işlevler ve yordamlar](#hazır-işlevler-ve-yordamlar) * |

## Adlandırma düzeni

Tablo adının ilk iki harfi ne tuttuğunu söyler. Aşağıdaki açıklamalar bu rehberdeki tabloların içeriğinden çıkarıldı, Nebim'in resmî tanımı değildir.

| Önek | Ne tutar | Örnek |
|---|---|---|
| `cd` | Kart ve kod tanımları | `cdCurrAcc`, `cdItem`, `cdWarehouse` |
| `cd…Desc` | Tanımın adı, her dil için ayrı satır | `cdItemDesc`, `cdColorDesc` |
| `bs` | Programla gelen sabit kodlar | `bsReportQuery` |
| `df` | Öndeğerler ve varsayılan yapılar | `dfGlobalFolder` |
| `pr` | Karta bağlı ayrıntılar | `prItemBarcode`, `prCurrAccPostalAddress` |
| `tr` | Hareketler (fişler) | `trOrderHeader`, `trStock` |
| `tp` | Fişe eklenen bilgiler | `tpShipmentHeaderExtension` |
| `st` | Nebim'in güncel tuttuğu bekleyen miktarlar | `stOrder`, `stReserve` |
| `sr` | Numara sayaçları | `srRefNumberProcessFlow` |
| `rp` | Rapor için saklanan ayrıntılar | `rpTransferApproved` |

`au` ve `zp` önekli tabloların da bulunduğu biliniyor, içerikleri doğrulanamadı. `zt` ile başlayanlar çoğunlukla firmaya özel eklenmiş tablolardır, başka bir Nebim veritabanında bulunmaz.

`AllInvoices`, `ItemInventory`, `ProductAttributes` gibi öneksiz adlar tablo değil görünümdür (view).

## Başlık, satır ve kimlikler

- Fişler iki tablodadır: başlık `…Header`, satır `…Line`. Satır başlığa `…HeaderID` alanıyla bağlanır.
- `…HeaderID` ve `…LineID` alanları `uniqueidentifier` tipindedir (GUID). Sıralama ya da "en son kayıt" için kullanılmaz; tarih ve fiş numarası kullanın.
- Ekranda görünen numara ayrı alandadır: `OrderNumber`, `ShippingNumber`, `InvoiceNumber`, `InnerNumber`.
- Belgeler birbirine satır düzeyinde bağlanır: `trShipmentLine.OrderLineID` ve `trInvoiceLine.OrderLineID` * sipariş satırını gösterir.
- Faturanın belge, yerel ve şirket para birimindeki tutarları `AllInvoices` görünümünde `Doc_`, `Loc_` ve `Com_` önekli alanlardadır.

Fiş numarası dört parçadır: `şirket-süreç-aşama-numara`. `1-WS-7-71` numarası, 1 numaralı şirketin 71 sıra numaralı toptan satış faturasıdır.

| Aşama (`ProcessFlowCode`) | Anlamı |
|---|---|
| 2 | Sipariş |
| 6 | Sevkiyat |
| 7 | Fatura |

## Varyant anahtarı

Bir ürünün belirli renk ve bedenini tek bir numara değil, altı alan birlikte gösterir: `ItemTypeCode`, `ItemCode`, `ColorCode`, `ItemDim1Code`, `ItemDim2Code`, `ItemDim3Code`. Kullanılmayan alanlar `NULL` değil boş metindir. Stok, barkod, sipariş, irsaliye ve fatura satırları bu anahtarla birleşir.

## Şirket, ofis, mağaza, depo

- `CompanyCode` şirkettir. Bir Nebim veritabanında birden çok şirket bulunabilir.
- `OfficeCode` ofistir, şirkete `cdOffice` üzerinden bağlanır.
- `StoreCode` mağazadır. Mağaza ayrı bir tabloda değil, `cdCurrAcc` içinde cari tipi 5 olarak durur. Mağaza dışındaki işlemlerde `StoreCode` boş metindir.
- `WarehouseCode` depodur. Deponun mağazası `cdWarehouse.CurrAccCode`, ofisi `cdWarehouse.OfficeCode` alanındadır.
- `NebimV3Master` ortak veritabanıdır: kullanıcılar ve kayıtlı sorgular (`bsReportQuery`) oradadır. Kartlar ve fişler şirket veritabanındadır.

## Kod listeleri

### Cari hesap tipi (`CurrAccTypeCode`)

| Kod | Anlamı |
|---|---|
| 1 | Tedarikçi (satıcı) |
| 3 | Toptan müşteri |
| 4 | Perakende müşteri |
| 5 | Mağaza |

Başka tipler de vardır; anlamları doğrulanamadığı için yazılmadı.

### Süreç kodları (`ProcessCode`)

| Kod | Anlamı |
|---|---|
| `R` | Perakende (peşin) satış |
| `RI` | Taksitli satış |
| `RSD` | Peşin satış, sonra teslim |
| `WS` | Toptan satış |
| `ES` | İhracat satışı |
| `CS` | Konsinye satış |
| `DS` | Bayi satışı |
| `SS` | Servis satışı |
| `EXS` | Masraf satışı |
| `BP` | Toptan alış |
| `CP` | Konsinye alış |
| `IP` | İthalat |
| `EP` | Masraf alışı |
| `S` | Mağazaya transfer |

Kendi veritabanınızda hangilerinin kullanıldığını görmek için:

```sql
SELECT ProcessCode, IsReturn, COUNT(*) AS FATURA_SAYISI, MAX(InvoiceDate) AS SON_TARIH
FROM dbo.trInvoiceHeader
GROUP BY ProcessCode, IsReturn
ORDER BY ProcessCode, IsReturn;
```

### Dahili işlem kodları (`InnerProcessCode`)

| Kod | Anlamı |
|---|---|
| `WT` | Ofis depoları arası transfer |
| `CI`, `CO` | Sayım eşitleme fişleri |

### Madde tipi (`ItemTypeCode`)

| Kod | Anlamı |
|---|---|
| 1 | Ürün |
| 4 | Masraf |
| 5 | Hizmet (servis) |

### Diğer kodlar

| Alan | Kodlar |
|---|---|
| `IsReturn` | 0 normal, 1 iade |
| `trStock.TransTypeCode` | 1 giriş, 2 çıkış |
| `trStock.ApplicationCode` | `Shipm` irsaliye satırı, `Inner` dahili işlem satırı * |
| `prCurrAccCommunication.CommunicationTypeCode` | 3 e-posta, 7 cep telefonu |
| `prItemBasePrice.BasePriceCode` | Anlamı firmanın tanımına göre değişir; sayıyı ezbere kullanmayın. |
| `LangCode` | `TR`, `EN` gibi iki harfli dil kodu |

## Hazır işlevler ve yordamlar

Nebim, adları dile göre getiren ve bakiye hesaplayan hazır SQL nesneleriyle gelir. Aşağıdakilerin çoğu tek kaynakta görüldü *; parametrelerini `sp_help` ile kontrol edin.

| Nesne | Ne yapar |
|---|---|
| `ItemAttribute('TR')` | Ürün özellik değerlerini adlarıyla verir (`ItemTypeCode`, `AttributeTypeCode`, `AttributeCode`, `AttributeDescription`) |
| `Color('TR')` | Renkleri adlarıyla verir |
| `CurrAcc('TR')` | Cari kartı adıyla birlikte verir |
| `State('TR')`, `City('TR')`, `District('TR')` | Bölge, il ve ilçe adları; adres tablosundaki kodlarla birleşir |
| `CurrAccCommunication('TR')` | Cari telefon ve e-postalarını iletişim tipinin adıyla verir |
| `ProductValidPrices(tarih, tarih)` | Verilen tarihte geçerli fiyat listesi fiyatları |
| `ItemTransferNotApprovedByDate(tarih)` | Yolda olan, onaylanmamış transfer miktarları |
| `qry_GetCurrAccDebits` | Carinin açık borç kalemleri: vade (`DueDate`), tutar ve kalan bakiye (`Loc_Balance`). Parametreler: `@CurrAccTypeCode`, `@CurrAccCode`, `@IncludeOrders`, `@CompanyCode` |
| `qry_GetCurrAccCredits` | Carinin henüz kapanmamış ödemeleri. Parametreler: `@CurrAccTypeCode`, `@CurrAccCode` |

Toptan cari bakiyesi, `qry_GetCurrAccDebits` sonucundaki kalan bakiyelerden `qry_GetCurrAccCredits` sonucundakiler çıkarılarak bulunur. Tek kaynakta görüldüğü için hazır rapor yapılmadı.

Nebim'in kendi sürüm notlarında adı geçen nesneler: `sp_ValidateItemInventory` (eksi stok denetimi; 24.10.1 sürümünden beri hareket türüne göre `_Shipment`, `_Invoice`, `_Reserve` gibi parçalara ayrıldı), `ItemInventoryForValidate` görünümü, işlem günlüğünün eski tablosu `lgV3EventLog` ve 19.4.1 sürümünden beri günlüğün tutulduğu `NebimV3EventLog` veritabanı.

## Rehberde olmayanlar

Muhasebe fişi, hesap planı, çek, kampanya, üretim ve yetki tablolarının adı ve alanları kullanılabilir bir açık kaynakta bulunamadı. Bunlar rehbere bilerek yazılmadı. Bu konularda programın beklediği alanları görmek için [Integrator modelleri](integrator-modelleri.md) sayfası yardımcı olur.

`trExchangeRateLine` (döviz kurları), `trBadDebtTransLine` (şüpheli alacaklar), `tpInvoiceDiscountOffer` ve `tpOrderDiscountOffer` (uygulanan kampanyalar) adlarıyla geçiyor, alanları doğrulanamadı.
