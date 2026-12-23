-- Variants without a barcode
-- Source: prItemVariant, prItemBarcode. Finds colors and sizes that cannot be scanned at the register or in a stock count.
-- STOCK is the total of all warehouses; fix the ones in stock first.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH STOCK AS (
    SELECT ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code,
           SUM(In_Qty1 - Out_Qty1) AS QTY
    FROM dbo.trStock
    WHERE ItemTypeCode = 1
    GROUP BY ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code
)
SELECT v.ItemCode                AS PRODUCT_CODE,
       u.ItemDescription         AS PRODUCT_NAME,
       v.ColorCode               AS COLOR_CODE,
       v.ItemDim1Code            AS SIZE,
       COALESCE(s.QTY, 0)     AS STOCK
FROM dbo.prItemVariant v
JOIN dbo.cdItem k ON k.ItemTypeCode = v.ItemTypeCode AND k.ItemCode = v.ItemCode AND k.IsBlocked = 0
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = v.ItemTypeCode AND u.ItemCode = v.ItemCode AND u.LangCode = 'TR'
LEFT JOIN STOCK s ON s.ItemTypeCode = v.ItemTypeCode AND s.ItemCode = v.ItemCode AND s.ColorCode = v.ColorCode
                AND s.ItemDim1Code = v.ItemDim1Code AND s.ItemDim2Code = v.ItemDim2Code AND s.ItemDim3Code = v.ItemDim3Code
WHERE v.ItemTypeCode = 1
  AND NOT EXISTS (SELECT 1 FROM dbo.prItemBarcode b
                  WHERE b.ItemTypeCode = v.ItemTypeCode AND b.ItemCode = v.ItemCode AND b.ColorCode = v.ColorCode
                    AND b.ItemDim1Code = v.ItemDim1Code AND b.ItemDim2Code = v.ItemDim2Code AND b.ItemDim3Code = v.ItemDim3Code)
ORDER BY STOCK DESC, PRODUCT_CODE, COLOR_CODE, SIZE;
