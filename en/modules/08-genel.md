# General Definitions and System

[← Home](../README.md) · [Türkçe](../../moduller/08-genel.md) · 14 tables

| Table | Description |
|---|---|
| [`cdOffice`](#cdoffice) | Offices; each office belongs to a company |
| [`cdOfficeDesc`](#cdofficedesc) | Office names, one row per language |
| [`cdWorkplace`](#cdworkplace) | Workplaces * |
| [`cdWorkplaceDesc`](#cdworkplacedesc) | Workplace names * |
| [`srRefNumberProcessFlow`](#srrefnumberprocessflow) | Document number counters: last number per company, process and stage |
| [`bsReportQuery`](#bsreportquery) | Saved queries that the Integrator runs with RunQuery |
| [`dfGlobalFolder`](#dfglobalfolder) | Default values of file folders (such as the product image folder) * |
| [`cdDataLanguage`](#cddatalanguage) | Data languages in use * |
| [`bsProcessDesc`](#bsprocessdesc) | Names of process codes * |
| [`bsInnerProcessDesc`](#bsinnerprocessdesc) | Names of internal transaction codes * |
| [`cdUser`](#cduser) | Nebim users |
| [`AllOrders`](#allorders) | View that combines the order header, line and amount |
| [`srSerialNumber`](#srserialnumber) | Document serial number counters * |
| [`lgV3EventLog`](#lgv3eventlog) | Event log; since version 19.4.1 kept in the separate `NebimV3EventLog` database * |

## cdOffice

Offices; each office belongs to a company

> To find the company of a document, go to this table through the warehouse or office.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OfficeCode` | nvarchar | 10 | Office code |
| `CompanyCode` | numeric | 4,0 | Company code |

## cdOfficeDesc

Office names, one row per language

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OfficeCode` | nvarchar | 10 | Office code |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `OfficeDescription` | - |  | Office name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OfficeCode` | [`cdOffice`](#cdoffice) | OfficeCode = OfficeCode |

## cdWorkplace

Workplaces *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WorkplaceCode` | - |  | Workplace code * |

## cdWorkplaceDesc

Workplace names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WorkplaceCode` | - |  | Workplace code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `WorkplaceDescription` | - |  | Workplace name * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WorkplaceCode` | [`cdWorkplace`](#cdworkplace) | WorkplaceCode = WorkplaceCode |

## srRefNumberProcessFlow

Document number counters: last number per company, process and stage

> A document number has the form `company-process-stage-number`; for example, `1-WS-7-71` is a wholesale invoice.

> Changing the counter by hand leads to duplicate numbers.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CompanyCode` | numeric | 4,0 | Company code |
| `ProcessCode` | - |  | Process code (R retail sales, WS wholesale, BP wholesale purchase, S transfer to a store) |
| `ProcessFlowCode` | - |  | Process stage (2 order, 6 shipment, 7 invoice) |
| `LastNumber` | numeric | 19,0 | Last number used |

## bsReportQuery

Saved queries that the Integrator runs with RunQuery

> It is in the shared `NebimV3Master` database, not in the company database.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QueryName` | - |  | Name of the query |
| `QueryText` | - |  | SQL text of the query |
| `ReportName` | - |  | Report name |
| `ReportFileName` | - |  | Report file |
| `DefaultFilterCols` | - |  | Default filter fields |
| `NotBeFilteredFields` | - |  | Fields that cannot be filtered |
| `ParameteredFields` | - |  | Fields with parameters |
| `IsDefault` | - |  | Is it the default query? |
| `IsPivotAvailable` | - |  | Can it be used in a pivot? |
| `CanReportOtherCompanies` | - |  | Can it report data of other companies? |

## dfGlobalFolder

Default values of file folders (such as the product image folder) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GlobalDefaultCode` | - |  | Global default record (1) * |
| `FolderCode` | - |  | Folder type (ProductPhotoPath: product images) * |

## cdDataLanguage

Data languages in use *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataLanguageCode` | - |  | Language code * |
| `IsRequired` | - |  | Is it required? * |
| `IsBlocked` | - |  | Is it blocked? (0 active, 1 blocked) * |

## bsProcessDesc

Names of process codes *

> Read here what the `ProcessCode` values in documents mean in your own database.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProcessCode` | - |  | Process code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `ProcessDescription` | - |  | Name of the process * |

## bsInnerProcessDesc

Names of internal transaction codes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InnerProcessCode` | - |  | Internal transaction code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `InnerProcessDescription` | - |  | Name of the internal transaction * |

## cdUser

Nebim users

> It is in the shared `NebimV3Master` database, not in the company database.

> `CreatedUserName` in documents is the user group combined with the user name.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserGroupCode` | - |  | User group * |
| `UserName` | - |  | User name * |
| `FirstName` | - |  | First name * |
| `LastName` | - |  | Last name * |

## AllOrders

View that combines the order header, line and amount

> It is a view, not a table; it returns one record per line.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | ID of the order header * |
| `OrderLineID` | uniqueidentifier |  | ID of the order line * |
| `OrderNumber` | nvarchar | 30 | Nebim number of the order * |
| `OrderDate` | date |  | Order date * |
| `DocumentNumber` | - |  | Document number * |
| `Description` | - |  | Document description * |
| `InternalDescription` | - |  | Internal description * |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code * |
| `StoreCode` | nvarchar | 30 | Account code of the store; empty text for transactions not made in a store * |
| `ItemTypeCode` | tinyint |  | Item type (1 product) * |
| `ItemCode` | nvarchar | 30 | Product (model) code * |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color * |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size * |
| `Qty1` | float |  | Order quantity * |
| `CancelQty1` | float |  | Cancelled quantity * |
| `Loc_NetAmount` | - |  | Net amount in the local currency * |
| `CreatedDate` | datetime |  | Creation time of the record * |

## srSerialNumber

Document serial number counters *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Series` | - |  | Document series * |
| `LastNumber` | - |  | Last number used * |
| `OfficeCode` | nvarchar | 10 | Office code * |
| `StoreCode` | nvarchar | 30 | Store code * |
| `WarehouseCode` | nvarchar | 10 | Warehouse code * |
| `ProcessFlowCode` | - |  | Process step * |
| `FormType` | - |  | Type of the printed form * |
| `IsDefault` | - |  | 1 if this is the default counter * |

## lgV3EventLog

Event log; since version 19.4.1 kept in the separate `NebimV3EventLog` database *
