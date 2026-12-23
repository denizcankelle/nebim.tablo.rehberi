-- Rehberdeki tabloların alan yapısını listeler (yalnızca okuma).
-- Yalnızca tablo, alan, tip ve uzunluk bilgisini okur; cari, fiş veya ürün kaydı OKUMAZ.
-- Şirketinizin Nebim V3 veritabanında çalıştırın, sonucu başlıklarıyla CSV olarak kaydedin.
-- cdUser ve bsReportQuery NebimV3Master veritabanındadır; onlar için sorguyu orada da çalıştırıp satırları ekleyin.
SELECT TABLE_NAME AS TABLO, COLUMN_NAME AS ALAN, DATA_TYPE AS TIP,
       CASE WHEN CHARACTER_MAXIMUM_LENGTH IS NOT NULL THEN CHARACTER_MAXIMUM_LENGTH
            WHEN DATA_TYPE IN ('numeric', 'decimal') THEN NUMERIC_PRECISION END AS UZUNLUK,
       CASE WHEN DATA_TYPE IN ('numeric', 'decimal') THEN NUMERIC_SCALE END AS ONDALIK,
       ORDINAL_POSITION AS SIRA
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME IN (
    'cdCurrAcc', 'cdCurrAccDesc', 'prCurrAccPostalAddress', 'prCurrAccCommunication',
    'prCurrAccDefault', 'prCurrAccContact', 'prCurrAccPersonalInfo', 'cdCityDesc',
    'cdDistrictDesc', 'cdCountryDesc', 'cdTaxOfficeDesc', 'cdItem', 'cdItemDesc',
    'prItemVariant', 'prItemBarcode', 'cdColor', 'cdColorDesc', 'cdItemDim1', 'prItemAttribute',
    'cdItemAttributeDesc', 'cdItemAttributeTypeDesc', 'dfProductHierarchy',
    'cdProductHierarchyLevelDesc', 'prItemNotes', 'prProductLotBarcode', 'prLotQty',
    'prItemBasePrice', 'trPriceListHeader', 'trPriceListLine', 'trOrderHeader', 'trOrderLine',
    'trOrderLineCurrency', 'stOrder', 'stReserve', 'tpOrderPostalAddress',
    'tpOrdersViaInternetInfo', 'trOrderPaymentPlan', 'tpOrderCancelDetailHeader',
    'trOrderAsnHeader', 'cdContainerTypeDesc', 'trShipmentHeader', 'trShipmentLine',
    'tpShipmentHeaderExtension', 'stShipment', 'rpTransferApproved', 'trInnerHeader',
    'trInnerLine', 'cdDeliveryCompanyDesc', 'trInvoiceHeader', 'trInvoiceLine',
    'trInvoiceLineCurrency', 'tpInvoicePostalAddress', 'tpSalesViaInternetInfo',
    'cdSalesperson', 'cdReturnReasonDesc', 'bsTaxTypeDesc', 'AllInvoices', 'trStock',
    'ItemInventory', 'cdWarehouse', 'cdWarehouseDesc', 'trCurrAccBook', 'trCurrAccBookCurrency',
    'trDebitHeader', 'trDebitLine', 'trDebitLineCurrency', 'trPaymentHeader', 'trPaymentLine',
    'trPaymentLineCurrency', 'trCashHeader', 'trCashLine', 'trCreditCardPaymentHeader',
    'trCreditCardPaymentLine', 'trGiftCardPaymentHeader', 'trGiftCardPaymentLine',
    'trOtherPaymentHeader', 'trOtherPaymentLine', 'cdGiftCard', 'bsPaymentTypeDesc',
    'cdCreditCardTypeDesc', 'cdBankDesc', 'cdOffice', 'cdOfficeDesc', 'cdWorkplace',
    'cdWorkplaceDesc', 'cdDataLanguage', 'bsProcessDesc', 'bsInnerProcessDesc',
    'srRefNumberProcessFlow', 'bsReportQuery', 'cdUser', 'dfGlobalFolder', 'AllOrders'
  )
ORDER BY TABLE_NAME, ORDINAL_POSITION;
