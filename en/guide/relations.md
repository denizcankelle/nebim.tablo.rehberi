# Table Relationships

[← Home](../README.md) · [Türkçe](../../nebim/iliski-semasi.md)

The diagrams show how the tables are connected. Whether they are defined as foreign keys in the database was not verified.

## Products and variants

```mermaid
erDiagram
    cdItem ||--o{ cdItemDesc : "ItemTypeCode, ItemCode"
    cdItem ||--o{ prItemVariant : "ItemTypeCode, ItemCode"
    cdItem ||--o{ prItemAttribute : "ItemTypeCode, ItemCode"
    cdItem ||--o{ prItemBasePrice : "ItemCode"
    cdItem ||--o{ trPriceListLine : "ItemTypeCode, ItemCode"
    prItemAttribute }o--|| cdItemAttributeDesc : "AttributeTypeCode, AttributeCode"
    prItemVariant ||--o{ prItemBarcode : "six-field variant key"
    cdColor ||--o{ prItemVariant : "ColorCode"
    cdColor ||--o{ cdColorDesc : "ColorCode"
    cdItemDim1 ||--o{ prItemVariant : "ItemDim1Code"
```

## From order to invoice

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

## Stock

```mermaid
erDiagram
    cdOffice ||--o{ cdWarehouse : "OfficeCode"
    cdCurrAcc ||--o{ cdWarehouse : "CurrAccTypeCode, CurrAccCode"
    cdWarehouse ||--o{ trStock : "WarehouseCode"
    prItemVariant ||--o{ trStock : "six-field variant key"
    trShipmentLine ||--o{ trStock : "ShipmentLineID, ApplicationID"
    trInnerHeader ||--o{ trInnerLine : "InnerHeaderID"
    trInnerLine ||--o{ trStock : "InnerLineID, ApplicationID"
```

## Customer/vendor accounts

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
