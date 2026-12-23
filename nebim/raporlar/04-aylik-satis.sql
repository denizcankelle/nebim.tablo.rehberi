-- Aylık satış, iade ve net satış
-- Kaynak: trInvoiceHeader, trInvoiceLine. Masraf ve hizmet satırları da dahildir.
-- Tutar = miktar x birim fiyat. İskonto düşülmez, döviz çevrilmez; muhasebe cirosu değildir.
-- İade miktarı veritabanında artı ya da eksi yazılmış olabilir. ABS işareti atar, yönü IsReturn belirler.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
), SATIR AS (
    SELECT YEAR(h.InvoiceDate) AS YIL, MONTH(h.InvoiceDate) AS AY, h.IsReturn,
           ABS(l.Qty1) AS MIKTAR, ABS(l.Qty1 * l.Price) AS TUTAR
    FROM dbo.trInvoiceHeader h
    JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
    CROSS JOIN P
    WHERE h.ProcessCode IN ('R', 'WS')
      AND h.InvoiceDate >= P.BASLANGIC
      AND h.InvoiceDate < DATEADD(day, 1, P.BITIS)
)
SELECT YIL, AY,
       SUM(CASE WHEN IsReturn = 0 THEN MIKTAR ELSE 0 END)        AS SATIS_MIKTARI,
       SUM(CASE WHEN IsReturn = 1 THEN MIKTAR ELSE 0 END)        AS IADE_MIKTARI,
       SUM(CASE WHEN IsReturn = 1 THEN -MIKTAR ELSE MIKTAR END)  AS NET_MIKTAR,
       SUM(CASE WHEN IsReturn = 0 THEN TUTAR ELSE 0 END)         AS SATIS_TUTARI,
       SUM(CASE WHEN IsReturn = 1 THEN TUTAR ELSE 0 END)         AS IADE_TUTARI,
       SUM(CASE WHEN IsReturn = 1 THEN -TUTAR ELSE TUTAR END)    AS NET_TUTAR
FROM SATIR
GROUP BY YIL, AY
ORDER BY YIL, AY;
