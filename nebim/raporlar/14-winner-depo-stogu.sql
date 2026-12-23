-- Nebim Winner: depo bazında stok
-- Kaynak: tbStokFisiDetayi. Yalnızca Nebim Winner veritabanında çalışır, V3'te bu tablolar yoktur.
-- Stok, bütün hareketlerin giriş eksi çıkış toplamıdır. DEPO boş bırakılırsa bütün depolar gelir.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS TARIH, '' AS DEPO
)
SELECT d.sDepo                                   AS DEPO_KODU,
       MAX(w.sAciklama)                          AS DEPO_ADI,
       s.sKodu                                   AS STOK_KODU,
       MAX(s.sAciklama)                          AS STOK_ADI,
       MAX(r.sRenkAdi)                           AS RENK,
       SUM(d.lGirisMiktar1 - d.lCikisMiktar1)    AS STOK
FROM dbo.tbStokFisiDetayi d
CROSS JOIN P
JOIN dbo.tbStok s ON s.nStokID = d.nStokID
LEFT JOIN dbo.tbDepo w ON w.sDepo = d.sDepo
LEFT JOIN dbo.tbRenk r ON r.sRenk = s.sRenk
WHERE d.dteFisTarihi < DATEADD(day, 1, P.TARIH)
  AND (P.DEPO = '' OR d.sDepo = P.DEPO)
GROUP BY d.sDepo, s.nStokID, s.sKodu
HAVING SUM(d.lGirisMiktar1 - d.lCikisMiktar1) <> 0
ORDER BY DEPO_KODU, STOK_KODU, RENK;
