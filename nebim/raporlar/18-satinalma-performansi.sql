-- Satınalma performansı: satıcı bazında zamanında teslim ve karşılama oranı
-- Teslim tarihi seçilen aralıkta olan sipariş satırları alınır. Miktarın tamamı tarihinde veya önce geldiyse satır zamanında sayılır.
-- Toptan alış siparişleri (BP); iptal edilen miktar düşülür. Teslim, siparişe bağlı irsaliye satırlarıdır, iade irsaliyeleri alınmaz.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST(GETDATE() AS date) AS BIT
), SIPARIS AS (
    SELECT h.CurrAccCode AS SATICI, l.OrderLineID AS ID, l.DeliveryDate AS VADE, l.Qty1 - l.CancelQty1 AS MIKTAR
    FROM dbo.trOrderHeader h
    JOIN dbo.trOrderLine l ON l.OrderHeaderID = h.OrderHeaderID
    JOIN P ON l.DeliveryDate BETWEEN P.BAS AND P.BIT
    WHERE h.ProcessCode = 'BP' AND l.Qty1 > l.CancelQty1
), GIRIS AS (
    SELECT l.OrderLineID AS ID, h.OperationDate AS TARIH, l.Qty1 AS MIKTAR
    FROM dbo.trShipmentHeader h
    JOIN dbo.trShipmentLine l ON l.ShipmentHeaderID = h.ShipmentHeaderID
    WHERE h.ProcessCode = 'BP' AND h.IsReturn = 0
), OZET AS (
    SELECT s.SATICI, s.ID, s.VADE, s.MIKTAR,
           COALESCE(SUM(t.MIKTAR), 0) AS TESLIM,
           COALESCE(SUM(CASE WHEN t.TARIH <= s.VADE THEN t.MIKTAR END), 0) AS ZAMANINDA,
           MAX(t.TARIH) AS SON
    FROM SIPARIS s
    LEFT JOIN GIRIS t ON t.ID = s.ID
    GROUP BY s.SATICI, s.ID, s.VADE, s.MIKTAR
)
SELECT o.SATICI AS SATICI_KODU, c.CurrAccDescription AS SATICI_ADI,
       COUNT(*) AS SIPARIS_SATIRI,
       ROUND(100.0 * SUM(CASE WHEN o.ZAMANINDA >= o.MIKTAR THEN 1 ELSE 0 END) / COUNT(*), 1) AS ZAMANINDA_YUZDE,
       SUM(CASE WHEN o.ZAMANINDA < o.MIKTAR THEN 1 ELSE 0 END) AS GECIKEN_SATIR,
       ROUND(AVG(CASE WHEN o.ZAMANINDA < o.MIKTAR AND o.SON > o.VADE THEN 1.0 * DATEDIFF(day, o.VADE, o.SON) END), 1) AS ORT_GECIKME_GUN,
       SUM(o.MIKTAR) AS SIPARIS_MIKTARI, SUM(o.TESLIM) AS TESLIM_MIKTARI,
       ROUND(100.0 * SUM(o.TESLIM) / NULLIF(SUM(o.MIKTAR), 0), 1) AS KARSILAMA_YUZDE
FROM OZET o
LEFT JOIN dbo.cdCurrAccDesc c ON c.CurrAccTypeCode = 1 AND c.CurrAccCode = o.SATICI AND c.LangCode = 'TR'
GROUP BY o.SATICI, c.CurrAccDescription
ORDER BY ZAMANINDA_YUZDE, SATICI_KODU;
