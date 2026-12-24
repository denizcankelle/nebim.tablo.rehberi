# Invoices

[← Home](../README.md) · [Türkçe](../../moduller/06-fatura.md) · 11 tables

| Table | Description |
|---|---|
| [`trInvoiceHeader`](#trinvoiceheader) | Invoice headers; sales, purchase and expense invoices are in the same table |
| [`trInvoiceLine`](#trinvoiceline) | Invoice lines |
| [`AllInvoices`](#allinvoices) | View that combines the invoice header, line and amount |
| [`trInvoiceLineCurrency`](#trinvoicelinecurrency) | Price, discounts and amounts of the invoice line by currency * |
| [`tpInvoicePostalAddress`](#tpinvoicepostaladdress) | Address and title written for the invoice * |
| [`tpSalesViaInternetInfo`](#tpsalesviainternetinfo) | Site and payment information of online sales invoices * |
| [`cdSalesperson`](#cdsalesperson) | Salespeople * |
| [`cdReturnReasonDesc`](#cdreturnreasondesc) | Names of return reasons * |
| [`bsTaxTypeDesc`](#bstaxtypedesc) | Tax type names * |
| [`tpInvoiceEArchieveXML`](#tpinvoiceearchievexml) | Link of the e-Archive invoice * |
| [`trSupportRequestHeader`](#trsupportrequestheader) | Support (service) requests * |

## trInvoiceHeader

Invoice headers; sales, purchase and expense invoices are in the same table

> In sales reports, choose the sales processes with `ProcessCode` (such as R, WS) and separate returns with `IsReturn`.

> `InvoiceNumber` differs from the e-invoice number the customer has (`EInvoiceNumber`).

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | ID of the invoice header |
| `InvoiceNumber` | - |  | Nebim number of the invoice |
| `EInvoiceNumber` | - |  | E-invoice or e-archive number * |
| `InvoiceTypeCode` | - |  | Invoice type * |
| `InvoiceDate` | - |  | Invoice date |
| `InvoiceTime` | - |  | Invoice time * |
| `ProcessCode` | - |  | Process code (R retail sales, WS wholesale, BP wholesale purchase, S transfer to a store) |
| `IsReturn` | - |  | Is it a return? (0 no, 1 yes) |
| `Series` | - |  | Document series * |
| `SeriesNumber` | - |  | Number of the document within the series * |
| `Description` | - |  | Document description |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code |
| `BillingPostalAddressID` | uniqueidentifier |  | ID of the billing address * |
| `CompanyCode` | numeric | 4,0 | Company code * |
| `OfficeCode` | nvarchar | 10 | Office code * |
| `StoreCode` | nvarchar | 30 | Account code of the store; empty text for transactions not made in a store |
| `WarehouseCode` | nvarchar | 10 | Warehouse code |
| `DocCurrencyCode` | - |  | Document currency |
| `LocalCurrencyCode` | - |  | Local currency * |
| `DeliveryCompanyCode` | - |  | Carrier code * |
| `CurrAccTypeCode` | tinyint |  | Account type * |
| `TaxTypeCode` | - |  | Tax type * |
| `ApplicationCode` | - |  | Type of the document the invoice comes from * |
| `ApplicationID` | uniqueidentifier |  | ID of the document the invoice comes from * |
| `ContactID` | uniqueidentifier |  | Contact person * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `StoreCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | CurrAccTypeCode = 5 and StoreCode = CurrAccCode |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `DeliveryCompanyCode` | [`cdDeliveryCompanyDesc`](05-sevkiyat.md#cddeliverycompanydesc) | DeliveryCompanyCode and LangCode |

## trInvoiceLine

Invoice lines

> Quantities can be negative on return lines. If you both exclude returns with `IsReturn` and sum negative quantities, you subtract them twice; use `ABS(Qty1)` and take the sign from `IsReturn`.

> `Qty1 * Price` is a rough amount without discounts. For the net amount, use `Doc_NetAmount` in the `AllInvoices` view.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | ID of the invoice header |
| `ItemTypeCode` | tinyint |  | Item type (1 product) * |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size * |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used * |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used * |
| `Qty1` | float |  | Quantity (first unit) |
| `Price` | - |  | Unit price |
| `UsedBarcode` | nvarchar | 30 | Barcode scanned in the transaction * |
| `LineDescription` | - |  | Line description * |
| `ReturnReasonCode` | - |  | Return reason * |
| `OrderLineID` | uniqueidentifier |  | Linked order line * |
| `CreatedDate` | datetime |  | Creation time of the record |
| `InvoiceLineID` | uniqueidentifier |  | ID of the invoice line * |
| `ColorCode` | nvarchar | 10 | Color code * |
| `ShipmentLineID` | uniqueidentifier |  | Linked delivery line * |
| `Qty2` | float |  | Quantity (second unit) * |
| `DocCurrencyCode` | - |  | Document currency * |
| `VatCode` | - |  | VAT code * |
| `VatRate` | - |  | VAT rate * |
| `PCTCode` | - |  | Special consumption tax code * |
| `PCTRate` | - |  | Special consumption tax rate * |
| `SalespersonCode` | - |  | Salesperson * |
| `SupportRequestHeaderID` | uniqueidentifier |  | Linked support request * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |
| `OrderLineID` | [`trOrderLine`](04-siparis.md#trorderline) | OrderLineID = OrderLineID |
| `ReturnReasonCode` | [`cdReturnReasonDesc`](#cdreturnreasondesc) | ReturnReasonCode and LangCode |

## AllInvoices

View that combines the invoice header, line and amount

> It is a view, not a table; it returns one record per invoice line. It can be slow over long date ranges.

> The easiest way to get the net amount after discounts. The prefixes `Doc_`, `Loc_` and `Com_` show the same amount in the document, local and company currency; do not add them together.

> Separate returns without relying on the sign: `CASE WHEN IsReturn = 1 THEN -ABS(Doc_NetAmount) ELSE ABS(Doc_NetAmount) END`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | ID of the invoice header |
| `InvoiceLineID` | uniqueidentifier |  | ID of the invoice line * |
| `InvoiceNumber` | - |  | Nebim number of the invoice * |
| `InvoiceDate` | - |  | Invoice date * |
| `ProcessCode` | - |  | Process code (R retail sales, WS wholesale, BP wholesale purchase, S transfer to a store) * |
| `IsReturn` | - |  | Is it a return? (0 no, 1 yes) * |
| `CompanyCode` | numeric | 4,0 | Company code * |
| `OfficeCode` | nvarchar | 10 | Office code * |
| `StoreTypeCode` | - |  | Account type of the store (5) * |
| `StoreCode` | nvarchar | 30 | Account code of the store; empty text for transactions not made in a store * |
| `WarehouseCode` | nvarchar | 10 | Warehouse code * |
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) * |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code * |
| `SalespersonCode` | - |  | Salesperson code * |
| `ItemTypeCode` | tinyint |  | Item type (1 product) * |
| `ItemCode` | nvarchar | 30 | Product (model) code * |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color * |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size * |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used * |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used * |
| `Qty1` | float |  | Quantity (first unit) * |
| `Qty2` | float |  | Quantity in the second unit * |
| `Price` | - |  | Unit price * |
| `PriceCurrencyCode` | - |  | Currency of the price * |
| `VatRate` | - |  | VAT rate * |
| `Doc_CurrencyCode` | - |  | Document currency * |
| `Doc_Amount` | - |  | Amount in the document currency * |
| `Doc_NetAmount` | - |  | Net amount in the document currency |
| `Doc_Vat` | - |  | VAT in the document currency * |
| `Loc_CurrencyCode` | - |  | Local currency * |
| `Loc_Amount` | - |  | Amount in the local currency * |
| `Loc_NetAmount` | - |  | Net amount in the local currency * |
| `Loc_Vat` | - |  | VAT in the local currency * |
| `Com_CurrencyCode` | - |  | Company currency * |
| `Com_Amount` | - |  | Amount in the company currency * |
| `Com_NetAmount` | - |  | Net amount in the company currency * |
| `Com_Vat` | - |  | VAT in the company currency * |
| `ReturnReasonCode` | - |  | Return reason * |
| `PaymentMethodCode` | - |  | Payment method * |
| `CreatedDate` | datetime |  | Creation time of the record * |
| `LastUpdatedDate` | datetime |  | Time of the last change * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Type and code together |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | All six fields |

## trInvoiceLineCurrency

Price, discounts and amounts of the invoice line by currency *

> The same line has a separate record for each currency. If you sum without choosing one with `CurrencyCode`, the amount is multiplied.

> The suffix `VI` in field names means the amount includes VAT.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InvoiceLineID` | uniqueidentifier |  | ID of the invoice line * |
| `CurrencyCode` | - |  | Currency * |
| `ExchangeRate` | - |  | Exchange rate * |
| `Price` | - |  | Unit price excluding VAT * |
| `PriceVI` | - |  | Unit price including VAT * |
| `Amount` | - |  | Amount excluding VAT * |
| `AmountVI` | - |  | Amount including VAT * |
| `LDiscount1` | - |  | Line discount 1 * |
| `LDiscount2` | - |  | Line discount 2 * |
| `LDiscount3` | - |  | Line discount 3 * |
| `LDiscount4` | - |  | Line discount 4 * |
| `LDiscount5` | - |  | Line discount 5 * |
| `TDiscount1` | - |  | Share of document discount 1 on the line * |
| `TDiscount2` | - |  | Share of document discount 2 on the line * |
| `TDiscount3` | - |  | Share of document discount 3 on the line * |
| `TDiscount4` | - |  | Share of document discount 4 on the line * |
| `TDiscount5` | - |  | Share of document discount 5 on the line * |
| `TaxBase` | - |  | VAT base * |
| `Vat` | - |  | VAT amount * |
| `NetAmount` | - |  | Net amount * |
| `LDiscountVI1` | - |  | Line discount 1, including VAT * |
| `LDiscountVI2` | - |  | Line discount 2, including VAT * |
| `LDiscountVI3` | - |  | Line discount 3, including VAT * |
| `LDiscountVI4` | - |  | Line discount 4, including VAT * |
| `LDiscountVI5` | - |  | Line discount 5, including VAT * |
| `TDiscountVI1` | - |  | Invoice discount 1, including VAT * |
| `TDiscountVI2` | - |  | Invoice discount 2, including VAT * |
| `TDiscountVI3` | - |  | Invoice discount 3, including VAT * |
| `TDiscountVI4` | - |  | Invoice discount 4, including VAT * |
| `TDiscountVI5` | - |  | Invoice discount 5, including VAT * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InvoiceLineID` | [`trInvoiceLine`](#trinvoiceline) | InvoiceLineID = InvoiceLineID |

## tpInvoicePostalAddress

Address and title written for the invoice *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | ID of the invoice header * |
| `CompanyName` | - |  | Company title * |
| `IdentityNum` | - |  | Turkish national ID number * |
| `TaxNumber` | - |  | Tax number * |
| `TaxOfficeCode` | - |  | Tax office code * |
| `Address` | - |  | Full address * |
| `CountryCode` | - |  | Country code * |
| `CityCode` | - |  | Province code * |
| `DistrictCode` | - |  | District code * |
| `ZipCode` | - |  | Postal code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |

## tpSalesViaInternetInfo

Site and payment information of online sales invoices *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | ID of the invoice header * |
| `SalesURL` | - |  | Site where the sale was made * |
| `PaymentTypeDescription` | - |  | Payment method * |
| `PaymentAgent` | - |  | Payment intermediary * |
| `PaymentDate` | - |  | Payment date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |

## cdSalesperson

Salespeople *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SalespersonCode` | - |  | Salesperson code * |
| `FirstLastName` | - |  | First and last name * |

## cdReturnReasonDesc

Names of return reasons *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ReturnReasonCode` | - |  | Return reason code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `ReturnReasonDescription` | - |  | Name of the return reason * |

## bsTaxTypeDesc

Tax type names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxTypeCode` | - |  | Tax type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `TaxTypeDescription` | - |  | Name of the tax type * |

## tpInvoiceEArchieveXML

Link of the e-Archive invoice *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InvoiceHeaderID` | uniqueidentifier |  | ID of the invoice header * |
| `InvoiceUrl` | - |  | Address where the invoice can be viewed * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InvoiceHeaderID` | [`trInvoiceHeader`](#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |

## trSupportRequestHeader

Support (service) requests *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SupportRequestHeaderID` | uniqueidentifier |  | ID of the support request * |
| `SupportRequestNumber` | - |  | Support request number * |
