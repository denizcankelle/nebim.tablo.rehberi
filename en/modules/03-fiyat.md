# Prices

[← Home](../README.md) · [Türkçe](../../moduller/03-fiyat.md) · 3 tables

| Table | Description |
|---|---|
| [`prItemBasePrice`](#pritembaseprice) | Base prices of products; each price type is a separate row * |
| [`trPriceListLine`](#trpricelistline) | Price list lines |
| [`trPriceListHeader`](#trpricelistheader) | Price list headers * |

## prItemBasePrice

Base prices of products; each price type is a separate row *

> Prices can be in different currencies. Do not compare them without checking `CurrencyCode`.

> Companies may use price type numbers for different purposes. Check the price type definition in the program.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 30 | Product (model) code * |
| `BasePriceCode` | - |  | Base price type (its meaning depends on the company definition) * |
| `CurrencyCode` | - |  | Currency * |
| `Price` | - |  | Unit price * |

## trPriceListLine

Price list lines

> Old and new prices of the same product are kept together. Joining it directly to the product multiplies the rows.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type (1 product) * |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color * |
| `Price` | - |  | Unit price * |
| `LastUpdatedDate` | datetime |  | Time of the last change * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](02-urun.md#cditem) | Item type and code together |

## trPriceListHeader

Price list headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PriceListHeaderID` | - |  | ID of the price list * |
| `PriceListNumber` | - |  | List number * |
| `PriceListDate` | - |  | List date * |
| `PriceGroupCode` | - |  | Price group * |
| `ValidDate` | - |  | Start of validity * |
| `IsConfirmed` | bit |  | Is the list approved? * |
