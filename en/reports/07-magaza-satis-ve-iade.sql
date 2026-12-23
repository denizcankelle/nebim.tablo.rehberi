-- Sales and return rate by store
-- Source: trInvoiceHeader, trInvoiceLine. Invoices not issued in a store (empty StoreCode) are left out.
-- Amount = quantity x unit price. Discounts are not deducted and currencies are not converted.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
), LINES AS (
    SELECT h.StoreCode, h.IsReturn, h.InvoiceHeaderID, ABS(l.Qty1) AS QTY, ABS(l.Qty1 * l.Price) AS AMOUNT
    FROM dbo.trInvoiceHeader h
    JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
    CROSS JOIN P
    WHERE h.ProcessCode IN ('R', 'WS')
      AND h.StoreCode <> ''
      AND h.InvoiceDate >= P.START_DATE
      AND h.InvoiceDate < DATEADD(day, 1, P.END_DATE)
)
SELECT s.StoreCode                                                        AS STORE_CODE,
       MAX(m.CurrAccDescription)                                          AS STORE_NAME,
       COUNT(DISTINCT CASE WHEN s.IsReturn = 0 THEN s.InvoiceHeaderID END) AS SALES_INVOICES,
       SUM(CASE WHEN s.IsReturn = 0 THEN s.QTY ELSE 0 END)             AS SOLD_QTY,
       SUM(CASE WHEN s.IsReturn = 1 THEN s.QTY ELSE 0 END)             AS RETURNED_QTY,
       ROUND(100.0 * SUM(CASE WHEN s.IsReturn = 1 THEN s.QTY ELSE 0 END)
             / NULLIF(SUM(CASE WHEN s.IsReturn = 0 THEN s.QTY ELSE 0 END), 0), 1) AS RETURN_PCT,
       SUM(CASE WHEN s.IsReturn = 1 THEN -s.AMOUNT ELSE s.AMOUNT END)       AS NET_AMOUNT
FROM LINES s
LEFT JOIN dbo.cdCurrAccDesc m ON m.CurrAccTypeCode = 5 AND m.CurrAccCode = s.StoreCode AND m.LangCode = 'TR'
GROUP BY s.StoreCode
ORDER BY NET_AMOUNT DESC;
