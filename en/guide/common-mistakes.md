# Common Mistakes

[← Home](../README.md) · [Türkçe](../../nebim/sik-yapilan-hatalar.md)

## 1. Joining only on `ItemCode`

In `prItemBarcode`, `prItemVariant` and `trStock`, each color and size of a product is a separate row. If you join an invoice line to them only on `ItemCode`, quantities are multiplied. Use all six fields:

```sql
SELECT v.ItemCode, v.ColorCode, v.ItemDim1Code, b.Barcode
FROM dbo.prItemVariant v
LEFT JOIN dbo.prItemBarcode b
       ON b.ItemTypeCode = v.ItemTypeCode AND b.ItemCode = v.ItemCode AND b.ColorCode = v.ColorCode
      AND b.ItemDim1Code = v.ItemDim1Code AND b.ItemDim2Code = v.ItemDim2Code AND b.ItemDim3Code = v.ItemDim3Code
WHERE v.ItemTypeCode = 1;
```

A variant can also have more than one barcode. If you add up quantities, reduce the barcodes to one row first ([example](../reports/02-kullanilabilir-stok.sql)).

## 2. Leaving out the language in name tables

In tables such as `cdItemDesc`, `cdCurrAccDesc` and `cdWarehouseDesc`, each language is a separate row. Put the `LangCode = 'TR'` condition in the join, not in `WHERE`; otherwise records without a name in that language drop out of the result.

```sql
SELECT i.ItemCode, d.ItemDescription
FROM dbo.cdItem i
LEFT JOIN dbo.cdItemDesc d ON d.ItemTypeCode = i.ItemTypeCode AND d.ItemCode = i.ItemCode AND d.LangCode = 'TR'
WHERE i.ItemTypeCode = 1;
```

## 3. Joining an account only on its code

The same code can exist for both a vendor and a customer. Use `CurrAccTypeCode` and `CurrAccCode` together.

## 4. Subtracting returns twice, or not at all

Sales and return invoices are in the same table; `IsReturn` separates them. Quantities can be negative on return lines. Look at your own data first:

```sql
SELECT h.IsReturn, COUNT(*) AS LINE_COUNT, MIN(l.Qty1) AS LOWEST, MAX(l.Qty1) AS HIGHEST
FROM dbo.trInvoiceHeader h
JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
GROUP BY h.IsReturn;
```

What works in both cases is to take the absolute value and set the sign from `IsReturn`: `CASE WHEN h.IsReturn = 1 THEN -ABS(l.Qty1) ELSE ABS(l.Qty1) END`.

## 5. Not choosing the process (`ProcessCode`)

`trInvoiceHeader` holds sales, purchase and expense invoices together; the same is true for `trOrderHeader` and `trShipmentHeader`. A total without a condition mixes sales and purchases. The codes are on a [separate page](tables.md#process-codes-processcode).

## 6. Taking `Qty1 * Price` for revenue

This product leaves out discounts and mixes currencies. For the net amount, use `Doc_NetAmount` in the `AllInvoices` view ([example](../reports/09-net-ciro.sql)).

## 7. Mixing currencies

`Doc_NetAmount` is in the currency of the document. If you add it up without grouping by currency, lira and dollars end up in one number. The same amount in the local currency is in `Loc_NetAmount` *; do not add the two together.

```sql
SELECT h.DocCurrencyCode, SUM(ABS(a.Doc_NetAmount)) AS TOTAL
FROM dbo.trInvoiceHeader h
JOIN dbo.AllInvoices a ON a.InvoiceHeaderID = h.InvoiceHeaderID
WHERE h.IsReturn = 0 AND h.ProcessCode = 'WS'
GROUP BY h.DocCurrencyCode;
```

## 8. Calculating stock with a date range

`trStock` holds transactions, not balances. Stock is the total of all transactions from the beginning up to the day you want. With a start date you only get the net movement of that period.

## 9. Expecting `NULL` for empty values

Unused codes are mostly stored as an empty text and empty dates as `1900-01-01`. Write `ColorCode = ''` instead of `ColorCode IS NULL`, and `> '1900-01-01'` for dates.

## 10. Writing to the tables by hand

Do not create documents with `INSERT` and `UPDATE`. Nebim updates pending quantities (such as `stOrder`), stock transactions and number counters together. Use Nebim's Integrator service to create records. For reports, ask for an SQL user with read-only permission.

## 11. Counting goods in transit as available stock

In a transfer to a store, the goods leave the sending warehouse with the delivery note but enter the receiving warehouse only when the transfer is approved. In between they are not in the stock of any warehouse. If the total stock looks too low, check the [transfers waiting for approval](../reports/08-onay-bekleyen-transferler.sql); if there is a difference after approval, check the [transfer differences](../reports/13-transfer-farklari.sql).
