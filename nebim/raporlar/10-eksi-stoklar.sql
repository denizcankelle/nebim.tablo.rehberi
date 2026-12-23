-- Eksiye düşen stoklar
-- Kaynak: trStock. Eksi stok çoğunlukla girişi yapılmamış mal, yanlış barkod ya da onaylanmamış transferden doğar.
-- SON_HAREKET sorunun ne kadar eski olduğunu gösterir.
SELECT s.WarehouseCode                 AS DEPO_KODU,
       MAX(w.WarehouseDescription)     AS DEPO_ADI,
       s.ItemCode                      AS URUN_KODU,
       MAX(u.ItemDescription)          AS URUN_ADI,
       s.ColorCode                     AS RENK_KODU,
       s.ItemDim1Code                  AS BEDEN,
       SUM(s.In_Qty1 - s.Out_Qty1)     AS STOK,
       MAX(s.OperationDate)            AS SON_HAREKET
FROM dbo.trStock s
LEFT JOIN dbo.cdWarehouseDesc w ON w.WarehouseCode = s.WarehouseCode AND w.LangCode = 'TR'
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = s.ItemTypeCode AND u.ItemCode = s.ItemCode AND u.LangCode = 'TR'
WHERE s.ItemTypeCode = 1
GROUP BY s.WarehouseCode, s.ItemCode, s.ColorCode, s.ItemDim1Code, s.ItemDim2Code, s.ItemDim3Code
HAVING SUM(s.In_Qty1 - s.Out_Qty1) < 0
ORDER BY STOK, DEPO_KODU, URUN_KODU, RENK_KODU, BEDEN;
