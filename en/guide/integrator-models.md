# Integrator Models

[← Home](../README.md) · [Türkçe](../../nebim/integrator-modelleri.md)

The Nebim V3 Integrator is the web service used to create records from outside the program. Each record type has a `ModelType` number. Use these models instead of writing to the tables by hand.

This page is not a list of tables. The field names belong to the JSON model; the table and field names in the database may differ. For example, `CustomerCode` and `VendorCode` in the model are stored as `CurrAccCode` in the table. The page was added because it shows what the program asks for in areas whose tables were not found in an open source, such as banks, checks and general ledger vouchers.

Source: [cemyeten/nebim-v3-integrator-docs](https://github.com/cemyeten/nebim-v3-integrator-docs) (MIT).

## Cards

| Model | Record | Main fields |
|---|---|---|
| 2 | Wholesale customer | `CurrAccCode`, `CurrAccDescription`, `CreditLimit`, `CustomerTypeCode`, `TaxNumber`, `PostalAddresses`, `Communications` |
| 3 | Retail customer | `CurrAccCode`, `FirstName`, `LastName`, `IdentityNum`, `PostalAddresses` |
| 4 | Product | `ItemTypeCode`, `ItemCode`, `ItemDescription`, `ItemDimTypeCode`, `ItemTaxGrCode`, `Variants` |
| 28 | Material | |
| 29 | Fixed asset | |
| 31 | Employee | `CurrAccCode`, `CostCenterCode`, `BankCode`, `IBAN`, `PersonalInfo` |
| 69 | Vendor | |
| 113 | Attribute | |
| 114, 115, 116, 117 | Color and three dimensions | |
| 118 | Salesperson | |
| 150 | Store | |
| 187, 188, 189, 190 | Country, region, province, district | |
| 215 | Ledger account | |
| 227 | Lot | |

## Orders

| Model | Record | Main fields |
|---|---|---|
| 5 | Wholesale order (WS) | `CustomerCode`, `OrderDate`, `Lines`, `Discounts`, `Payments`, `OrdersViaInternetInfo` |
| 6 | Retail order (R) | `CustomerCode`, `PosTerminalID`, `Lines`, `Payments`, `OrdersViaInternetInfo` |
| 9 | Wholesale purchase order (BP) | |
| 13 | Expense purchase order (EP) | `VendorCode`, `Lines`, `PriceVI` |
| 10, 11, 12, 14, 15 | Consignment purchase, consignment sales, dealer, export and import orders | |
| 16 | Installment sales order (RI) | `PaymentPlanCode`, `IsCreditSale`, `Lines`, `Payments` |
| 34 | Order cancellation | `OrderNumber`, `Lines`, `OrderCancelReasonCode` |
| 85, 90 | Purchase and sales offers (BP, WS) | |
| 95 | Advance shipping notice (BP) | |
| 121 | Store order (S) | `StoreCode`, `ToStoreCode`, `ToWarehouseCode`, `Lines` |
| 210 | Purchase request | |

## Reservation, dispatch and picking

| Model | Record | Main fields |
|---|---|---|
| 65, 67 | Reservation (R, WS) | `ReserveDate`, `Lines`, `OrderLineID` |
| 66 | Reservation for a transfer to a store | `ReserveDate`, `ToStoreCode`, `ToWarehouseCode`, `Lines` |
| 82, 84 | Dispatch order (R, WS) | `CustomerCode`, `Lines`, `ReserveLineID` |
| 105, 108 | Picking and packing (R, WS) | `PickingDate`, `PackageNumber`, `PackedWeight`, `Lines` |
| 111 | Allocation | |
| 112 | Transfer plan | |

## Delivery notes, transfers and stock counts

| Model | Record | Main fields |
|---|---|---|
| 51 | Purchase delivery note (BP) | `VendorCode`, `ShippingDate`, `Lines`, `OrderAsnLineID`, `OrderLineID` |
| 50 | Consignment purchase delivery note (CP) | `ShippingNumber`, `ImportFileNumber`, `Lines` |
| 58, 60 | Sales delivery note (R, WS) | |
| 59 | Transfer between stores (S) | `StoreCode`, `ToStoreCode`, `ToWarehouseCode`, `StoreTransferType`, `Lines` |
| 109 | Transfer between office warehouses (WT) | `WarehouseCode`, `ToWarehouseCode`, `IsTransferApproved`, `Lines` |
| 142 | Stock count adjustment | `InnerProcessType` (2 CI, 1 CO), `WarehouseCode`, `Lines` |
| 162, 163 | Cost adjustment (internal transaction, purchase invoice) | `AdjustCostMethodCode`, `Amount`, `CostLines` |

## Invoices and campaigns

| Model | Record | Main fields |
|---|---|---|
| 7, 8 | Wholesale and retail sales invoice (WS, R) | `CustomerCode`, `InvoiceDate`, `Lines`, `Payments`, `IsReturn` |
| 19 | Wholesale purchase invoice (BP) | `VendorCode`, `InvoiceDate`, `Series`, `SeriesNumber`, `Lines` |
| 23, 195 | Expense purchase and sales invoice (EP, EXS) | |
| 24 | Export invoice (ES) | `ExportFileNumber`, `DocCurrencyCode`, `Lines` |
| 26 | Installment sales invoice (RI) | `PaymentPlanCode`, `DocumentTypeCode`, `Payments` |
| 46 | Price list | |
| 47 | Discount points | |
| 68 | Gift card | |
| 126 | Discount voucher | `SerialNumber`, `Amount`, `DiscountRate`, `FirstValidDate`, `LastValidDate`, `IsUsed` |

## Finance and accounting

| Model | Record | Main fields |
|---|---|---|
| 35 | General ledger voucher | |
| 91 | Credit card collection | `CurrAccCode`, `PaymentDate`, `CreditCardTypeCode`, `CreditCardInstallmentCount`, `Amount` |
| 92, 94 | Other debits or credits for customers and vendors | `DebitTypeCode`, `DebitReasonCode`, `DueDate`, `DebitAmount`, `CreditAmount` |
| 98 | Bank transfer | `BankTransTypeCode`, `BankAccountCode`, `CurrAccCode`, `Amount` |
| 99 | Cash collection and payment | |
| 100, 101 | Debit and credit notes | |
| 130, 131 | Check and check transaction | |
| 145, 146, 147 | Notes receivable, notes payable, note transaction | |
| 149 | Bank transaction document | `BankOpTypeCode`, `GLAccCode`, `CostCenterCode`, `Debit`, `Credit` |
| 229 | Transfer between own bank accounts | |

## Other

| Model | Record | Main fields |
|---|---|---|
| 1 | Sign-in | |
| 30 | Service support form | `ProductCode`, `SupportTypeCode`, `RequestDate`, `Lines` |
| 32 | Run a saved query (`RunQuery`) | `QueryName`, `Criteria`, `Skip`, `Take` |
| 33 | Run a procedure (`RunProc`) | `ProcName`, `Parameters` |
| 73 | Store visitor count | `CurrentDate`, `CurrentHour`, `InVisitorCount`, `OutVisitorCount` |

A query to be run with `RunQuery` is first saved in the [`bsReportQuery`](../modules/08-genel.md#bsreportquery) table of the `NebimV3Master` database.

Models with an empty "Main fields" column are named in the source without an example.
