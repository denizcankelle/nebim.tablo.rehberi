# Genel Tanımlar ve Sistem Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`cdOffice`](#cdoffice) | Ofisler; her ofis bir şirkete bağlıdır | 2 |
| [`cdOfficeDesc`](#cdofficedesc) | Ofis adları, her dil için ayrı satır | 3 |
| [`cdWorkplace`](#cdworkplace) | İşyerleri * | 1 |
| [`cdWorkplaceDesc`](#cdworkplacedesc) | İşyeri adları * | 3 |
| [`srRefNumberProcessFlow`](#srrefnumberprocessflow) | Fiş numarası sayaçları: şirket, süreç ve aşama bazında son numara | 4 |
| [`bsReportQuery`](#bsreportquery) | Entegratörün RunQuery ile çalıştırdığı kayıtlı sorgular | 10 |
| [`dfGlobalFolder`](#dfglobalfolder) | Dosya klasörlerinin öndeğerleri (ürün resmi klasörü gibi) * | 2 |
| [`cdDataLanguage`](#cddatalanguage) | Kullanılan veri dilleri * | 3 |
| [`bsProcessDesc`](#bsprocessdesc) | Süreç kodlarının adları * | 3 |
| [`bsInnerProcessDesc`](#bsinnerprocessdesc) | Dahili işlem kodlarının adları * | 3 |
| [`cdUser`](#cduser) | Nebim kullanıcıları * | 4 |
| [`AllOrders`](#allorders) | Sipariş başlığı, satırı ve tutarını birleştiren görünüm (view) * | 17 |
| [`srSerialNumber`](#srserialnumber) | Belge seri numarası sayaçları * | 8 |
| [`lgV3EventLog`](#lgv3eventlog) | Olay günlüğü; 19.4.1 sürümünden sonra ayrı `NebimV3EventLog` veritabanında tutulur * | - |

## cdOffice

Ofisler; her ofis bir şirkete bağlıdır

> Fişin şirketini bulmak için depo ya da ofis üzerinden bu tabloya gidilir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OfficeCode` | nvarchar | 10 | Ofis kodu |
| `CompanyCode` | numeric | 4,0 | Şirket kodu |

## cdOfficeDesc

Ofis adları, her dil için ayrı satır

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OfficeCode` | nvarchar | 10 | Ofis kodu |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `OfficeDescription` | - |  | Ofis adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OfficeCode` | [`cdOffice`](#cdoffice) | OfficeCode = OfficeCode |

## cdWorkplace

İşyerleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WorkplaceCode` | - |  | İşyeri kodu * |

## cdWorkplaceDesc

İşyeri adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WorkplaceCode` | - |  | İşyeri kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `WorkplaceDescription` | - |  | İşyeri adı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WorkplaceCode` | [`cdWorkplace`](#cdworkplace) | WorkplaceCode = WorkplaceCode |

## srRefNumberProcessFlow

Fiş numarası sayaçları: şirket, süreç ve aşama bazında son numara

> Fiş numarası `şirket-süreç-aşama-numara` biçimindedir; örneğin `1-WS-7-71` toptan satış faturasıdır.

> Sayacı elle değiştirmek mükerrer numaraya yol açar.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CompanyCode` | numeric | 4,0 | Şirket kodu |
| `ProcessCode` | - |  | Süreç kodu (R perakende satış, WS toptan satış, BP toptan alış, S mağazaya transfer gibi) |
| `ProcessFlowCode` | - |  | Süreç aşaması (2 sipariş, 6 sevkiyat, 7 fatura) |
| `LastNumber` | numeric | 19,0 | Kullanılan son numara |

## bsReportQuery

Entegratörün RunQuery ile çalıştırdığı kayıtlı sorgular

> Şirket veritabanında değil, ortak `NebimV3Master` veritabanındadır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QueryName` | - |  | Sorgunun adı |
| `QueryText` | - |  | Sorgunun SQL metni |
| `ReportName` | - |  | Rapor adı |
| `ReportFileName` | - |  | Rapor dosyası |
| `DefaultFilterCols` | - |  | Varsayılan süzgeç alanları |
| `NotBeFilteredFields` | - |  | Süzülemeyen alanlar |
| `ParameteredFields` | - |  | Parametreli alanlar |
| `IsDefault` | - |  | Varsayılan sorgu mu? |
| `IsPivotAvailable` | - |  | Pivot kullanılabilir mi? |
| `CanReportOtherCompanies` | - |  | Başka şirketlerin verisini raporlayabilir mi? |

## dfGlobalFolder

Dosya klasörlerinin öndeğerleri (ürün resmi klasörü gibi) *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GlobalDefaultCode` | - |  | Genel öndeğer kaydı (1) * |
| `FolderCode` | - |  | Klasör türü (ProductPhotoPath: ürün resimleri) * |

## cdDataLanguage

Kullanılan veri dilleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataLanguageCode` | - |  | Dil kodu * |
| `IsRequired` | - |  | Zorunlu mu? * |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) * |

## bsProcessDesc

Süreç kodlarının adları *

> Fişlerdeki `ProcessCode` değerlerinin kendi veritabanınızdaki anlamını buradan okuyun.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProcessCode` | - |  | Süreç kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `ProcessDescription` | - |  | Sürecin adı * |

## bsInnerProcessDesc

Dahili işlem kodlarının adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InnerProcessCode` | - |  | Dahili işlem kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `InnerProcessDescription` | - |  | Dahili işlemin adı * |

## cdUser

Nebim kullanıcıları

> Şirket veritabanında değil, ortak `NebimV3Master` veritabanındadır.

> Fişlerdeki `CreatedUserName` alanı kullanıcı grubu ile kullanıcı adının birleşimidir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UserGroupCode` | - |  | Kullanıcı grubu * |
| `UserName` | - |  | Kullanıcı adı * |
| `FirstName` | - |  | Ad * |
| `LastName` | - |  | Soyad * |

## AllOrders

Sipariş başlığı, satırı ve tutarını birleştiren görünüm (view)

> Tablo değil görünümdür; satır başına tek kayıt verir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | Sipariş başlığının kimliği * |
| `OrderLineID` | uniqueidentifier |  | Sipariş satırının kimliği * |
| `OrderNumber` | nvarchar | 30 | Siparişin Nebim numarası * |
| `OrderDate` | date |  | Sipariş tarihi * |
| `DocumentNumber` | - |  | Belge numarası * |
| `Description` | - |  | Fiş açıklaması * |
| `InternalDescription` | - |  | Şirket içi açıklama * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `StoreCode` | nvarchar | 30 | Mağazanın cari kodu; mağazadan yapılmayan işlemde boş metin * |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu * |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin * |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden * |
| `Qty1` | float |  | Sipariş miktarı * |
| `CancelQty1` | float |  | İptal edilen miktar * |
| `Loc_NetAmount` | - |  | Yerel para birimiyle net tutar * |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı * |

## srSerialNumber

Belge seri numarası sayaçları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Series` | - |  | Belge serisi * |
| `LastNumber` | - |  | Son kullanılan numara * |
| `OfficeCode` | nvarchar | 10 | Ofis kodu * |
| `StoreCode` | nvarchar | 30 | Mağaza kodu * |
| `WarehouseCode` | nvarchar | 10 | Depo kodu * |
| `ProcessFlowCode` | - |  | Süreç adımı * |
| `FormType` | - |  | Basılan formun türü * |
| `IsDefault` | - |  | Öndeğer sayaçsa 1 * |

## lgV3EventLog

Olay günlüğü; 19.4.1 sürümünden sonra ayrı `NebimV3EventLog` veritabanında tutulur *
