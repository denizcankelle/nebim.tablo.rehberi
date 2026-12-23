# Most Used Tables and Codes

[← Home](../README.md) · [Türkçe](../../nebim/tablolar.md)

Information marked with `*` was seen in a single source; check it in your own database.

## Where to start?

| Looking for | Table |
|---|---|
| Customer, vendor or store card | [`cdCurrAcc`](../modules/01-cari-hesap.md#cdcurracc), [`cdCurrAccDesc`](../modules/01-cari-hesap.md#cdcurraccdesc) |
| Address, phone, e-mail | [`prCurrAccPostalAddress`](../modules/01-cari-hesap.md#prcurraccpostaladdress), [`prCurrAccCommunication`](../modules/01-cari-hesap.md#prcurracccommunication) |
| Product card and name | [`cdItem`](../modules/02-urun.md#cditem), [`cdItemDesc`](../modules/02-urun.md#cditemdesc) |
| Color and size variants | [`prItemVariant`](../modules/02-urun.md#pritemvariant), [`cdColorDesc`](../modules/02-urun.md#cdcolordesc), [`cdItemDim1`](../modules/02-urun.md#cditemdim1) * |
| Barcode | [`prItemBarcode`](../modules/02-urun.md#pritembarcode) |
| Product attributes such as brand and season | [`prItemAttribute`](../modules/02-urun.md#pritemattribute), [`cdItemAttributeDesc`](../modules/02-urun.md#cditemattributedesc) |
| Base price and price list | [`prItemBasePrice`](../modules/03-fiyat.md#pritembaseprice) *, [`trPriceListLine`](../modules/03-fiyat.md#trpricelistline) |
| Orders | [`trOrderHeader`](../modules/04-siparis.md#trorderheader), [`trOrderLine`](../modules/04-siparis.md#trorderline) |
| Open order quantity | [`stOrder`](../modules/04-siparis.md#storder) |
| Delivery notes and transfers to stores | [`trShipmentHeader`](../modules/05-sevkiyat.md#trshipmentheader), [`trShipmentLine`](../modules/05-sevkiyat.md#trshipmentline) |
| Transfers between office warehouses, stock counts | [`trInnerHeader`](../modules/05-sevkiyat.md#trinnerheader), [`trInnerLine`](../modules/05-sevkiyat.md#trinnerline) |
| Invoices | [`trInvoiceHeader`](../modules/06-fatura.md#trinvoiceheader), [`trInvoiceLine`](../modules/06-fatura.md#trinvoiceline) |
| Net invoice amount (view) | [`AllInvoices`](../modules/06-fatura.md#allinvoices) |
| Stock transactions | [`trStock`](../modules/07-stok-ve-depo.md#trstock) |
| Current stock | [`ItemInventory`](../modules/07-stok-ve-depo.md#iteminventory) |
| Warehouses and offices | [`cdWarehouse`](../modules/07-stok-ve-depo.md#cdwarehouse), [`cdOffice`](../modules/08-genel.md#cdoffice) |
| Missing and surplus goods in approved transfers | [`rpTransferApproved`](../modules/05-sevkiyat.md#rptransferapproved) |
| Account transactions and payments | [`trCurrAccBook`](../modules/09-tahsilat-ve-cari-hareket.md#trcurraccbook) *, [`trPaymentHeader`](../modules/09-tahsilat-ve-cari-hareket.md#trpaymentheader) * |
| Debt and installments of retail customers | [`RetailCustomerTransactions`](../modules/01-cari-hesap.md#retailcustomertransactions) *, [`RetailInstallments`](../modules/01-cari-hesap.md#retailinstallments) * |
| Balance of wholesale accounts | [Built-in functions and procedures](#built-in-functions-and-procedures) * |

## Naming

The first two letters of a table name tell what it holds. The descriptions below were worked out from the tables in this guide; they are not Nebim's official definitions.

| Prefix | What it holds | Example |
|---|---|---|
| `cd` | Card and code definitions | `cdCurrAcc`, `cdItem`, `cdWarehouse` |
| `cd…Desc` | Name of the definition, one row per language | `cdItemDesc`, `cdColorDesc` |
| `bs` | Fixed codes that come with the program | `bsReportQuery` |
| `df` | Default values and structures | `dfGlobalFolder` |
| `pr` | Details linked to a card | `prItemBarcode`, `prCurrAccPostalAddress` |
| `tr` | Transactions (documents) | `trOrderHeader`, `trStock` |
| `tp` | Information added to a document | `tpShipmentHeaderExtension` |
| `st` | Pending quantities that Nebim keeps up to date | `stOrder`, `stReserve` |
| `sr` | Number counters | `srRefNumberProcessFlow` |
| `rp` | Details stored for reports | `rpTransferApproved` |

Tables with the prefixes `au` and `zp` are known to exist, but their content could not be verified. Tables starting with `zt` are mostly added for one company and are not found in other Nebim databases.

Names without a prefix, such as `AllInvoices`, `ItemInventory` and `ProductAttributes`, are views, not tables.

## Headers, lines and IDs

- Documents are kept in two tables: the header in `…Header`, the lines in `…Line`. A line points to its header with `…HeaderID`.
- `…HeaderID` and `…LineID` are of type `uniqueidentifier` (GUID). Do not use them for sorting or for finding the latest record; use the date and the document number.
- The number shown on screen is in a separate field: `OrderNumber`, `ShippingNumber`, `InvoiceNumber`, `InnerNumber`.
- Documents are linked to each other at line level: `trShipmentLine.OrderLineID` and `trInvoiceLine.OrderLineID` * point to the order line.
- Invoice amounts in the document, local and company currency are in the fields of the `AllInvoices` view that start with `Doc_`, `Loc_` and `Com_`.

A document number has four parts: `company-process-stage-number`. The number `1-WS-7-71` is wholesale invoice 71 of company 1.

| Stage (`ProcessFlowCode`) | Meaning |
|---|---|
| 2 | Order |
| 6 | Shipment |
| 7 | Invoice |

## The variant key

A given color and size of a product is identified not by one number but by six fields together: `ItemTypeCode`, `ItemCode`, `ColorCode`, `ItemDim1Code`, `ItemDim2Code`, `ItemDim3Code`. Unused fields hold an empty text, not `NULL`. Stock, barcode, order, delivery note and invoice lines are joined with this key.

## Company, office, store, warehouse

- `CompanyCode` is the company. A Nebim database can hold more than one company.
- `OfficeCode` is the office, linked to the company through `cdOffice`.
- `StoreCode` is the store. Stores have no table of their own; they are in `cdCurrAcc` with account type 5. For transactions outside a store, `StoreCode` is an empty text.
- `WarehouseCode` is the warehouse. Its store is in `cdWarehouse.CurrAccCode` and its office in `cdWarehouse.OfficeCode`.
- `NebimV3Master` is the shared database: users and saved queries (`bsReportQuery`) are there. Cards and documents are in the company database.

## Code lists

### Account type (`CurrAccTypeCode`)

| Code | Meaning |
|---|---|
| 1 | Vendor |
| 3 | Wholesale customer |
| 4 | Retail customer |
| 5 | Store |

There are other types too; they are left out because their meaning could not be verified.

### Process codes (`ProcessCode`)

| Code | Meaning |
|---|---|
| `R` | Retail (cash) sale |
| `RI` | Installment sale |
| `RSD` | Cash sale, delivered later |
| `WS` | Wholesale |
| `ES` | Export sale |
| `CS` | Consignment sale |
| `DS` | Dealer sale |
| `SS` | Service sale |
| `EXS` | Expense sale |
| `BP` | Wholesale purchase |
| `CP` | Consignment purchase |
| `IP` | Import |
| `EP` | Expense purchase |
| `S` | Transfer to a store |

To see which ones are used in your own database:

```sql
SELECT ProcessCode, IsReturn, COUNT(*) AS INVOICE_COUNT, MAX(InvoiceDate) AS LAST_DATE
FROM dbo.trInvoiceHeader
GROUP BY ProcessCode, IsReturn
ORDER BY ProcessCode, IsReturn;
```

### Internal transaction codes (`InnerProcessCode`)

| Code | Meaning |
|---|---|
| `WT` | Transfer between office warehouses |
| `CI`, `CO` | Stock count adjustment documents |

### Item type (`ItemTypeCode`)

| Code | Meaning |
|---|---|
| 1 | Product |
| 4 | Expense |
| 5 | Service |

### Other codes

| Field | Codes |
|---|---|
| `IsReturn` | 0 normal, 1 return |
| `trStock.TransTypeCode` | 1 in, 2 out |
| `trStock.ApplicationCode` | `Shipm` delivery note line, `Inner` internal transaction line * |
| `prCurrAccCommunication.CommunicationTypeCode` | 3 e-mail, 7 mobile phone |
| `prItemBasePrice.BasePriceCode` | The meaning depends on the company definition; do not assume it. |
| `LangCode` | Two-letter language code such as `TR` or `EN` |

## Built-in functions and procedures

Nebim comes with SQL objects that return names by language and calculate balances. Most of the ones below were seen in a single source *; check their parameters with `sp_help`.

| Object | What it does |
|---|---|
| `ItemAttribute('TR')` | Product attribute values with their names (`ItemTypeCode`, `AttributeTypeCode`, `AttributeCode`, `AttributeDescription`) |
| `Color('TR')` | Colors with their names |
| `CurrAcc('TR')` | Account cards with their names |
| `State('TR')`, `City('TR')`, `District('TR')` | Region, province and district names; joined with the codes in the address table |
| `CurrAccCommunication('TR')` | Phones and e-mails of accounts with the name of the communication type |
| `ProductValidPrices(date, date)` | Price list prices valid on the given date |
| `ItemTransferNotApprovedByDate(date)` | Quantities in transit that are not approved yet |
| `qry_GetCurrAccDebits` | Open debit items of an account: due date (`DueDate`), amount and remaining balance (`Loc_Balance`). Parameters: `@CurrAccTypeCode`, `@CurrAccCode`, `@IncludeOrders`, `@CompanyCode` |
| `qry_GetCurrAccCredits` | Payments of an account that are not closed yet. Parameters: `@CurrAccTypeCode`, `@CurrAccCode` |

The balance of a wholesale account is the remaining balances from `qry_GetCurrAccDebits` minus those from `qry_GetCurrAccCredits`. No ready-made report was written because this was seen in a single source.

Objects named in Nebim's own release notes: `sp_ValidateItemInventory` (negative stock check; split into parts such as `_Shipment`, `_Invoice` and `_Reserve` by transaction type since version 24.10.1), the `ItemInventoryForValidate` view, `lgV3EventLog`, the old table of the event log, and the `NebimV3EventLog` database, where the log has been kept since version 19.4.1.

## Not in this guide

The names and fields of the general ledger voucher, chart of accounts, check, campaign, production and authorization tables were not found in a usable open source. They were left out on purpose. The [Integrator models](integrator-models.md) page helps you see which fields the program expects in these areas.

`trExchangeRateLine` (exchange rates), `trBadDebtTransLine` (doubtful receivables), `tpInvoiceDiscountOffer` and `tpOrderDiscountOffer` (applied campaigns) are mentioned by name; their fields could not be verified.
