# Shipping and Internal Transactions

[← Home](../README.md) · [Türkçe](../../moduller/05-sevkiyat.md) · 9 tables

| Table | Description |
|---|---|
| [`trShipmentHeader`](#trshipmentheader) | Delivery note (shipment) headers |
| [`trShipmentLine`](#trshipmentline) | Delivery note lines |
| [`tpShipmentHeaderExtension`](#tpshipmentheaderextension) | E-delivery note and additional information of the delivery note header |
| [`rpTransferApproved`](#rptransferapproved) | Line details of approved transfers (including shortages and surpluses) |
| [`trInnerHeader`](#trinnerheader) | Internal transaction documents, such as transfers between office warehouses and stock counts |
| [`trInnerLine`](#trinnerline) | Internal transaction lines |
| [`stShipment`](#stshipment) | Pending quantities of open delivery note lines |
| [`cdDeliveryCompanyDesc`](#cddeliverycompanydesc) | Carrier names * |
| [`tpShipmentReturn`](#tpshipmentreturn) | Link between a return delivery line and the original delivery line * |

## trShipmentHeader

Delivery note (shipment) headers

> Transfers between stores are kept here: `ProcessCode` is `S`, `StoreCode` is the sending store and `CurrAccCode` is the receiving store. If `IsTransferApproved` is 0, the goods are in transit.

> Add a `ProcessCode` condition so that transfer delivery notes are not mixed with sales shipments.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ShipmentHeaderID` | uniqueidentifier |  | ID of the shipment header |
| `ShippingNumber` | nvarchar | 30 | Nebim number of the delivery note |
| `ShippingDate` | date |  | Shipping date |
| `ShippingTime` | time |  | Shipping time |
| `OperationDate` | date |  | Transaction date |
| `OperationTime` | time |  | Transaction time |
| `ProcessCode` | - |  | Process code (R retail sales, WS wholesale, BP wholesale purchase, S transfer to a store) |
| `IsReturn` | - |  | Is it a return? (0 no, 1 yes) |
| `Series` | - |  | Document series |
| `SeriesNumber` | - |  | Number of the document within the series |
| `Description` | - |  | Document description |
| `InternalDescription` | - |  | Internal description |
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code |
| `SubCurrAccID` | - |  | ID of the sub account |
| `ContactID` | uniqueidentifier |  | ID of the person linked to the account |
| `ShippingPostalAddressID` | uniqueidentifier |  | ID of the delivery address |
| `BillingPostalAddressID` | uniqueidentifier |  | ID of the billing address |
| `CompanyCode` | numeric | 4,0 | Company code |
| `OfficeCode` | nvarchar | 10 | Office code |
| `StoreTypeCode` | - |  | Account type of the store (5) |
| `StoreCode` | nvarchar | 30 | Account code of the store; empty text for transactions not made in a store |
| `WarehouseCode` | nvarchar | 10 | Warehouse code |
| `ToWarehouseCode` | nvarchar | 10 | Warehouse the goods are transferred to |
| `IsOrderBase` | - |  | Is it based on an order? |
| `IsTransferApproved` | bit |  | Did the receiving side approve the transfer? |
| `TransferApprovedDate` | date |  | Transfer approval date |
| `IsCompleted` | bit |  | Is the document completed? |
| `IsPrinted` | - |  | Is the document printed? |
| `IsLocked` | - |  | Is the document locked? |
| `IsPostingJournal` | - |  | Is it posted to accounting? |
| `JournalDate` | date |  | Accounting date |
| `LogisticsCompanyBOL` | - |  | Transport document number of the carrier |
| `CustomerASNNumber` | - |  | Advance shipping notice number of the customer |
| `ApplicationCode` | - |  | Type of the document that created the record |
| `ApplicationID` | uniqueidentifier |  | ID of the document that created the record |
| `CreatedUserName` | nvarchar | 20 | User who created the record |
| `CreatedDate` | datetime |  | Creation time of the record |
| `LastUpdatedUserName` | nvarchar | 20 | User who last changed the record |
| `LastUpdatedDate` | datetime |  | Time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Type and code together |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ToWarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | ToWarehouseCode = WarehouseCode |
| `ShippingPostalAddressID` | [`prCurrAccPostalAddress`](01-cari-hesap.md#prcurraccpostaladdress) | ShippingPostalAddressID = PostalAddressID |

## trShipmentLine

Delivery note lines

> `OrderLineID` can be empty; use a `LEFT JOIN` for delivery notes without an order.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ShipmentLineID` | uniqueidentifier |  | ID of the shipment line |
| `ShipmentHeaderID` | uniqueidentifier |  | ID of the shipment header |
| `SortOrder` | - |  | Sequence number |
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used |
| `Qty1` | float |  | Quantity (first unit) |
| `Qty2` | float |  | Quantity in the second unit |
| `UsedBarcode` | nvarchar | 30 | Barcode scanned in the transaction |
| `LineDescription` | - |  | Line description |
| `Price` | - |  | Unit price * |
| `PriceCurrencyCode` | - |  | Currency of the price * |
| `OrderLineID` | uniqueidentifier |  | Linked order line |
| `ReserveLineID` | - |  | Linked reservation line |
| `DispOrderLineID` | - |  | Linked dispatch order line |
| `PickingLineID` | - |  | Linked picking line |
| `OrderAsnLineID` | - |  | Linked advance shipping notice line |
| `PriceListLineID` | - |  | Price list line the price was taken from |
| `IsInvoiced` | - |  | Is it invoiced? |
| `SupportRequestHeaderID` | - |  | ID of the service support form |
| `OrderDeliveryDate` | date |  | Delivery date in the order |
| `CreatedUserName` | nvarchar | 20 | User who created the record |
| `CreatedDate` | datetime |  | Creation time of the record |
| `LastUpdatedUserName` | nvarchar | 20 | User who last changed the record |
| `LastUpdatedDate` | datetime |  | Time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ShipmentHeaderID` | [`trShipmentHeader`](#trshipmentheader) | ShipmentHeaderID = ShipmentHeaderID |
| `OrderLineID` | [`trOrderLine`](04-siparis.md#trorderline) | OrderLineID = OrderLineID |
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | All six fields |

## tpShipmentHeaderExtension

E-delivery note and additional information of the delivery note header

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ShipmentHeaderID` | uniqueidentifier |  | ID of the shipment header |
| `EShipmentNumber` | - |  | E-delivery note number |
| `EShipmentStatusCode` | - |  | E-delivery note status |
| `MainEShipmentNumber` | - |  | Number of the main e-delivery note |
| `MainShipmentHeaderID` | - |  | ID of the main delivery note |
| `ERAApplicationCode` | - |  | Nebim ERA source application code |
| `ERAApplicationID` | - |  | ID of the Nebim ERA source record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ShipmentHeaderID` | [`trShipmentHeader`](#trshipmentheader) | ShipmentHeaderID = ShipmentHeaderID |

## rpTransferApproved

Line details of approved transfers (including shortages and surpluses)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransferApprovedID` | uniqueidentifier |  | ID of the approval record |
| `ApplicationCode` | - |  | Document type (Shipm: delivery note) |
| `ApplicationID` | uniqueidentifier |  | ID of the document header |
| `ApplicationLineID` | uniqueidentifier |  | ID of the document line |
| `ProcessCode` | - |  | Process code (R retail sales, WS wholesale, BP wholesale purchase, S transfer to a store) |
| `InnerProcessCode` | - |  | Internal transaction code (such as WT, transfer between office warehouses) |
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used |
| `UsedBarcode` | nvarchar | 30 | Barcode scanned in the transaction |
| `LotBarcode` | - |  | Lot barcode |
| `SerialNumber` | - |  | Serial number |
| `BatchCode` | - |  | Batch code |
| `SectionCode` | - |  | Warehouse section code |
| `MissingStock` | - |  | Missing quantity received |
| `OverStock` | - |  | Surplus quantity received |
| `CreatedUserName` | nvarchar | 20 | User who created the record |
| `CreatedDate` | datetime |  | Creation time of the record |
| `LastUpdatedUserName` | nvarchar | 20 | User who last changed the record |
| `LastUpdatedDate` | datetime |  | Time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ApplicationID` | [`trShipmentHeader`](#trshipmentheader) | ApplicationID = ShipmentHeaderID (if ApplicationCode is Shipm) |
| `ApplicationLineID` | [`trShipmentLine`](#trshipmentline) | ApplicationLineID = ShipmentLineID |

## trInnerHeader

Internal transaction documents, such as transfers between office warehouses and stock counts

> Goods can move between warehouses in two places: transfers between office warehouses are in this table, transfers to stores are in `trShipmentHeader`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InnerHeaderID` | uniqueidentifier |  | ID of the internal transaction header |
| `InnerNumber` | - |  | Document number |
| `InnerProcessCode` | - |  | Internal transaction code (such as WT, transfer between office warehouses) |
| `TransTypeCode` | - |  | Direction (1 in, 2 out) * |
| `OperationDate` | date |  | Transaction date |
| `CompanyCode` | numeric | 4,0 | Company code |
| `OfficeCode` | nvarchar | 10 | Office code |
| `StoreCode` | nvarchar | 30 | Account code of the store; empty text for transactions not made in a store |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code * |
| `WarehouseCode` | nvarchar | 10 | Warehouse code |
| `ToOfficeCode` | - |  | Office the goods go to |
| `ToWarehouseCode` | nvarchar | 10 | Warehouse the goods are transferred to * |
| `Description` | - |  | Document description * |
| `IsCompleted` | bit |  | Is the document completed? |
| `IsTransferApproved` | bit |  | Did the receiving side approve the transfer? |
| `ApplicationCode` | - |  | Type of the document that created the record * |
| `ApplicationID` | uniqueidentifier |  | ID of the document that created the record * |
| `OperationTime` | time |  | Transaction time * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ToWarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | ToWarehouseCode = WarehouseCode |
| `OfficeCode` | [`cdOffice`](08-genel.md#cdoffice) | OfficeCode = OfficeCode |

## trInnerLine

Internal transaction lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InnerLineID` | uniqueidentifier |  | ID of the internal transaction line * |
| `InnerHeaderID` | uniqueidentifier |  | ID of the internal transaction header * |
| `SortOrder` | - |  | Sequence number * |
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used * |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used * |
| `Qty1` | float |  | Quantity (first unit) |
| `Qty2` | float |  | Quantity in the second unit * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `InnerHeaderID` | [`trInnerHeader`](#trinnerheader) | InnerHeaderID = InnerHeaderID |
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | All six fields |

## stShipment

Pending quantities of open delivery note lines

> Nebim updates this table with its own triggers; do not change it by hand.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ShipmentLineID` | uniqueidentifier |  | ID of the shipment line * |
| `Qty1` | float |  | Pending quantity * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ShipmentLineID` | [`trShipmentLine`](#trshipmentline) | ShipmentLineID = ShipmentLineID |

## cdDeliveryCompanyDesc

Carrier names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DeliveryCompanyCode` | - |  | Carrier code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `DeliveryCompanyDescription` | - |  | Carrier name * |

## tpShipmentReturn

Link between a return delivery line and the original delivery line *
