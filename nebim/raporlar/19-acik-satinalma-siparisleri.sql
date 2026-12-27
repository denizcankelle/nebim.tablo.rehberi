-- Açık satınalma siparişleri: satıcıdan gelmemiş miktar ve gecikme
-- Kaynak: stOrder, trOrderLine, trOrderHeader. ProcessCode BP toptan alış siparişidir.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS TARIH
)
SELECT h.OrderNumber AS SIPARIS_NO, h.OrderDate AS SIPARIS_TARIHI, l.DeliveryDate AS TESLIM_TARIHI,
       CASE WHEN l.DeliveryDate < P.TARIH THEN DATEDIFF(day, l.DeliveryDate, P.TARIH) ELSE 0 END AS GECIKME_GUN,
       h.CurrAccCode AS SATICI_KODU, c.CurrAccDescription AS SATICI_ADI,
       l.ItemCode AS URUN_KODU, l.ColorCode AS RENK_KODU, l.ItemDim1Code AS BEDEN,
       l.Qty1 AS SIPARIS, o.Qty1 AS KALAN
FROM dbo.stOrder o
JOIN dbo.trOrderLine l ON l.OrderLineID = o.OrderLineID
JOIN dbo.trOrderHeader h ON h.OrderHeaderID = l.OrderHeaderID
CROSS JOIN P
LEFT JOIN dbo.cdCurrAccDesc c ON c.CurrAccTypeCode = h.CurrAccTypeCode AND c.CurrAccCode = h.CurrAccCode AND c.LangCode = 'TR'
WHERE h.ProcessCode = 'BP' AND o.Qty1 > 0
ORDER BY l.DeliveryDate, h.OrderNumber, l.ItemCode, l.ColorCode, l.ItemDim1Code;
