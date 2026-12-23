# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

`*` işaretli bilgiler tek bir kaynakta görüldü; kendi veritabanınızda kontrol edin.

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri, tedarikçi, mağaza kartı | [`cdCurrAcc`](../moduller/01-cari-hesap.md#cdcurracc), adı [`cdCurrAccDesc`](../moduller/01-cari-hesap.md#cdcurraccdesc) |
| Adres, telefon, e-posta | [`prCurrAccPostalAddress`](../moduller/01-cari-hesap.md#prcurraccpostaladdress), [`prCurrAccCommunication`](../moduller/01-cari-hesap.md#prcurracccommunication) |
| Ürün kartı ve adı | [`cdItem`](../moduller/02-urun.md#cditem), [`cdItemDesc`](../moduller/02-urun.md#cditemdesc) |
| Renk ve beden varyantı | [`prItemVariant`](../moduller/02-urun.md#pritemvariant), [`cdColorDesc`](../moduller/02-urun.md#cdcolordesc), [`cdItemDim1`](../moduller/02-urun.md#cditemdim1) |
| Barkod | [`prItemBarcode`](../moduller/02-urun.md#pritembarcode) |
| Marka, sezon gibi ürün özellikleri | [`prItemAttribute`](../moduller/02-urun.md#pritemattribute), [`cdItemAttributeDesc`](../moduller/02-urun.md#cditemattributedesc) |
| Temel fiyat ve fiyat listesi | [`prItemBasePrice`](../moduller/03-fiyat.md#pritembaseprice), [`trPriceListLine`](../moduller/03-fiyat.md#trpricelistline) |
| Sipariş | [`trOrderHeader`](../moduller/04-siparis.md#trorderheader), [`trOrderLine`](../moduller/04-siparis.md#trorderline) |
| Açık sipariş miktarı | [`stOrder`](../moduller/04-siparis.md#storder) |
| İrsaliye ve mağazaya transfer | [`trShipmentHeader`](../moduller/05-sevkiyat.md#trshipmentheader), [`trShipmentLine`](../moduller/05-sevkiyat.md#trshipmentline) |
| Ofis depoları arası transfer, sayım | [`trInnerHeader`](../moduller/05-sevkiyat.md#trinnerheader), [`trInnerLine`](../moduller/05-sevkiyat.md#trinnerline) |
| Fatura | [`trInvoiceHeader`](../moduller/06-fatura.md#trinvoiceheader), [`trInvoiceLine`](../moduller/06-fatura.md#trinvoiceline) |
| Fatura net tutarı | [`trInvoiceLineCurrency`](../moduller/06-fatura.md#trinvoicelinecurrency) * |
| Stok hareketi | [`trStock`](../moduller/07-stok-ve-depo.md#trstock) |
| Bugünkü stok | [`ItemInventory`](../moduller/07-stok-ve-depo.md#iteminventory) |
| Depo ve ofis | [`cdWarehouse`](../moduller/07-stok-ve-depo.md#cdwarehouse), [`cdOffice`](../moduller/09-genel.md#cdoffice) |
| Cari hareket (ekstre) | [`trCurrAccBook`](../moduller/08-tahsilat-ve-cari-hareket.md#trcurraccbook) *, [`trCurrAccBookCurrency`](../moduller/08-tahsilat-ve-cari-hareket.md#trcurraccbookcurrency) * |
| Fatura tahsilatı | [`trPaymentHeader`](../moduller/08-tahsilat-ve-cari-hareket.md#trpaymentheader) *, [`trPaymentLine`](../moduller/08-tahsilat-ve-cari-hareket.md#trpaymentline) * |

## Adlandırma düzeni

Tablo adının ilk iki harfi ne tuttuğunu söyler. Aşağıdaki açıklamalar bu rehberdeki tabloların içeriğinden çıkarıldı, Nebim'in resmî tanımı değildir.

| Önek | Ne tutar | Örnek |
|---|---|---|
| `cd` | Kart ve kod tanımları | `cdCurrAcc`, `cdItem`, `cdWarehouse` |
| `cd…Desc`, `bs…Desc` | Tanımın adı, her dil için ayrı satır | `cdItemDesc`, `bsProcessDesc` |
| `bs` | Programla gelen sabit kodlar | `bsPaymentTypeDesc`, `bsReportQuery` |
| `df` | Öndeğerler ve varsayılan yapılar | `dfProductHierarchy`, `dfGlobalFolder` |
| `pr` | Karta bağlı ayrıntılar | `prItemBarcode`, `prCurrAccPostalAddress` |
| `tr` | Hareketler (fişler) | `trOrderHeader`, `trStock` |
| `tp` | Fişe eklenen bilgiler | `tpShipmentHeaderExtension`, `tpOrderPostalAddress` |
| `st` | Nebim'in güncel tuttuğu bekleyen miktarlar | `stOrder`, `stShipment` |
| `sr` | Numara sayaçları | `srRefNumberProcessFlow` |

`au` ve `zp` önekli tabloların da bulunduğu biliniyor, içerikleri doğrulanamadı. `zt` ile başlayanlar çoğunlukla firmaya özel eklenmiş tablolardır, başka bir Nebim veritabanında bulunmaz.

`AllInvoices`, `AllOrders` ve `ItemInventory` tablo değil görünümdür (view); öneksizdir.

## Başlık, satır ve kimlikler

- Fişler iki tablodadır: başlık `…Header`, satır `…Line`. Satır başlığa `…HeaderID` alanıyla bağlanır.
- `…HeaderID` ve `…LineID` alanları `uniqueidentifier` tipindedir (GUID). Sıralama ya da "en son kayıt" için kullanılmaz; tarih ve fiş numarası kullanın.
- Ekranda görünen numara ayrı alandadır: `OrderNumber`, `ShippingNumber`, `InvoiceNumber`, `InnerNumber`.
- Belgeler birbirine satır düzeyinde bağlanır: `trShipmentLine.OrderLineID` ve `trInvoiceLine.OrderLineID` sipariş satırını, `trInvoiceLine.ShipmentLineID` * irsaliye satırını gösterir.
- Döviz tutarları, belge satırının yanındaki `…LineCurrency` tablolarındadır *. Her satır, her para birimi için bir kez bulunur.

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
- `NebimV3Master` ortak veritabanıdır: kullanıcılar (`cdUser`) ve kayıtlı sorgular (`bsReportQuery`) oradadır. Kartlar ve fişler şirket veritabanındadır.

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

Kendi veritabanınızdaki adları görmek için (`bsProcessDesc` tek kaynakta görüldü):

```sql
SELECT ProcessCode, ProcessDescription
FROM dbo.bsProcessDesc
WHERE LangCode = 'TR'
ORDER BY ProcessCode;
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
| 2 | Malzeme * |
| 4 | Masraf |
| 5 | Hizmet (servis) |

### Diğer kodlar

| Alan | Kodlar |
|---|---|
| `IsReturn` | 0 normal, 1 iade |
| `trStock.TransTypeCode` | 1 giriş, 2 çıkış |
| `trStock.ApplicationCode` | `Shipm` irsaliye satırı, `Inner` dahili işlem satırı, `Invoi` fatura satırı * |
| `prCurrAccCommunication.CommunicationTypeCode` | 3 e-posta, 7 cep telefonu, 1 telefon * |
| `trPaymentLine.PaymentTypeCode` | 1 nakit *, 2 kredi kartı *, 3 hediye kartı *, 4 havale ve EFT * |
| `prItemBasePrice.BasePriceCode` | 1 maliyet. Diğer kodların kullanımı firmaya göre değişebiliyor. |
| `LangCode` | `TR`, `EN` gibi iki harfli dil kodu |

## Adı bilinen, alanları doğrulanamayan tablolar

`trExchangeRateLine` (döviz kurları), `tpInvoiceDiscountOffer` ve `tpOrderDiscountOffer` (faturaya ve siparişe uygulanan kampanyalar) açık kaynaklarda geçiyor ama alanları görülemedi. Muhasebe fişi, hesap planı, banka, çek ve üretim tabloları için kullanılabilir açık kaynak bulunamadı. Bunlar rehbere bilerek yazılmadı.
