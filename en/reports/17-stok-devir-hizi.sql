-- Inventory turnover: issues divided by average stock, and days on hand
-- Average stock = (opening + closing) / 2, in quantity. DAYS is the number of days in the period.
-- Issues: retail and wholesale sales (R, WS) minus returns, for all warehouses together; transfers between stores do not affect it.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END, 365 AS DAYS
), STOCK_SUMMARY AS (
    SELECT s.ItemCode AS ITEM,
           SUM(CASE WHEN s.OperationDate < P.PERIOD_START THEN s.In_Qty1 - s.Out_Qty1 ELSE 0 END) AS OPENING_QTY,
           SUM(s.In_Qty1 - s.Out_Qty1) AS CLOSING_QTY,
           SUM(CASE WHEN s.OperationDate >= P.PERIOD_START AND s.ProcessCode IN ('R', 'WS') THEN s.Out_Qty1 - s.In_Qty1 ELSE 0 END) AS ISSUED_QTY
    FROM dbo.trStock s
    CROSS JOIN P
    WHERE s.ItemTypeCode = 1 AND s.OperationDate < DATEADD(day, 1, P.PERIOD_END)
    GROUP BY s.ItemCode
)
SELECT k.ITEM AS ITEM_CODE, u.ItemDescription AS ITEM_NAME,
       k.OPENING_QTY AS OPENING, k.CLOSING_QTY AS CLOSING, k.ISSUED_QTY AS ISSUED,
       ROUND(k.ISSUED_QTY / NULLIF((k.OPENING_QTY + k.CLOSING_QTY) / 2.0, 0), 2) AS TURNOVER,
       ROUND(P.DAYS * (k.OPENING_QTY + k.CLOSING_QTY) / 2.0 / NULLIF(k.ISSUED_QTY, 0), 0) AS DAYS_ON_HAND
FROM STOCK_SUMMARY k
CROSS JOIN P
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = 1 AND u.ItemCode = k.ITEM AND u.LangCode = 'TR'
WHERE k.ISSUED_QTY <> 0 OR k.OPENING_QTY <> 0 OR k.CLOSING_QTY <> 0
ORDER BY TURNOVER DESC, ITEM_CODE;
