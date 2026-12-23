# Nebim Winner

[← Home](../README.md) · [Türkçe](../../moduller/10-nebim-winner.md) · 33 tables

| Table | Description |
|---|---|
| [`tbStok`](#tbstok) | Nebim Winner item cards; each color and size is a separate card |
| [`tbRenk`](#tbrenk) | Nebim Winner color definitions * |
| [`tbStokBarkodu`](#tbstokbarkodu) | Nebim Winner item barcodes * |
| [`tbStokFiyati`](#tbstokfiyati) | Nebim Winner item prices; each price type is a separate row |
| [`tbStokSinifi`](#tbstoksinifi) | Nebim Winner classes of the item card; one row per item * |
| [`tbStokSayim`](#tbstoksayim) | Nebim Winner stock count records * |
| [`tbStokMuhasebeEntegrasyon`](#tbstokmuhasebeentegrasyon) | Nebim Winner ledger accounts of items by store |
| [`tbStokFisiMaster`](#tbstokfisimaster) | Nebim Winner stock slip headers * |
| [`tbStokFisiDetayi`](#tbstokfisidetayi) | Nebim Winner stock transactions: all receipt, issue, sale and return lines |
| [`tbStokKurumBedeli`](#tbstokkurumbedeli) | Nebim Winner discounts of a line that are paid by an institution * |
| [`tbFisTipi`](#tbfistipi) | Nebim Winner slip type definitions * |
| [`tbDepo`](#tbdepo) | Nebim Winner warehouse and store definitions |
| [`tbDepoTipi`](#tbdepotipi) | Nebim Winner warehouse types * |
| [`tbAlisveris`](#tbalisveris) | Nebim Winner store sales and return receipts |
| [`tbAlisverisSiparis`](#tbalisverissiparis) | Nebim Winner store orders |
| [`tbOdeme`](#tbodeme) | Nebim Winner payments of store sales |
| [`tbOdemeSekli`](#tbodemesekli) | Nebim Winner payment methods * |
| [`tbAVHediyeCeki`](#tbavhediyeceki) | Nebim Winner gift vouchers issued with a sale * |
| [`tbKasiyer`](#tbkasiyer) | Nebim Winner cashiers * |
| [`tbSatici`](#tbsatici) | Nebim Winner sellers (salespeople) * |
| [`tbSaticiMagaza`](#tbsaticimagaza) | Nebim Winner stores where the sellers work * |
| [`tbMusteri`](#tbmusteri) | Nebim Winner retail customer cards * |
| [`tbFirma`](#tbfirma) | Nebim Winner company (account) cards |
| [`tbFirmaHareketi`](#tbfirmahareketi) | Nebim Winner company (account) transactions |
| [`tbFirmaSinifi`](#tbfirmasinifi) | Nebim Winner classes of the company card * |
| [`tbFirmaYetkilisi`](#tbfirmayetkilisi) | Nebim Winner contact people of the company * |
| [`tbSiparis`](#tbsiparis) | Nebim Winner company orders * |
| [`tbNakitKasa`](#tbnakitkasa) | Nebim Winner cash transactions * |
| [`tbCekSenet`](#tbceksenet) | Nebim Winner checks and promissory notes * |
| [`tbCekSenetBordro`](#tbceksenetbordro) | Nebim Winner check and note batches * |
| [`tbHesapPlani`](#tbhesapplani) | Nebim Winner chart of accounts * |
| [`tbMuhasebeFisi`](#tbmuhasebefisi) | Nebim Winner journal lines * |
| [`tbPersonel`](#tbpersonel) | Nebim Winner employee cards * |

## tbStok

Nebim Winner item cards; each color and size is a separate card

> Nebim Winner is the program that came before V3; its tables are not in a V3 database.

> The first letters of a field name show its type: `n` integer, `s` text, `l` amount or quantity, `dte` date, `b` yes/no.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nStokID` | - |  | Number of the item card |
| `sKodu` | - |  | Item code |
| `sAciklama` | - |  | Item name |
| `sModel` | - |  | Model code * |
| `sRenk` | - |  | Color code * |
| `sBirimCinsi1` | - |  | First unit of measure * |
| `lAsgariMiktar` | - |  | Minimum stock quantity * |
| `nStokTipi` | - |  | Item type * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sRenk` | [`tbRenk`](#tbrenk) | sRenk = sRenk |

## tbRenk

Nebim Winner color definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sRenk` | - |  | Color code * |
| `sRenkAdi` | - |  | Color name * |

## tbStokBarkodu

Nebim Winner item barcodes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nStokID` | - |  | Number of the item card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokFiyati

Nebim Winner item prices; each price type is a separate row

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nStokID` | - |  | Number of the item card * |
| `sFiyatTipi` | - |  | Price type * |
| `lFiyat` | - |  | Prices * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokSinifi

Nebim Winner classes of the item card; one row per item *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nStokID` | - |  | Number of the item card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokSayim

Nebim Winner stock count records *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nStokID` | - |  | Number of the item card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokMuhasebeEntegrasyon

Nebim Winner ledger accounts of items by store

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nStokID` | - |  | Number of the item card * |
| `sSubeMagaza` | - |  | Branch or store code |
| `dteKayitTarihi` | - |  | Record date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokFisiMaster

Nebim Winner stock slip headers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nFirmaID` | - |  | Number of the company (account) card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbStokFisiDetayi

Nebim Winner stock transactions: all receipt, issue, sale and return lines

> Stock is the sum of `lGirisMiktar1` minus `lCikisMiktar1`.

> Sales and returns are separated by `nGirisCikis`: 3 sale, 4 return.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nStokID` | - |  | Number of the item card |
| `nIslemID` | - |  | Transaction number of the line * |
| `nAlisverisID` | - |  | Number of the sale (sales receipt) * |
| `nFirmaID` | - |  | Number of the company (account) card * |
| `nMusteriID` | - |  | Number of the customer card * |
| `sDepo` | - |  | Warehouse (store) code |
| `sFisTipi` | - |  | Slip type code |
| `lFisNo` | - |  | Document number * |
| `dteFisTarihi` | - |  | Slip date |
| `dteIslemTarihi` | - |  | Transaction date |
| `nGirisCikis` | - |  | Direction of the transaction (3 sale, 4 return) |
| `bSatisMi` | - |  | Is it a sales transaction? * |
| `lGirisMiktar1` | - |  | Quantity in |
| `lCikisMiktar1` | - |  | Quantity out |
| `lCikisTutar` | - |  | Issue amount * |
| `lBrutFiyat` | - |  | Gross unit price * |
| `sSaticiRumuzu` | - |  | Seller code * |
| `sKasiyerRumuzu` | - |  | Cashier code * |
| `sAciklama` | - |  | Line description * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |
| `nAlisverisID` | [`tbAlisveris`](#tbalisveris) | nAlisverisID = nAlisverisID |
| `sDepo` | [`tbDepo`](#tbdepo) | sDepo = sDepo |
| `nMusteriID` | [`tbMusteri`](#tbmusteri) | Number of the customer card |
| `sFisTipi` | [`tbFisTipi`](#tbfistipi) | sFisTipi = sFisTipi |
| `sSaticiRumuzu` | [`tbSatici`](#tbsatici) | sSaticiRumuzu = sSaticiRumuzu |
| `sKasiyerRumuzu` | [`tbKasiyer`](#tbkasiyer) | sKasiyerRumuzu = sKasiyerRumuzu |

## tbStokKurumBedeli

Nebim Winner discounts of a line that are paid by an institution *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nIslemID` | - |  | Transaction number of the stock line * |
| `lIndirimTutari` | - |  | Discount amount * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nIslemID` | [`tbStokFisiDetayi`](#tbstokfisidetayi) | nIslemID = nIslemID |

## tbFisTipi

Nebim Winner slip type definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sFisTipi` | - |  | Slip type code * |

## tbDepo

Nebim Winner warehouse and store definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sDepo` | - |  | Warehouse (store) code |
| `sAciklama` | - |  | Warehouse name |
| `sDepoTipi` | - |  | Warehouse type * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sDepoTipi` | [`tbDepoTipi`](#tbdepotipi) | sDepoTipi = sDepoTipi |

## tbDepoTipi

Nebim Winner warehouse types *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sDepoTipi` | - |  | Warehouse type * |

## tbAlisveris

Nebim Winner store sales and return receipts

> Returns are also stored as positive amounts; subtract the rows with `nGirisCikis` = 4 to get net sales.

> `KPR` receipts are deposits and do not count as sales.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nAlisverisID` | - |  | Number of the sale (sales receipt) |
| `sMagaza` | - |  | Store code |
| `sFisTipi` | - |  | Slip type code |
| `nGirisCikis` | - |  | Direction of the transaction (3 sale, 4 return) |
| `dteFaturaTarihi` | - |  | Invoice date |
| `lFaturaNo` | - |  | Invoice number * |
| `nMusteriID` | - |  | Number of the customer card * |
| `sKasiyerRumuzu` | - |  | Cashier code * |
| `lToplamMiktar` | - |  | Total quantity * |
| `lMalBedeli` | - |  | Goods amount before discounts * |
| `lMalIskontoTutari` | - |  | Total of line discounts * |
| `lDipIskontoTutari` | - |  | Discount on the whole receipt * |
| `lNetTutar` | - |  | Net amount including VAT * |
| `lKdv1` | - |  | Tax amount of the 1st VAT rate * |
| `lKdv2` | - |  | Tax amount of the 2nd VAT rate * |
| `lKdv3` | - |  | Tax amount of the 3rd VAT rate * |
| `lKdv4` | - |  | Tax amount of the 4th VAT rate * |
| `lKdv5` | - |  | Tax amount of the 5th VAT rate * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sMagaza` | [`tbDepo`](#tbdepo) | sMagaza = sDepo |
| `nMusteriID` | [`tbMusteri`](#tbmusteri) | Number of the customer card |
| `sFisTipi` | [`tbFisTipi`](#tbfistipi) | sFisTipi = sFisTipi |
| `sKasiyerRumuzu` | [`tbKasiyer`](#tbkasiyer) | sKasiyerRumuzu = sKasiyerRumuzu |

## tbAlisverisSiparis

Nebim Winner store orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nAlisverisID` | - |  | Number of the sale (sales receipt) * |
| `nStokID` | - |  | Number of the item card * |
| `sSaticiRumuzu` | - |  | Seller code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nAlisverisID` | [`tbAlisveris`](#tbalisveris) | nAlisverisID = nAlisverisID |
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbOdeme

Nebim Winner payments of store sales

> `sKartNo` can hold card data; leave it out of reports.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nAlisverisID` | - |  | Number of the sale (sales receipt) |
| `sOdemeSekli` | - |  | Payment method * |
| `lOdemeTutar` | - |  | Amount paid * |
| `dteOdemeTarihi` | - |  | Payment date |
| `sMagaza` | - |  | Store code * |
| `sKasiyerRumuzu` | - |  | Cashier code * |
| `sKartNo` | - |  | Card or gift voucher number * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nAlisverisID` | [`tbAlisveris`](#tbalisveris) | nAlisverisID = nAlisverisID |
| `sOdemeSekli` | [`tbOdemeSekli`](#tbodemesekli) | sOdemeSekli = sOdemeSekli |

## tbOdemeSekli

Nebim Winner payment methods *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sOdemeSekli` | - |  | Payment method * |
| `nOdemeTipi` | - |  | Payment type (2 credit card) * |

## tbAVHediyeCeki

Nebim Winner gift vouchers issued with a sale *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nAlisverisID` | - |  | Number of the sale (sales receipt) * |
| `lTutar` | - |  | Voucher amount * |
| `sHediyeCekiSeriNo` | - |  | Serial number of the voucher * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nAlisverisID` | [`tbAlisveris`](#tbalisveris) | nAlisverisID = nAlisverisID |

## tbKasiyer

Nebim Winner cashiers *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sKasiyerRumuzu` | - |  | Cashier code * |
| `sDepo` | - |  | Warehouse (store) code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sDepo` | [`tbDepo`](#tbdepo) | sDepo = sDepo |

## tbSatici

Nebim Winner sellers (salespeople) *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sSaticiRumuzu` | - |  | Seller code * |

## tbSaticiMagaza

Nebim Winner stores where the sellers work *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sSaticiRumuzu` | - |  | Seller code * |
| `sMagaza` | - |  | Store code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `sSaticiRumuzu` | [`tbSatici`](#tbsatici) | sSaticiRumuzu = sSaticiRumuzu |

## tbMusteri

Nebim Winner retail customer cards *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sEvIl` | - |  | City of the home address * |
| `sIsIl` | - |  | City of the work address * |

## tbFirma

Nebim Winner company (account) cards

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nFirmaID` | - |  | Number of the company (account) card * |
| `sKodu` | - |  | Company code |

## tbFirmaHareketi

Nebim Winner company (account) transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nHareketID` | - |  | Number of the transaction * |
| `nFirmaID` | - |  | Number of the company (account) card |
| `dteIslemTarihi` | - |  | Transaction date * |
| `dteValorTarihi` | - |  | Due (value) date * |
| `sCariIslem` | - |  | Account transaction code * |
| `sEvrakNo` | - |  | Document number * |
| `sAciklama` | - |  | Description * |
| `lMalHizmetTutari` | - |  | Amount of goods or services * |
| `nKdvOrani` | - |  | VAT rate * |
| `nIskontoYuzdesi` | - |  | Discount percentage * |
| `lBorcTutar` | - |  | Debit amount * |
| `lAlacakTutar` | - |  | Credit amount * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbFirmaSinifi

Nebim Winner classes of the company card *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nFirmaID` | - |  | Number of the company (account) card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbFirmaYetkilisi

Nebim Winner contact people of the company *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nFirmaID` | - |  | Number of the company (account) card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbSiparis

Nebim Winner company orders *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nFirmaID` | - |  | Number of the company (account) card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbNakitKasa

Nebim Winner cash transactions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nFirmaID` | - |  | Number of the company (account) card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbCekSenet

Nebim Winner checks and promissory notes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nVerenID` | - |  | Number of the company that gave the check * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nVerenID` | [`tbFirma`](#tbfirma) | nVerenID = nFirmaID |

## tbCekSenetBordro

Nebim Winner check and note batches *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nFirmaID` | - |  | Number of the company (account) card * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbHesapPlani

Nebim Winner chart of accounts *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nHesapID` | - |  | Number of the account * |
| `sKodu` | - |  | Account code * |
| `sAciklama` | - |  | Account name * |

## tbMuhasebeFisi

Nebim Winner journal lines *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `nHesapID` | - |  | Number of the account * |
| `dteFisTarihi` | - |  | Slip date * |
| `lBorcTutar` | - |  | Debit amount * |
| `lAlacakTutar` | - |  | Credit amount * |
| `lGirenMiktar` | - |  | Quantity in * |
| `lCikanMiktar` | - |  | Quantity out * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `nHesapID` | [`tbHesapPlani`](#tbhesapplani) | nHesapID = nHesapID |

## tbPersonel

Nebim Winner employee cards *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `sAdi` | - |  | First name * |
| `sSoyadi` | - |  | Last name * |
