-- Aylık net ciro (iskontolar düşülmüş, para birimi bazında)
-- Kaynak: AllInvoices görünümü. Doc_NetAmount belge para birimiyle net tutardır; para birimleri birbiriyle toplanmaz.
-- İadenin işareti kuruluma göre değişebilir. ABS işareti atar, yönü IsReturn belirler.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
), FATURA AS (
    SELECT h.InvoiceHeaderID, YEAR(h.InvoiceDate) AS YIL, MONTH(h.InvoiceDate) AS AY,
           h.DocCurrencyCode, h.IsReturn
    FROM dbo.trInvoiceHeader h
    CROSS JOIN P
    WHERE h.ProcessCode IN ('R', 'WS')
      AND h.InvoiceDate >= P.BASLANGIC
      AND h.InvoiceDate < DATEADD(day, 1, P.BITIS)
)
SELECT f.YIL, f.AY,
       f.DocCurrencyCode                                                               AS PARA_BIRIMI,
       COUNT(DISTINCT CASE WHEN f.IsReturn = 0 THEN f.InvoiceHeaderID END)             AS SATIS_FATURASI,
       SUM(CASE WHEN f.IsReturn = 0 THEN ABS(a.Doc_NetAmount) ELSE 0 END)              AS SATIS,
       SUM(CASE WHEN f.IsReturn = 1 THEN ABS(a.Doc_NetAmount) ELSE 0 END)              AS IADE,
       SUM(CASE WHEN f.IsReturn = 1 THEN -ABS(a.Doc_NetAmount) ELSE ABS(a.Doc_NetAmount) END) AS NET_CIRO
FROM FATURA f
JOIN dbo.AllInvoices a ON a.InvoiceHeaderID = f.InvoiceHeaderID
GROUP BY f.YIL, f.AY, f.DocCurrencyCode
ORDER BY f.YIL, f.AY, PARA_BIRIMI;
