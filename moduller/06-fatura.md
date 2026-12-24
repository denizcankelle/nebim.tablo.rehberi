# Fatura Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`trInvoiceHeader`](#trinvoiceheader) | Fatura başlıkları; satış, alış ve masraf faturaları aynı tablodadır | 25 |
| [`trInvoiceLine`](#trinvoiceline) | Fatura satırları | 24 |
| [`AllInvoices`](#allinvoices) | Fatura başlığı, satırı ve tutarını birleştiren görünüm (view) | 41 |
| [`trInvoiceLineCurrency`](#trinvoicelinecurrency) | Fatura satırının para birimine göre fiyat, iskonto ve tutarları * | 30 |
| [`tpInvoicePostalAddress`](#tpinvoicepostaladdress) | Faturaya özel yazılan adres ve unvan * | 10 |
| [`tpSalesViaInternetInfo`](#tpsalesviainternetinfo) | İnternet satışı faturalarının site ve ödeme bilgisi * | 5 |
| [`cdSalesperson`](#cdsalesperson) | Satış elemanları * | 2 |
| [`cdReturnReasonDesc`](#cdreturnreasondesc) | İade nedeni adları * | 3 |
| [`bsTaxTypeDesc`](#bstaxtypedesc) | Vergi tipi adları * | 3 |
| [`tpInvoiceEArchieveXML`](#tpinvoiceearchievexml) | e-Arşiv faturasının bağlantı bilgisi * | 2 |
| [`trSupportRequestHeader`](#trsupportrequestheader) | Destek (servis) talepleri * | 2 |

## trInvoiceHeader

Fatura başlıkları; satış, alış ve masraf faturaları aynı tablodadır

> Satış raporunda `ProcessCode` ile satış süreçlerini seçin (R, WS gibi), `IsReturn` ile iadeleri ayırın.

> `InvoiceNumber` ile müşterideki e-fatura numarası (`EInvoiceNumber`) farklıdır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | Fatura başlığının kimliği |
| `InvoiceNumber` | - |  | Faturanın Nebim numarası |
| `EInvoiceNumber` | - |  | E-fatura ya da e-arşiv numarası * |
| `InvoiceTypeCode` | - |  | Fatura tipi * |
| `InvoiceDate` | - |  | Fatura tarihi |
| `InvoiceTime` | - |  | Fatura saati * |
| `ProcessCode` | - |  | Süreç kodu (R perakende satış, WS toptan satış, BP toptan alış, S mağazaya transfer gibi) |
| `IsReturn` | - |  | İade mi? (0 hayır, 1 evet) |
| `Series` | - |  | Belge serisi * |
| `SeriesNumber` | - |  | Belgenin seri içindeki numarası * |
| `Description` | - |  | Fiş açıklaması |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `BillingPostalAddressID` | uniqueidentifier |  | Fatura adresinin kimliği * |
| `CompanyCode` | numeric | 4,0 | Şirket kodu * |
| `OfficeCode` | nvarchar | 10 | Ofis kodu * |
| `StoreCode` | nvarchar | 30 | Mağazanın cari kodu; mağazadan yapılmayan işlemde boş metin |
| `WarehouseCode` | nvarchar | 10 | Depo kodu |
| `DocCurrencyCode` | - |  | Belgenin para birimi |
| `LocalCurrencyCode` | - |  | Yerel para birimi * |
| `DeliveryCompanyCode` | - |  | Kargo firması kodu * |
| `CurrAccTypeCode` | tinyint |  | Cari tipi * |
| `TaxTypeCode` | - |  | Vergi tipi * |
| `ApplicationCode` | - |  | Faturayı doğuran belgenin türü * |
| `ApplicationID` | uniqueidentifier |  | Faturayı doğuran belgenin kimliği * |
| `ContactID` | uniqueidentifier |  | İlgili kişi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `StoreCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | CurrAccTypeCode = 5 ve StoreCode = CurrAccCode |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `DeliveryCompanyCode` | [`cdDeliveryCompanyDesc`](05-sevkiyat.md#cddeliverycompanydesc) | DeliveryCompanyCode ve LangCode |

## trInvoiceLine

Fatura satırları

> İade satırlarında miktar eksi yazılmış olabilir. İadeyi hem `IsReturn` ile çıkarıp hem eksi miktarla toplarsanız iki kez düşersiniz; `ABS(Qty1)` kullanıp işareti `IsReturn` alanından verin.

> `Qty1 * Price` iskontoları içermeyen kaba bir tutardır. Net tutar için `AllInvoices` görünümündeki `Doc_NetAmount` alanını kullanın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | Fatura başlığının kimliği |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden * |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin * |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin * |
| `Qty1` | float |  | Miktar (birinci birim) |
| `Price` | - |  | Birim fiyat |
| `UsedBarcode` | nvarchar | 30 | İşlemde okutulan barkod * |
| `LineDescription` | - |  | Satır açıklaması * |
| `ReturnReasonCode` | - |  | İade nedeni * |
| `OrderLineID` | uniqueidentifier |  | Bağlı sipariş satırı * |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı |
| `InvoiceLineID` | uniqueidentifier |  | Fatura satırının kimliği * |
| `ColorCode` | nvarchar | 10 | Renk kodu * |
| `ShipmentLineID` | uniqueidentifier |  | Bağlı irsaliye satırı * |
| `Qty2` | float |  | Miktar (ikinci birim) * |
| `DocCurrencyCode` | - |  | Belgenin para birimi * |
| `VatCode` | - |  | KDV kodu * |
| `VatRate` | - |  | KDV oranı * |
| `PCTCode` | - |  | Özel tüketim vergisi (ÖTV) kodu * |
| `PCTRate` | - |  | Özel tüketim vergisi (ÖTV) oranı * |
| `SalespersonCode` | - |  | Satış temsilcisi * |
| `SupportRequestHeaderID` | uniqueidentifier |  | Bağlı destek talebi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |
| `OrderLineID` | [`trOrderLine`](04-siparis.md#trorderline) | OrderLineID = OrderLineID |
| `ReturnReasonCode` | [`cdReturnReasonDesc`](#cdreturnreasondesc) | ReturnReasonCode ve LangCode |

## AllInvoices

Fatura başlığı, satırı ve tutarını birleştiren görünüm (view)

> Tablo değil görünümdür; fatura satırı başına bir kayıt verir. Büyük tarih aralığında yavaş çalışabilir.

> İskontolar düşülmüş net tutar için en kolay yoldur. `Doc_`, `Loc_` ve `Com_` önekleri aynı tutarın belge, yerel ve şirket para birimindeki karşılığıdır; birbirleriyle toplamayın.

> İadeleri işaretine güvenmeden ayırın: `CASE WHEN IsReturn = 1 THEN -ABS(Doc_NetAmount) ELSE ABS(Doc_NetAmount) END`.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | Fatura başlığının kimliği |
| `InvoiceLineID` | uniqueidentifier |  | Fatura satırının kimliği * |
| `InvoiceNumber` | - |  | Faturanın Nebim numarası * |
| `InvoiceDate` | - |  | Fatura tarihi * |
| `ProcessCode` | - |  | Süreç kodu (R perakende satış, WS toptan satış, BP toptan alış, S mağazaya transfer gibi) * |
| `IsReturn` | - |  | İade mi? (0 hayır, 1 evet) * |
| `CompanyCode` | numeric | 4,0 | Şirket kodu * |
| `OfficeCode` | nvarchar | 10 | Ofis kodu * |
| `StoreTypeCode` | - |  | Mağazanın cari tipi (5) * |
| `StoreCode` | nvarchar | 30 | Mağazanın cari kodu; mağazadan yapılmayan işlemde boş metin * |
| `WarehouseCode` | nvarchar | 10 | Depo kodu * |
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `SalespersonCode` | - |  | Satış elemanı kodu * |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu * |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin * |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden * |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin * |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin * |
| `Qty1` | float |  | Miktar (birinci birim) * |
| `Qty2` | float |  | İkinci birimden miktar * |
| `Price` | - |  | Birim fiyat * |
| `PriceCurrencyCode` | - |  | Fiyatın para birimi * |
| `VatRate` | - |  | KDV oranı * |
| `Doc_CurrencyCode` | - |  | Belgenin para birimi * |
| `Doc_Amount` | - |  | Belge para birimiyle tutar * |
| `Doc_NetAmount` | - |  | Belge para birimiyle net tutar |
| `Doc_Vat` | - |  | Belge para birimiyle KDV * |
| `Loc_CurrencyCode` | - |  | Yerel para birimi * |
| `Loc_Amount` | - |  | Yerel para birimiyle tutar * |
| `Loc_NetAmount` | - |  | Yerel para birimiyle net tutar * |
| `Loc_Vat` | - |  | Yerel para birimiyle KDV * |
| `Com_CurrencyCode` | - |  | Şirket para birimi * |
| `Com_Amount` | - |  | Şirket para birimiyle tutar * |
| `Com_NetAmount` | - |  | Şirket para birimiyle net tutar * |
| `Com_Vat` | - |  | Şirket para birimiyle KDV * |
| `ReturnReasonCode` | - |  | İade nedeni * |
| `PaymentMethodCode` | - |  | Ödeme yöntemi * |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı * |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Tip ve kod birlikte |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | Altı alanın hepsi |

## trInvoiceLineCurrency

Fatura satırının para birimine göre fiyat, iskonto ve tutarları *

> Aynı satır her para birimi için ayrı kayıttır. `CurrencyCode` ile tek para birimi seçmeden toplarsanız tutar katlanır.

> Alan adlarındaki `VI` eki KDV dahil tutarı gösterir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoiceLineID` | uniqueidentifier |  | Fatura satırının kimliği * |
| `CurrencyCode` | - |  | Para birimi * |
| `ExchangeRate` | - |  | Döviz kuru * |
| `Price` | - |  | KDV hariç birim fiyat * |
| `PriceVI` | - |  | KDV dahil birim fiyat * |
| `Amount` | - |  | KDV hariç tutar * |
| `AmountVI` | - |  | KDV dahil tutar * |
| `LDiscount1` | - |  | 1. satır iskontosu * |
| `LDiscount2` | - |  | 2. satır iskontosu * |
| `LDiscount3` | - |  | 3. satır iskontosu * |
| `LDiscount4` | - |  | 4. satır iskontosu * |
| `LDiscount5` | - |  | 5. satır iskontosu * |
| `TDiscount1` | - |  | 1. belge iskontosunun satıra düşen payı * |
| `TDiscount2` | - |  | 2. belge iskontosunun satıra düşen payı * |
| `TDiscount3` | - |  | 3. belge iskontosunun satıra düşen payı * |
| `TDiscount4` | - |  | 4. belge iskontosunun satıra düşen payı * |
| `TDiscount5` | - |  | 5. belge iskontosunun satıra düşen payı * |
| `TaxBase` | - |  | KDV matrahı * |
| `Vat` | - |  | KDV tutarı * |
| `NetAmount` | - |  | Net tutar * |
| `LDiscountVI1` | - |  | KDV dahil 1. satır iskontosu * |
| `LDiscountVI2` | - |  | KDV dahil 2. satır iskontosu * |
| `LDiscountVI3` | - |  | KDV dahil 3. satır iskontosu * |
| `LDiscountVI4` | - |  | KDV dahil 4. satır iskontosu * |
| `LDiscountVI5` | - |  | KDV dahil 5. satır iskontosu * |
| `TDiscountVI1` | - |  | KDV dahil 1. dip iskonto * |
| `TDiscountVI2` | - |  | KDV dahil 2. dip iskonto * |
| `TDiscountVI3` | - |  | KDV dahil 3. dip iskonto * |
| `TDiscountVI4` | - |  | KDV dahil 4. dip iskonto * |
| `TDiscountVI5` | - |  | KDV dahil 5. dip iskonto * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InvoiceLineID` | [`trInvoiceLine`](#trinvoiceline) | InvoiceLineID = InvoiceLineID |

## tpInvoicePostalAddress

Faturaya özel yazılan adres ve unvan *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | Fatura başlığının kimliği * |
| `CompanyName` | - |  | Firma unvanı * |
| `IdentityNum` | - |  | T.C. kimlik numarası * |
| `TaxNumber` | - |  | Vergi numarası * |
| `TaxOfficeCode` | - |  | Vergi dairesi kodu * |
| `Address` | - |  | Açık adres * |
| `CountryCode` | - |  | Ülke kodu * |
| `CityCode` | - |  | İl kodu * |
| `DistrictCode` | - |  | İlçe kodu * |
| `ZipCode` | - |  | Posta kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |

## tpSalesViaInternetInfo

İnternet satışı faturalarının site ve ödeme bilgisi *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | Fatura başlığının kimliği * |
| `SalesURL` | - |  | Satışın yapıldığı site * |
| `PaymentTypeDescription` | - |  | Ödeme şekli * |
| `PaymentAgent` | - |  | Ödeme aracısı * |
| `PaymentDate` | - |  | Ödeme tarihi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |

## cdSalesperson

Satış elemanları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SalespersonCode` | - |  | Satış elemanı kodu * |
| `FirstLastName` | - |  | Ad ve soyad * |

## cdReturnReasonDesc

İade nedeni adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ReturnReasonCode` | - |  | İade nedeni kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `ReturnReasonDescription` | - |  | İade nedeninin adı * |

## bsTaxTypeDesc

Vergi tipi adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TaxTypeCode` | - |  | Vergi tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `TaxTypeDescription` | - |  | Vergi tipinin adı * |

## tpInvoiceEArchieveXML

e-Arşiv faturasının bağlantı bilgisi *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | Fatura başlığının kimliği * |
| `InvoiceUrl` | - |  | Faturanın görüntülendiği adres * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |

## trSupportRequestHeader

Destek (servis) talepleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SupportRequestHeaderID` | uniqueidentifier |  | Destek talebinin kimliği * |
| `SupportRequestNumber` | - |  | Destek talebi numarası * |
