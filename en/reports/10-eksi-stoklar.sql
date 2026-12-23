-- Negative stock
-- Source: trStock. Negative stock usually comes from goods not received in the system, a wrong barcode or an unapproved transfer.
-- LAST_MOVEMENT shows how old the problem is.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
SELECT s.WarehouseCode                 AS WAREHOUSE_CODE,
       MAX(w.WarehouseDescription)     AS WAREHOUSE_NAME,
       s.ItemCode                      AS PRODUCT_CODE,
       MAX(u.ItemDescription)          AS PRODUCT_NAME,
       s.ColorCode                     AS COLOR_CODE,
       s.ItemDim1Code                  AS SIZE,
       SUM(s.In_Qty1 - s.Out_Qty1)     AS STOCK,
       MAX(s.OperationDate)            AS LAST_MOVEMENT
FROM dbo.trStock s
LEFT JOIN dbo.cdWarehouseDesc w ON w.WarehouseCode = s.WarehouseCode AND w.LangCode = 'TR'
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = s.ItemTypeCode AND u.ItemCode = s.ItemCode AND u.LangCode = 'TR'
WHERE s.ItemTypeCode = 1
GROUP BY s.WarehouseCode, s.ItemCode, s.ColorCode, s.ItemDim1Code, s.ItemDim2Code, s.ItemDim3Code
HAVING SUM(s.In_Qty1 - s.Out_Qty1) < 0
ORDER BY STOCK, WAREHOUSE_CODE, PRODUCT_CODE, COLOR_CODE, SIZE;
