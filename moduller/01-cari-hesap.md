# Cari Hesap Modülü

[← Ana sayfa](../README.md) · 18 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`cdCurrAcc`](#cdcurracc) | Cari hesap kartları: tedarikçi, müşteri ve mağaza aynı tablodadır | 15 |
| [`cdCurrAccDesc`](#cdcurraccdesc) | Cari hesap adları, her dil için ayrı satır | 4 |
| [`prCurrAccPostalAddress`](#prcurraccpostaladdress) | Cari hesapların adresleri | 11 |
| [`prCurrAccCommunication`](#prcurracccommunication) | Cari hesapların telefon ve e-posta bilgileri | 7 |
| [`prCurrAccDefault`](#prcurraccdefault) | Cari hesabın varsayılan adres ve iletişim kayıtları | 5 |
| [`prCurrAccContact`](#prcurracccontact) | Cari hesaba bağlı kişiler (yetkili, kefil gibi) * | 4 |
| [`prCurrAccPersonalInfo`](#prcurraccpersonalinfo) | Cari hesabın kişisel bilgileri | 2 |
| [`RetailCustomerTransactions`](#retailcustomertransactions) | Perakende müşterinin borç ve ödeme hareketleri (hazır görünüm) * | 4 |
| [`RetailInstallments`](#retailinstallments) | Perakende müşterinin taksitleri (hazır görünüm) * | 5 |
| [`cdTaxOfficeDesc`](#cdtaxofficedesc) | Vergi dairesi adları * | 3 |
| [`cdCityDesc`](#cdcitydesc) | İl adları * | 3 |
| [`cdDistrictDesc`](#cddistrictdesc) | İlçe adları * | 3 |
| [`cdCountryDesc`](#cdcountrydesc) | Ülke adları * | 3 |
| [`cdCurrAccAttributeType`](#cdcurraccattributetype) | Cari özelliği türleri; cari tipine göre ayrıdır * | 2 |
| [`cdCurrAccAttributeTypeDesc`](#cdcurraccattributetypedesc) | Cari özelliği türlerinin adları * | 3 |
| [`cdCurrAccAttribute`](#cdcurraccattribute) | Cari özelliği değerleri * | 3 |
| [`cdCurrAccAttributeDesc`](#cdcurraccattributedesc) | Cari özelliği değerlerinin adları * | 4 |
| [`prCurrAccAttribute`](#prcurraccattribute) | Carilerin özellikleri; her özellik türü için tek değer * | 4 |

## cdCurrAcc

Cari hesap kartları: tedarikçi, müşteri ve mağaza aynı tablodadır

> Kaydı `CurrAccTypeCode` ve `CurrAccCode` birlikte tanımlar. Aynı kod farklı tiplerde bulunabilir, bu yüzden birleştirmelerde ikisini de yazın.

> Mağazalar da cari hesaptır (tip 5). Fişlerdeki `StoreCode` bu tablodaki `CurrAccCode` değeridir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `OfficeCode` | nvarchar | 10 | Ofis kodu |
| `FirstLastName` | - |  | Ad ve soyad (kişi carilerinde) * |
| `IdentityNum` | - |  | T.C. kimlik numarası * |
| `TaxNumber` | - |  | Vergi numarası * |
| `TaxOfficeCode` | - |  | Vergi dairesi kodu * |
| `CustomerTypeCode` | - |  | Müşteri tipi |
| `CreditLimit` | - |  | Kredi limiti |
| `IsVIP` | - |  | VIP müşteri mi? * |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |
| `FullName` | - |  | Tam adı * |
| `Patronym` | - |  | Baba adı * |
| `CompanyCode` | - |  | Şirket kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OfficeCode` | [`cdOffice`](08-genel.md#cdoffice) | OfficeCode = OfficeCode |
| `TaxOfficeCode` | [`cdTaxOfficeDesc`](#cdtaxofficedesc) | TaxOfficeCode ve LangCode |

## cdCurrAccDesc

Cari hesap adları, her dil için ayrı satır

> `LangCode` koşulu yazmazsanız cari, tanımlı dil sayısı kadar tekrar eder.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) |
| `CurrAccDescription` | - |  | Cari hesap adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Tip ve kod birlikte |

## prCurrAccPostalAddress

Cari hesapların adresleri

> Bir carinin birden çok adresi olabilir. Varsayılan adres `prCurrAccDefault` tablosundadır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PostalAddressID` | uniqueidentifier |  | Adres kaydının kimliği |
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `AddressTypeCode` | - |  | Adres tipi |
| `Address` | - |  | Açık adres |
| `CountryCode` | - |  | Ülke kodu * |
| `StateCode` | - |  | Bölge kodu |
| `CityCode` | - |  | İl kodu |
| `DistrictCode` | - |  | İlçe kodu |
| `ZipCode` | - |  | Posta kodu |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Tip ve kod birlikte |
| `CityCode` | [`cdCityDesc`](#cdcitydesc) | CityCode ve LangCode |
| `DistrictCode` | [`cdDistrictDesc`](#cddistrictdesc) | DistrictCode ve LangCode |
| `CountryCode` | [`cdCountryDesc`](#cdcountrydesc) | CountryCode ve LangCode |

## prCurrAccCommunication

Cari hesapların telefon ve e-posta bilgileri

> Telefon ve e-posta aynı alanda durur. Hangisi olduğunu `CommunicationTypeCode` gösterir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CommunicationID` | - |  | İletişim kaydının kimliği |
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `CommunicationTypeCode` | - |  | İletişim tipi (3 e-posta, 7 cep telefonu) |
| `CommAddress` | - |  | Telefon numarası ya da e-posta adresi |
| `CanSendAdvert` | - |  | Reklam iletisi izni var mı? * |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Tip ve kod birlikte |

## prCurrAccDefault

Cari hesabın varsayılan adres ve iletişim kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `PostalAddressID` | uniqueidentifier |  | Varsayılan adresin kimliği |
| `ShippingAddressID` | uniqueidentifier |  | Öndeğer teslimat adresi * |
| `BillingAddressID` | uniqueidentifier |  | Öndeğer fatura adresi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Tip ve kod birlikte |
| `PostalAddressID` | [`prCurrAccPostalAddress`](#prcurraccpostaladdress) | PostalAddressID = PostalAddressID |

## prCurrAccContact

Cari hesaba bağlı kişiler (yetkili, kefil gibi) *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContactID` | uniqueidentifier |  | Cariye bağlı kişinin kimliği * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `ContactTypeCode` | - |  | Kişinin tipi * |
| `FirstLastName` | - |  | Ad ve soyad * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Cari tipini de ekleyin |

## prCurrAccPersonalInfo

Cari hesabın kişisel bilgileri

> Kişisel veridir. Rapora almadan önce KVKK yükümlülüklerinizi gözden geçirin.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BirthDate` | - |  | Doğum tarihi |
| `PassportNum` | - |  | Pasaport numarası * |

## RetailCustomerTransactions

Perakende müşterinin borç ve ödeme hareketleri (hazır görünüm) *

> Görünüm olduğu sanılıyor, türü doğrulanamadı. Müşterinin kalan borcu `SUM(Debit - Payment)` toplamıdır; taksitli borçlar burada görünmeyebilir, `RetailInstallments` ile birlikte bakın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RetailCustomerCode` | - |  | Perakende müşteri kodu * |
| `OperationDate` | date |  | İşlem tarihi * |
| `Debit` | - |  | Borç * |
| `Payment` | - |  | Ödenen tutar * |

## RetailInstallments

Perakende müşterinin taksitleri (hazır görünüm) *

> Görünüm olduğu sanılıyor, türü doğrulanamadı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `DueDate` | - |  | Taksidin vadesi * |
| `PaymentAmount` | - |  | Taksit için ödenen tutar * |
| `RemainingAmount` | - |  | Taksitten kalan borç * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Tip ve kod birlikte |

## cdTaxOfficeDesc

Vergi dairesi adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxOfficeCode` | - |  | Vergi dairesi kodu * |
| `TaxOfficeDescription` | - |  | Vergi dairesi adı * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |

## cdCityDesc

İl adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CityCode` | - |  | İl kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `CityDescription` | - |  | İl adı * |

## cdDistrictDesc

İlçe adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DistrictCode` | - |  | İlçe kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `DistrictDescription` | - |  | İlçe adı * |

## cdCountryDesc

Ülke adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CountryCode` | - |  | Ülke kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `CountryDescription` | - |  | Ülke adı * |

## cdCurrAccAttributeType

Cari özelliği türleri; cari tipine göre ayrıdır *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari tipi * |
| `AttributeTypeCode` | - |  | Özellik türü * |

## cdCurrAccAttributeTypeDesc

Cari özelliği türlerinin adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari tipi * |
| `AttributeTypeCode` | - |  | Özellik türü * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |

## cdCurrAccAttribute

Cari özelliği değerleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari tipi * |
| `AttributeTypeCode` | - |  | Özellik türü * |
| `AttributeCode` | - |  | Özellik değeri * |

## cdCurrAccAttributeDesc

Cari özelliği değerlerinin adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari tipi * |
| `AttributeTypeCode` | - |  | Özellik türü * |
| `AttributeCode` | - |  | Özellik değeri * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |

## prCurrAccAttribute

Carilerin özellikleri; her özellik türü için tek değer *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari tipi * |
| `CurrAccCode` | nvarchar | 30 | Cari kodu * |
| `AttributeTypeCode` | - |  | Özellik türü * |
| `AttributeCode` | - |  | Özellik değeri * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | CurrAccTypeCode ve CurrAccCode |
