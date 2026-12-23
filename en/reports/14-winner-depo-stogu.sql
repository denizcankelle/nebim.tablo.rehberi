-- Nebim Winner: stock by warehouse
-- Source: tbStokFisiDetayi. Runs only on a Nebim Winner database; V3 does not have these tables.
-- Stock is the sum of all receipts minus issues. Leave WAREHOUSE empty to list all warehouses.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS AS_OF, '' AS WAREHOUSE
)
SELECT d.sDepo                                   AS WAREHOUSE_CODE,
       MAX(w.sAciklama)                          AS WAREHOUSE_NAME,
       s.sKodu                                   AS ITEM_CODE,
       MAX(s.sAciklama)                          AS ITEM_NAME,
       MAX(r.sRenkAdi)                           AS COLOR,
       SUM(d.lGirisMiktar1 - d.lCikisMiktar1)    AS STOCK
FROM dbo.tbStokFisiDetayi d
CROSS JOIN P
JOIN dbo.tbStok s ON s.nStokID = d.nStokID
LEFT JOIN dbo.tbDepo w ON w.sDepo = d.sDepo
LEFT JOIN dbo.tbRenk r ON r.sRenk = s.sRenk
WHERE d.dteFisTarihi < DATEADD(day, 1, P.AS_OF)
  AND (P.WAREHOUSE = '' OR d.sDepo = P.WAREHOUSE)
GROUP BY d.sDepo, s.nStokID, s.sKodu
HAVING SUM(d.lGirisMiktar1 - d.lCikisMiktar1) <> 0
ORDER BY WAREHOUSE_CODE, ITEM_CODE, COLOR;
