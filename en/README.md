[Türkçe](../README.md)

# Nebim V3 Table Guide

A reference to the most used tables of the Nebim V3 database (SQL Server), grouped by module. Nebim V3 is a Turkish ERP system for retail and fashion companies. 188 tables and 1,014 fields, including 33 tables of the older program Nebim Winner, with their descriptions and relationships. 19 more tables are listed by name and purpose.

> **Note:** The descriptions were prepared with the help of AI. This project is not official Nebim documentation and may contain errors. Tables change by version and installation; check them in your own database before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/nebim.tablo.rehberi/en/)** (works on phones too)

## Limited scope

The table structure of Nebim V3 is not published. This guide consists only of names actually used in public projects and forums:

- **48 tables and 362 fields** were seen in an openly licensed project or in at least two independent places. They are not marked.
- **The other 140 tables and 652 fields** were seen in one place and are marked `*`. All collection and account transaction tables are in this group. Always check them before use.
- The general ledger voucher, chart of accounts, check, campaign, production and personnel tables are **missing**, because no usable open source was found. Nothing was guessed. What the program expects in these areas is on the [Integrator models](guide/integrator-models.md) page.

If you have access to a Nebim V3 database, you can run the [checking query](../dogrulama/README.md) (in Turkish) and report the result with the [correction form](https://github.com/denizcankelle/nebim.tablo.rehberi/issues/new?template=fix-description.yml).

## Modules

| Module | Tables | Unmarked |
|---|---|---|
| [Customer/Vendor Accounts](modules/01-cari-hesap.md) | 18 | 6 |
| [Products and Variants](modules/02-urun.md) | 31 | 8 |
| [Prices](modules/03-fiyat.md) | 3 | 1 |
| [Orders](modules/04-siparis.md) | 13 | 3 |
| [Shipping and Internal Transactions](modules/05-sevkiyat.md) | 9 | 7 |
| [Invoices](modules/06-fatura.md) | 11 | 3 |
| [Inventory and Warehouses](modules/07-stok-ve-depo.md) | 5 | 4 |
| [General Definitions and System](modules/08-genel.md) | 13 | 6 |
| [Collections and Account Transactions](modules/09-tahsilat-ve-cari-hareket.md) | 25 | 0 |
| [Nebim Winner](modules/10-nebim-winner.md) | 33 | 10 |
| [Code and Definition Tables](modules/11-kod-ve-tanim.md) | 46 | 0 |

Each table has the fields that could be verified, not all of its fields.

## Other files

- [List of all tables](https://denizcankelle.github.io/nebim.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, naming and code lists](guide/tables.md)
- [Ready-made reports](reports/README.md): stock, open orders, monthly sales, best sellers, slow-moving stock, store sales, pending transfers, net revenue, negative stock, order fulfillment, inventory turnover, purchasing performance and more
- How to: [Nebim V3: stock by color and size](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/nebim-v3-stok-renk-beden.html)
- [Integrator models](guide/integrator-models.md): models used to create records from outside, and their fields
- [Table relationships](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/nebim-v3.html))
- [Common mistakes](guide/common-mistakes.md): variant key, language, returns, process code, currency, goods in transit
- [Changes](CHANGELOG.md)

Search and table equivalents across all programs: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- A table, field or code marked `*` was seen in a single source.
- Types and lengths were not read from the database. They come from variable definitions in open projects and were applied to all fields with the same name; the real length may differ. Unknown types are shown as `-`.
- Primary keys could not be verified and are not listed as such. Where the identifying fields are known, a note says so.
- `bsReportQuery` is in the shared `NebimV3Master` database; the other tables are in the company database.
- `AllInvoices`, `AllOrders`, `ItemInventory`, `ProductAttributes` and `ProductColorAttributes` are views, not tables.
- Example queries only read data.
- Nebim Winner is the program before V3. Its tables start with `tb` and are in [a separate module](modules/10-nebim-winner.md); do not look for them in a V3 database.

## Sources

Most unmarked table and field names are based on these openly licensed projects. The descriptions were written for this guide; no text or code was taken from the sources.

- [Sem-h/nebim-v3-magaza-transfer](https://github.com/Sem-h/nebim-v3-magaza-transfer), MIT: order, shipment, stock, warehouse and transfer fields, variable types
- [Aytacinel/PythonDashboard](https://github.com/Aytacinel/PythonDashboard), MIT: invoice fields
- [cemyeten/nebim-v3-integrator-docs](https://github.com/cemyeten/nebim-v3-integrator-docs), MIT: process codes, account and item types, Integrator models
- [tunr-dev/tunr](https://github.com/tunr-dev/tunr), Apache 2.0: comparison

A few object names come from Nebim's public release notes. Public repositories without a stated license and forum posts were used only to see whether a name exists.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/nebim.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details, and do not copy text from Nebim's documentation. English texts are in `ceviri/en.json`; after a change run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in that order.

## License

[Apache 2.0](../LICENSE). Notices are in [NOTICE](../NOTICE).

Nebim and Nebim V3 are trademarks of Nebim Neyir Bilgisayar Sanayii ve Hizmetleri A.S. This project is not affiliated with the company.
