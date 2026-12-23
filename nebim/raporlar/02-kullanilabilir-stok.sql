-- Eldeki ve kullanılabilir stok, barkoduyla
-- Kaynak: ItemInventory görünümü. Yalnızca bugünkü durumu verir.
-- DEPO mutlaka yazılmalıdır; süzgeçsiz çalıştırmak bütün depoları hesaplatır ve sistemi yavaşlatır.
WITH P AS (
    SELECT 'D01' AS DEPO
), BARKOD AS (
    SELECT ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code,
           MIN(Barcode) AS BARKOD, COUNT(*) AS BARKOD_SAYISI
    FROM dbo.prItemBarcode
    GROUP BY ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code
)
SELECT i.WarehouseCode                                   AS DEPO_KODU,
       i.ItemCode                                        AS URUN_KODU,
       u.ItemDescription                                 AS URUN_ADI,
       i.ColorCode                                       AS RENK_KODU,
       i.ItemDim1Code                                    AS BEDEN,
       b.BARKOD,
       b.BARKOD_SAYISI,
       i.InventoryQty1                                   AS ELDEKI,
       i.AvailableInventoryQty1                          AS KULLANILABILIR,
       i.InventoryQty1 - i.AvailableInventoryQty1        AS AYRILMIS
FROM dbo.ItemInventory i
JOIN P ON P.DEPO = i.WarehouseCode
LEFT JOIN BARKOD b ON b.ItemTypeCode = i.ItemTypeCode AND b.ItemCode = i.ItemCode AND b.ColorCode = i.ColorCode
                  AND b.ItemDim1Code = i.ItemDim1Code AND b.ItemDim2Code = i.ItemDim2Code AND b.ItemDim3Code = i.ItemDim3Code
LEFT JOIN dbo.cdItemDesc u ON u.ItemTypeCode = i.ItemTypeCode AND u.ItemCode = i.ItemCode AND u.LangCode = 'TR'
WHERE i.ItemTypeCode = 1
ORDER BY URUN_KODU, RENK_KODU, BEDEN;
