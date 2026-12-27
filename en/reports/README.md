# Ready-made Reports

[← Home](../README.md) · [Türkçe](../../nebim/raporlar/README.md)

| Report | What it shows |
|---|---|
| [Warehouse stock](01-depo-stogu.sql) | Stock on a given date by product, color and size |
| [On-hand and available stock](02-kullanilabilir-stok.sql) | Current stock of a warehouse, with the allocated quantity and barcode |
| [Open orders](03-acik-siparisler.sql) | Remaining quantity not yet shipped, and delivery delay |
| [Monthly sales](04-aylik-satis.sql) | Sales, returns and net sales by month |
| [Best-selling products](05-en-cok-satan-urunler.sql) | Top 50 products by quantity, net of returns |
| [Slow-moving stock](06-hareketsiz-stok.sql) | Products and colors not sold for a long time |
| [Store sales and return rate](07-magaza-satis-ve-iade.sql) | Sales, return percentage and net amount by store |
| [Transfers waiting for approval](08-onay-bekleyen-transferler.sql) | Goods in transit that the receiving store has not accepted yet |
| [Monthly net revenue](09-net-ciro.sql) | Sales, returns and net amount after discounts, by currency |
| [Negative stock](10-eksi-stoklar.sql) | Products, colors and sizes that fell below zero |
| [Variants without a barcode](11-barkodsuz-varyantlar.sql) | Colors and sizes that cannot be scanned because they have no barcode |
| [Order fulfillment rate](12-siparis-karsilama.sql) | Ordered, cancelled and shipped quantity and percentage by month |
| [Transfer differences](13-transfer-farklari.sql) | Missing and surplus products in approved transfers |
| [Winner: stock by warehouse](14-winner-depo-stogu.sql) | Stock on a given date by warehouse and item card in Nebim Winner |
| [Winner: store revenue](15-winner-magaza-cirosu.sql) | Sales, returns and net revenue by store and month in Nebim Winner |
| [Winner: trial balance](16-winner-mizan.sql) | Debit, credit and balance by account in Nebim Winner |
| [Inventory turnover](17-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](18-satinalma-performansi.sql) | On-time delivery, delay and fill rate by vendor |
| [Open purchase orders](19-acik-satinalma-siparisleri.sql) | Quantity not yet received from the vendor and the delay |
| [Sales by salesperson](20-satis-elemani-cirosu.sql) | Sales, returns and net amount by salesperson |
| [Sales by hour](21-saatlik-satis.sql) | Number of receipts and amount by store and hour |
| [Barcode lookup](22-barkod-sorgulama.sql) | Product, color, size and stock by warehouse from a barcode |

## Why are there no aging and trial balance reports?

The reports use only unmarked, that is verified, tables and fields. The account transaction tables were seen in a single source and are marked; the general ledger tables were not found at all. A report that shows a wrong balance is worse than no report. If you know these tables, write to us with the [correction form](https://github.com/denizcankelle/nebim.tablo.rehberi/issues/new?template=fix-description.yml) and the reports can be added.

## Before you run them

- The queries are for **SQL Server (T-SQL)**. Run them in the Nebim V3 database of your company, not in `NebimV3Master`.
- Change the date, warehouse and process values in the `P` section at the top of each query.
- If you use sales processes other than `R` and `WS` (such as export, consignment or installment sales), add them to the `ProcessCode` list. The codes are on a [separate page](../guide/tables.md#process-codes-processcode).
- In reports 4, 5 and 7 the amount is `Qty1 * Price`: discounts are not deducted and currencies are not converted. For revenue after discounts use report 9.
- Do not choose long date ranges at busy hours; store registers write to the same tables.
- The queries only read data.
- They were tested with made-up sample data on DuckDB, not on a real Nebim database. Compare the results with Nebim's own reports before you rely on them.
