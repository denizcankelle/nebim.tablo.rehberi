# Inventory and Warehouses

[← Home](../README.md) · [Türkçe](../../moduller/07-stok-ve-depo.md) · 5 tables

| Table | Description |
|---|---|
| [`trStock`](#trstock) | Stock transactions: each receipt and issue is one row |
| [`ItemInventory`](#iteminventory) | On-hand and available stock by warehouse and variant (view) |
| [`cdWarehouse`](#cdwarehouse) | Warehouses |
| [`cdWarehouseDesc`](#cdwarehousedesc) | Warehouse names, one row per language |
| [`stItemSerialNumber`](#stitemserialnumber) | Item serial numbers of document lines * |

## trStock

Stock transactions: each receipt and issue is one row

> The stock in a warehouse is `SUM(In_Qty1 - Out_Qty1)` over all transactions. With a start date condition you get the net movement in that period, not the stock.

> `ApplicationID` points to the line of the document, not its header.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `StockID` | uniqueidentifier |  | ID of the stock transaction |
| `TransTypeCode` | - |  | Direction (1 in, 2 out) |
| `ProcessCode` | - |  | Process code (R retail sales, WS wholesale, BP wholesale purchase, S transfer to a store) |
| `InnerProcessCode` | - |  | Internal transaction code (such as WT, transfer between office warehouses) |
| `IsReturn` | - |  | Is it a return? (0 no, 1 yes) |
| `OperationDate` | date |  | Transaction date |
| `OperationTime` | time |  | Transaction time |
| `DocumentDate` | - |  | Document date |
| `DocumentTime` | time |  | Document time |
| `DocumentNumber` | - |  | Document number |
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used |
| `In_Qty1` | float |  | Quantity received |
| `In_Qty2` | float |  | Quantity received in the second unit |
| `Out_Qty1` | float |  | Quantity issued |
| `Out_Qty2` | float |  | Quantity issued in the second unit |
| `CompanyCode` | numeric | 4,0 | Company code |
| `OfficeCode` | nvarchar | 10 | Office code |
| `StoreTypeCode` | - |  | Account type of the store (5) |
| `StoreCode` | nvarchar | 30 | Account code of the store; empty text for transactions not made in a store |
| `WarehouseCode` | nvarchar | 10 | Warehouse code |
| `FromOfficeCode` | nvarchar | 10 | Other office in a transfer |
| `FromStoreTypeCode` | - |  | Account type of the other store in a transfer |
| `FromStoreCode` | nvarchar | 30 | Other store in a transfer |
| `FromWarehouseCode` | nvarchar | 10 | Other warehouse in a transfer |
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code |
| `SubCurrAccID` | - |  | ID of the sub account |
| `ApplicationCode` | - |  | Document that created the transaction (Shipm delivery note, Inner internal transaction) |
| `ApplicationID` | uniqueidentifier |  | ID of the document line that created the transaction |
| `LocalCurrencyCode` | - |  | Local currency * |
| `DocCurrencyCode` | - |  | Document currency * |
| `LineDescription` | - |  | Line description |
| `CreatedUserName` | nvarchar | 20 | User who created the record |
| `CreatedDate` | datetime |  | Creation time of the record |
| `LastUpdatedUserName` | nvarchar | 20 | User who last changed the record |
| `LastUpdatedDate` | datetime |  | Time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | All six fields |
| `WarehouseCode` | [`cdWarehouse`](#cdwarehouse) | WarehouseCode = WarehouseCode |
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Type and code together |
| `ApplicationID` | [`trShipmentLine`](05-sevkiyat.md#trshipmentline) | ApplicationID = ShipmentLineID (if ApplicationCode is Shipm) |
| `ApplicationID` | [`trInnerLine`](05-sevkiyat.md#trinnerline) | ApplicationID = InnerLineID (if ApplicationCode is Inner) |

## ItemInventory

On-hand and available stock by warehouse and variant (view)

> Shows the current stock; for the stock on a past date use `trStock`.

> Without a filter the query calculates all warehouses and is slow; add a warehouse or product condition.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used |
| `WarehouseCode` | nvarchar | 10 | Warehouse code |
| `InventoryQty1` | float |  | Quantity in stock |
| `AvailableInventoryQty1` | float |  | Available quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | All six fields |
| `WarehouseCode` | [`cdWarehouse`](#cdwarehouse) | WarehouseCode = WarehouseCode |

## cdWarehouse

Warehouses

> To find a store's warehouse, use `CurrAccTypeCode = 5` and the store code.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WarehouseCode` | nvarchar | 10 | Warehouse code |
| `OfficeCode` | nvarchar | 10 | Office code |
| `CurrAccTypeCode` | tinyint |  | Type of the account the warehouse belongs to (5 for a store warehouse) |
| `CurrAccCode` | nvarchar | 30 | Account the warehouse belongs to (the store code for a store warehouse) |
| `IsDefault` | - |  | Is it the default warehouse? |
| `IsBlocked` | - |  | Is it blocked? (0 active, 1 blocked) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OfficeCode` | [`cdOffice`](08-genel.md#cdoffice) | OfficeCode = OfficeCode |
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Type and code together |

## cdWarehouseDesc

Warehouse names, one row per language

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WarehouseCode` | nvarchar | 10 | Warehouse code |
| `LangCode` | - |  | Language code (such as TR, EN) |
| `WarehouseDescription` | - |  | Warehouse name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WarehouseCode` | [`cdWarehouse`](#cdwarehouse) | WarehouseCode = WarehouseCode |

## stItemSerialNumber

Item serial numbers of document lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ShipmentLineID` | uniqueidentifier |  | Linked delivery line * |
| `InvoiceLineID` | uniqueidentifier |  | Linked invoice line * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ShipmentLineID` | [`trShipmentLine`](05-sevkiyat.md#trshipmentline) | ShipmentLineID = ShipmentLineID |
| `InvoiceLineID` | [`trInvoiceLine`](06-fatura.md#trinvoiceline) | InvoiceLineID = InvoiceLineID |
