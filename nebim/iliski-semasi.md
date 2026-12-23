# Tablo İlişki Şeması

[← Ana sayfa](../README.md)

Şemalar bağlantının mantığını gösterir. Veritabanında yabancı anahtar olarak tanımlı olup olmadıkları doğrulanmadı.

## Ürün ve varyant

```mermaid
erDiagram
    cdItem ||--o{ cdItemDesc : "ItemTypeCode, ItemCode"
    cdItem ||--o{ prItemVariant : "ItemTypeCode, ItemCode"
    cdItem ||--o{ prItemAttribute : "ItemTypeCode, ItemCode"
    cdItem ||--o{ prItemBasePrice : "ItemCode"
    cdItem ||--o{ trPriceListLine : "ItemTypeCode, ItemCode"
    prItemAttribute }o--|| cdItemAttributeDesc : "AttributeTypeCode, AttributeCode"
    prItemVariant ||--o{ prItemBarcode : "altı alanlı varyant anahtarı"
    cdColor ||--o{ prItemVariant : "ColorCode"
    cdColor ||--o{ cdColorDesc : "ColorCode"
    cdItemDim1 ||--o{ prItemVariant : "ItemDim1Code"
```

## Siparişten faturaya

```mermaid
erDiagram
    cdCurrAcc ||--o{ trOrderHeader : "CurrAccTypeCode, CurrAccCode"
    trOrderHeader ||--o{ trOrderLine : "OrderHeaderID"
    trOrderLine ||--o| stOrder : "OrderLineID"
    trOrderLine ||--o{ trShipmentLine : "OrderLineID"
    trShipmentHeader ||--o{ trShipmentLine : "ShipmentHeaderID"
    trShipmentHeader ||--o| tpShipmentHeaderExtension : "ShipmentHeaderID"
    trShipmentHeader ||--o{ rpTransferApproved : "ShipmentHeaderID, ApplicationID"
    trOrderLine ||--o{ trInvoiceLine : "OrderLineID"
    trInvoiceHeader ||--o{ trInvoiceLine : "InvoiceHeaderID"
    trInvoiceHeader ||--o{ AllInvoices : "InvoiceHeaderID"
```

## Stok

```mermaid
erDiagram
    cdOffice ||--o{ cdWarehouse : "OfficeCode"
    cdCurrAcc ||--o{ cdWarehouse : "CurrAccTypeCode, CurrAccCode"
    cdWarehouse ||--o{ trStock : "WarehouseCode"
    prItemVariant ||--o{ trStock : "altı alanlı varyant anahtarı"
    trShipmentLine ||--o{ trStock : "ShipmentLineID, ApplicationID"
    trInnerHeader ||--o{ trInnerLine : "InnerHeaderID"
    trInnerLine ||--o{ trStock : "InnerLineID, ApplicationID"
```

## Cari hesap

```mermaid
erDiagram
    cdCurrAcc ||--o{ cdCurrAccDesc : "CurrAccTypeCode, CurrAccCode"
    cdCurrAcc ||--o{ prCurrAccPostalAddress : "CurrAccTypeCode, CurrAccCode"
    cdCurrAcc ||--o{ prCurrAccCommunication : "CurrAccTypeCode, CurrAccCode"
    cdCurrAcc ||--o| prCurrAccDefault : "CurrAccTypeCode, CurrAccCode"
    cdCurrAcc ||--o{ prCurrAccContact : "CurrAccCode"
    cdCurrAcc ||--o{ RetailInstallments : "CurrAccTypeCode, CurrAccCode"
    cdCurrAcc ||--o{ RetailCustomerTransactions : "CurrAccCode, RetailCustomerCode"
```
