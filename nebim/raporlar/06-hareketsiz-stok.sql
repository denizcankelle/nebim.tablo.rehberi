-- Hareketsiz stok (belirli süredir satılmayan ürünler)
-- Kaynak: trStock. Satış, perakende (R) ve toptan (WS) çıkışlarıdır; transfer ve sayım satış sayılmaz.
-- Hiç satılmamış ürünlerde son satış tarihi boştur ve süre ilk girişten hesaplanır.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS TARIH, 90 AS GUN
), OZET AS (
    SELECT s.ItemCode, s.ColorCode,
           SUM(s.In_Qty1 - s.Out_Qty1) AS STOK,
           MIN(CASE WHEN s.In_Qty1 > 0 THEN s.OperationDate END) AS ILK_GIRIS,
           MAX(CASE WHEN s.Out_Qty1 > 0 AND s.IsReturn = 0 AND s.ProcessCode IN ('R', 'WS') THEN s.OperationDate END) AS SON_SATIS
    FROM dbo.trStock s
    WHERE s.ItemTypeCode = 1
    GROUP BY s.ItemCode, s.ColorCode
)
SELECT o.ItemCode                                                AS URUN_KODU,
       u.ItemDescription                                         AS URUN_ADI,
       o.ColorCode                                               AS RENK_KODU,
       r.ColorDescription                                        AS RENK_ADI,
       o.STOK,
       o.ILK_GIRIS,
       o.SON_SATIS,
       DATEDIFF(day, COALESCE(o.SON_SATIS, o.ILK_GIRIS), P.TARIH) AS HAREKETSIZ_GUN
FROM OZET o
CROSS JOIN P
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = 1 AND u.ItemCode = o.ItemCode AND u.LangCode = 'TR'
LEFT JOIN dbo.cdColorDesc r ON r.ColorCode = o.ColorCode AND r.LangCode = 'TR'
WHERE o.STOK > 0
  AND DATEDIFF(day, COALESCE(o.SON_SATIS, o.ILK_GIRIS), P.TARIH) >= P.GUN
ORDER BY HAREKETSIZ_GUN DESC, URUN_KODU, RENK_KODU;
