-- On-hand and available stock, with barcode
-- Source: the ItemInventory view. It only shows the current status.
-- WAREHOUSE is required; running without a filter calculates all warehouses and slows the system down.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT 'D01' AS WAREHOUSE
), BARCODE_NO AS (
    SELECT ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code,
           MIN(Barcode) AS BARCODE_NO, COUNT(*) AS BARCODE_COUNT
    FROM dbo.prItemBarcode
    GROUP BY ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code
)
SELECT i.WarehouseCode                                   AS WAREHOUSE_CODE,
       i.ItemCode                                        AS PRODUCT_CODE,
       u.ItemDescription                                 AS PRODUCT_NAME,
       i.ColorCode                                       AS COLOR_CODE,
       i.ItemDim1Code                                    AS SIZE,
       b.BARCODE_NO,
       b.BARCODE_COUNT,
       i.InventoryQty1                                   AS ON_HAND,
       i.AvailableInventoryQty1                          AS AVAILABLE,
       i.InventoryQty1 - i.AvailableInventoryQty1        AS ALLOCATED
FROM dbo.ItemInventory i
JOIN P ON P.WAREHOUSE = i.WarehouseCode
LEFT JOIN BARCODE_NO b ON b.ItemTypeCode = i.ItemTypeCode AND b.ItemCode = i.ItemCode AND b.ColorCode = i.ColorCode
                  AND b.ItemDim1Code = i.ItemDim1Code AND b.ItemDim2Code = i.ItemDim2Code AND b.ItemDim3Code = i.ItemDim3Code
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = i.ItemTypeCode AND u.ItemCode = i.ItemCode AND u.LangCode = 'TR'
WHERE i.ItemTypeCode = 1
ORDER BY PRODUCT_CODE, COLOR_CODE, SIZE;
