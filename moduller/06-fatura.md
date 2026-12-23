# Fatura Modülü

[← Ana sayfa](../README.md) · 9 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`trInvoiceHeader`](#trinvoiceheader) | Fatura başlıkları; satış, alış ve masraf faturaları aynı tablodadır | 25 |
| [`trInvoiceLine`](#trinvoiceline) | Fatura satırları | 23 |
| [`trInvoiceLineCurrency`](#trinvoicelinecurrency) | Fatura satırının para birimine göre fiyat, iskonto ve tutarları * | 20 |
| [`tpInvoicePostalAddress`](#tpinvoicepostaladdress) | Faturaya özel yazılan adres ve unvan * | 10 |
| [`tpSalesViaInternetInfo`](#tpsalesviainternetinfo) | İnternet satışı faturalarının site ve ödeme bilgisi * | 5 |
| [`cdSalesperson`](#cdsalesperson) | Satış elemanları * | 2 |
| [`cdReturnReasonDesc`](#cdreturnreasondesc) | İade nedeni adları * | 3 |
| [`bsTaxTypeDesc`](#bstaxtypedesc) | Vergi tipi adları * | 3 |
| [`AllInvoices`](#allinvoices) | Fatura başlığı, satırı ve tutarını birleştiren görünüm (view) | 27 |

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
| `InvoiceDate` | - |  | Fatura tarihi |
| `InvoiceTime` | - |  | Fatura saati * |
| `ProcessCode` | - |  | Süreç kodu (R perakende satış, WS toptan satış, BP toptan alış, S mağazaya transfer gibi) |
| `IsReturn` | - |  | İade mi? (0 hayır, 1 evet) |
| `Series` | - |  | Belge serisi * |
| `SeriesNumber` | - |  | Belgenin seri içindeki numarası * |
| `Description` | - |  | Fiş açıklaması |
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `ContactID` | uniqueidentifier |  | Cariye bağlı kişinin kimliği * |
| `BillingPostalAddressID` | uniqueidentifier |  | Fatura adresinin kimliği * |
| `OfficeCode` | nvarchar | 10 | Ofis kodu * |
| `StoreCode` | nvarchar | 30 | Mağazanın cari kodu; mağazadan yapılmayan işlemde boş metin |
| `WarehouseCode` | nvarchar | 10 | Depo kodu |
| `DocCurrencyCode` | - |  | Belgenin para birimi * |
| `LocalCurrencyCode` | - |  | Yerel para birimi * |
| `TaxTypeCode` | - |  | Vergi tipi * |
| `DeliveryCompanyCode` | - |  | Kargo firması kodu * |
| `ApplicationCode` | - |  | Kaydı oluşturan belgenin türü * |
| `ApplicationID` | uniqueidentifier |  | Kaydı oluşturan belgenin kimliği * |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı * |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Tip ve kod birlikte |
| `StoreCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | CurrAccTypeCode = 5 ve StoreCode = CurrAccCode |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `TaxTypeCode` | [`bsTaxTypeDesc`](#bstaxtypedesc) | TaxTypeCode ve LangCode |
| `DeliveryCompanyCode` | [`cdDeliveryCompanyDesc`](05-sevkiyat.md#cddeliverycompanydesc) | DeliveryCompanyCode ve LangCode |

## trInvoiceLine

Fatura satırları

> İade satırlarında miktar eksi yazılmış olabilir. İadeyi hem `IsReturn` ile çıkarıp hem eksi miktarla toplarsanız iki kez düşersiniz; `ABS(Qty1)` kullanıp işareti `IsReturn` alanından verin.

> `Qty1 * Price` iskontoları içermeyen kaba bir tutardır. Net tutar `trInvoiceLineCurrency` tablosundadır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoiceLineID` | uniqueidentifier |  | Fatura satırının kimliği * |
| `InvoiceHeaderID` | uniqueidentifier |  | Fatura başlığının kimliği |
| `SortOrder` | - |  | Sıra numarası * |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin * |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden * |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin * |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin * |
| `Qty1` | float |  | Miktar (birinci birim) |
| `Qty2` | float |  | İkinci birimden miktar * |
| `Price` | - |  | Birim fiyat |
| `DocCurrencyCode` | - |  | Belgenin para birimi * |
| `VatCode` | - |  | KDV kodu * |
| `VatRate` | - |  | KDV oranı * |
| `UsedBarcode` | nvarchar | 30 | İşlemde okutulan barkod * |
| `LineDescription` | - |  | Satır açıklaması * |
| `SalespersonCode` | - |  | Satış elemanı kodu * |
| `ReturnReasonCode` | - |  | İade nedeni * |
| `OrderLineID` | uniqueidentifier |  | Bağlı sipariş satırı |
| `ShipmentLineID` | uniqueidentifier |  | Bağlı irsaliye satırı * |
| `SupportRequestHeaderID` | - |  | Servis destek formunun kimliği * |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |
| `OrderLineID` | [`trOrderLine`](04-siparis.md#trorderline) | OrderLineID = OrderLineID |
| `ShipmentLineID` | [`trShipmentLine`](05-sevkiyat.md#trshipmentline) | ShipmentLineID = ShipmentLineID |
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | Altı alanın hepsi |
| `SalespersonCode` | [`cdSalesperson`](#cdsalesperson) | SalespersonCode = SalespersonCode |
| `ReturnReasonCode` | [`cdReturnReasonDesc`](#cdreturnreasondesc) | ReturnReasonCode ve LangCode |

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

## AllInvoices

Fatura başlığı, satırı ve tutarını birleştiren görünüm (view)

> Tablo değil görünümdür; satır başına tek kayıt verir. Büyük tarih aralığında yavaş çalışabilir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | Fatura başlığının kimliği * |
| `InvoiceLineID` | uniqueidentifier |  | Fatura satırının kimliği * |
| `InvoiceNumber` | - |  | Faturanın Nebim numarası |
| `EInvoiceNumber` | - |  | E-fatura ya da e-arşiv numarası |
| `InvoiceDate` | - |  | Fatura tarihi |
| `ProcessCode` | - |  | Süreç kodu (R perakende satış, WS toptan satış, BP toptan alış, S mağazaya transfer gibi) |
| `IsReturn` | - |  | İade mi? (0 hayır, 1 evet) |
| `StoreCode` | nvarchar | 30 | Mağazanın cari kodu; mağazadan yapılmayan işlemde boş metin * |
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin * |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden * |
| `Qty1` | float |  | Miktar (birinci birim) |
| `InvoiceTypeCode` | - |  | Fatura tipi * |
| `Series` | - |  | Belge serisi * |
| `SeriesNumber` | - |  | Belgenin seri içindeki numarası * |
| `TaxTypeCode` | - |  | Vergi tipi * |
| `PriceCurrencyCode` | - |  | Fiyatın para birimi * |
| `Loc_Price` | - |  | Yerel para birimiyle birim fiyat * |
| `Loc_TDiscountTotal` | - |  | Yerel para birimiyle toplam belge iskontosu * |
| `Loc_TaxBase` | - |  | Yerel para birimiyle KDV matrahı * |
| `Loc_NetAmount` | - |  | Yerel para birimiyle net tutar * |
| `OrderHeaderID` | uniqueidentifier |  | Sipariş başlığının kimliği * |
| `OrderLineID` | uniqueidentifier |  | Sipariş satırının kimliği * |
| `ShipmentHeaderID` | uniqueidentifier |  | Sevkiyat başlığının kimliği * |
