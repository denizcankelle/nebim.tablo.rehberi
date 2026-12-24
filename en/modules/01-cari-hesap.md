# Customer/Vendor Accounts

[← Home](../README.md) · [Türkçe](../../moduller/01-cari-hesap.md) · 18 tables

| Table | Description |
|---|---|
| [`cdCurrAcc`](#cdcurracc) | Customer/vendor accounts: vendors, customers and stores are in the same table |
| [`cdCurrAccDesc`](#cdcurraccdesc) | Account names, one row per language |
| [`prCurrAccPostalAddress`](#prcurraccpostaladdress) | Addresses of accounts |
| [`prCurrAccCommunication`](#prcurracccommunication) | Phone and e-mail information of accounts |
| [`prCurrAccDefault`](#prcurraccdefault) | Default address and communication records of an account |
| [`prCurrAccContact`](#prcurracccontact) | Persons linked to an account (such as authorized persons or guarantors) * |
| [`prCurrAccPersonalInfo`](#prcurraccpersonalinfo) | Personal information of an account |
| [`RetailCustomerTransactions`](#retailcustomertransactions) | Debit and payment transactions of retail customers (ready-made view) * |
| [`RetailInstallments`](#retailinstallments) | Installments of retail customers (ready-made view) * |
| [`cdTaxOfficeDesc`](#cdtaxofficedesc) | Tax office names * |
| [`cdCityDesc`](#cdcitydesc) | Province names * |
| [`cdDistrictDesc`](#cddistrictdesc) | District names * |
| [`cdCountryDesc`](#cdcountrydesc) | Country names * |
| [`cdCurrAccAttributeType`](#cdcurraccattributetype) | Account attribute types; separate for each account type * |
| [`cdCurrAccAttributeTypeDesc`](#cdcurraccattributetypedesc) | Names of account attribute types * |
| [`cdCurrAccAttribute`](#cdcurraccattribute) | Account attribute values * |
| [`cdCurrAccAttributeDesc`](#cdcurraccattributedesc) | Names of account attribute values * |
| [`prCurrAccAttribute`](#prcurraccattribute) | Attributes of accounts; one value per attribute type * |

## cdCurrAcc

Customer/vendor accounts: vendors, customers and stores are in the same table

> A record is identified by `CurrAccTypeCode` and `CurrAccCode` together. The same code can exist under different types, so use both in joins.

> Stores are accounts too (type 5). `StoreCode` in the documents is the `CurrAccCode` value in this table.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code |
| `OfficeCode` | nvarchar | 10 | Office code |
| `FirstLastName` | - |  | First and last name (for accounts that are persons) * |
| `IdentityNum` | - |  | Turkish national ID number * |
| `TaxNumber` | - |  | Tax number * |
| `TaxOfficeCode` | - |  | Tax office code * |
| `CustomerTypeCode` | - |  | Customer type |
| `CreditLimit` | - |  | Credit limit |
| `IsVIP` | - |  | Is it a VIP customer? * |
| `IsBlocked` | - |  | Is it blocked? (0 active, 1 blocked) |
| `LastUpdatedDate` | datetime |  | Time of the last change * |
| `FullName` | - |  | Full name * |
| `Patronym` | - |  | Father's name * |
| `CompanyCode` | - |  | Company code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OfficeCode` | [`cdOffice`](08-genel.md#cdoffice) | OfficeCode = OfficeCode |
| `TaxOfficeCode` | [`cdTaxOfficeDesc`](#cdtaxofficedesc) | TaxOfficeCode and LangCode |

## cdCurrAccDesc

Account names, one row per language

> Without a `LangCode` condition, each account is repeated once per defined language.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code |
| `LangCode` | - |  | Language code (such as TR, EN) |
| `CurrAccDescription` | - |  | Customer/vendor account name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Type and code together |

## prCurrAccPostalAddress

Addresses of accounts

> An account can have more than one address. The default address is in `prCurrAccDefault`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PostalAddressID` | uniqueidentifier |  | ID of the address record |
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code |
| `AddressTypeCode` | - |  | Address type |
| `Address` | - |  | Full address |
| `CountryCode` | - |  | Country code * |
| `StateCode` | - |  | Region code |
| `CityCode` | - |  | Province code |
| `DistrictCode` | - |  | District code |
| `ZipCode` | - |  | Postal code |
| `CreatedDate` | datetime |  | Creation time of the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Type and code together |
| `CityCode` | [`cdCityDesc`](#cdcitydesc) | CityCode and LangCode |
| `DistrictCode` | [`cdDistrictDesc`](#cddistrictdesc) | DistrictCode and LangCode |
| `CountryCode` | [`cdCountryDesc`](#cdcountrydesc) | CountryCode and LangCode |

## prCurrAccCommunication

Phone and e-mail information of accounts

> Phone and e-mail are kept in the same field. `CommunicationTypeCode` shows which one it is.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CommunicationID` | - |  | ID of the communication record |
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) * |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code * |
| `CommunicationTypeCode` | - |  | Communication type (3 e-mail, 7 mobile phone) |
| `CommAddress` | - |  | Phone number or e-mail address |
| `CanSendAdvert` | - |  | Is marketing permission given? * |
| `IsBlocked` | - |  | Is it blocked? (0 active, 1 blocked) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Type and code together |

## prCurrAccDefault

Default address and communication records of an account

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code |
| `PostalAddressID` | uniqueidentifier |  | ID of the default address |
| `ShippingAddressID` | uniqueidentifier |  | Default shipping address * |
| `BillingAddressID` | uniqueidentifier |  | Default billing address * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Type and code together |
| `PostalAddressID` | [`prCurrAccPostalAddress`](#prcurraccpostaladdress) | PostalAddressID = PostalAddressID |

## prCurrAccContact

Persons linked to an account (such as authorized persons or guarantors) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ContactID` | uniqueidentifier |  | ID of the person linked to the account * |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code * |
| `ContactTypeCode` | - |  | Type of the person * |
| `FirstLastName` | - |  | First and last name * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Add the account type as well |

## prCurrAccPersonalInfo

Personal information of an account

> This is personal data. Review your data protection (KVKK) obligations before using it in a report.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BirthDate` | - |  | Date of birth |
| `PassportNum` | - |  | Passport number * |

## RetailCustomerTransactions

Debit and payment transactions of retail customers (ready-made view) *

> Thought to be a view; its type could not be verified. The remaining debt of a customer is `SUM(Debit - Payment)`; installment debts may not appear here, so check `RetailInstallments` as well.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RetailCustomerCode` | - |  | Retail customer code * |
| `OperationDate` | date |  | Transaction date * |
| `Debit` | - |  | Debit * |
| `Payment` | - |  | Amount paid * |

## RetailInstallments

Installments of retail customers (ready-made view) *

> Thought to be a view; its type could not be verified.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) * |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code * |
| `DueDate` | - |  | Due date of the installment * |
| `PaymentAmount` | - |  | Amount paid for the installment * |
| `RemainingAmount` | - |  | Remaining debt of the installment * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | Type and code together |

## cdTaxOfficeDesc

Tax office names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TaxOfficeCode` | - |  | Tax office code * |
| `TaxOfficeDescription` | - |  | Tax office name * |
| `LangCode` | - |  | Language code (such as TR, EN) * |

## cdCityDesc

Province names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CityCode` | - |  | Province code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `CityDescription` | - |  | Province name * |

## cdDistrictDesc

District names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DistrictCode` | - |  | District code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `DistrictDescription` | - |  | District name * |

## cdCountryDesc

Country names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CountryCode` | - |  | Country code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `CountryDescription` | - |  | Country name * |

## cdCurrAccAttributeType

Account attribute types; separate for each account type *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type * |
| `AttributeTypeCode` | - |  | Attribute type * |

## cdCurrAccAttributeTypeDesc

Names of account attribute types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type * |
| `AttributeTypeCode` | - |  | Attribute type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |

## cdCurrAccAttribute

Account attribute values *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type * |
| `AttributeTypeCode` | - |  | Attribute type * |
| `AttributeCode` | - |  | Attribute value * |

## cdCurrAccAttributeDesc

Names of account attribute values *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type * |
| `AttributeTypeCode` | - |  | Attribute type * |
| `AttributeCode` | - |  | Attribute value * |
| `LangCode` | - |  | Language code (such as TR, EN) * |

## prCurrAccAttribute

Attributes of accounts; one value per attribute type *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccTypeCode` | tinyint |  | Account type * |
| `CurrAccCode` | nvarchar | 30 | Account code * |
| `AttributeTypeCode` | - |  | Attribute type * |
| `AttributeCode` | - |  | Attribute value * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccCode` | [`cdCurrAcc`](#cdcurracc) | CurrAccTypeCode and CurrAccCode |
