-- Mağaza bazında satış ve iade oranı
-- Kaynak: trInvoiceHeader, trInvoiceLine. Mağaza dışından kesilen faturalar (StoreCode boş) gelmez.
-- Tutar = miktar x birim fiyat. İskonto düşülmez, döviz çevrilmez.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
), SATIR AS (
    SELECT h.StoreCode, h.IsReturn, h.InvoiceHeaderID, ABS(l.Qty1) AS MIKTAR, ABS(l.Qty1 * l.Price) AS TUTAR
    FROM dbo.trInvoiceHeader h
    JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
    CROSS JOIN P
    WHERE h.ProcessCode IN ('R', 'WS')
      AND h.StoreCode <> ''
      AND h.InvoiceDate >= P.BASLANGIC
      AND h.InvoiceDate < DATEADD(day, 1, P.BITIS)
)
SELECT s.StoreCode                                                        AS MAGAZA_KODU,
       MAX(m.CurrAccDescription)                                          AS MAGAZA_ADI,
       COUNT(DISTINCT CASE WHEN s.IsReturn = 0 THEN s.InvoiceHeaderID END) AS SATIS_FATURASI,
       SUM(CASE WHEN s.IsReturn = 0 THEN s.MIKTAR ELSE 0 END)             AS SATIS_MIKTARI,
       SUM(CASE WHEN s.IsReturn = 1 THEN s.MIKTAR ELSE 0 END)             AS IADE_MIKTARI,
       ROUND(100.0 * SUM(CASE WHEN s.IsReturn = 1 THEN s.MIKTAR ELSE 0 END)
             / NULLIF(SUM(CASE WHEN s.IsReturn = 0 THEN s.MIKTAR ELSE 0 END), 0), 1) AS IADE_YUZDESI,
       SUM(CASE WHEN s.IsReturn = 1 THEN -s.TUTAR ELSE s.TUTAR END)       AS NET_TUTAR
FROM SATIR s
LEFT JOIN dbo.cdCurrAccDesc m ON m.CurrAccTypeCode = 5 AND m.CurrAccCode = s.StoreCode AND m.LangCode = 'TR'
GROUP BY s.StoreCode
ORDER BY NET_TUTAR DESC;
