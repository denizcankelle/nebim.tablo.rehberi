# Collections and Account Transactions

[← Home](../README.md) · [Türkçe](../../moduller/09-tahsilat-ve-cari-hareket.md) · 25 tables

| Table | Description |
|---|---|
| [`trCurrAccBook`](#trcurraccbook) | Account transactions (statement lines) * |
| [`trCurrAccBookCurrency`](#trcurraccbookcurrency) | Debit and credit of the account transaction by currency * |
| [`trDebitHeader`](#trdebitheader) | Debt record headers * |
| [`trDebitLine`](#trdebitline) | Debt record lines * |
| [`trDebitLineCurrency`](#trdebitlinecurrency) | Amount of the debt line by currency * |
| [`trPaymentHeader`](#trpaymentheader) | Payment and collection headers * |
| [`trPaymentLine`](#trpaymentline) | Payment lines: show the payment type and the detail record * |
| [`trPaymentLineCurrency`](#trpaymentlinecurrency) | Amount of the payment line by currency * |
| [`trCashHeader`](#trcashheader) | Cash document headers * |
| [`trCashLine`](#trcashline) | Cash document lines * |
| [`trCreditCardPaymentHeader`](#trcreditcardpaymentheader) | Credit card collection headers * |
| [`trCreditCardPaymentLine`](#trcreditcardpaymentline) | Credit card collection lines * |
| [`trGiftCardPaymentHeader`](#trgiftcardpaymentheader) | Gift card collection headers * |
| [`trGiftCardPaymentLine`](#trgiftcardpaymentline) | Gift card collection lines * |
| [`trOtherPaymentHeader`](#trotherpaymentheader) | Other payment (payment provider) headers * |
| [`trOtherPaymentLine`](#trotherpaymentline) | Other payment lines * |
| [`cdGiftCard`](#cdgiftcard) | Gift cards * |
| [`bsPaymentTypeDesc`](#bspaymenttypedesc) | Payment type names * |
| [`cdCreditCardTypeDesc`](#cdcreditcardtypedesc) | Credit card type names * |
| [`cdBankDesc`](#cdbankdesc) | Bank names * |
| [`trCreditCardPaymentLineCurrency`](#trcreditcardpaymentlinecurrency) | Amount of the credit card line, one row per currency * |
| [`trCashLineCurrency`](#trcashlinecurrency) | Amount of the cash line, one row per currency * |
| [`trBankHeader`](#trbankheader) | Bank slip headers: transfers and deposits * |
| [`trBankLine`](#trbankline) | Bank slip lines * |
| [`trBankLineCurrency`](#trbanklinecurrency) | Amount of the bank line, one row per currency * |

## trCurrAccBook

Account transactions (statement lines) *

> The amount is not in this table but in `trCurrAccBookCurrency`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccBookID` | - |  | ID of the account transaction * |
| `CurrAccTypeCode` | tinyint |  | Account type (1 vendor, 3 wholesale customer, 4 retail customer, 5 store) * |
| `CurrAccCode` | nvarchar | 30 | Customer/vendor account code * |
| `DocumentDate` | - |  | Document date * |
| `DueDate` | - |  | Due date * |
| `DocumentNumber` | - |  | Document number * |
| `ApplicationCode` | - |  | Type of the document that created the transaction * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Type and code together |

## trCurrAccBookCurrency

Debit and credit of the account transaction by currency *

> The same line has a separate record for each currency. If you sum without choosing one with `CurrencyCode`, the amount is multiplied.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrAccBookID` | - |  | ID of the account transaction * |
| `CurrencyCode` | - |  | Currency * |
| `Debit` | - |  | Debit * |
| `Credit` | - |  | Credit * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrAccBookID` | [`trCurrAccBook`](#trcurraccbook) | CurrAccBookID = CurrAccBookID |

## trDebitHeader

Debt record headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DebitHeaderID` | - |  | ID of the debt record * |
| `ApplicationCode` | - |  | Type of the document that created the record * |
| `ApplicationID` | uniqueidentifier |  | ID of the document that created the record * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ApplicationID` | [`trInvoiceHeader`](06-fatura.md#trinvoiceheader) | ApplicationID = InvoiceHeaderID (if the record came from an invoice) |

## trDebitLine

Debt record lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DebitLineID` | uniqueidentifier |  | ID of the debt line * |
| `DebitHeaderID` | - |  | ID of the debt record * |
| `DueDate` | - |  | Due date * |
| `DocCurrencyCode` | - |  | Document currency * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DebitHeaderID` | [`trDebitHeader`](#trdebitheader) | DebitHeaderID = DebitHeaderID |

## trDebitLineCurrency

Amount of the debt line by currency *

> The same line has a separate record for each currency. If you sum without choosing one with `CurrencyCode`, the amount is multiplied.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DebitLineID` | uniqueidentifier |  | ID of the debt line * |
| `CurrencyCode` | - |  | Currency * |
| `Debit` | - |  | Debit * |
| `Credit` | - |  | Credit * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DebitLineID` | [`trDebitLine`](#trdebitline) | DebitLineID = DebitLineID |

## trPaymentHeader

Payment and collection headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PaymentHeaderID` | - |  | ID of the payment record * |
| `ApplicationCode` | - |  | Type of the document that created the record * |
| `ApplicationID` | uniqueidentifier |  | ID of the document that created the record * |
| `DocumentDate` | - |  | Document date * |
| `LocalCurrencyCode` | - |  | Local currency * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ApplicationID` | [`trInvoiceHeader`](06-fatura.md#trinvoiceheader) | ApplicationID = InvoiceHeaderID (if the payment came from an invoice) |

## trPaymentLine

Payment lines: show the payment type and the detail record *

> Only the ID field of the payment type in use is filled; join the detail tables with a `LEFT JOIN`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PaymentLineID` | - |  | ID of the payment line * |
| `PaymentHeaderID` | - |  | ID of the payment record * |
| `PaymentTypeCode` | - |  | Payment type * |
| `DocCurrencyCode` | - |  | Document currency * |
| `CashLineID` | - |  | ID of the cash line * |
| `CreditCardPaymentLineID` | - |  | ID of the credit card line * |
| `GiftCardPaymentLineID` | - |  | ID of the gift card line * |
| `OtherPaymentLineID` | - |  | ID of the other payment line * |
| `DebitLineID` | uniqueidentifier |  | ID of the debt line that is closed * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PaymentHeaderID` | [`trPaymentHeader`](#trpaymentheader) | PaymentHeaderID = PaymentHeaderID |
| `PaymentTypeCode` | [`bsPaymentTypeDesc`](#bspaymenttypedesc) | PaymentTypeCode and LangCode |
| `CashLineID` | [`trCashLine`](#trcashline) | CashLineID = CashLineID |
| `CreditCardPaymentLineID` | [`trCreditCardPaymentLine`](#trcreditcardpaymentline) | CreditCardPaymentLineID = CreditCardPaymentLineID |
| `GiftCardPaymentLineID` | [`trGiftCardPaymentLine`](#trgiftcardpaymentline) | GiftCardPaymentLineID = GiftCardPaymentLineID |
| `OtherPaymentLineID` | [`trOtherPaymentLine`](#trotherpaymentline) | OtherPaymentLineID = OtherPaymentLineID |
| `DebitLineID` | [`trDebitLine`](#trdebitline) | DebitLineID = DebitLineID |

## trPaymentLineCurrency

Amount of the payment line by currency *

> The same line has a separate record for each currency. If you sum without choosing one with `CurrencyCode`, the amount is multiplied.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PaymentLineID` | - |  | ID of the payment line * |
| `CurrencyCode` | - |  | Currency * |
| `ExchangeRate` | - |  | Exchange rate * |
| `Payment` | - |  | Amount paid * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PaymentLineID` | [`trPaymentLine`](#trpaymentline) | PaymentLineID = PaymentLineID |

## trCashHeader

Cash document headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CashHeaderID` | - |  | ID of the cash document * |
| `RefNumber` | - |  | Reference number * |
| `ApplicationCode` | - |  | Type of the document that created the record * |

## trCashLine

Cash document lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CashLineID` | - |  | ID of the cash line in the document * |
| `CashHeaderID` | - |  | ID of the cash document * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CashHeaderID` | [`trCashHeader`](#trcashheader) | CashHeaderID = CashHeaderID |

## trCreditCardPaymentHeader

Credit card collection headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CreditCardPaymentHeaderID` | - |  | ID of the credit card document * |
| `RefNumber` | - |  | Reference number * |
| `ApplicationCode` | - |  | Type of the document that created the record * |

## trCreditCardPaymentLine

Credit card collection lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CreditCardPaymentLineID` | - |  | ID of the credit card line * |
| `CreditCardPaymentHeaderID` | - |  | ID of the credit card document * |
| `CreditCardTypeCode` | - |  | Card type * |
| `CreditCardInstallmentCount` | - |  | Number of installments * |
| `AcquirerBankCode` | - |  | Bank of the POS terminal used * |
| `IssuerBankCode` | - |  | Bank that issued the card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CreditCardPaymentHeaderID` | [`trCreditCardPaymentHeader`](#trcreditcardpaymentheader) | CreditCardPaymentHeaderID = CreditCardPaymentHeaderID |
| `CreditCardTypeCode` | [`cdCreditCardTypeDesc`](#cdcreditcardtypedesc) | CreditCardTypeCode and LangCode |
| `AcquirerBankCode` | [`cdBankDesc`](#cdbankdesc) | AcquirerBankCode = BankCode |
| `IssuerBankCode` | [`cdBankDesc`](#cdbankdesc) | IssuerBankCode = BankCode |

## trGiftCardPaymentHeader

Gift card collection headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GiftCardPaymentHeaderID` | - |  | ID of the gift card document * |
| `RefNumber` | - |  | Reference number * |
| `ApplicationCode` | - |  | Type of the document that created the record * |

## trGiftCardPaymentLine

Gift card collection lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GiftCardPaymentLineID` | - |  | ID of the gift card line * |
| `GiftCardPaymentHeaderID` | - |  | ID of the gift card document * |
| `SerialNumber` | - |  | Serial number of the card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GiftCardPaymentHeaderID` | [`trGiftCardPaymentHeader`](#trgiftcardpaymentheader) | GiftCardPaymentHeaderID = GiftCardPaymentHeaderID |
| `SerialNumber` | [`cdGiftCard`](#cdgiftcard) | SerialNumber = SerialNumber |

## trOtherPaymentHeader

Other payment (payment provider) headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OtherPaymentHeaderID` | - |  | ID of the document * |
| `PaymentProviderCode` | - |  | Payment provider * |
| `ApplicationCode` | - |  | Type of the document that created the record * |

## trOtherPaymentLine

Other payment lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OtherPaymentLineID` | - |  | ID of the line * |
| `OtherPaymentHeaderID` | - |  | ID of the document * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OtherPaymentHeaderID` | [`trOtherPaymentHeader`](#trotherpaymentheader) | OtherPaymentHeaderID = OtherPaymentHeaderID |

## cdGiftCard

Gift cards *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SerialNumber` | - |  | Serial number of the card * |
| `ItemTypeCode` | tinyint |  | Item type (1 product) * |
| `ItemCode` | nvarchar | 30 | Product (model) code * |
| `Amount` | - |  | Amount of the card * |
| `UsedAmount` | - |  | Amount used * |
| `FirstValidDate` | - |  | Start of validity * |
| `LastValidDate` | - |  | End of validity * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](02-urun.md#cditem) | Item type and code together |

## bsPaymentTypeDesc

Payment type names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PaymentTypeCode` | - |  | Payment type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `PaymentTypeDescription` | - |  | Name of the payment type * |

## cdCreditCardTypeDesc

Credit card type names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CreditCardTypeCode` | - |  | Card type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `CreditCardTypeDescription` | - |  | Name of the card type * |

## cdBankDesc

Bank names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BankCode` | - |  | Bank code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `BankDescription` | - |  | Bank name * |

## trCreditCardPaymentLineCurrency

Amount of the credit card line, one row per currency *

## trCashLineCurrency

Amount of the cash line, one row per currency *

## trBankHeader

Bank slip headers: transfers and deposits *

## trBankLine

Bank slip lines *

## trBankLineCurrency

Amount of the bank line, one row per currency *
