# Integrator Modelleri

[← Ana sayfa](../README.md)

Nebim V3 Integrator, dışarıdan kayıt açmak için kullanılan web servisidir. Her kayıt türünün bir `ModelType` numarası vardır. Tablolara elle yazmak yerine bu modelleri kullanın.

Bu sayfa tablo listesi değildir. Alan adları JSON modelindedir; veritabanındaki tablo ve alan adı farklı olabilir. Örneğin modeldeki `CustomerCode` ve `VendorCode`, tabloda `CurrAccCode` olarak durur. Tablosu açık kaynakta bulunamayan konularda (banka, çek, muhasebe fişi gibi) programın hangi bilgileri istediğini gösterdiği için eklendi.

Kaynak: [cemyeten/nebim-v3-integrator-docs](https://github.com/cemyeten/nebim-v3-integrator-docs) (MIT).

## Kartlar

| Model | Kayıt | Öne çıkan alanlar |
|---|---|---|
| 2 | Toptan müşteri | `CurrAccCode`, `CurrAccDescription`, `CreditLimit`, `CustomerTypeCode`, `TaxNumber`, `PostalAddresses`, `Communications` |
| 3 | Perakende müşteri | `CurrAccCode`, `FirstName`, `LastName`, `IdentityNum`, `PostalAddresses` |
| 4 | Ürün | `ItemTypeCode`, `ItemCode`, `ItemDescription`, `ItemDimTypeCode`, `ItemTaxGrCode`, `Variants` |
| 28 | Malzeme | |
| 29 | Sabit kıymet | |
| 31 | Personel | `CurrAccCode`, `CostCenterCode`, `BankCode`, `IBAN`, `PersonalInfo` |
| 69 | Tedarikçi | |
| 113 | Özellik | |
| 114, 115, 116, 117 | Renk ve üç boyut | |
| 118 | Satış elemanı | |
| 150 | Mağaza | |
| 187, 188, 189, 190 | Ülke, bölge, il, ilçe | |
| 215 | Muhasebe hesabı | |
| 227 | Lot | |

## Sipariş

| Model | Kayıt | Öne çıkan alanlar |
|---|---|---|
| 5 | Toptan satış siparişi (WS) | `CustomerCode`, `OrderDate`, `Lines`, `Discounts`, `Payments`, `OrdersViaInternetInfo` |
| 6 | Perakende satış siparişi (R) | `CustomerCode`, `PosTerminalID`, `Lines`, `Payments`, `OrdersViaInternetInfo` |
| 9 | Toptan alış siparişi (BP) | |
| 13 | Masraf alış siparişi (EP) | `VendorCode`, `Lines`, `PriceVI` |
| 10, 11, 12, 14, 15 | Konsinye alış, konsinye satış, bayi, ihracat ve ithalat siparişi | |
| 16 | Taksitli satış siparişi (RI) | `PaymentPlanCode`, `IsCreditSale`, `Lines`, `Payments` |
| 34 | Sipariş iptali | `OrderNumber`, `Lines`, `OrderCancelReasonCode` |
| 85, 90 | Alış ve satış teklifi (BP, WS) | |
| 95 | Ön sevk bildirimi (BP) | |
| 121 | Mağaza siparişi (S) | `StoreCode`, `ToStoreCode`, `ToWarehouseCode`, `Lines` |
| 210 | Satın alma talebi | |

## Rezervasyon, sevk emri ve toplama

| Model | Kayıt | Öne çıkan alanlar |
|---|---|---|
| 65, 67 | Rezervasyon (R, WS) | `ReserveDate`, `Lines`, `OrderLineID` |
| 66 | Mağazaya transfer rezervasyonu | `ReserveDate`, `ToStoreCode`, `ToWarehouseCode`, `Lines` |
| 82, 84 | Sevk emri (R, WS) | `CustomerCode`, `Lines`, `ReserveLineID` |
| 105, 108 | Toplama ve paketleme (R, WS) | `PickingDate`, `PackageNumber`, `PackedWeight`, `Lines` |
| 111 | Tahsisat | |
| 112 | Transfer planı | |

## İrsaliye, transfer ve sayım

| Model | Kayıt | Öne çıkan alanlar |
|---|---|---|
| 51 | Alış irsaliyesi (BP) | `VendorCode`, `ShippingDate`, `Lines`, `OrderAsnLineID`, `OrderLineID` |
| 50 | Konsinye alış irsaliyesi (CP) | `ShippingNumber`, `ImportFileNumber`, `Lines` |
| 58, 60 | Satış irsaliyesi (R, WS) | |
| 59 | Mağazalar arası transfer (S) | `StoreCode`, `ToStoreCode`, `ToWarehouseCode`, `StoreTransferType`, `Lines` |
| 109 | Ofis depoları arası transfer (WT) | `WarehouseCode`, `ToWarehouseCode`, `IsTransferApproved`, `Lines` |
| 142 | Sayım eşitleme | `InnerProcessType` (2 CI, 1 CO), `WarehouseCode`, `Lines` |
| 162, 163 | Maliyet düzeltme (dahili işlem, alış faturası) | `AdjustCostMethodCode`, `Amount`, `CostLines` |

## Fatura ve kampanya

| Model | Kayıt | Öne çıkan alanlar |
|---|---|---|
| 7, 8 | Toptan ve perakende satış faturası (WS, R) | `CustomerCode`, `InvoiceDate`, `Lines`, `Payments`, `IsReturn` |
| 19 | Toptan alış faturası (BP) | `VendorCode`, `InvoiceDate`, `Series`, `SeriesNumber`, `Lines` |
| 23, 195 | Masraf alış ve satış faturası (EP, EXS) | |
| 24 | İhracat faturası (ES) | `ExportFileNumber`, `DocCurrencyCode`, `Lines` |
| 26 | Taksitli satış faturası (RI) | `PaymentPlanCode`, `DocumentTypeCode`, `Payments` |
| 46 | Fiyat listesi | |
| 47 | İndirim puanı | |
| 68 | Hediye kartı | |
| 126 | İndirim çeki | `SerialNumber`, `Amount`, `DiscountRate`, `FirstValidDate`, `LastValidDate`, `IsUsed` |

## Finans ve muhasebe

| Model | Kayıt | Öne çıkan alanlar |
|---|---|---|
| 35 | Muhasebe fişi | |
| 91 | Kredi kartı tahsilatı | `CurrAccCode`, `PaymentDate`, `CreditCardTypeCode`, `CreditCardInstallmentCount`, `Amount` |
| 92, 94 | Müşteri ve tedarikçi için diğer borç ya da alacak | `DebitTypeCode`, `DebitReasonCode`, `DueDate`, `DebitAmount`, `CreditAmount` |
| 98 | Havale ve EFT | `BankTransTypeCode`, `BankAccountCode`, `CurrAccCode`, `Amount` |
| 99 | Kasa tahsilat ve ödemesi | |
| 100, 101 | Borç ve alacak dekontu | |
| 130, 131 | Çek ve çek hareketi | |
| 145, 146, 147 | Alacak senedi, borç senedi, senet hareketi | |
| 149 | Banka işlem fişi | `BankOpTypeCode`, `GLAccCode`, `CostCenterCode`, `Debit`, `Credit` |
| 229 | Bankalar arası virman | |

## Diğer

| Model | Kayıt | Öne çıkan alanlar |
|---|---|---|
| 1 | Oturum açma | |
| 30 | Servis destek formu | `ProductCode`, `SupportTypeCode`, `RequestDate`, `Lines` |
| 32 | Kayıtlı sorgu çalıştırma (`RunQuery`) | `QueryName`, `Criteria`, `Skip`, `Take` |
| 33 | Yordam çalıştırma (`RunProc`) | `ProcName`, `Parameters` |
| 73 | Mağaza ziyaretçi sayısı | `CurrentDate`, `CurrentHour`, `InVisitorCount`, `OutVisitorCount` |

`RunQuery` ile çalıştırılacak sorgu önce `NebimV3Master` veritabanındaki [`bsReportQuery`](../moduller/08-genel.md#bsreportquery) tablosuna kaydedilir.

"Öne çıkan alanlar" sütunu boş olan modellerin adı kaynakta geçiyor, örneği yok.
