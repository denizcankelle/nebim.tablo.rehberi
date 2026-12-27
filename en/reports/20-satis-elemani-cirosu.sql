-- Sales, returns and net amount by salesperson
-- Amount = quantity x unit price. Discounts are not deducted; currencies are shown on separate rows.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
)
SELECT l.SalespersonCode AS SALESPERSON_CODE, MAX(e.FirstLastName) AS SALESPERSON_NAME, l.DocCurrencyCode AS CURRENCY,
       COUNT(DISTINCT CASE WHEN h.IsReturn = 0 THEN h.InvoiceHeaderID END) AS RECEIPT_COUNT,
       SUM(CASE WHEN h.IsReturn = 0 THEN ABS(l.Qty1 * l.Price) ELSE 0 END) AS SALES,
       SUM(CASE WHEN h.IsReturn = 1 THEN ABS(l.Qty1 * l.Price) ELSE 0 END) AS RETURNS,
       SUM(CASE WHEN h.IsReturn = 1 THEN -ABS(l.Qty1 * l.Price) ELSE ABS(l.Qty1 * l.Price) END) AS NET_AMOUNT
FROM dbo.trInvoiceHeader h
JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
CROSS JOIN P
LEFT JOIN dbo.cdSalesperson e ON e.SalespersonCode = l.SalespersonCode
WHERE h.ProcessCode IN ('R', 'WS') AND l.SalespersonCode <> ''
  AND h.InvoiceDate >= P.START_DATE AND h.InvoiceDate < DATEADD(day, 1, P.END_DATE)
GROUP BY l.SalespersonCode, l.DocCurrencyCode
ORDER BY NET_AMOUNT DESC;
