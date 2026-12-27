-- Retail sales by store and hour
-- The hour comes from InvoiceTime of the invoice. Returns are not counted.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
)
SELECT h.StoreCode AS STORE_CODE, DATEPART(hour, h.InvoiceTime) AS HOUR_OF_DAY,
       COUNT(DISTINCT h.InvoiceHeaderID) AS RECEIPT_COUNT,
       SUM(l.Qty1) AS QTY, SUM(l.Qty1 * l.Price) AS AMOUNT
FROM dbo.trInvoiceHeader h
JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
CROSS JOIN P
WHERE h.ProcessCode = 'R' AND h.IsReturn = 0
  AND h.InvoiceDate >= P.START_DATE AND h.InvoiceDate < DATEADD(day, 1, P.END_DATE)
GROUP BY h.StoreCode, DATEPART(hour, h.InvoiceTime)
ORDER BY STORE_CODE, HOUR_OF_DAY;
