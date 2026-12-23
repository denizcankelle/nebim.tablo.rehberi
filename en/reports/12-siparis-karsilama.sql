-- Order fulfillment rate (by month)
-- Source: trOrderHeader, trOrderLine, trShipmentLine. How much of the orders was shipped with a delivery note, and how much was cancelled?
-- Orders invoiced directly without a delivery note look unshipped, so this is not suitable for retail (R).
WITH P AS (
    SELECT 'WS' AS PROCESS, CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
), SHIPPED AS (
    SELECT i.OrderLineID, SUM(i.Qty1) AS QTY
    FROM dbo.trShipmentLine i
    JOIN dbo.trShipmentHeader b ON b.ShipmentHeaderID = i.ShipmentHeaderID AND b.IsReturn = 0
    WHERE i.OrderLineID IS NOT NULL
    GROUP BY i.OrderLineID
)
SELECT YEAR(h.OrderDate)                              AS SALES_YEAR,
       MONTH(h.OrderDate)                             AS SALES_MONTH,
       COUNT(DISTINCT h.OrderHeaderID)                AS ORDER_COUNT,
       SUM(l.Qty1)                                    AS ORDERED_QTY,
       SUM(l.CancelQty1)                              AS CANCELLED_QTY,
       SUM(COALESCE(s.QTY, 0))                     AS SHIPPED_QTY,
       ROUND(100.0 * SUM(COALESCE(s.QTY, 0)) / NULLIF(SUM(l.Qty1 - l.CancelQty1), 0), 1) AS FULFILLMENT_PCT
FROM dbo.trOrderHeader h
JOIN P ON P.PROCESS = h.ProcessCode
JOIN dbo.trOrderLine l ON l.OrderHeaderID = h.OrderHeaderID
LEFT JOIN SHIPPED s ON s.OrderLineID = l.OrderLineID
WHERE h.OrderDate >= P.START_DATE
  AND h.OrderDate < DATEADD(day, 1, P.END_DATE)
GROUP BY YEAR(h.OrderDate), MONTH(h.OrderDate)
ORDER BY SALES_YEAR, SALES_MONTH;
