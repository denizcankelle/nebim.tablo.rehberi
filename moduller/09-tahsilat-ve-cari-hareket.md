# Tahsilat ve Cari Hareket Modülü

[← Ana sayfa](../README.md) · 25 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`trCurrAccBook`](#trcurraccbook) | Cari hesap hareketleri (ekstre satırları) * | 7 |
| [`trCurrAccBookCurrency`](#trcurraccbookcurrency) | Cari hareketin para birimine göre borç ve alacağı * | 4 |
| [`trDebitHeader`](#trdebitheader) | Borç kaydı başlıkları * | 3 |
| [`trDebitLine`](#trdebitline) | Borç kaydı satırları * | 4 |
| [`trDebitLineCurrency`](#trdebitlinecurrency) | Borç satırının para birimine göre tutarı * | 4 |
| [`trPaymentHeader`](#trpaymentheader) | Ödeme ve tahsilat başlıkları * | 5 |
| [`trPaymentLine`](#trpaymentline) | Ödeme satırları: ödeme tipini ve ayrıntı kaydını gösterir * | 9 |
| [`trPaymentLineCurrency`](#trpaymentlinecurrency) | Ödeme satırının para birimine göre tutarı * | 4 |
| [`trCashHeader`](#trcashheader) | Nakit kasa fişi başlıkları * | 3 |
| [`trCashLine`](#trcashline) | Nakit kasa fişi satırları * | 2 |
| [`trCreditCardPaymentHeader`](#trcreditcardpaymentheader) | Kredi kartı tahsilatı başlıkları * | 3 |
| [`trCreditCardPaymentLine`](#trcreditcardpaymentline) | Kredi kartı tahsilatı satırları * | 6 |
| [`trGiftCardPaymentHeader`](#trgiftcardpaymentheader) | Hediye kartı tahsilatı başlıkları * | 3 |
| [`trGiftCardPaymentLine`](#trgiftcardpaymentline) | Hediye kartı tahsilatı satırları * | 3 |
| [`trOtherPaymentHeader`](#trotherpaymentheader) | Diğer ödeme (ödeme sağlayıcısı) başlıkları * | 3 |
| [`trOtherPaymentLine`](#trotherpaymentline) | Diğer ödeme satırları * | 2 |
| [`cdGiftCard`](#cdgiftcard) | Hediye kartları * | 7 |
| [`bsPaymentTypeDesc`](#bspaymenttypedesc) | Ödeme tipi adları * | 3 |
| [`cdCreditCardTypeDesc`](#cdcreditcardtypedesc) | Kredi kartı tipi adları * | 3 |
| [`cdBankDesc`](#cdbankdesc) | Banka adları * | 3 |
| [`trCreditCardPaymentLineCurrency`](#trcreditcardpaymentlinecurrency) | Kredi kartı satırının tutarı, her para birimi için ayrı satır * | 0 |
| [`trCashLineCurrency`](#trcashlinecurrency) | Kasa satırının tutarı, her para birimi için ayrı satır * | 0 |
| [`trBankHeader`](#trbankheader) | Banka fişi başlıkları: havale, para yatırma, virman * | 0 |
| [`trBankLine`](#trbankline) | Banka fişi satırları * | 0 |
| [`trBankLineCurrency`](#trbanklinecurrency) | Banka satırının tutarı, her para birimi için ayrı satır * | 0 |

## trCurrAccBook

Cari hesap hareketleri (ekstre satırları) *

> Tutar bu tabloda değildir, `trCurrAccBookCurrency` tablosundadır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccBookID` | - |  | Cari hareketin kimliği * |
| `CurrAccTypeCode` | tinyint |  | Cari hesap tipi (1 tedarikçi, 3 toptan müşteri, 4 perakende müşteri, 5 mağaza) * |
| `CurrAccCode` | nvarchar | 30 | Cari hesap kodu * |
| `DocumentDate` | - |  | Belge tarihi * |
| `DueDate` | - |  | Vade tarihi * |
| `DocumentNumber` | - |  | Belge numarası * |
| `ApplicationCode` | - |  | Hareketi oluşturan belgenin türü * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccTypeCode, CurrAccCode` | [`cdCurrAcc`](01-cari-hesap.md#cdcurracc) | Tip ve kod birlikte |

## trCurrAccBookCurrency

Cari hareketin para birimine göre borç ve alacağı *

> Aynı satır her para birimi için ayrı kayıttır. `CurrencyCode` ile tek para birimi seçmeden toplarsanız tutar katlanır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CurrAccBookID` | - |  | Cari hareketin kimliği * |
| `CurrencyCode` | - |  | Para birimi * |
| `Debit` | - |  | Borç * |
| `Credit` | - |  | Alacak * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrAccBookID` | [`trCurrAccBook`](#trcurraccbook) | CurrAccBookID = CurrAccBookID |

## trDebitHeader

Borç kaydı başlıkları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DebitHeaderID` | - |  | Borç kaydının kimliği * |
| `ApplicationCode` | - |  | Kaydı oluşturan belgenin türü * |
| `ApplicationID` | uniqueidentifier |  | Kaydı oluşturan belgenin kimliği * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ApplicationID` | [`trInvoiceHeader`](06-fatura.md#trinvoiceheader) | ApplicationID = InvoiceHeaderID (kayıt faturadan oluştuysa) |

## trDebitLine

Borç kaydı satırları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DebitLineID` | uniqueidentifier |  | Borç satırının kimliği * |
| `DebitHeaderID` | - |  | Borç kaydının kimliği * |
| `DueDate` | - |  | Vade tarihi * |
| `DocCurrencyCode` | - |  | Belgenin para birimi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DebitHeaderID` | [`trDebitHeader`](#trdebitheader) | DebitHeaderID = DebitHeaderID |

## trDebitLineCurrency

Borç satırının para birimine göre tutarı *

> Aynı satır her para birimi için ayrı kayıttır. `CurrencyCode` ile tek para birimi seçmeden toplarsanız tutar katlanır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DebitLineID` | uniqueidentifier |  | Borç satırının kimliği * |
| `CurrencyCode` | - |  | Para birimi * |
| `Debit` | - |  | Borç * |
| `Credit` | - |  | Alacak * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DebitLineID` | [`trDebitLine`](#trdebitline) | DebitLineID = DebitLineID |

## trPaymentHeader

Ödeme ve tahsilat başlıkları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PaymentHeaderID` | - |  | Ödeme kaydının kimliği * |
| `ApplicationCode` | - |  | Kaydı oluşturan belgenin türü * |
| `ApplicationID` | uniqueidentifier |  | Kaydı oluşturan belgenin kimliği * |
| `DocumentDate` | - |  | Belge tarihi * |
| `LocalCurrencyCode` | - |  | Yerel para birimi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ApplicationID` | [`trInvoiceHeader`](06-fatura.md#trinvoiceheader) | ApplicationID = InvoiceHeaderID (ödeme faturadan oluştuysa) |

## trPaymentLine

Ödeme satırları: ödeme tipini ve ayrıntı kaydını gösterir *

> Ödeme tipine göre yalnızca ilgili kimlik alanı doludur; ayrıntı tablolarını `LEFT JOIN` ile bağlayın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PaymentLineID` | - |  | Ödeme satırının kimliği * |
| `PaymentHeaderID` | - |  | Ödeme kaydının kimliği * |
| `PaymentTypeCode` | - |  | Ödeme tipi * |
| `DocCurrencyCode` | - |  | Belgenin para birimi * |
| `CashLineID` | - |  | Nakit satırının kimliği * |
| `CreditCardPaymentLineID` | - |  | Kredi kartı satırının kimliği * |
| `GiftCardPaymentLineID` | - |  | Hediye kartı satırının kimliği * |
| `OtherPaymentLineID` | - |  | Diğer ödeme satırının kimliği * |
| `DebitLineID` | uniqueidentifier |  | Kapatılan borç satırının kimliği * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PaymentHeaderID` | [`trPaymentHeader`](#trpaymentheader) | PaymentHeaderID = PaymentHeaderID |
| `PaymentTypeCode` | [`bsPaymentTypeDesc`](#bspaymenttypedesc) | PaymentTypeCode ve LangCode |
| `CashLineID` | [`trCashLine`](#trcashline) | CashLineID = CashLineID |
| `CreditCardPaymentLineID` | [`trCreditCardPaymentLine`](#trcreditcardpaymentline) | CreditCardPaymentLineID = CreditCardPaymentLineID |
| `GiftCardPaymentLineID` | [`trGiftCardPaymentLine`](#trgiftcardpaymentline) | GiftCardPaymentLineID = GiftCardPaymentLineID |
| `OtherPaymentLineID` | [`trOtherPaymentLine`](#trotherpaymentline) | OtherPaymentLineID = OtherPaymentLineID |
| `DebitLineID` | [`trDebitLine`](#trdebitline) | DebitLineID = DebitLineID |

## trPaymentLineCurrency

Ödeme satırının para birimine göre tutarı *

> Aynı satır her para birimi için ayrı kayıttır. `CurrencyCode` ile tek para birimi seçmeden toplarsanız tutar katlanır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PaymentLineID` | - |  | Ödeme satırının kimliği * |
| `CurrencyCode` | - |  | Para birimi * |
| `ExchangeRate` | - |  | Döviz kuru * |
| `Payment` | - |  | Ödenen tutar * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PaymentLineID` | [`trPaymentLine`](#trpaymentline) | PaymentLineID = PaymentLineID |

## trCashHeader

Nakit kasa fişi başlıkları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CashHeaderID` | - |  | Kasa fişinin kimliği * |
| `RefNumber` | - |  | Referans numarası * |
| `ApplicationCode` | - |  | Kaydı oluşturan belgenin türü * |

## trCashLine

Nakit kasa fişi satırları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CashLineID` | - |  | Kasa satırının kimliği * |
| `CashHeaderID` | - |  | Kasa fişinin kimliği * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CashHeaderID` | [`trCashHeader`](#trcashheader) | CashHeaderID = CashHeaderID |

## trCreditCardPaymentHeader

Kredi kartı tahsilatı başlıkları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditCardPaymentHeaderID` | - |  | Kredi kartı fişinin kimliği * |
| `RefNumber` | - |  | Referans numarası * |
| `ApplicationCode` | - |  | Kaydı oluşturan belgenin türü * |

## trCreditCardPaymentLine

Kredi kartı tahsilatı satırları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditCardPaymentLineID` | - |  | Kredi kartı satırının kimliği * |
| `CreditCardPaymentHeaderID` | - |  | Kredi kartı fişinin kimliği * |
| `CreditCardTypeCode` | - |  | Kart tipi * |
| `CreditCardInstallmentCount` | - |  | Taksit sayısı * |
| `AcquirerBankCode` | - |  | İşlemin yapıldığı POS bankası * |
| `IssuerBankCode` | - |  | Kartı veren banka * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CreditCardPaymentHeaderID` | [`trCreditCardPaymentHeader`](#trcreditcardpaymentheader) | CreditCardPaymentHeaderID = CreditCardPaymentHeaderID |
| `CreditCardTypeCode` | [`cdCreditCardTypeDesc`](#cdcreditcardtypedesc) | CreditCardTypeCode ve LangCode |
| `AcquirerBankCode` | [`cdBankDesc`](#cdbankdesc) | AcquirerBankCode = BankCode |
| `IssuerBankCode` | [`cdBankDesc`](#cdbankdesc) | IssuerBankCode = BankCode |

## trGiftCardPaymentHeader

Hediye kartı tahsilatı başlıkları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GiftCardPaymentHeaderID` | - |  | Hediye kartı fişinin kimliği * |
| `RefNumber` | - |  | Referans numarası * |
| `ApplicationCode` | - |  | Kaydı oluşturan belgenin türü * |

## trGiftCardPaymentLine

Hediye kartı tahsilatı satırları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GiftCardPaymentLineID` | - |  | Hediye kartı satırının kimliği * |
| `GiftCardPaymentHeaderID` | - |  | Hediye kartı fişinin kimliği * |
| `SerialNumber` | - |  | Kartın seri numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `GiftCardPaymentHeaderID` | [`trGiftCardPaymentHeader`](#trgiftcardpaymentheader) | GiftCardPaymentHeaderID = GiftCardPaymentHeaderID |
| `SerialNumber` | [`cdGiftCard`](#cdgiftcard) | SerialNumber = SerialNumber |

## trOtherPaymentHeader

Diğer ödeme (ödeme sağlayıcısı) başlıkları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OtherPaymentHeaderID` | - |  | Fişin kimliği * |
| `PaymentProviderCode` | - |  | Ödeme sağlayıcısı * |
| `ApplicationCode` | - |  | Kaydı oluşturan belgenin türü * |

## trOtherPaymentLine

Diğer ödeme satırları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OtherPaymentLineID` | - |  | Satırın kimliği * |
| `OtherPaymentHeaderID` | - |  | Fişin kimliği * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OtherPaymentHeaderID` | [`trOtherPaymentHeader`](#trotherpaymentheader) | OtherPaymentHeaderID = OtherPaymentHeaderID |

## cdGiftCard

Hediye kartları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SerialNumber` | - |  | Kartın seri numarası * |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu * |
| `Amount` | - |  | Kartın tutarı * |
| `UsedAmount` | - |  | Kullanılan tutar * |
| `FirstValidDate` | - |  | Geçerlilik başlangıcı * |
| `LastValidDate` | - |  | Geçerlilik sonu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](02-urun.md#cditem) | Madde tipi ve kod birlikte |

## bsPaymentTypeDesc

Ödeme tipi adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PaymentTypeCode` | - |  | Ödeme tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `PaymentTypeDescription` | - |  | Ödeme tipinin adı * |

## cdCreditCardTypeDesc

Kredi kartı tipi adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditCardTypeCode` | - |  | Kart tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `CreditCardTypeDescription` | - |  | Kart tipinin adı * |

## cdBankDesc

Banka adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BankCode` | - |  | Banka kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `BankDescription` | - |  | Banka adı * |

## trCreditCardPaymentLineCurrency

Kredi kartı satırının tutarı, her para birimi için ayrı satır *

## trCashLineCurrency

Kasa satırının tutarı, her para birimi için ayrı satır *

## trBankHeader

Banka fişi başlıkları: havale, para yatırma, virman *

## trBankLine

Banka fişi satırları *

## trBankLineCurrency

Banka satırının tutarı, her para birimi için ayrı satır *
