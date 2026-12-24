# Kod ve Tanım Tabloları Modülü

[← Ana sayfa](../README.md) · 46 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`bsProcess`](#bsprocess) | Süreç tanımları: alış, satış, ithalat gibi * | 2 |
| [`bsInnerProcess`](#bsinnerprocess) | Dahili işlem tanımları: sayım, sarf, transfer gibi * | 1 |
| [`bsTransType`](#bstranstype) | Hareket yönü tanımları * | 1 |
| [`bsProcessFlow`](#bsprocessflow) | Süreç adımları: sipariş, irsaliye, fatura gibi * | 1 |
| [`prProcessFlowRules`](#prprocessflowrules) | Hangi süreçte hangi belgelerin sırayla kesileceği * | 1 |
| [`prWarehouseProcessFlowRules`](#prwarehouseprocessflowrules) | Depoya özel belge sırası; varsa genel kuralın yerine geçer * | 0 |
| [`prProcessInfo`](#prprocessinfo) | Süreç kodunun ayarları * | 1 |
| [`bsOrderType`](#bsordertype) | Sipariş türü tanımları * | 1 |
| [`bsOrderTypeDesc`](#bsordertypedesc) | Sipariş türü tanımları: adları * | 3 |
| [`bsCurrAccType`](#bscurracctype) | Cari tipi tanımları * | 1 |
| [`bsCurrAccTypeDesc`](#bscurracctypedesc) | Cari tipi tanımları: adları * | 3 |
| [`bsItemTypeDesc`](#bsitemtypedesc) | Madde tipi tanımları: adları * | 3 |
| [`bsProductType`](#bsproducttype) | Ürün türü tanımları * | 1 |
| [`bsItemDimType`](#bsitemdimtype) | Varyant yapısı tanımları * | 1 |
| [`bsPaymentType`](#bspaymenttype) | Ödeme tipi tanımları * | 1 |
| [`bsCreditCardPaymentType`](#bscreditcardpaymenttype) | Kredi kartı işlem tipi tanımları * | 1 |
| [`bsCreditCardPaymentTypeDesc`](#bscreditcardpaymenttypedesc) | Kredi kartı işlem tipi tanımları: adları * | 3 |
| [`bsCashTransType`](#bscashtranstype) | Kasa işlem tipi tanımları * | 1 |
| [`bsCashTransTypeDesc`](#bscashtranstypedesc) | Kasa işlem tipi tanımları: adları * | 3 |
| [`bsBankTransType`](#bsbanktranstype) | Banka işlem tipi tanımları * | 1 |
| [`bsBankTransTypeDesc`](#bsbanktranstypedesc) | Banka işlem tipi tanımları: adları * | 3 |
| [`bsDebitType`](#bsdebittype) | Dekont tipi tanımları * | 1 |
| [`bsDebitTypeDesc`](#bsdebittypedesc) | Dekont tipi tanımları: adları * | 3 |
| [`bsBasePriceDesc`](#bsbasepricedesc) | Taban fiyat türleri: adları * | 3 |
| [`bsTransportMode`](#bstransportmode) | Taşıma şekilleri: kara, deniz, hava gibi * | 1 |
| [`cdDataLanguageDesc`](#cddatalanguagedesc) | Veri dilleri: adları * | 3 |
| [`cdCountry`](#cdcountry) | Ülkeler * | 1 |
| [`cdState`](#cdstate) | Eyaletler * | 1 |
| [`cdCity`](#cdcity) | İller * | 1 |
| [`cdDistrict`](#cddistrict) | İlçeler * | 2 |
| [`cdTaxOffice`](#cdtaxoffice) | Vergi daireleri * | 2 |
| [`cdCurrency`](#cdcurrency) | Para birimleri * | 1 |
| [`cdCurrencyDesc`](#cdcurrencydesc) | Para birimleri: adları * | 3 |
| [`cdPaymentMethod`](#cdpaymentmethod) | Ödeme yöntemleri * | 1 |
| [`cdPaymentMethodDesc`](#cdpaymentmethoddesc) | Ödeme yöntemleri: adları * | 3 |
| [`cdUnitOfMeasure`](#cdunitofmeasure) | Ölçü birimleri * | 1 |
| [`cdShipmentMethod`](#cdshipmentmethod) | Sevk yöntemleri * | 1 |
| [`cdShipmentMethodDesc`](#cdshipmentmethoddesc) | Sevk yöntemleri: adları * | 3 |
| [`cdDeliveryCompany`](#cddeliverycompany) | Kargo firmaları * | 1 |
| [`cdStore`](#cdstore) | Mağaza tanımları * | 1 |
| [`cdScrapReason`](#cdscrapreason) | Ürünün ıskartaya ayrılma nedenleri * | 1 |
| [`cdPaymentProviderDesc`](#cdpaymentproviderdesc) | Ödeme kuruluşları: adları * | 3 |
| [`cdCommunicationTypeDesc`](#cdcommunicationtypedesc) | İletişim tipleri: adları * | 3 |
| [`dfUserPosition`](#dfuserposition) | Kullanıcının çalıştığı ofis, depo ve mağaza * | 0 |
| [`dfOfficeDefault`](#dfofficedefault) | Ofise özel ayarlar * | 0 |
| [`dfStoreDefault`](#dfstoredefault) | Mağazaya özel ayarlar * | 0 |

## bsProcess

Süreç tanımları: alış, satış, ithalat gibi *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProcessCode` | - |  | Süreç kodu (BP: Toptan alış, CP: Konsinye alış, EP: Masraf alış, FAP: Sabit kıymet alış, IP: İthalat, CS: Konsinye satış, DS: Bayi satış, ES: İhracat, EXS: Masraf satış, FAS: Sabit kıymet satışı, R: Peşin (perakende) satış, RI: Taksitli satış, RSD: Perakende sonra teslim, SS: Servis satış, WS: Toptan satış, RFS: Mağazadan ürün talep, S: Mağazaya transfer) * |
| `TransTypeCode` | - |  | Hareketin yönü (1: Giriş, 2: Çıkış, 3: Dahili) * |

## bsInnerProcess

Dahili işlem tanımları: sayım, sarf, transfer gibi *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InnerProcessCode` | - |  | Dahili işlem kodu (C: Sayım fişi, CI: Sayım fazlası girişi, CO: Sayım eksiği çıkışı, SA: Stok düzeltme fişi, OP: Sair imalat girişi, OC: Sair sarf çıkışı, ITS: Test numunesi girişi, PS: Iskartaya çıkış, SCRAP: Hurdaya ayırma, DI: Evrak girişi, DO: Evrak çıkışı, WT: Depolar arası transfer, IT: Envanter transferi, LINK: Set birleştirme, ULINK: Set çözme) * |

## bsTransType

Hareket yönü tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransTypeCode` | - |  | Hareket yönü (1: Giriş, 2: Çıkış, 3: Transfer veya dahili) * |

## bsProcessFlow

Süreç adımları: sipariş, irsaliye, fatura gibi *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProcessFlowCode` | - |  | Süreç adımı (1: Fiyatlandırma, 2: Sipariş, 3: Rezervasyon, 4: Sevk emri, 5: Mal toplama, 6: Sevk irsaliyesi, 7: Fatura, 10: Teklif, 99: Tedarikçi ön sevk bildirimi) * |

## prProcessFlowRules

Hangi süreçte hangi belgelerin sırayla kesileceği *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProcessCode` | - |  | Süreç kodu * |

## prWarehouseProcessFlowRules

Depoya özel belge sırası; varsa genel kuralın yerine geçer *

## prProcessInfo

Süreç kodunun ayarları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProcessCode` | - |  | Süreç kodu * |

## bsOrderType

Sipariş türü tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderTypeCode` | - |  | Sipariş türü (1: Alınan sipariş, 3: Verilen sipariş) * |

## bsOrderTypeDesc

Sipariş türü tanımları: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderTypeCode` | - |  | Sipariş türü * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `OrderTypeDescription` | - |  | Adı * |

## bsCurrAccType

Cari tipi tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari tipi (1: Tedarikçi, 2: Müşteri adayı, 3: Toptan müşteri, 4: Perakende müşteri, 5: Mağaza, 6: Banka hesabı, 7: Nakit kasa, 8: Personel, 9: İş başvurusu) * |

## bsCurrAccTypeDesc

Cari tipi tanımları: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Cari tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `CurrAccTypeDescription` | - |  | Adı * |

## bsItemTypeDesc

Madde tipi tanımları: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `ItemTypeDescription` | - |  | Adı * |

## bsProductType

Ürün türü tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProductTypeCode` | - |  | Ürün türü (1: Ürün, 2: Set, 3: Hediye kartı, 4: İkinci kalite ürün, 5: Numune, 6: Planlanan ürün, 7: Gözlük camı, 8: Kontakt lens, 9: Çerçeve veya güneş gözlüğü, 10: Evrak, 14: Seri numarası izlenen set) * |

## bsItemDimType

Varyant yapısı tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemDimTypeCode` | - |  | Varyant yapısı (0: Varyantsız, 1: Yalnız renk, 2: Renk ve birinci boyut) * |

## bsPaymentType

Ödeme tipi tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PaymentTypeCode` | - |  | Ödeme tipi (1: Nakit, 2: Kredi kartı, 3: Hediye kartı, 4: Havale veya EFT, 5: İade nedeniyle kapama, 6: Para üstü, 7: Kredi çeki, 8: Personel borcuna kaydetme, 9: Erken ödeme indirimi, 10: Alacak senedi, 20: Alacak çeki, 40: Borç senedi, 50: Borç çeki, 60: Sipariş taksit iadesi farkı, 61: Fazla ödeme farkı, 62: Avansla kapama, 63: Kabul edilebilir eksik ödeme, 70: Diğer) * |

## bsCreditCardPaymentType

Kredi kartı işlem tipi tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditCardPaymentTypeCode` | - |  | Kredi kartı işlem tipi (1: Ödeme, 2: Ödeme iadesi, 3: Alınan ödeme, 4: Alınan ödeme iadesi) * |

## bsCreditCardPaymentTypeDesc

Kredi kartı işlem tipi tanımları: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditCardPaymentTypeCode` | - |  | Kredi kartı işlem tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `CreditCardPaymentTypeDescription` | - |  | Adı * |

## bsCashTransType

Kasa işlem tipi tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CashTransTypeCode` | - |  | Kasa işlem tipi (1: Tahsil, 2: Tediye, 3: Kasalar arası virman, 4: Personel, 5: Para üstü, 8: Kur farkı, 10: Devir) * |

## bsCashTransTypeDesc

Kasa işlem tipi tanımları: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CashTransTypeCode` | - |  | Kasa işlem tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `CashTransTypeDescription` | - |  | Adı * |

## bsBankTransType

Banka işlem tipi tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankTransTypeCode` | - |  | Banka işlem tipi (1: Açılış, 2: Para yatırma veya çekme, 3: Virman, 4: Gelen havale veya EFT, 5: Gönderilen havale veya EFT, 6: Personel, 9: Kur farkı, 10: Şirket kartıyla ödeme, 11: Şirket kartına ödeme) * |

## bsBankTransTypeDesc

Banka işlem tipi tanımları: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankTransTypeCode` | - |  | Banka işlem tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `BankTransTypeDescription` | - |  | Adı * |

## bsDebitType

Dekont tipi tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DebitTypeCode` | - |  | Dekont tipi (1: Diğer, 2: Fatura, 3: İade faturası, 4: Geri ödeme, 5: Virman, 6: Erken ödeme iskontosu, 7: Erken ödeme iskontosu iadesi, 8: Eksik ödeme kapatması, 9: Sipariş, 10: İptal edilen sipariş, 11: Avukat veya icra) * |

## bsDebitTypeDesc

Dekont tipi tanımları: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DebitTypeCode` | - |  | Dekont tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `DebitTypeDescription` | - |  | Adı * |

## bsBasePriceDesc

Taban fiyat türleri: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BasePriceCode` | - |  | Taban fiyat türü (1: Maliyet, 2: Alış, 3: Toptan satış, 4: İlk satış, 7: Perakende satış) * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `BasePriceDescription` | - |  | Adı * |

## bsTransportMode

Taşıma şekilleri: kara, deniz, hava gibi *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TransportModeCode` | - |  | Taşıma şekli * |

## cdDataLanguageDesc

Veri dilleri: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DataLanguageCode` | - |  | Veri dili * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `DataLanguageDescription` | - |  | Adı * |

## cdCountry

Ülkeler *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CountryCode` | - |  | Ülke kodu * |

## cdState

Eyaletler *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `StateCode` | - |  | Eyalet kodu * |

## cdCity

İller *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CityCode` | - |  | İl kodu * |

## cdDistrict

İlçeler *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DistrictCode` | - |  | İlçe kodu * |
| `CityCode` | - |  | Bağlı olduğu il * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CityCode` | [`cdCity`](#cdcity) | CityCode = CityCode |

## cdTaxOffice

Vergi daireleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxOfficeCode` | - |  | Vergi dairesi kodu * |
| `CityCode` | - |  | Vergi dairesinin ili * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CityCode` | [`cdCity`](#cdcity) | CityCode = CityCode |

## cdCurrency

Para birimleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | - |  | Para birimi kodu * |

## cdCurrencyDesc

Para birimleri: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrencyCode` | - |  | Para birimi kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `CurrencyDescription` | - |  | Adı * |

## cdPaymentMethod

Ödeme yöntemleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PaymentMethodCode` | - |  | Ödeme yöntemi * |

## cdPaymentMethodDesc

Ödeme yöntemleri: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PaymentMethodCode` | - |  | Ödeme yöntemi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `PaymentMethodDescription` | - |  | Adı * |

## cdUnitOfMeasure

Ölçü birimleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UnitOfMeasureCode` | - |  | Ölçü birimi kodu * |

## cdShipmentMethod

Sevk yöntemleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ShipmentMethodCode` | - |  | Sevk yöntemi * |

## cdShipmentMethodDesc

Sevk yöntemleri: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ShipmentMethodCode` | - |  | Sevk yöntemi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `ShipmentMethodDescription` | - |  | Adı * |

## cdDeliveryCompany

Kargo firmaları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DeliveryCompanyCode` | - |  | Kargo firması kodu * |

## cdStore

Mağaza tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `StoreCode` | nvarchar | 30 | Mağaza kodu * |

## cdScrapReason

Ürünün ıskartaya ayrılma nedenleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ScrapReasonCode` | - |  | Iskarta nedeni * |

## cdPaymentProviderDesc

Ödeme kuruluşları: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PaymentProviderCode` | - |  | Ödeme kuruluşu kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `PaymentProviderDescription` | - |  | Adı * |

## cdCommunicationTypeDesc

İletişim tipleri: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CommunicationTypeCode` | - |  | İletişim tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `CommunicationTypeDescription` | - |  | Adı * |

## dfUserPosition

Kullanıcının çalıştığı ofis, depo ve mağaza *

## dfOfficeDefault

Ofise özel ayarlar *

## dfStoreDefault

Mağazaya özel ayarlar *
