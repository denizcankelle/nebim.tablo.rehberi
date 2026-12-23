-- Open orders (remaining quantities not yet shipped)
-- Source: stOrder. Nebim calculates the remaining quantity; cancellations are already deducted.
-- PROCESS: WS wholesale order, R retail order, BP wholesale purchase order. Choose one process; do not mix sales and purchases.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT 'WS' AS PROCESS, CAST(GETDATE() AS date) AS AS_OF
)
SELECT h.OrderNumber                                AS ORDER_NO,
       h.OrderDate                                  AS ORDER_DATE,
       h.CurrAccCode                                AS ACCOUNT_CODE,
       c.CurrAccDescription                         AS ACCOUNT_NAME,
       l.ItemCode                                   AS PRODUCT_CODE,
       l.ColorCode                                  AS COLOR_CODE,
       l.ItemDim1Code                               AS SIZE,
       l.Qty1                                       AS ORDERED_QTY,
       l.CancelQty1                                 AS CANCELLED_QTY,
       s.Qty1                                       AS REMAINING_QTY,
       l.DeliveryDate                               AS DELIVERY_DATE,
       CASE WHEN l.DeliveryDate > CAST('1900-01-01' AS date) AND l.DeliveryDate < P.AS_OF
            THEN DATEDIFF(day, l.DeliveryDate, P.AS_OF) ELSE 0 END AS DAYS_LATE
FROM dbo.stOrder s
JOIN dbo.trOrderLine l ON l.OrderLineID = s.OrderLineID
JOIN dbo.trOrderHeader h ON h.OrderHeaderID = l.OrderHeaderID
JOIN P ON P.PROCESS = h.ProcessCode
LEFT JOIN dbo.cdCurrAccDesc c ON c.CurrAccTypeCode = h.CurrAccTypeCode AND c.CurrAccCode = h.CurrAccCode AND c.LangCode = 'TR'
WHERE s.Qty1 > 0
ORDER BY DAYS_LATE DESC, ORDER_NO, PRODUCT_CODE, COLOR_CODE, SIZE;
