# Cari Hesap Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`cdCurrAcc`](#cdcurracc) | Cari hesap kartları: tedarikçi, müşteri ve mağaza aynı tablodadır | 14 |
| [`cdCurrAccDesc`](#cdcurraccdesc) | Cari hesap adları, her dil için ayrı satır | 4 |
| [`prCurrAccPostalAddress`](#prcurraccpostaladdress) | Cari hesapların adresleri | 11 |
| [`prCurrAccCommunication`](#prcurracccommunication) | Cari hesapların telefon ve e-posta bilgileri | 7 |
| [`prCurrAccDefault`](#prcurraccdefault) | Cari hesabın varsayılan adres ve iletişim kayıtları | 6 |
| [`prCurrAccContact`](#prcurracccontact) | Cari hesaba bağlı kişiler (yetkili, kefil gibi) | 4 |
| [`prCurrAccPersonalInfo`](#prcurraccpersonalinfo) | Cari hesabın kişisel bilgileri | 5 |
| [`cdCityDesc`](#cdcitydesc) | İl adları * | 3 |
| [`cdDistrictDesc`](#cddistrictdesc) | İlçe adları * | 3 |
| [`cdCountryDesc`](#cdcountrydesc) | Ülke adları * | 3 |
| [`cdTaxOfficeDesc`](#cdtaxofficedesc) | Vergi dairesi adları | 3 |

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
| `CompanyCode` | numeric | 4,0 | Şirket kodu * |
| `FirstLastName` | - |  | Ad ve soyad (kişi carilerinde) |
| `FullName` | - |  | Tam ad * |
| `IdentityNum` | - |  | T.C. kimlik numarası * |
| `TaxNumber` | - |  | Vergi numarası * |
| `TaxOfficeCode` | - |  | Vergi dairesi kodu * |
| `CustomerTypeCode` | - |  | Müşteri tipi * |
| `CreditLimit` | - |  | Kredi limiti * |
| `IsVIP` | - |  | VIP müşteri mi? * |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OfficeCode` | [`cdOffice`](09-genel.md#cdoffice) | OfficeCode = OfficeCode |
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
| `Address` | - |  | Açık adres * |
| `CountryCode` | - |  | Ülke kodu * |
| `StateCode` | - |  | Bölge kodu * |
| `CityCode` | - |  | İl kodu |
| `DistrictCode` | - |  | İlçe kodu |
| `ZipCode` | - |  | Posta kodu * |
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
| `CommunicationID` | - |  | İletişim kaydının kimliği * |
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `CommunicationTypeCode` | - |  | İletişim tipi (3 e-posta, 7 cep telefonu) |
| `CommAddress` | - |  | Telefon numarası ya da e-posta adresi |
| `CanSendAdvert` | - |  | Reklam iletisi izni var mı? * |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) * |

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
| `ShippingAddressID` | - |  | Varsayılan teslimat adresinin kimliği * |
| `BillingAddressID` | - |  | Varsayılan fatura adresinin kimliği * |
| `PersonalMobileID` | - |  | Varsayılan cep telefonu kaydının kimliği * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Tip ve kod birlikte |
| `PostalAddressID` | [`prCurrAccPostalAddress`](#prcurraccpostaladdress) | PostalAddressID = PostalAddressID |
| `ShippingAddressID` | [`prCurrAccPostalAddress`](#prcurraccpostaladdress) | ShippingAddressID = PostalAddressID |
| `BillingAddressID` | [`prCurrAccPostalAddress`](#prcurraccpostaladdress) | BillingAddressID = PostalAddressID |
| `PersonalMobileID` | [`prCurrAccCommunication`](#prcurracccommunication) | PersonalMobileID = CommunicationID |

## prCurrAccContact

Cari hesaba bağlı kişiler (yetkili, kefil gibi)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContactID` | uniqueidentifier |  | Cariye bağlı kişinin kimliği |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `ContactTypeCode` | - |  | Kişinin tipi |
| `FirstLastName` | - |  | Ad ve soyad |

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
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `ContactID` | uniqueidentifier |  | Cariye bağlı kişinin kimliği * |
| `BirthDate` | - |  | Doğum tarihi * |
| `PassportNum` | - |  | Pasaport numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Tip ve kod birlikte |
| `ContactID` | [`prCurrAccContact`](#prcurracccontact) | ContactID = ContactID |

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

## cdTaxOfficeDesc

Vergi dairesi adları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxOfficeCode` | - |  | Vergi dairesi kodu |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `TaxOfficeDescription` | - |  | Vergi dairesi adı |
