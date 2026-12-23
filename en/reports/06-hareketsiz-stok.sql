-- Slow-moving stock (products not sold for a given time)
-- Source: trStock. Sales are retail (R) and wholesale (WS) issues; transfers and stock counts are not sales.
-- For products never sold, the last sale date is empty and the time is counted from the first receipt.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS AS_OF, 90 AS DAYS
), SUMMARY AS (
    SELECT s.ItemCode, s.ColorCode,
           SUM(s.In_Qty1 - s.Out_Qty1) AS STOCK,
           MIN(CASE WHEN s.In_Qty1 > 0 THEN s.OperationDate END) AS FIRST_RECEIPT,
           MAX(CASE WHEN s.Out_Qty1 > 0 AND s.IsReturn = 0 AND s.ProcessCode IN ('R', 'WS') THEN s.OperationDate END) AS LAST_SALE
    FROM dbo.trStock s
    WHERE s.ItemTypeCode = 1
    GROUP BY s.ItemCode, s.ColorCode
)
SELECT o.ItemCode                                                AS PRODUCT_CODE,
       u.ItemDescription                                         AS PRODUCT_NAME,
       o.ColorCode                                               AS COLOR_CODE,
       r.ColorDescription                                        AS COLOR_NAME,
       o.STOCK,
       o.FIRST_RECEIPT,
       o.LAST_SALE,
       DATEDIFF(day, COALESCE(o.LAST_SALE, o.FIRST_RECEIPT), P.AS_OF) AS IDLE_DAYS
FROM SUMMARY o
CROSS JOIN P
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = 1 AND u.ItemCode = o.ItemCode AND u.LangCode = 'TR'
LEFT JOIN dbo.cdColorDesc r ON r.ColorCode = o.ColorCode AND r.LangCode = 'TR'
WHERE o.STOCK > 0
  AND DATEDIFF(day, COALESCE(o.LAST_SALE, o.FIRST_RECEIPT), P.AS_OF) >= P.DAYS
ORDER BY IDLE_DAYS DESC, PRODUCT_CODE, COLOR_CODE;
