-- Rehberdeki tabloların alan yapısını listeler (yalnızca okuma).
-- Yalnızca tablo, alan, tip ve uzunluk bilgisini okur; cari, fiş veya ürün kaydı OKUMAZ.
-- Şirketinizin Nebim V3 veritabanında çalıştırın, sonucu başlıklarıyla CSV olarak kaydedin.
-- bsReportQuery NebimV3Master veritabanındadır; onun için sorguyu orada da çalıştırıp satırları ekleyin.
SELECT TABLE_NAME AS TABLO, COLUMN_NAME AS ALAN, DATA_TYPE AS TIP,
       CASE WHEN CHARACTER_MAXIMUM_LENGTH IS NOT NULL THEN CHARACTER_MAXIMUM_LENGTH
            WHEN DATA_TYPE IN ('numeric', 'decimal') THEN NUMERIC_PRECISION END AS UZUNLUK,
       CASE WHEN DATA_TYPE IN ('numeric', 'decimal') THEN NUMERIC_SCALE END AS ONDALIK,
       ORDINAL_POSITION AS SIRA
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME IN (
    'cdCurrAcc', 'cdCurrAccDesc', 'prCurrAccPostalAddress', 'prCurrAccCommunication',
    'prCurrAccDefault', 'prCurrAccContact', 'prCurrAccPersonalInfo',
    'RetailCustomerTransactions', 'RetailInstallments', 'cdTaxOfficeDesc', 'cdItem',
    'cdItemDesc', 'prItemVariant', 'prItemBarcode', 'cdColor', 'cdColorDesc', 'cdItemDim1',
    'prItemAttribute', 'cdItemAttributeDesc', 'ProductAttributes', 'ProductColorAttributes',
    'prItemNotes', 'prItemBasePrice', 'trPriceListLine', 'trOrderHeader', 'trOrderLine',
    'stOrder', 'stReserve', 'trOrderAsnHeader', 'cdContainerTypeDesc', 'trShipmentHeader',
    'trShipmentLine', 'tpShipmentHeaderExtension', 'rpTransferApproved', 'trInnerHeader',
    'trInnerLine', 'trInvoiceHeader', 'trInvoiceLine', 'AllInvoices', 'trStock',
    'ItemInventory', 'cdWarehouse', 'cdWarehouseDesc', 'cdOffice', 'cdOfficeDesc',
    'cdWorkplace', 'cdWorkplaceDesc', 'srRefNumberProcessFlow', 'bsReportQuery',
    'dfGlobalFolder'
  )
ORDER BY TABLE_NAME, ORDINAL_POSITION;
