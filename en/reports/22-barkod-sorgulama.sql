-- Product, color, size and stock by warehouse from a barcode
-- Change the barcode in the first line. Products without stock movements are listed too.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT '8690000000001' AS BARCODE_NO
)
SELECT b.Barcode AS BARCODE_NO, b.ItemCode AS PRODUCT_CODE, MAX(u.ItemDescription) AS PRODUCT_NAME,
       b.ColorCode AS COLOR_CODE, b.ItemDim1Code AS SIZE_CODE, s.WarehouseCode AS WAREHOUSE,
       COALESCE(SUM(s.In_Qty1 - s.Out_Qty1), 0) AS STOCK
FROM dbo.prItemBarcode b
JOIN P ON P.BARCODE_NO = b.Barcode
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = b.ItemTypeCode AND u.ItemCode = b.ItemCode AND u.LangCode = 'TR'
LEFT JOIN dbo.trStock s ON s.ItemTypeCode = b.ItemTypeCode AND s.ItemCode = b.ItemCode AND s.ColorCode = b.ColorCode
     AND s.ItemDim1Code = b.ItemDim1Code AND s.ItemDim2Code = b.ItemDim2Code AND s.ItemDim3Code = b.ItemDim3Code
GROUP BY b.Barcode, b.ItemCode, b.ColorCode, b.ItemDim1Code, s.WarehouseCode
ORDER BY WAREHOUSE;
