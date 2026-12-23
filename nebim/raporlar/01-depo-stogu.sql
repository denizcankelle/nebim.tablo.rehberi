-- Depo stoğu (ürün, renk ve beden bazında)
-- Kaynak: trStock. Stok, bütün hareketlerin giriş eksi çıkış toplamıdır.
-- TARIH geçmiş bir gün verilirse o günün sonundaki stok hesaplanır. DEPO boş bırakılırsa bütün depolar gelir.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS TARIH, '' AS DEPO
)
SELECT s.WarehouseCode                       AS DEPO_KODU,
       MAX(w.WarehouseDescription)           AS DEPO_ADI,
       s.ItemCode                            AS URUN_KODU,
       MAX(u.ItemDescription)                AS URUN_ADI,
       s.ColorCode                           AS RENK_KODU,
       MAX(r.ColorDescription)               AS RENK_ADI,
       s.ItemDim1Code                        AS BEDEN,
       SUM(s.In_Qty1 - s.Out_Qty1)           AS STOK
FROM dbo.trStock s
CROSS JOIN P
LEFT JOIN dbo.cdWarehouseDesc w ON w.WarehouseCode = s.WarehouseCode AND w.LangCode = 'TR'
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = s.ItemTypeCode AND u.ItemCode = s.ItemCode AND u.LangCode = 'TR'
LEFT JOIN dbo.cdColorDesc r ON r.ColorCode = s.ColorCode AND r.LangCode = 'TR'
WHERE s.ItemTypeCode = 1
  AND s.OperationDate <= P.TARIH
  AND (P.DEPO = '' OR s.WarehouseCode = P.DEPO)
GROUP BY s.WarehouseCode, s.ItemCode, s.ColorCode, s.ItemDim1Code, s.ItemDim2Code, s.ItemDim3Code
HAVING SUM(s.In_Qty1 - s.Out_Qty1) <> 0
ORDER BY DEPO_KODU, URUN_KODU, RENK_KODU, BEDEN;
