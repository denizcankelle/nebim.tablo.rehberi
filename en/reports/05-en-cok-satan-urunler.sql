-- Best-selling products (net of returns)
-- Source: trInvoiceHeader, trInvoiceLine. Only codes with a product card (item type 1) are returned.
-- Amount = quantity x unit price. Discounts are not deducted and currencies are not converted.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
), SALES AS (
    SELECT l.ItemCode,
           SUM(CASE WHEN h.IsReturn = 1 THEN -ABS(l.Qty1) ELSE ABS(l.Qty1) END)                     AS NET_QTY,
           SUM(CASE WHEN h.IsReturn = 1 THEN -ABS(l.Qty1 * l.Price) ELSE ABS(l.Qty1 * l.Price) END) AS NET_AMOUNT
    FROM dbo.trInvoiceHeader h
    JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
    CROSS JOIN P
    WHERE h.ProcessCode IN ('R', 'WS')
      AND h.InvoiceDate >= P.START_DATE
      AND h.InvoiceDate < DATEADD(day, 1, P.END_DATE)
    GROUP BY l.ItemCode
)
SELECT TOP 50
       s.ItemCode           AS PRODUCT_CODE,
       u.ItemDescription    AS PRODUCT_NAME,
       s.NET_QTY,
       s.NET_AMOUNT
FROM SALES s
JOIN dbo.cdItem k ON k.ItemTypeCode = 1 AND k.ItemCode = s.ItemCode
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = 1 AND u.ItemCode = s.ItemCode AND u.LangCode = 'TR'
ORDER BY s.NET_QTY DESC, PRODUCT_CODE;
