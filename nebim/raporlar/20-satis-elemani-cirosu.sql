-- Satış elemanı bazında satış, iade ve net tutar
-- Tutar = miktar x birim fiyat. İskonto düşülmez; para birimleri ayrı satırlarda gösterilir.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
)
SELECT l.SalespersonCode AS ELEMAN_KODU, MAX(e.FirstLastName) AS ELEMAN_ADI, l.DocCurrencyCode AS PARA_BIRIMI,
       COUNT(DISTINCT CASE WHEN h.IsReturn = 0 THEN h.InvoiceHeaderID END) AS FIS_SAYISI,
       SUM(CASE WHEN h.IsReturn = 0 THEN ABS(l.Qty1 * l.Price) ELSE 0 END) AS SATIS,
       SUM(CASE WHEN h.IsReturn = 1 THEN ABS(l.Qty1 * l.Price) ELSE 0 END) AS IADE,
       SUM(CASE WHEN h.IsReturn = 1 THEN -ABS(l.Qty1 * l.Price) ELSE ABS(l.Qty1 * l.Price) END) AS NET_TUTAR
FROM dbo.trInvoiceHeader h
JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
CROSS JOIN P
LEFT JOIN dbo.cdSalesperson e ON e.SalespersonCode = l.SalespersonCode
WHERE h.ProcessCode IN ('R', 'WS') AND l.SalespersonCode <> ''
  AND h.InvoiceDate >= P.BASLANGIC AND h.InvoiceDate < DATEADD(day, 1, P.BITIS)
GROUP BY l.SalespersonCode, l.DocCurrencyCode
ORDER BY NET_TUTAR DESC;
