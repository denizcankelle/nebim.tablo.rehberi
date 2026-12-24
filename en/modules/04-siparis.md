# Orders

[← Home](../README.md) · [Türkçe](../../moduller/04-siparis.md) · 13 tables

| Table | Description |
|---|---|
| [`trOrderHeader`](#trorderheader) | Order headers; sales, purchase and transfer orders are in the same table |
| [`trOrderLine`](#trorderline) | Order lines |
| [`stOrder`](#storder) | Open orders: remaining quantities not yet shipped |
| [`stReserve`](#streserve) | Reserved quantities * |
| [`trOrderAsnHeader`](#trorderasnheader) | Headers of vendor advance shipping notices (ASN) * |
| [`cdContainerTypeDesc`](#cdcontainertypedesc) | Names of vehicle and container types * |
| [`trOrderLineCurrency`](#trorderlinecurrency) | Amounts of the order line by currency * |
| [`tpOrderPostalAddress`](#tporderpostaladdress) | Delivery and billing address written for the order * |
| [`tpOrdersViaInternetInfo`](#tpordersviainternetinfo) | Site and payment information of online orders * |
| [`trOrderPaymentPlan`](#trorderpaymentplan) | Payment plan of the order * |
| [`tpOrderCancelDetailHeader`](#tpordercanceldetailheader) | Records that link an order to the return invoice * |
| [`trReserveHeader`](#trreserveheader) | Reservation headers: stock reserved for orders * |
| [`trReserveLine`](#trreserveline) | Reservation lines: quantity reserved for each order line * |

## trOrderHeader

Order headers; sales, purchase and transfer orders are in the same table

> `ProcessCode` separates sales from purchases. Without this condition both are added together.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | ID of the order header |
| `OrderNumber` | nvarchar | 30 | Nebim number of the order |
| `OrderDate` | date |  | Order date |
| `OrderTime` | time |  | Order time |
| `ProcessCode` | - |  | Process code (R retail sales, WS wholesale, BP wholesale purchase, S transfer to a store) |
| `DocumentNumber` | - |  | Document number |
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
| `OrdererCompanyCode` | numeric | 4,0 | Company that placed the order |
| `OrdererOfficeCode` | nvarchar | 10 | Office that placed the order |
| `OrdererStoreCode` | nvarchar | 30 | Store that placed the order |
| `PaymentTerm` | - |  | Payment term |
| `AverageDueDate` | date |  | Average due date |
| `IsCompleted` | bit |  | Is the document completed? |
| `IsPrinted` | - |  | Is the document printed? |
| `IsLocked` | - |  | Is the document locked? |
| `IsClosed` | - |  | Is the order closed? |
| `IsSuspended` | - |  | Is the order on hold? |
| `IsCancelOrder` | - |  | Is it a cancellation order? |
| `UserLocked` | - |  | Did a user lock it? |
| `CreditableConfirmedUser` | nvarchar | 20 | User who gave the credit approval |
| `CreditableConfirmedDate` | date |  | Credit approval date |
| `ApplicationID` | uniqueidentifier |  | ID of the document that created the record |
| `CreatedUserName` | nvarchar | 20 | User who created the record |
| `CreatedDate` | datetime |  | Creation time of the record |
| `LastUpdatedUserName` | nvarchar | 20 | User who last changed the record |
| `LastUpdatedDate` | datetime |  | Time of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Type and code together |
| `OfficeCode` | [`cdOffice`](08-genel.md#cdoffice) | OfficeCode = OfficeCode |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ShippingPostalAddressID` | [`prCurrAccPostalAddress`](01-cari-hesap.md#prcurraccpostaladdress) | ShippingPostalAddressID = PostalAddressID |
| `BillingPostalAddressID` | [`prCurrAccPostalAddress`](01-cari-hesap.md#prcurraccpostaladdress) | BillingPostalAddressID = PostalAddressID |

## trOrderLine

Order lines

> Use `stOrder` instead of calculating the remaining quantity yourself.

> Empty dates may be `1900-01-01` instead of `NULL`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderLineID` | uniqueidentifier |  | ID of the order line |
| `OrderHeaderID` | uniqueidentifier |  | ID of the order header |
| `SortOrder` | - |  | Sequence number |
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used |
| `Qty1` | float |  | Order quantity |
| `Qty2` | float |  | Quantity in the second unit |
| `CancelQty1` | float |  | Cancelled quantity |
| `CancelQty2` | float |  | Cancelled quantity in the second unit |
| `CancelDate` | date |  | Cancellation date |
| `OrderCancelReasonCode` | - |  | Cancellation reason |
| `ClosedDate` | date |  | Closing date |
| `DeliveryDate` | date |  | Delivery date |
| `PlannedDateOfLading` | date |  | Planned loading date |
| `Price` | - |  | Unit price * |
| `UsedBarcode` | nvarchar | 30 | Barcode scanned in the transaction |
| `LineDescription` | - |  | Line description |
| `PriceListLineID` | - |  | Price list line the price was taken from |
| `PurchaseRequisitionLineID` | - |  | ID of the purchase request line |
| `SupportRequestHeaderID` | - |  | ID of the service support form |
| `CreatedUserName` | nvarchar | 20 | User who created the record |
| `CreatedDate` | datetime |  | Creation time of the record |
| `LastUpdatedUserName` | nvarchar | 20 | User who last changed the record |
| `LastUpdatedDate` | datetime |  | Time of the last change |
| `IsClosed` | - |  | 1 if the line is closed * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](02-urun.md#pritemvariant) | All six fields |
| `PriceListLineID` | [`trPriceListLine`](03-fiyat.md#trpricelistline) | ID of the price list line |

## stOrder

Open orders: remaining quantities not yet shipped

> Nebim updates this table with its own triggers; do not change it by hand.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderLineID` | uniqueidentifier |  | ID of the order line |
| `Qty1` | float |  | Remaining quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderLineID` | [`trOrderLine`](#trorderline) | OrderLineID = OrderLineID |

## stReserve

Reserved quantities *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Qty1` | float |  | Reserved quantity * |
| `FcQty1` | - |  | Second quantity field kept with the reserved quantity; its meaning could not be verified * |

## trOrderAsnHeader

Headers of vendor advance shipping notices (ASN) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderAsnHeaderID` | uniqueidentifier |  | ID of the advance shipping notice * |
| `OrderAsnNumber` | - |  | Notice number * |
| `OrderAsnDate` | - |  | Notification date * |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code * |
| `ContainerTypeCode` | - |  | Vehicle or container type * |
| `TotalPackage` | int |  | Total number of packages * |
| `TotalCHW` | float |  | Total CHW value; its meaning could not be verified * |
| `OfficeCode` | nvarchar | 10 | Office code * |
| `WarehouseCode` | nvarchar | 10 | Warehouse code * |
| `IsCompleted` | bit |  | Is the document completed? * |
| `IsConfirmed` | bit |  | Is the notice approved? * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Together with CurrAccTypeCode = 1 |
| `WarehouseCode` | [`cdWarehouse`](07-stok-ve-depo.md#cdwarehouse) | WarehouseCode = WarehouseCode |
| `ContainerTypeCode` | [`cdContainerTypeDesc`](#cdcontainertypedesc) | ContainerTypeCode = ContainerTypeCode |

## cdContainerTypeDesc

Names of vehicle and container types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContainerTypeCode` | - |  | Vehicle or container type * |
| `ContainerTypeDescription` | - |  | Name of the type * |

## trOrderLineCurrency

Amounts of the order line by currency *

> The same line has a separate record for each currency. If you sum without choosing one with `CurrencyCode`, the amount is multiplied.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderLineID` | uniqueidentifier |  | ID of the order line * |
| `CurrencyCode` | - |  | Currency * |
| `NetAmount` | - |  | Net amount * |
| `AmountVI` | - |  | Amount including VAT * |
| `Vat` | - |  | VAT amount * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderLineID` | [`trOrderLine`](#trorderline) | OrderLineID = OrderLineID |

## tpOrderPostalAddress

Delivery and billing address written for the order *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | ID of the order header * |
| `FirstLastName` | - |  | First and last name * |
| `FirstName` | - |  | First name * |
| `LastName` | - |  | Last name * |
| `CompanyName` | - |  | Company title * |
| `Address` | - |  | Full address * |
| `CityCode` | - |  | Province code * |
| `DistrictCode` | - |  | District code * |
| `IdentityNum` | - |  | Turkish national ID number * |
| `TaxNumber` | - |  | Tax number * |
| `TaxOfficeCode` | - |  | Tax office code * |
| `ZipCode` | - |  | Postal code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |

## tpOrdersViaInternetInfo

Site and payment information of online orders *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | ID of the order header * |
| `SalesURL` | - |  | Site where the sale was made * |
| `PaymentTypeDescription` | - |  | Payment method * |
| `PaymentAgent` | - |  | Payment intermediary * |
| `PaymentDate` | - |  | Payment date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |

## trOrderPaymentPlan

Payment plan of the order *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | ID of the order header * |
| `DueDate` | - |  | Due date * |
| `Amount` | - |  | Installment amount * |
| `PaidAmount` | - |  | Amount paid * |
| `CanceledAmount` | - |  | Cancelled amount * |
| `IsClosed` | - |  | Is the installment closed? * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |

## tpOrderCancelDetailHeader

Records that link an order to the return invoice *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderHeaderID` | uniqueidentifier |  | ID of the order header * |
| `InvoiceHeaderID` | uniqueidentifier |  | ID of the return invoice * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrderHeaderID` | [`trOrderHeader`](#trorderheader) | OrderHeaderID = OrderHeaderID |
| `InvoiceHeaderID` | [`trInvoiceHeader`](06-fatura.md#trinvoiceheader) | InvoiceHeaderID = InvoiceHeaderID |

## trReserveHeader

Reservation headers: stock reserved for orders *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ReserveHeaderID` | uniqueidentifier |  | ID of the reservation header * |

## trReserveLine

Reservation lines: quantity reserved for each order line *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ReserveLineID` | uniqueidentifier |  | ID of the reservation line * |
| `ReserveHeaderID` | uniqueidentifier |  | ID of the reservation header * |
| `OrderLineID` | uniqueidentifier |  | Linked order line * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ReserveHeaderID` | [`trReserveHeader`](#trreserveheader) | ReserveHeaderID = ReserveHeaderID |
| `OrderLineID` | [`trOrderLine`](#trorderline) | OrderLineID = OrderLineID |
