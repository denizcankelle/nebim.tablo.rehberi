# Tablo İlişki Şeması

[← Ana sayfa](../README.md)

Şemalar bağlantının mantığını gösterir. Veritabanında yabancı anahtar olarak tanımlı olup olmadıkları doğrulanmadı.

## Ürün ve varyant

```mermaid
erDiagram
    cdItem ||--o{ cdItemDesc : "ItemTypeCode, ItemCode"
    cdItem ||--o{ prItemVariant : "ItemTypeCode, ItemCode"
    cdItem ||--o{ prItemAttribute : "ItemTypeCode, ItemCode"
    cdItem ||--o{ prItemBasePrice : "ItemTypeCode, ItemCode"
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
    trOrderLine ||--o{ trInvoiceLine : "OrderLineID"
    trShipmentLine ||--o{ trInvoiceLine : "ShipmentLineID"
    trInvoiceHeader ||--o{ trInvoiceLine : "InvoiceHeaderID"
    trInvoiceLine ||--o{ trInvoiceLineCurrency : "InvoiceLineID"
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

## Tahsilat ve cari hareket

Bu bölümdeki tablolar tek kaynakta görüldü.

```mermaid
erDiagram
    cdCurrAcc ||--o{ trCurrAccBook : "CurrAccTypeCode, CurrAccCode"
    trCurrAccBook ||--o{ trCurrAccBookCurrency : "CurrAccBookID"
    trInvoiceHeader ||--o{ trPaymentHeader : "InvoiceHeaderID, ApplicationID"
    trPaymentHeader ||--o{ trPaymentLine : "PaymentHeaderID"
    trPaymentLine ||--o{ trPaymentLineCurrency : "PaymentLineID"
    trCashLine ||--o{ trPaymentLine : "CashLineID"
    trCreditCardPaymentLine ||--o{ trPaymentLine : "CreditCardPaymentLineID"
```
