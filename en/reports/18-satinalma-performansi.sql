-- Purchasing performance: on-time delivery and fill rate by vendor
-- Uses order lines whose due date is in the selected range. A line is on time if the full quantity arrived on or before the due date.
-- Wholesale purchase orders (BP), minus cancelled quantities. Receipts are the shipment lines linked to the order; return shipments are left out.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST(GETDATE() AS date) AS PERIOD_END
), ORDER_LINE AS (
    SELECT h.CurrAccCode AS VENDOR, l.OrderLineID AS ID, l.DeliveryDate AS DUE, l.Qty1 - l.CancelQty1 AS QTY
    FROM dbo.trOrderHeader h
    JOIN dbo.trOrderLine l ON l.OrderHeaderID = h.OrderHeaderID
    JOIN P ON l.DeliveryDate BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE h.ProcessCode = 'BP' AND l.Qty1 > l.CancelQty1
), RECEIPTS AS (
    SELECT l.OrderLineID AS ID, h.OperationDate AS DOC_DATE, l.Qty1 AS QTY
    FROM dbo.trShipmentHeader h
    JOIN dbo.trShipmentLine l ON l.ShipmentHeaderID = h.ShipmentHeaderID
    WHERE h.ProcessCode = 'BP' AND h.IsReturn = 0
), SUMMARY AS (
    SELECT s.VENDOR, s.ID, s.DUE, s.QTY,
           COALESCE(SUM(t.QTY), 0) AS RECEIVED_QTY,
           COALESCE(SUM(CASE WHEN t.DOC_DATE <= s.DUE THEN t.QTY END), 0) AS ON_TIME,
           MAX(t.DOC_DATE) AS LAST_RECEIPT
    FROM ORDER_LINE s
    LEFT JOIN RECEIPTS t ON t.ID = s.ID
    GROUP BY s.VENDOR, s.ID, s.DUE, s.QTY
)
SELECT o.VENDOR AS VENDOR_CODE, c.CurrAccDescription AS VENDOR_NAME,
       COUNT(*) AS ORDER_LINES,
       ROUND(100.0 * SUM(CASE WHEN o.ON_TIME >= o.QTY THEN 1 ELSE 0 END) / COUNT(*), 1) AS ON_TIME_PCT,
       SUM(CASE WHEN o.ON_TIME < o.QTY THEN 1 ELSE 0 END) AS LATE_LINES,
       ROUND(AVG(CASE WHEN o.ON_TIME < o.QTY AND o.LAST_RECEIPT > o.DUE THEN 1.0 * DATEDIFF(day, o.DUE, o.LAST_RECEIPT) END), 1) AS AVG_DELAY_DAYS,
       SUM(o.QTY) AS ORDERED, SUM(o.RECEIVED_QTY) AS RECEIVED,
       ROUND(100.0 * SUM(o.RECEIVED_QTY) / NULLIF(SUM(o.QTY), 0), 1) AS FILL_RATE_PCT
FROM SUMMARY o
LEFT JOIN dbo.cdCurrAccDesc c ON c.CurrAccTypeCode = 1 AND c.CurrAccCode = o.VENDOR AND c.LangCode = 'TR'
GROUP BY o.VENDOR, c.CurrAccDescription
ORDER BY ON_TIME_PCT, VENDOR_CODE;
