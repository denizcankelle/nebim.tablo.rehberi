-- Barkodu olmayan varyantlar
-- Kaynak: prItemVariant, prItemBarcode. Kasada ve sayımda okutulamayan renk ve bedenleri bulur.
-- STOK bütün depoların toplamıdır; önce stoğu olanları düzeltin.
WITH STOK AS (
    SELECT ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code,
           SUM(In_Qty1 - Out_Qty1) AS MIKTAR
    FROM dbo.trStock
    WHERE ItemTypeCode = 1
    GROUP BY ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code
)
SELECT v.ItemCode                AS URUN_KODU,
       u.ItemDescription         AS URUN_ADI,
       v.ColorCode               AS RENK_KODU,
       v.ItemDim1Code            AS BEDEN,
       COALESCE(s.MIKTAR, 0)     AS STOK
FROM dbo.prItemVariant v
JOIN dbo.cdItem k ON k.ItemTypeCode = v.ItemTypeCode AND k.ItemCode = v.ItemCode AND k.IsBlocked = 0
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = v.ItemTypeCode AND u.ItemCode = v.ItemCode AND u.LangCode = 'TR'
LEFT JOIN STOK s ON s.ItemTypeCode = v.ItemTypeCode AND s.ItemCode = v.ItemCode AND s.ColorCode = v.ColorCode
                AND s.ItemDim1Code = v.ItemDim1Code AND s.ItemDim2Code = v.ItemDim2Code AND s.ItemDim3Code = v.ItemDim3Code
WHERE v.ItemTypeCode = 1
  AND NOT EXISTS (SELECT 1 FROM dbo.prItemBarcode b
                  WHERE b.ItemTypeCode = v.ItemTypeCode AND b.ItemCode = v.ItemCode AND b.ColorCode = v.ColorCode
                    AND b.ItemDim1Code = v.ItemDim1Code AND b.ItemDim2Code = v.ItemDim2Code AND b.ItemDim3Code = v.ItemDim3Code)
ORDER BY STOK DESC, URUN_KODU, RENK_KODU, BEDEN;
