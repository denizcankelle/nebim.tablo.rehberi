-- Transfers waiting for approval by the receiving store (goods in transit)
-- Source: trShipmentHeader, trShipmentLine. ProcessCode S is the transfer to a store.
-- StoreCode is the sending store, CurrAccCode the receiving store. The sending store is empty for shipments from the central warehouse.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS AS_OF
)
SELECT h.ShippingNumber                             AS DOCUMENT_NO,
       h.OperationDate                              AS AS_OF,
       DATEDIFF(day, h.OperationDate, P.AS_OF)      AS DAYS_WAITING,
       h.StoreCode                                  AS SENDING_STORE,
       MAX(g.CurrAccDescription)                    AS SENDING_NAME,
       h.WarehouseCode                              AS FROM_WAREHOUSE,
       h.CurrAccCode                                AS RECEIVING_STORE,
       MAX(a.CurrAccDescription)                    AS RECEIVING_NAME,
       h.ToWarehouseCode                            AS TO_WAREHOUSE,
       SUM(l.Qty1)                                  AS QTY
FROM dbo.trShipmentHeader h
JOIN dbo.trShipmentLine l ON l.ShipmentHeaderID = h.ShipmentHeaderID
CROSS JOIN P
LEFT JOIN dbo.cdCurrAccDesc g ON g.CurrAccTypeCode = 5 AND g.CurrAccCode = h.StoreCode AND g.LangCode = 'TR'
LEFT JOIN dbo.cdCurrAccDesc a ON a.CurrAccTypeCode = h.CurrAccTypeCode AND a.CurrAccCode = h.CurrAccCode AND a.LangCode = 'TR'
WHERE h.ProcessCode = 'S'
  AND h.IsReturn = 0
  AND h.IsCompleted = 1
  AND h.IsTransferApproved = 0
GROUP BY h.ShippingNumber, h.OperationDate, h.StoreCode, h.WarehouseCode, h.CurrAccCode, h.ToWarehouseCode, P.AS_OF
ORDER BY DAYS_WAITING DESC, DOCUMENT_NO;
