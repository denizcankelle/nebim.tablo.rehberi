-- Sipariş karşılama oranı (ay bazında)
-- Kaynak: trOrderHeader, trOrderLine, trShipmentLine. Siparişin ne kadarı irsaliyeyle sevk edildi, ne kadarı iptal oldu?
-- İrsaliyesiz, doğrudan faturalanan siparişler sevk edilmemiş görünür; perakende (R) için bu yüzden uygun değildir.
WITH P AS (
    SELECT 'WS' AS SUREC, CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
), SEVK AS (
    SELECT i.OrderLineID, SUM(i.Qty1) AS MIKTAR
    FROM dbo.trShipmentLine i
    JOIN dbo.trShipmentHeader b ON b.ShipmentHeaderID = i.ShipmentHeaderID AND b.IsReturn = 0
    WHERE i.OrderLineID IS NOT NULL
    GROUP BY i.OrderLineID
)
SELECT YEAR(h.OrderDate)                              AS YIL,
       MONTH(h.OrderDate)                             AS AY,
       COUNT(DISTINCT h.OrderHeaderID)                AS SIPARIS_SAYISI,
       SUM(l.Qty1)                                    AS SIPARIS_MIKTARI,
       SUM(l.CancelQty1)                              AS IPTAL_MIKTARI,
       SUM(COALESCE(s.MIKTAR, 0))                     AS SEVK_MIKTARI,
       ROUND(100.0 * SUM(COALESCE(s.MIKTAR, 0)) / NULLIF(SUM(l.Qty1 - l.CancelQty1), 0), 1) AS KARSILAMA_YUZDESI
FROM dbo.trOrderHeader h
JOIN P ON P.SUREC = h.ProcessCode
JOIN dbo.trOrderLine l ON l.OrderHeaderID = h.OrderHeaderID
LEFT JOIN SEVK s ON s.OrderLineID = l.OrderLineID
WHERE h.OrderDate >= P.BASLANGIC
  AND h.OrderDate < DATEADD(day, 1, P.BITIS)
GROUP BY YEAR(h.OrderDate), MONTH(h.OrderDate)
ORDER BY YIL, AY;
