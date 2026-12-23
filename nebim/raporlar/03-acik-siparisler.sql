-- Açık siparişler (sevk edilmemiş kalan miktarlar)
-- Kaynak: stOrder. Kalan miktarı Nebim hesaplar, iptaller düşülmüştür.
-- SUREC: WS toptan satış, R perakende satış, BP toptan alış siparişi. Tek süreç seçin, satışla alışı karıştırmayın.
WITH P AS (
    SELECT 'WS' AS SUREC, CAST(GETDATE() AS date) AS TARIH
)
SELECT h.OrderNumber                                AS SIPARIS_NO,
       h.OrderDate                                  AS SIPARIS_TARIHI,
       h.CurrAccCode                                AS CARI_KODU,
       c.CurrAccDescription                         AS CARI_ADI,
       l.ItemCode                                   AS URUN_KODU,
       l.ColorCode                                  AS RENK_KODU,
       l.ItemDim1Code                               AS BEDEN,
       l.Qty1                                       AS SIPARIS_MIKTARI,
       l.CancelQty1                                 AS IPTAL_MIKTARI,
       s.Qty1                                       AS KALAN_MIKTAR,
       l.DeliveryDate                               AS TESLIM_TARIHI,
       CASE WHEN l.DeliveryDate > CAST('1900-01-01' AS date) AND l.DeliveryDate < P.TARIH
            THEN DATEDIFF(day, l.DeliveryDate, P.TARIH) ELSE 0 END AS GECIKME_GUN
FROM dbo.stOrder s
JOIN dbo.trOrderLine l ON l.OrderLineID = s.OrderLineID
JOIN dbo.trOrderHeader h ON h.OrderHeaderID = l.OrderHeaderID
JOIN P ON P.SUREC = h.ProcessCode
LEFT JOIN dbo.cdCurrAccDesc c ON c.CurrAccTypeCode = h.CurrAccTypeCode AND c.CurrAccCode = h.CurrAccCode AND c.LangCode = 'TR'
WHERE s.Qty1 > 0
ORDER BY GECIKME_GUN DESC, SIPARIS_NO, URUN_KODU, RENK_KODU, BEDEN;
