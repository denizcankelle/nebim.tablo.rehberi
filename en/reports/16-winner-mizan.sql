-- Nebim Winner: trial balance
-- Source: tbMuhasebeFisi and tbHesapPlani. Runs only on a Nebim Winner database; V3 does not have these tables.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
), T AS (
    SELECT f.nHesapID, SUM(f.lBorcTutar) AS DEBIT, SUM(f.lAlacakTutar) AS CREDIT
    FROM dbo.tbMuhasebeFisi f
    CROSS JOIN P
    WHERE f.dteFisTarihi >= P.START_DATE
      AND f.dteFisTarihi < DATEADD(day, 1, P.END_DATE)
    GROUP BY f.nHesapID
)
SELECT h.sKodu                                                         AS ACCOUNT_CODE,
       h.sAciklama                                                     AS ACCOUNT_NAME,
       T.DEBIT,
       T.CREDIT,
       CASE WHEN T.DEBIT > T.CREDIT THEN T.DEBIT - T.CREDIT ELSE 0 END   AS DEBIT_BALANCE,
       CASE WHEN T.CREDIT > T.DEBIT THEN T.CREDIT - T.DEBIT ELSE 0 END   AS CREDIT_BALANCE
FROM T
JOIN dbo.tbHesapPlani h ON h.nHesapID = T.nHesapID
ORDER BY ACCOUNT_CODE;
