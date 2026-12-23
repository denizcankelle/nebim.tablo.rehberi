-- Nebim Winner: mizan
-- Kaynak: tbMuhasebeFisi ve tbHesapPlani. Yalnızca Nebim Winner veritabanında çalışır, V3'te bu tablolar yoktur.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
), T AS (
    SELECT f.nHesapID, SUM(f.lBorcTutar) AS BORC, SUM(f.lAlacakTutar) AS ALACAK
    FROM dbo.tbMuhasebeFisi f
    CROSS JOIN P
    WHERE f.dteFisTarihi >= P.BASLANGIC
      AND f.dteFisTarihi < DATEADD(day, 1, P.BITIS)
    GROUP BY f.nHesapID
)
SELECT h.sKodu                                                         AS HESAP_KODU,
       h.sAciklama                                                     AS HESAP_ADI,
       T.BORC,
       T.ALACAK,
       CASE WHEN T.BORC > T.ALACAK THEN T.BORC - T.ALACAK ELSE 0 END   AS BORC_BAKIYE,
       CASE WHEN T.ALACAK > T.BORC THEN T.ALACAK - T.BORC ELSE 0 END   AS ALACAK_BAKIYE
FROM T
JOIN dbo.tbHesapPlani h ON h.nHesapID = T.nHesapID
ORDER BY HESAP_KODU;
