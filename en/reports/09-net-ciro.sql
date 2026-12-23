-- Monthly net revenue (after discounts, by currency)
-- Source: the AllInvoices view. Doc_NetAmount is the net amount in the document currency; currencies are not added together.
-- The sign of returns can vary by installation. ABS drops the sign, IsReturn sets the direction.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
), INVOICES AS (
    SELECT h.InvoiceHeaderID, YEAR(h.InvoiceDate) AS SALES_YEAR, MONTH(h.InvoiceDate) AS SALES_MONTH,
           h.DocCurrencyCode, h.IsReturn
    FROM dbo.trInvoiceHeader h
    CROSS JOIN P
    WHERE h.ProcessCode IN ('R', 'WS')
      AND h.InvoiceDate >= P.START_DATE
      AND h.InvoiceDate < DATEADD(day, 1, P.END_DATE)
)
SELECT f.SALES_YEAR, f.SALES_MONTH,
       f.DocCurrencyCode                                                               AS CURRENCY,
       COUNT(DISTINCT CASE WHEN f.IsReturn = 0 THEN f.InvoiceHeaderID END)             AS SALES_INVOICES,
       SUM(CASE WHEN f.IsReturn = 0 THEN ABS(a.Doc_NetAmount) ELSE 0 END)              AS SALES,
       SUM(CASE WHEN f.IsReturn = 1 THEN ABS(a.Doc_NetAmount) ELSE 0 END)              AS RETURNS,
       SUM(CASE WHEN f.IsReturn = 1 THEN -ABS(a.Doc_NetAmount) ELSE ABS(a.Doc_NetAmount) END) AS NET_REVENUE
FROM INVOICES f
JOIN dbo.AllInvoices a ON a.InvoiceHeaderID = f.InvoiceHeaderID
GROUP BY f.SALES_YEAR, f.SALES_MONTH, f.DocCurrencyCode
ORDER BY f.SALES_YEAR, f.SALES_MONTH, CURRENCY;
