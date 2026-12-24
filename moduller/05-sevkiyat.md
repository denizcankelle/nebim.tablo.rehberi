# Sevkiyat ve Dahili İşlemler Modülü

[← Ana sayfa](../README.md) · 9 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`trShipmentHeader`](#trshipmentheader) | İrsaliye (sevkiyat) başlıkları | 40 |
| [`trShipmentLine`](#trshipmentline) | İrsaliye satırları | 28 |
| [`tpShipmentHeaderExtension`](#tpshipmentheaderextension) | İrsaliye başlığının e-irsaliye ve ek bilgileri | 7 |
| [`rpTransferApproved`](#rptransferapproved) | Onaylanan transferlerin satır ayrıntıları (eksik ve fazla dahil) | 23 |
| [`trInnerHeader`](#trinnerheader) | Dahili işlem fişleri: ofis depoları arası transfer, sayım gibi | 18 |
| [`trInnerLine`](#trinnerline) | Dahili işlem satırları | 11 |
| [`stShipment`](#stshipment) | Açık irsaliye satırlarının bekleyen miktarları | 2 |
| [`cdDeliveryCompanyDesc`](#cddeliverycompanydesc) | Kargo firması adları * | 3 |
| [`tpShipmentReturn`](#tpshipmentreturn) | İade irsaliyesi satırının asıl irsaliye satırıyla bağı * | 0 |

## trShipmentHeader

İrsaliye (sevkiyat) başlıkları

> Mağazalar arası transfer burada tutulur: `ProcessCode` `S`, `StoreCode` gönderen mağaza, `CurrAccCode` alan mağazadır. `IsTransferApproved` 0 ise mal yoldadır.

> Transfer irsaliyelerini satış sevkiyatıyla karıştırmamak için `ProcessCode` koşulu yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ShipmentHeaderID` | uniqueidentifier |  | Sevkiyat başlığının kimliği |
| `ShippingNumber` | nvarchar | 30 | İrsaliyenin Nebim numarası |
| `ShippingDate` | date |  | Sevk tarihi |
| `ShippingTime` | time |  | Sevk saati |
| `OperationDate` | date |  | İşlem tarihi |
| `OperationTime` | time |  | İşlem saati |
| `ProcessCode` | - |  | Süreç kodu (R perakende satış, WS toptan satış, BP toptan alış, S mağazaya transfer gibi) |
| `IsReturn` | - |  | İade mi? (0 hayır, 1 evet) |
| `Series` | - |  | Belge serisi |
| `SeriesNumber` | - |  | Belgenin seri içindeki numarası |
| `Description` | - |  | Fiş açıklaması |
| `InternalDescription` | - |  | Şirket içi açıklama |
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `SubCurrAccID` | - |  | Alt cari hesap kimliği |
| `ContactID` | uniqueidentifier |  | Cariye bağlı kişinin kimliği |
| `ShippingPostalAddressID` | uniqueidentifier |  | Teslimat adresinin kimliği |
| `BillingPostalAddressID` | uniqueidentifier |  | Fatura adresinin kimliği |
| `CompanyCode` | numeric | 4,0 | Şirket kodu |
| `OfficeCode` | nvarchar | 10 | Ofis kodu |
| `StoreTypeCode` | - |  | Mağazanın cari tipi (5) |
| `StoreCode` | nvarchar | 30 | Mağazanın cari kodu; mağazadan yapılmayan işlemde boş metin |
| `WarehouseCode` | nvarchar | 10 | Depo kodu |
| `ToWarehouseCode` | nvarchar | 10 | Transferde malın gittiği depo |
| `IsOrderBase` | - |  | Siparişe bağlı mı? |
| `IsTransferApproved` | bit |  | Transferi alan taraf onayladı mı? |
| `TransferApprovedDate` | date |  | Transfer onay tarihi |
| `IsCompleted` | bit |  | Fiş tamamlandı mı? |
| `IsPrinted` | - |  | Fiş basıldı mı? |
| `IsLocked` | - |  | Fiş kilitli mi? |
| `IsPostingJournal` | - |  | Muhasebeleşti mi? |
| `JournalDate` | date |  | Muhasebe tarihi |
| `LogisticsCompanyBOL` | - |  | Kargo firmasının taşıma belgesi numarası |
| `CustomerASNNumber` | - |  | Müşterinin ön sevk bildirim numarası |
| `ApplicationCode` | - |  | Kaydı oluşturan belgenin türü |
| `ApplicationID` | uniqueidentifier |  | Kaydı oluşturan belgenin kimliği |
| `CreatedUserName` | nvarchar | 20 | Kaydı oluşturan kullanıcı |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Tip ve kod birlikte |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ToWarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | ToWarehouseCode = WarehouseCode |
| `ShippingPostalAddressID` | [`prCurrAccPostalAddress`](01-cari-hesap.md#prcurraccpostaladdress) | ShippingPostalAddressID = PostalAddressID |

## trShipmentLine

İrsaliye satırları

> `OrderLineID` boş olabilir; siparişsiz irsaliyeler için `LEFT JOIN` kullanın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ShipmentLineID` | uniqueidentifier |  | Sevkiyat satırının kimliği |
| `ShipmentHeaderID` | uniqueidentifier |  | Sevkiyat başlığının kimliği |
| `SortOrder` | - |  | Sıra numarası |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin |
| `Qty1` | float |  | Miktar (birinci birim) |
| `Qty2` | float |  | İkinci birimden miktar |
| `UsedBarcode` | nvarchar | 30 | İşlemde okutulan barkod |
| `LineDescription` | - |  | Satır açıklaması |
| `Price` | - |  | Birim fiyat * |
| `PriceCurrencyCode` | - |  | Fiyatın para birimi * |
| `OrderLineID` | uniqueidentifier |  | Bağlı sipariş satırı |
| `ReserveLineID` | - |  | Bağlı rezervasyon satırı |
| `DispOrderLineID` | - |  | Bağlı sevk emri satırı |
| `PickingLineID` | - |  | Bağlı toplama satırı |
| `OrderAsnLineID` | - |  | Bağlı ön sevk bildirimi satırı |
| `PriceListLineID` | - |  | Fiyatın alındığı fiyat listesi satırı |
| `IsInvoiced` | - |  | Faturalandı mı? |
| `SupportRequestHeaderID` | - |  | Servis destek formunun kimliği |
| `OrderDeliveryDate` | date |  | Siparişteki teslim tarihi |
| `CreatedUserName` | nvarchar | 20 | Kaydı oluşturan kullanıcı |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ShipmentHeaderID` | [`trShipmentHeader`](#trshipmentheader) | ShipmentHeaderID = ShipmentHeaderID |
| `OrderLineID` | [`trOrderLine`](04-siparis.md#trorderline) | OrderLineID = OrderLineID |
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | Altı alanın hepsi |

## tpShipmentHeaderExtension

İrsaliye başlığının e-irsaliye ve ek bilgileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ShipmentHeaderID` | uniqueidentifier |  | Sevkiyat başlığının kimliği |
| `EShipmentNumber` | - |  | E-irsaliye numarası |
| `EShipmentStatusCode` | - |  | E-irsaliye durumu |
| `MainEShipmentNumber` | - |  | Ana e-irsaliyenin numarası |
| `MainShipmentHeaderID` | - |  | Ana irsaliyenin kimliği |
| `ERAApplicationCode` | - |  | Nebim ERA kaynak uygulama kodu |
| `ERAApplicationID` | - |  | Nebim ERA kaynak kaydının kimliği |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ShipmentHeaderID` | [`trShipmentHeader`](#trshipmentheader) | ShipmentHeaderID = ShipmentHeaderID |

## rpTransferApproved

Onaylanan transferlerin satır ayrıntıları (eksik ve fazla dahil)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransferApprovedID` | uniqueidentifier |  | Onay kaydının kimliği |
| `ApplicationCode` | - |  | Belge türü (Shipm: irsaliye) |
| `ApplicationID` | uniqueidentifier |  | Belge başlığının kimliği |
| `ApplicationLineID` | uniqueidentifier |  | Belge satırının kimliği |
| `ProcessCode` | - |  | Süreç kodu (R perakende satış, WS toptan satış, BP toptan alış, S mağazaya transfer gibi) |
| `InnerProcessCode` | - |  | Dahili işlem kodu (WT ofis depoları arası transfer gibi) |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin |
| `UsedBarcode` | nvarchar | 30 | İşlemde okutulan barkod |
| `LotBarcode` | - |  | Lot barkodu |
| `SerialNumber` | - |  | Seri numarası |
| `BatchCode` | - |  | Parti kodu |
| `SectionCode` | - |  | Depo bölümü kodu |
| `MissingStock` | - |  | Eksik gelen miktar |
| `OverStock` | - |  | Fazla gelen miktar |
| `CreatedUserName` | nvarchar | 20 | Kaydı oluşturan kullanıcı |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ApplicationID` | [`trShipmentHeader`](#trshipmentheader) | ApplicationID = ShipmentHeaderID (ApplicationCode Shipm ise) |
| `ApplicationLineID` | [`trShipmentLine`](#trshipmentline) | ApplicationLineID = ShipmentLineID |

## trInnerHeader

Dahili işlem fişleri: ofis depoları arası transfer, sayım gibi

> Depolar arası mal hareketi iki yerde olabilir: ofis depoları arası transfer bu tablodadır, mağazaya transfer ise `trShipmentHeader` tablosundadır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InnerHeaderID` | uniqueidentifier |  | Dahili işlem başlığının kimliği |
| `InnerNumber` | - |  | Fiş numarası |
| `InnerProcessCode` | - |  | Dahili işlem kodu (WT ofis depoları arası transfer gibi) |
| `TransTypeCode` | - |  | Hareket yönü (1 giriş, 2 çıkış) * |
| `OperationDate` | date |  | İşlem tarihi |
| `CompanyCode` | numeric | 4,0 | Şirket kodu |
| `OfficeCode` | nvarchar | 10 | Ofis kodu |
| `StoreCode` | nvarchar | 30 | Mağazanın cari kodu; mağazadan yapılmayan işlemde boş metin |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `WarehouseCode` | nvarchar | 10 | Depo kodu |
| `ToOfficeCode` | - |  | Malın gittiği ofis |
| `ToWarehouseCode` | nvarchar | 10 | Transferde malın gittiği depo * |
| `Description` | - |  | Fiş açıklaması * |
| `IsCompleted` | bit |  | Fiş tamamlandı mı? |
| `IsTransferApproved` | bit |  | Transferi alan taraf onayladı mı? |
| `ApplicationCode` | - |  | Kaydı oluşturan belgenin türü * |
| `ApplicationID` | uniqueidentifier |  | Kaydı oluşturan belgenin kimliği * |
| `OperationTime` | time |  | İşlem saati * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ToWarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | ToWarehouseCode = WarehouseCode |
| `OfficeCode` | [`cdOffice`](08-genel.md#cdoffice) | OfficeCode = OfficeCode |

## trInnerLine

Dahili işlem satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InnerLineID` | uniqueidentifier |  | Dahili işlem satırının kimliği * |
| `InnerHeaderID` | uniqueidentifier |  | Dahili işlem başlığının kimliği * |
| `SortOrder` | - |  | Sıra numarası * |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin * |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin * |
| `Qty1` | float |  | Miktar (birinci birim) |
| `Qty2` | float |  | İkinci birimden miktar * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InnerHeaderID` | [`trInnerHeader`](#trinnerheader) | InnerHeaderID = InnerHeaderID |
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | Altı alanın hepsi |

## stShipment

Açık irsaliye satırlarının bekleyen miktarları

> Nebim bu tabloyu kendi tetikleyicileriyle günceller; elle değiştirmeyin.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ShipmentLineID` | uniqueidentifier |  | Sevkiyat satırının kimliği * |
| `Qty1` | float |  | Bekleyen miktar * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ShipmentLineID` | [`trShipmentLine`](#trshipmentline) | ShipmentLineID = ShipmentLineID |

## cdDeliveryCompanyDesc

Kargo firması adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DeliveryCompanyCode` | - |  | Kargo firması kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `DeliveryCompanyDescription` | - |  | Kargo firması adı * |

## tpShipmentReturn

İade irsaliyesi satırının asıl irsaliye satırıyla bağı *
