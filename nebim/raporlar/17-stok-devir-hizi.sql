-- Stok devir hızı: dönem çıkışının ortalama stoka oranı ve stokta kalma günü
-- Ortalama stok = (dönem başı + dönem sonu) / 2. Miktar bazındadır. GUN, seçilen dönemin gün sayısıdır.
-- Çıkış: perakende ve toptan satışlar (R, WS) eksi iadeleri. Bütün depoların toplamıdır; mağazalar arası transfer devri etkilemez.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT, 365 AS GUN
), STOK_OZET AS (
    SELECT s.ItemCode AS STOK,
           SUM(CASE WHEN s.OperationDate < P.BAS THEN s.In_Qty1 - s.Out_Qty1 ELSE 0 END) AS DONEM_BASI,
           SUM(s.In_Qty1 - s.Out_Qty1) AS DONEM_SONU,
           SUM(CASE WHEN s.OperationDate >= P.BAS AND s.ProcessCode IN ('R', 'WS') THEN s.Out_Qty1 - s.In_Qty1 ELSE 0 END) AS CIKIS
    FROM dbo.trStock s
    CROSS JOIN P
    WHERE s.ItemTypeCode = 1 AND s.OperationDate < DATEADD(day, 1, P.BIT)
    GROUP BY s.ItemCode
)
SELECT k.STOK AS STOK_KODU, u.ItemDescription AS STOK_ADI,
       k.DONEM_BASI AS DONEM_BASI, k.DONEM_SONU AS DONEM_SONU, k.CIKIS AS CIKIS,
       ROUND(k.CIKIS / NULLIF((k.DONEM_BASI + k.DONEM_SONU) / 2.0, 0), 2) AS DEVIR_HIZI,
       ROUND(P.GUN * (k.DONEM_BASI + k.DONEM_SONU) / 2.0 / NULLIF(k.CIKIS, 0), 0) AS STOKTA_KALMA_GUNU
FROM STOK_OZET k
CROSS JOIN P
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = 1 AND u.ItemCode = k.STOK AND u.LangCode = 'TR'
WHERE k.CIKIS <> 0 OR k.DONEM_BASI <> 0 OR k.DONEM_SONU <> 0
ORDER BY DEVIR_HIZI DESC, STOK_KODU;
