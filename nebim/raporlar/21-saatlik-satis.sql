-- Mağaza ve saat bazında perakende satış yoğunluğu
-- Saat, faturanın InvoiceTime alanından alınır. İadeler sayılmaz.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
)
SELECT h.StoreCode AS MAGAZA_KODU, DATEPART(hour, h.InvoiceTime) AS SAAT,
       COUNT(DISTINCT h.InvoiceHeaderID) AS FIS_SAYISI,
       SUM(l.Qty1) AS MIKTAR, SUM(l.Qty1 * l.Price) AS TUTAR
FROM dbo.trInvoiceHeader h
JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
CROSS JOIN P
WHERE h.ProcessCode = 'R' AND h.IsReturn = 0
  AND h.InvoiceDate >= P.BASLANGIC AND h.InvoiceDate < DATEADD(day, 1, P.BITIS)
GROUP BY h.StoreCode, DATEPART(hour, h.InvoiceTime)
ORDER BY MAGAZA_KODU, SAAT;
