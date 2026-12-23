-- Transferde eksik ve fazla gelen ürünler
-- Kaynak: rpTransferApproved. Alan mağaza transferi onaylarken oluşan farkları listeler.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BASLANGIC, CAST('2026-12-31' AS date) AS BITIS
)
SELECT h.ShippingNumber              AS FIS_NO,
       h.TransferApprovedDate        AS ONAY_TARIHI,
       h.WarehouseCode               AS CIKIS_DEPOSU,
       h.ToWarehouseCode             AS GIRIS_DEPOSU,
       r.ItemCode                    AS URUN_KODU,
       u.ItemDescription             AS URUN_ADI,
       r.ColorCode                   AS RENK_KODU,
       r.ItemDim1Code                AS BEDEN,
       r.MissingStock                AS EKSIK,
       r.OverStock                   AS FAZLA,
       r.CreatedUserName             AS ONAYLAYAN
FROM dbo.rpTransferApproved r
JOIN dbo.trShipmentHeader h ON h.ShipmentHeaderID = r.ApplicationID
CROSS JOIN P
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = r.ItemTypeCode AND u.ItemCode = r.ItemCode AND u.LangCode = 'TR'
WHERE r.ApplicationCode = 'Shipm'
  AND (r.MissingStock <> 0 OR r.OverStock <> 0)
  AND h.TransferApprovedDate >= P.BASLANGIC
  AND h.TransferApprovedDate < DATEADD(day, 1, P.BITIS)
ORDER BY ONAY_TARIHI DESC, FIS_NO, URUN_KODU, RENK_KODU, BEDEN;
