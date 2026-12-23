-- Warehouse stock (by product, color and size)
-- Source: trStock. Stock is receipts minus issues over all transactions.
-- If AS_OF is a past date, the stock at the end of that day is calculated. Leave WAREHOUSE empty for all warehouses.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS AS_OF, '' AS WAREHOUSE
)
SELECT s.WarehouseCode                       AS WAREHOUSE_CODE,
       MAX(w.WarehouseDescription)           AS WAREHOUSE_NAME,
       s.ItemCode                            AS PRODUCT_CODE,
       MAX(u.ItemDescription)                AS PRODUCT_NAME,
       s.ColorCode                           AS COLOR_CODE,
       MAX(r.ColorDescription)               AS COLOR_NAME,
       s.ItemDim1Code                        AS SIZE,
       SUM(s.In_Qty1 - s.Out_Qty1)           AS STOCK
FROM dbo.trStock s
CROSS JOIN P
LEFT JOIN dbo.cdWarehouseDesc w ON w.WarehouseCode = s.WarehouseCode AND w.LangCode = 'TR'
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = s.ItemTypeCode AND u.ItemCode = s.ItemCode AND u.LangCode = 'TR'
LEFT JOIN dbo.cdColorDesc r ON r.ColorCode = s.ColorCode AND r.LangCode = 'TR'
WHERE s.ItemTypeCode = 1
  AND s.OperationDate <= P.AS_OF
  AND (P.WAREHOUSE = '' OR s.WarehouseCode = P.WAREHOUSE)
GROUP BY s.WarehouseCode, s.ItemCode, s.ColorCode, s.ItemDim1Code, s.ItemDim2Code, s.ItemDim3Code
HAVING SUM(s.In_Qty1 - s.Out_Qty1) <> 0
ORDER BY WAREHOUSE_CODE, PRODUCT_CODE, COLOR_CODE, SIZE;
