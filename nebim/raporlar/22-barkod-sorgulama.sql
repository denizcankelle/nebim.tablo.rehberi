-- Barkoddan ürün, renk, beden ve depo bazında eldeki miktar
-- Barkodu ilk satırda değiştirin. Stok hareketi olmayan ürün de listelenir.
WITH P AS (
    SELECT '8690000000001' AS BARKOD
)
SELECT b.Barcode AS BARKOD, b.ItemCode AS URUN_KODU, MAX(u.ItemDescription) AS URUN_ADI,
       b.ColorCode AS RENK_KODU, b.ItemDim1Code AS BEDEN, s.WarehouseCode AS DEPO,
       COALESCE(SUM(s.In_Qty1 - s.Out_Qty1), 0) AS STOK
FROM dbo.prItemBarcode b
JOIN P ON P.BARKOD = b.Barcode
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = b.ItemTypeCode AND u.ItemCode = b.ItemCode AND u.LangCode = 'TR'
LEFT JOIN dbo.trStock s ON s.ItemTypeCode = b.ItemTypeCode AND s.ItemCode = b.ItemCode AND s.ColorCode = b.ColorCode
     AND s.ItemDim1Code = b.ItemDim1Code AND s.ItemDim2Code = b.ItemDim2Code AND s.ItemDim3Code = b.ItemDim3Code
GROUP BY b.Barcode, b.ItemCode, b.ColorCode, b.ItemDim1Code, s.WarehouseCode
ORDER BY DEPO;
