-- Nebim Winner: mağaza bazında aylık satış, iade ve net ciro
-- Kaynak: tbAlisveris. Yalnızca Nebim Winner veritabanında çalışır, V3'te bu tablolar yoktur.
-- nGirisCikis 3 satış, 4 iadedir. Kapora kayıtları (KPR) ciroya katılmaz. Tutarlar KDV dahildir.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
)
SELECT a.sMagaza                                                            AS MAGAZA_KODU,
       MAX(w.sAciklama)                                                     AS MAGAZA_ADI,
       YEAR(a.dteFaturaTarihi)                                              AS YIL,
       MONTH(a.dteFaturaTarihi)                                             AS AY,
       SUM(CASE WHEN a.nGirisCikis = 3 THEN 1 ELSE 0 END)                   AS SATIS_FISI,
       SUM(CASE WHEN a.nGirisCikis = 3 THEN a.lNetTutar ELSE 0 END)         AS SATIS,
       SUM(CASE WHEN a.nGirisCikis = 4 THEN a.lNetTutar ELSE 0 END)         AS IADE,
       SUM(CASE WHEN a.nGirisCikis = 3 THEN a.lNetTutar ELSE -a.lNetTutar END) AS NET_CIRO
FROM dbo.tbAlisveris a
CROSS JOIN P
LEFT JOIN dbo.tbDepo w ON w.sDepo = a.sMagaza
WHERE a.nGirisCikis IN (3, 4)
  AND a.sFisTipi <> 'KPR'
  AND a.dteFaturaTarihi >= P.BASLANGIC
  AND a.dteFaturaTarihi < DATEADD(day, 1, P.BITIS)
GROUP BY a.sMagaza, YEAR(a.dteFaturaTarihi), MONTH(a.dteFaturaTarihi)
ORDER BY MAGAZA_KODU, YIL, AY;
