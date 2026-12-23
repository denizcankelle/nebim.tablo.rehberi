-- Missing and surplus products in transfers
-- Source: rpTransferApproved. Lists the differences found when the receiving store approved the transfer.
-- Names are read in Turkish (LangCode 'TR'); change it if your names are in another language.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
)
SELECT h.ShippingNumber              AS DOCUMENT_NO,
       h.TransferApprovedDate        AS APPROVED_ON,
       h.WarehouseCode               AS FROM_WAREHOUSE,
       h.ToWarehouseCode             AS TO_WAREHOUSE,
       r.ItemCode                    AS PRODUCT_CODE,
       u.ItemDescription             AS PRODUCT_NAME,
       r.ColorCode                   AS COLOR_CODE,
       r.ItemDim1Code                AS SIZE,
       r.MissingStock                AS MISSING,
       r.OverStock                   AS SURPLUS,
       r.CreatedUserName             AS APPROVED_BY
FROM dbo.rpTransferApproved r
JOIN dbo.trShipmentHeader h ON h.ShipmentHeaderID = r.ApplicationID
CROSS JOIN P
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = r.ItemTypeCode AND u.ItemCode = r.ItemCode AND u.LangCode = 'TR'
WHERE r.ApplicationCode = 'Shipm'
  AND (r.MissingStock <> 0 OR r.OverStock <> 0)
  AND h.TransferApprovedDate >= P.START_DATE
  AND h.TransferApprovedDate < DATEADD(day, 1, P.END_DATE)
ORDER BY APPROVED_ON DESC, DOCUMENT_NO, PRODUCT_CODE, COLOR_CODE, SIZE;
