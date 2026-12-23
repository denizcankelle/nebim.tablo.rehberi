-- En çok satan ürünler (iadeler düşülmüş)
-- Kaynak: trInvoiceHeader, trInvoiceLine. Yalnızca ürün kartı (madde tipi 1) olan kodlar gelir.
-- Tutar = miktar x birim fiyat. İskonto düşülmez, döviz çevrilmez.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
), SATIS AS (
    SELECT l.ItemCode,
           SUM(CASE WHEN h.IsReturn = 1 THEN -ABS(l.Qty1) ELSE ABS(l.Qty1) END)                     AS NET_MIKTAR,
           SUM(CASE WHEN h.IsReturn = 1 THEN -ABS(l.Qty1 * l.Price) ELSE ABS(l.Qty1 * l.Price) END) AS NET_TUTAR
    FROM dbo.trInvoiceHeader h
    JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
    CROSS JOIN P
    WHERE h.ProcessCode IN ('R', 'WS')
      AND h.InvoiceDate >= P.BASLANGIC
      AND h.InvoiceDate < DATEADD(day, 1, P.BITIS)
    GROUP BY l.ItemCode
)
SELECT TOP 50
       s.ItemCode           AS URUN_KODU,
       u.ItemDescription    AS URUN_ADI,
       s.NET_MIKTAR,
       s.NET_TUTAR
FROM SATIS s
JOIN dbo.cdItem k ON k.ItemTypeCode = 1 AND k.ItemCode = s.ItemCode
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = 1 AND u.ItemCode = s.ItemCode AND u.LangCode = 'TR'
ORDER BY s.NET_MIKTAR DESC, URUN_KODU;
