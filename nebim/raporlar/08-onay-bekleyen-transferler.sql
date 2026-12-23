-- Alan mağazanın onayını bekleyen transferler (yoldaki mal)
-- Kaynak: trShipmentHeader, trShipmentLine. ProcessCode S mağazaya transfer sürecidir.
-- StoreCode gönderen mağaza, CurrAccCode alan mağazadır. Merkez depodan gönderimde gönderen mağaza boştur.
WITH P AS (
    SELECT CAST(GETDATE() AS date) AS TARIH
)
SELECT h.ShippingNumber                             AS FIS_NO,
       h.OperationDate                              AS TARIH,
       DATEDIFF(day, h.OperationDate, P.TARIH)      AS BEKLEME_GUN,
       h.StoreCode                                  AS GONDEREN_MAGAZA,
       MAX(g.CurrAccDescription)                    AS GONDEREN_ADI,
       h.WarehouseCode                              AS CIKIS_DEPOSU,
       h.CurrAccCode                                AS ALAN_MAGAZA,
       MAX(a.CurrAccDescription)                    AS ALAN_ADI,
       h.ToWarehouseCode                            AS GIRIS_DEPOSU,
       SUM(l.Qty1)                                  AS MIKTAR
FROM dbo.trShipmentHeader h
JOIN dbo.trShipmentLine l ON l.ShipmentHeaderID = h.ShipmentHeaderID
CROSS JOIN P
LEFT JOIN dbo.cdCurrAccDesc g ON g.CurrAccTypeCode = 5 AND g.CurrAccCode = h.StoreCode AND g.LangCode = 'TR'
LEFT JOIN dbo.cdCurrAccDesc a ON a.CurrAccTypeCode = h.CurrAccTypeCode AND a.CurrAccCode = h.CurrAccCode AND a.LangCode = 'TR'
WHERE h.ProcessCode = 'S'
  AND h.IsReturn = 0
  AND h.IsCompleted = 1
  AND h.IsTransferApproved = 0
GROUP BY h.ShippingNumber, h.OperationDate, h.StoreCode, h.WarehouseCode, h.CurrAccCode, h.ToWarehouseCode, P.TARIH
ORDER BY BEKLEME_GUN DESC, FIS_NO;
