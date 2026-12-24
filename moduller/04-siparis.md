# Sipariş Modülü

[← Ana sayfa](../README.md) · 13 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`trOrderHeader`](#trorderheader) | Sipariş başlıkları; satış, alış ve transfer siparişleri aynı tablodadır | 39 |
| [`trOrderLine`](#trorderline) | Sipariş satırları | 29 |
| [`stOrder`](#storder) | Açık siparişler: sevk edilmemiş kalan miktarlar | 2 |
| [`stReserve`](#streserve) | Rezerve edilmiş miktarlar * | 2 |
| [`trOrderAsnHeader`](#trorderasnheader) | Tedarikçinin ön sevk bildirimi (ASN) başlıkları * | 11 |
| [`cdContainerTypeDesc`](#cdcontainertypedesc) | Araç ve konteyner tipi adları * | 2 |
| [`trOrderLineCurrency`](#trorderlinecurrency) | Sipariş satırının para birimine göre tutarları * | 5 |
| [`tpOrderPostalAddress`](#tporderpostaladdress) | Siparişe özel yazılan teslimat ve fatura adresi * | 12 |
| [`tpOrdersViaInternetInfo`](#tpordersviainternetinfo) | İnternet siparişlerinin site ve ödeme bilgisi * | 5 |
| [`trOrderPaymentPlan`](#trorderpaymentplan) | Siparişin ödeme planı * | 6 |
| [`tpOrderCancelDetailHeader`](#tpordercanceldetailheader) | Siparişi iade faturasına bağlayan kayıtlar * | 2 |
| [`trReserveHeader`](#trreserveheader) | Rezervasyon başlıkları: siparişe stok ayırma * | 1 |
| [`trReserveLine`](#trreserveline) | Rezervasyon satırları: hangi sipariş satırına kaç adet ayrıldığı * | 3 |

## trOrderHeader

Sipariş başlıkları; satış, alış ve transfer siparişleri aynı tablodadır

> Satışla alışı `ProcessCode` ayırır. Bu koşulu yazmazsanız ikisi birlikte toplanır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | Sipariş başlığının kimliği |
| `OrderNumber` | nvarchar | 30 | Siparişin Nebim numarası |
| `OrderDate` | date |  | Sipariş tarihi |
| `OrderTime` | time |  | Sipariş saati |
| `ProcessCode` | - |  | Süreç kodu (R perakende satış, WS toptan satış, BP toptan alış, S mağazaya transfer gibi) |
| `DocumentNumber` | - |  | Belge numarası |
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
| `OrdererCompanyCode` | numeric | 4,0 | Siparişi veren şirket |
| `OrdererOfficeCode` | nvarchar | 10 | Siparişi veren ofis |
| `OrdererStoreCode` | nvarchar | 30 | Siparişi veren mağaza |
| `PaymentTerm` | - |  | Ödeme vadesi |
| `AverageDueDate` | date |  | Ortalama vade tarihi |
| `IsCompleted` | bit |  | Fiş tamamlandı mı? |
| `IsPrinted` | - |  | Fiş basıldı mı? |
| `IsLocked` | - |  | Fiş kilitli mi? |
| `IsClosed` | - |  | Sipariş kapatıldı mı? |
| `IsSuspended` | - |  | Sipariş askıda mı? |
| `IsCancelOrder` | - |  | İptal siparişi mi? |
| `UserLocked` | - |  | Kullanıcı kilitledi mi? |
| `CreditableConfirmedUser` | nvarchar | 20 | Kredi onayını veren kullanıcı |
| `CreditableConfirmedDate` | date |  | Kredi onay tarihi |
| `ApplicationID` | uniqueidentifier |  | Kaydı oluşturan belgenin kimliği |
| `CreatedUserName` | nvarchar | 20 | Kaydı oluşturan kullanıcı |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Tip ve kod birlikte |
| `OfficeCode` | [`cdOffice`](08-genel.md#cdoffice) | OfficeCode = OfficeCode |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ShippingPostalAddressID` | [`prCurrAccPostalAddress`](01-cari-hesap.md#prcurraccpostaladdress) | ShippingPostalAddressID = PostalAddressID |
| `BillingPostalAddressID` | [`prCurrAccPostalAddress`](01-cari-hesap.md#prcurraccpostaladdress) | BillingPostalAddressID = PostalAddressID |

## trOrderLine

Sipariş satırları

> Kalan miktarı kendiniz hesaplamak yerine `stOrder` tablosunu kullanın.

> Boş tarihler `NULL` değil `1900-01-01` olabilir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderLineID` | uniqueidentifier |  | Sipariş satırının kimliği |
| `OrderHeaderID` | uniqueidentifier |  | Sipariş başlığının kimliği |
| `SortOrder` | - |  | Sıra numarası |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin |
| `Qty1` | float |  | Sipariş miktarı |
| `Qty2` | float |  | İkinci birimden miktar |
| `CancelQty1` | float |  | İptal edilen miktar |
| `CancelQty2` | float |  | İkinci birimden iptal edilen miktar |
| `CancelDate` | date |  | İptal tarihi |
| `OrderCancelReasonCode` | - |  | İptal nedeni |
| `ClosedDate` | date |  | Kapanış tarihi |
| `DeliveryDate` | date |  | Teslim tarihi |
| `PlannedDateOfLading` | date |  | Planlanan yükleme tarihi |
| `Price` | - |  | Birim fiyat * |
| `UsedBarcode` | nvarchar | 30 | İşlemde okutulan barkod |
| `LineDescription` | - |  | Satır açıklaması |
| `PriceListLineID` | - |  | Fiyatın alındığı fiyat listesi satırı |
| `PurchaseRequisitionLineID` | - |  | Satın alma talebi satırının kimliği |
| `SupportRequestHeaderID` | - |  | Servis destek formunun kimliği |
| `CreatedUserName` | nvarchar | 20 | Kaydı oluşturan kullanıcı |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı |
| `IsClosed` | - |  | Satır kapandıysa 1 * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | Altı alanın hepsi |
| `PriceListLineID` | [`trPriceListLine`](03-fiyat.md#trpricelistline) | Fiyat listesi satırının kimliği |

## stOrder

Açık siparişler: sevk edilmemiş kalan miktarlar

> Nebim bu tabloyu kendi tetikleyicileriyle günceller; elle değiştirmeyin.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderLineID` | uniqueidentifier |  | Sipariş satırının kimliği |
| `Qty1` | float |  | Kalan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OrderLineID` | [`trOrderLine`](#trorderline) | OrderLineID = OrderLineID |

## stReserve

Rezerve edilmiş miktarlar *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Qty1` | float |  | Rezerve miktar * |
| `FcQty1` | - |  | Rezerve miktarla birlikte tutulan ikinci miktar alanı, anlamı doğrulanamadı * |

## trOrderAsnHeader

Tedarikçinin ön sevk bildirimi (ASN) başlıkları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderAsnHeaderID` | uniqueidentifier |  | Ön sevk bildiriminin kimliği * |
| `OrderAsnNumber` | - |  | Bildirim numarası * |
| `OrderAsnDate` | - |  | Bildirim tarihi * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `ContainerTypeCode` | - |  | Araç ya da konteyner tipi * |
| `TotalPackage` | int |  | Toplam koli sayısı * |
| `TotalCHW` | float |  | Toplam CHW değeri, anlamı doğrulanamadı * |
| `OfficeCode` | nvarchar | 10 | Ofis kodu * |
| `WarehouseCode` | nvarchar | 10 | Depo kodu * |
| `IsCompleted` | bit |  | Fiş tamamlandı mı? * |
| `IsConfirmed` | bit |  | Bildirim onaylandı mı? * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | CurrAccTypeCode = 1 ile birlikte |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ContainerTypeCode` | [`cdContainerTypeDesc`](#cdcontainertypedesc) | ContainerTypeCode = ContainerTypeCode |

## cdContainerTypeDesc

Araç ve konteyner tipi adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContainerTypeCode` | - |  | Araç ya da konteyner tipi * |
| `ContainerTypeDescription` | - |  | Tipin adı * |

## trOrderLineCurrency

Sipariş satırının para birimine göre tutarları *

> Aynı satır her para birimi için ayrı kayıttır. `CurrencyCode` ile tek para birimi seçmeden toplarsanız tutar katlanır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderLineID` | uniqueidentifier |  | Sipariş satırının kimliği * |
| `CurrencyCode` | - |  | Para birimi * |
| `NetAmount` | - |  | Net tutar * |
| `AmountVI` | - |  | KDV dahil tutar * |
| `Vat` | - |  | KDV tutarı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OrderLineID` | [`trOrderLine`](#trorderline) | OrderLineID = OrderLineID |

## tpOrderPostalAddress

Siparişe özel yazılan teslimat ve fatura adresi *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | Sipariş başlığının kimliği * |
| `FirstLastName` | - |  | Ad ve soyad * |
| `FirstName` | - |  | Ad * |
| `LastName` | - |  | Soyad * |
| `CompanyName` | - |  | Firma unvanı * |
| `Address` | - |  | Açık adres * |
| `CityCode` | - |  | İl kodu * |
| `DistrictCode` | - |  | İlçe kodu * |
| `IdentityNum` | - |  | T.C. kimlik numarası * |
| `TaxNumber` | - |  | Vergi numarası * |
| `TaxOfficeCode` | - |  | Vergi dairesi kodu * |
| `ZipCode` | - |  | Posta kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |

## tpOrdersViaInternetInfo

İnternet siparişlerinin site ve ödeme bilgisi *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | Sipariş başlığının kimliği * |
| `SalesURL` | - |  | Satışın yapıldığı site * |
| `PaymentTypeDescription` | - |  | Ödeme şekli * |
| `PaymentAgent` | - |  | Ödeme aracısı * |
| `PaymentDate` | - |  | Ödeme tarihi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |

## trOrderPaymentPlan

Siparişin ödeme planı *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | Sipariş başlığının kimliği * |
| `DueDate` | - |  | Vade tarihi * |
| `Amount` | - |  | Taksit tutarı * |
| `PaidAmount` | - |  | Ödenen tutar * |
| `CanceledAmount` | - |  | İptal edilen tutar * |
| `IsClosed` | - |  | Taksit kapandı mı? * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |

## tpOrderCancelDetailHeader

Siparişi iade faturasına bağlayan kayıtlar *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | Sipariş başlığının kimliği * |
| `InvoiceHeaderID` | uniqueidentifier |  | İade faturasının kimliği * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |
| `InvoiceHeaderID` | [`trInvoiceHeader`](06-fatura.md#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |

## trReserveHeader

Rezervasyon başlıkları: siparişe stok ayırma *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ReserveHeaderID` | uniqueidentifier |  | Rezervasyon başlığının kimliği * |

## trReserveLine

Rezervasyon satırları: hangi sipariş satırına kaç adet ayrıldığı *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ReserveLineID` | uniqueidentifier |  | Rezervasyon satırının kimliği * |
| `ReserveHeaderID` | uniqueidentifier |  | Rezervasyon başlığının kimliği * |
| `OrderLineID` | uniqueidentifier |  | Bağlı sipariş satırı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ReserveHeaderID` | [`trReserveHeader`](#trreserveheader) | ReserveHeaderID = ReserveHeaderID |
| `OrderLineID` | [`trOrderLine`](#trorderline) | OrderLineID = OrderLineID |
