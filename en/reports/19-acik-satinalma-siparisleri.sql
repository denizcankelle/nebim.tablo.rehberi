-- Open purchase orders: quantity not received and delay
-- Source: stOrder, trOrderLine, trOrderHeader. ProcessCode BP is a wholesale purchase order.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS TODAY
)
SELECT h.OrderNumber AS ORDER_NO, h.OrderDate AS ORDER_DATE, l.DeliveryDate AS DELIVERY_DATE,
       CASE WHEN l.DeliveryDate < P.TODAY THEN DATEDIFF(day, l.DeliveryDate, P.TODAY) ELSE 0 END AS DAYS_LATE,
       h.CurrAccCode AS VENDOR_CODE, c.CurrAccDescription AS VENDOR_NAME,
       l.ItemCode AS PRODUCT_CODE, l.ColorCode AS COLOR_CODE, l.ItemDim1Code AS SIZE_CODE,
       l.Qty1 AS ORDERED, o.Qty1 AS OPEN_QTY
FROM dbo.stOrder o
JOIN dbo.trOrderLine l ON l.OrderLineID = o.OrderLineID
JOIN dbo.trOrderHeader h ON h.OrderHeaderID = l.OrderHeaderID
CROSS JOIN P
LEFT JOIN dbo.cdCurrAccDesc c ON c.CurrAccTypeCode = h.CurrAccTypeCode AND c.CurrAccCode = h.CurrAccCode AND c.LangCode = 'TR'
WHERE h.ProcessCode = 'BP' AND o.Qty1 > 0
ORDER BY l.DeliveryDate, h.OrderNumber, l.ItemCode, l.ColorCode, l.ItemDim1Code;
