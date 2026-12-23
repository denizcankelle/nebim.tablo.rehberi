-- Nebim Winner: monthly sales, returns and net revenue by store
-- Source: tbAlisveris. Runs only on a Nebim Winner database; V3 does not have these tables.
-- nGirisCikis is 3 for sales and 4 for returns. Deposits (KPR) are left out. Amounts include VAT.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
)
SELECT a.sMagaza                                                            AS STORE_CODE,
       MAX(w.sAciklama)                                                     AS STORE_NAME,
       YEAR(a.dteFaturaTarihi)                                              AS YEAR_NO,
       MONTH(a.dteFaturaTarihi)                                             AS MONTH_NO,
       SUM(CASE WHEN a.nGirisCikis = 3 THEN 1 ELSE 0 END)                   AS SALES_RECEIPTS,
       SUM(CASE WHEN a.nGirisCikis = 3 THEN a.lNetTutar ELSE 0 END)         AS SALES,
       SUM(CASE WHEN a.nGirisCikis = 4 THEN a.lNetTutar ELSE 0 END)         AS RETURNS,
       SUM(CASE WHEN a.nGirisCikis = 3 THEN a.lNetTutar ELSE -a.lNetTutar END) AS NET_REVENUE
FROM dbo.tbAlisveris a
CROSS JOIN P
LEFT JOIN dbo.tbDepo w ON w.sDepo = a.sMagaza
WHERE a.nGirisCikis IN (3, 4)
  AND a.sFisTipi <> 'KPR'
  AND a.dteFaturaTarihi >= P.START_DATE
  AND a.dteFaturaTarihi < DATEADD(day, 1, P.END_DATE)
GROUP BY a.sMagaza, YEAR(a.dteFaturaTarihi), MONTH(a.dteFaturaTarihi)
ORDER BY STORE_CODE, YEAR_NO, MONTH_NO;
