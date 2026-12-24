# Code and Definition Tables

[← Home](../README.md) · [Türkçe](../../moduller/11-kod-ve-tanim.md) · 46 tables

| Table | Description |
|---|---|
| [`bsProcess`](#bsprocess) | Process definitions such as purchase, sale and import * |
| [`bsInnerProcess`](#bsinnerprocess) | Internal process definitions such as count, consumption and transfer * |
| [`bsTransType`](#bstranstype) | Transaction direction definitions * |
| [`bsProcessFlow`](#bsprocessflow) | Process steps such as order, delivery note and invoice * |
| [`prProcessFlowRules`](#prprocessflowrules) | Which documents are issued in which order for each process * |
| [`prWarehouseProcessFlowRules`](#prwarehouseprocessflowrules) | Document order for a warehouse; it replaces the general rule * |
| [`prProcessInfo`](#prprocessinfo) | Settings of the process code * |
| [`bsOrderType`](#bsordertype) | Order type definitions * |
| [`bsOrderTypeDesc`](#bsordertypedesc) | Order type definitions: names * |
| [`bsCurrAccType`](#bscurracctype) | Account type definitions * |
| [`bsCurrAccTypeDesc`](#bscurracctypedesc) | Account type definitions: names * |
| [`bsItemTypeDesc`](#bsitemtypedesc) | Item type definitions: names * |
| [`bsProductType`](#bsproducttype) | Product type definitions * |
| [`bsItemDimType`](#bsitemdimtype) | Variant structure definitions * |
| [`bsPaymentType`](#bspaymenttype) | Payment type definitions * |
| [`bsCreditCardPaymentType`](#bscreditcardpaymenttype) | Credit card transaction type definitions * |
| [`bsCreditCardPaymentTypeDesc`](#bscreditcardpaymenttypedesc) | Credit card transaction type definitions: names * |
| [`bsCashTransType`](#bscashtranstype) | Cash transaction type definitions * |
| [`bsCashTransTypeDesc`](#bscashtranstypedesc) | Cash transaction type definitions: names * |
| [`bsBankTransType`](#bsbanktranstype) | Bank transaction type definitions * |
| [`bsBankTransTypeDesc`](#bsbanktranstypedesc) | Bank transaction type definitions: names * |
| [`bsDebitType`](#bsdebittype) | Debit note type definitions * |
| [`bsDebitTypeDesc`](#bsdebittypedesc) | Debit note type definitions: names * |
| [`bsBasePriceDesc`](#bsbasepricedesc) | Base price types: names * |
| [`bsTransportMode`](#bstransportmode) | Transport modes such as road, sea and air * |
| [`cdDataLanguageDesc`](#cddatalanguagedesc) | Data languages: names * |
| [`cdCountry`](#cdcountry) | Countries * |
| [`cdState`](#cdstate) | States * |
| [`cdCity`](#cdcity) | Cities (provinces) * |
| [`cdDistrict`](#cddistrict) | Districts * |
| [`cdTaxOffice`](#cdtaxoffice) | Tax offices * |
| [`cdCurrency`](#cdcurrency) | Currencies * |
| [`cdCurrencyDesc`](#cdcurrencydesc) | Currencies: names * |
| [`cdPaymentMethod`](#cdpaymentmethod) | Payment methods * |
| [`cdPaymentMethodDesc`](#cdpaymentmethoddesc) | Payment methods: names * |
| [`cdUnitOfMeasure`](#cdunitofmeasure) | Units of measure * |
| [`cdShipmentMethod`](#cdshipmentmethod) | Shipment methods * |
| [`cdShipmentMethodDesc`](#cdshipmentmethoddesc) | Shipment methods: names * |
| [`cdDeliveryCompany`](#cddeliverycompany) | Delivery companies * |
| [`cdStore`](#cdstore) | Store definitions * |
| [`cdScrapReason`](#cdscrapreason) | Reasons why an item is rejected * |
| [`cdPaymentProviderDesc`](#cdpaymentproviderdesc) | Payment providers: names * |
| [`cdCommunicationTypeDesc`](#cdcommunicationtypedesc) | Communication types: names * |
| [`dfUserPosition`](#dfuserposition) | Office, warehouse and store the user works in * |
| [`dfOfficeDefault`](#dfofficedefault) | Settings of the office * |
| [`dfStoreDefault`](#dfstoredefault) | Settings of the store * |

## bsProcess

Process definitions such as purchase, sale and import *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProcessCode` | - |  | Process code (BP: Wholesale purchase, CP: Consignment purchase, EP: Expense purchase, FAP: Fixed asset purchase, IP: Import, CS: Consignment sale, DS: Dealer sale, ES: Export, EXS: Expense sale, FAS: Fixed asset sale, R: Retail (cash) sale, RI: Installment sale, RSD: Retail sale with later delivery, SS: Service sale, WS: Wholesale, RFS: Item request from store, S: Transfer to store) * |
| `TransTypeCode` | - |  | Direction of the transaction (1: In, 2: Out, 3: Internal) * |

## bsInnerProcess

Internal process definitions such as count, consumption and transfer *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `InnerProcessCode` | - |  | Internal process code (C: Count slip, CI: Count surplus receipt, CO: Count shortage issue, SA: Stock adjustment slip, OP: Other production receipt, OC: Other consumption issue, ITS: Test sample receipt, PS: Issue to rejects, SCRAP: Scrapping, DI: Document receipt, DO: Document issue, WT: Transfer between warehouses, IT: Inventory transfer, LINK: Set assembly, ULINK: Set disassembly) * |

## bsTransType

Transaction direction definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransTypeCode` | - |  | Transaction direction (1: In, 2: Out, 3: Transfer or internal) * |

## bsProcessFlow

Process steps such as order, delivery note and invoice *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProcessFlowCode` | - |  | Process step (1: Pricing, 2: Order, 3: Reservation, 4: Dispatch order, 5: Picking, 6: Delivery note, 7: Invoice, 10: Offer, 99: Vendor advance shipping notice) * |

## prProcessFlowRules

Which documents are issued in which order for each process *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProcessCode` | - |  | Process code * |

## prWarehouseProcessFlowRules

Document order for a warehouse; it replaces the general rule *

## prProcessInfo

Settings of the process code *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProcessCode` | - |  | Process code * |

## bsOrderType

Order type definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderTypeCode` | - |  | Order type (1: Sales order, 3: Purchase order) * |

## bsOrderTypeDesc

Order type definitions: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrderTypeCode` | - |  | Order type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `OrderTypeDescription` | - |  | Name * |

## bsCurrAccType

Account type definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type (1: Vendor, 2: Prospect, 3: Wholesale customer, 4: Retail customer, 5: Store, 6: Bank account, 7: Cash box, 8: Employee, 9: Job application) * |

## bsCurrAccTypeDesc

Account type definitions: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `CurrAccTypeDescription` | - |  | Name * |

## bsItemTypeDesc

Item type definitions: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `ItemTypeDescription` | - |  | Name * |

## bsProductType

Product type definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProductTypeCode` | - |  | Product type (1: Product, 2: Set, 3: Gift card, 4: Second quality product, 5: Sample, 6: Planned product, 7: Eyeglass lens, 8: Contact lens, 9: Frame or sunglasses, 10: Document, 14: Set tracked by serial number) * |

## bsItemDimType

Variant structure definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemDimTypeCode` | - |  | Variant structure (0: No variant, 1: Color only, 2: Color and first dimension) * |

## bsPaymentType

Payment type definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PaymentTypeCode` | - |  | Payment type (1: Cash, 2: Credit card, 3: Gift card, 4: Bank transfer, 5: Closed by return, 6: Change, 7: Credit voucher, 8: Charged to employee, 9: Early payment discount, 10: Note receivable, 20: Check receivable, 40: Note payable, 50: Check payable, 60: Order installment refund difference, 61: Overpayment difference, 62: Closed with advance, 63: Acceptable underpayment, 70: Other) * |

## bsCreditCardPaymentType

Credit card transaction type definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CreditCardPaymentTypeCode` | - |  | Credit card transaction type (1: Payment, 2: Payment refund, 3: Payment received, 4: Refund of payment received) * |

## bsCreditCardPaymentTypeDesc

Credit card transaction type definitions: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CreditCardPaymentTypeCode` | - |  | Credit card transaction type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `CreditCardPaymentTypeDescription` | - |  | Name * |

## bsCashTransType

Cash transaction type definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CashTransTypeCode` | - |  | Cash transaction type (1: Receipt, 2: Payment, 3: Transfer between cash boxes, 4: Employee, 5: Change, 8: Exchange difference, 10: Balance brought forward) * |

## bsCashTransTypeDesc

Cash transaction type definitions: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CashTransTypeCode` | - |  | Cash transaction type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `CashTransTypeDescription` | - |  | Name * |

## bsBankTransType

Bank transaction type definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankTransTypeCode` | - |  | Bank transaction type (1: Opening, 2: Deposit or withdrawal, 3: Transfer between own accounts, 4: Incoming transfer, 5: Outgoing transfer, 6: Employee, 9: Exchange difference, 10: Payment with company card, 11: Payment to company card) * |

## bsBankTransTypeDesc

Bank transaction type definitions: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankTransTypeCode` | - |  | Bank transaction type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `BankTransTypeDescription` | - |  | Name * |

## bsDebitType

Debit note type definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DebitTypeCode` | - |  | Debit note type (1: Other, 2: Invoice, 3: Return invoice, 4: Refund, 5: Transfer, 6: Early payment discount, 7: Early payment discount reversal, 8: Underpayment closing, 9: Order, 10: Cancelled order, 11: Lawyer or enforcement) * |

## bsDebitTypeDesc

Debit note type definitions: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DebitTypeCode` | - |  | Debit note type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `DebitTypeDescription` | - |  | Name * |

## bsBasePriceDesc

Base price types: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BasePriceCode` | - |  | Base price type (1: Cost, 2: Purchase, 3: Wholesale, 4: First sale, 7: Retail) * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `BasePriceDescription` | - |  | Name * |

## bsTransportMode

Transport modes such as road, sea and air *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransportModeCode` | - |  | Transport mode * |

## cdDataLanguageDesc

Data languages: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DataLanguageCode` | - |  | Data language * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `DataLanguageDescription` | - |  | Name * |

## cdCountry

Countries *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CountryCode` | - |  | Country code * |

## cdState

States *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `StateCode` | - |  | State code * |

## cdCity

Cities (provinces) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CityCode` | - |  | Province code * |

## cdDistrict

Districts *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DistrictCode` | - |  | District code * |
| `CityCode` | - |  | City the district belongs to * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CityCode` | [`cdCity`](#cdcity) | CityCode = CityCode |

## cdTaxOffice

Tax offices *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxOfficeCode` | - |  | Tax office code * |
| `CityCode` | - |  | City of the tax office * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CityCode` | [`cdCity`](#cdcity) | CityCode = CityCode |

## cdCurrency

Currencies *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | - |  | Currency code * |

## cdCurrencyDesc

Currencies: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrencyCode` | - |  | Currency code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `CurrencyDescription` | - |  | Name * |

## cdPaymentMethod

Payment methods *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PaymentMethodCode` | - |  | Payment method * |

## cdPaymentMethodDesc

Payment methods: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PaymentMethodCode` | - |  | Payment method * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `PaymentMethodDescription` | - |  | Name * |

## cdUnitOfMeasure

Units of measure *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UnitOfMeasureCode` | - |  | Unit of measure code * |

## cdShipmentMethod

Shipment methods *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ShipmentMethodCode` | - |  | Shipment method * |

## cdShipmentMethodDesc

Shipment methods: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ShipmentMethodCode` | - |  | Shipment method * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `ShipmentMethodDescription` | - |  | Name * |

## cdDeliveryCompany

Delivery companies *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DeliveryCompanyCode` | - |  | Carrier code * |

## cdStore

Store definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `StoreCode` | nvarchar | 30 | Store code * |

## cdScrapReason

Reasons why an item is rejected *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ScrapReasonCode` | - |  | Reject reason * |

## cdPaymentProviderDesc

Payment providers: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PaymentProviderCode` | - |  | Payment provider code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `PaymentProviderDescription` | - |  | Name * |

## cdCommunicationTypeDesc

Communication types: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CommunicationTypeCode` | - |  | Communication type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `CommunicationTypeDescription` | - |  | Name * |

## dfUserPosition

Office, warehouse and store the user works in *

## dfOfficeDefault

Settings of the office *

## dfStoreDefault

Settings of the store *
