# Stok ve Depo Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`trStock`](#trstock) | Stok hareketleri: her giriş ve çıkış bir satırdır | 41 |
| [`ItemInventory`](#iteminventory) | Depo ve varyant bazında eldeki ve kullanılabilir stok (görünüm) | 9 |
| [`cdWarehouse`](#cdwarehouse) | Depolar | 6 |
| [`cdWarehouseDesc`](#cdwarehousedesc) | Depo adları, her dil için ayrı satır | 3 |
| [`stItemSerialNumber`](#stitemserialnumber) | Belge satırlarındaki ürün seri numaraları * | 2 |

## trStock

Stok hareketleri: her giriş ve çıkış bir satırdır

> Depodaki stok, bütün hareketlerin `SUM(In_Qty1 - Out_Qty1)` toplamıdır. Başlangıç tarihi koşulu koyarsanız stok değil o aralıktaki net hareket çıkar.

> `ApplicationID` belgenin başlığını değil satırını gösterir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `StockID` | uniqueidentifier |  | Stok hareketinin kimliği |
| `TransTypeCode` | - |  | Hareket yönü (1 giriş, 2 çıkış) |
| `ProcessCode` | - |  | Süreç kodu (R perakende satış, WS toptan satış, BP toptan alış, S mağazaya transfer gibi) |
| `InnerProcessCode` | - |  | Dahili işlem kodu (WT ofis depoları arası transfer gibi) |
| `IsReturn` | - |  | İade mi? (0 hayır, 1 evet) |
| `OperationDate` | date |  | İşlem tarihi |
| `OperationTime` | time |  | İşlem saati |
| `DocumentDate` | - |  | Belge tarihi |
| `DocumentTime` | time |  | Belge saati |
| `DocumentNumber` | - |  | Belge numarası |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin |
| `In_Qty1` | float |  | Giriş miktarı |
| `In_Qty2` | float |  | İkinci birimden giriş miktarı |
| `Out_Qty1` | float |  | Çıkış miktarı |
| `Out_Qty2` | float |  | İkinci birimden çıkış miktarı |
| `CompanyCode` | numeric | 4,0 | Şirket kodu |
| `OfficeCode` | nvarchar | 10 | Ofis kodu |
| `StoreTypeCode` | - |  | Mağazanın cari tipi (5) |
| `StoreCode` | nvarchar | 30 | Mağazanın cari kodu; mağazadan yapılmayan işlemde boş metin |
| `WarehouseCode` | nvarchar | 10 | Depo kodu |
| `FromOfficeCode` | nvarchar | 10 | Transferde karşı ofis |
| `FromStoreTypeCode` | - |  | Transferde karşı mağazanın cari tipi |
| `FromStoreCode` | nvarchar | 30 | Transferde karşı mağaza |
| `FromWarehouseCode` | nvarchar | 10 | Transferde karşı depo |
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `SubCurrAccID` | - |  | Alt cari hesap kimliği |
| `ApplicationCode` | - |  | Hareketi oluşturan belge (Shipm irsaliye, Inner dahili işlem) |
| `ApplicationID` | uniqueidentifier |  | Hareketi oluşturan belge satırının kimliği |
| `LocalCurrencyCode` | - |  | Yerel para birimi * |
| `DocCurrencyCode` | - |  | Belgenin para birimi * |
| `LineDescription` | - |  | Satır açıklaması |
| `CreatedUserName` | nvarchar | 20 | Kaydı oluşturan kullanıcı |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | Altı alanın hepsi |
| `WarehouseCode` | [`cdWarehouse`](#cdwarehouse) | WarehouseCode = WarehouseCode |
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Tip ve kod birlikte |
| `ApplicationID` | [`trShipmentLine`](05-sevkiyat.md#trshipmentline) | ApplicationID = ShipmentLineID (ApplicationCode Shipm ise) |
| `ApplicationID` | [`trInnerLine`](05-sevkiyat.md#trinnerline) | ApplicationID = InnerLineID (ApplicationCode Inner ise) |

## ItemInventory

Depo ve varyant bazında eldeki ve kullanılabilir stok (görünüm)

> Anlık stoku verir, geçmiş tarihli stok için `trStock` tablosunu kullanın.

> Süzgeçsiz sorgu bütün depoları hesaplar ve yavaştır; depo ya da ürün koşulu yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin |
| `WarehouseCode` | nvarchar | 10 | Depo kodu |
| `InventoryQty1` | float |  | Eldeki miktar |
| `AvailableInventoryQty1` | float |  | Kullanılabilir miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | Altı alanın hepsi |
| `WarehouseCode` | [`cdWarehouse`](#cdwarehouse) | WarehouseCode = WarehouseCode |

## cdWarehouse

Depolar

> Mağaza deposunu bulmak için `CurrAccTypeCode = 5` ve mağaza kodunu kullanın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WarehouseCode` | nvarchar | 10 | Depo kodu |
| `OfficeCode` | nvarchar | 10 | Ofis kodu |
| `CurrAccTypeCode` | tinyint |  | Deponun bağlı olduğu carinin tipi (mağaza deposunda 5) |
| `CurrAccCode` | nvarchar | 30 | Deponun bağlı olduğu cari (mağaza deposunda mağaza kodu) |
| `IsDefault` | - |  | Varsayılan depo mu? |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OfficeCode` | [`cdOffice`](08-genel.md#cdoffice) | OfficeCode = OfficeCode |
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Tip ve kod birlikte |

## cdWarehouseDesc

Depo adları, her dil için ayrı satır

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WarehouseCode` | nvarchar | 10 | Depo kodu |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) |
| `WarehouseDescription` | - |  | Depo adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WarehouseCode` | [`cdWarehouse`](#cdwarehouse) | WarehouseCode = WarehouseCode |

## stItemSerialNumber

Belge satırlarındaki ürün seri numaraları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ShipmentLineID` | uniqueidentifier |  | Bağlı irsaliye satırı * |
| `InvoiceLineID` | uniqueidentifier |  | Bağlı fatura satırı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ShipmentLineID` | [`trShipmentLine`](05-sevkiyat.md#trshipmentline) | ShipmentLineID = ShipmentLineID |
| `InvoiceLineID` | [`trInvoiceLine`](06-fatura.md#trinvoiceline) | InvoiceLineID = InvoiceLineID |
