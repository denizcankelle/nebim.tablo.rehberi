# Fiyat Modülü

[← Ana sayfa](../README.md) · 3 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`prItemBasePrice`](#pritembaseprice) | Ürünün temel fiyatları (maliyet, alış, satış gibi) | 7 |
| [`trPriceListHeader`](#trpricelistheader) | Fiyat listesi başlıkları * | 6 |
| [`trPriceListLine`](#trpricelistline) | Fiyat listesi satırları | 8 |

## prItemBasePrice

Ürünün temel fiyatları (maliyet, alış, satış gibi)

> Fiyatlar farklı para birimlerinde olabilir. `CurrencyCode` alanına bakmadan karşılaştırmayın.

> 2 ve sonraki fiyat tiplerini firmalar farklı amaçlarla kullanabiliyor. Kendi veritabanınızdaki tanımı okuyun.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `CountryCode` | - |  | Ülke kodu * |
| `BasePriceCode` | - |  | Temel fiyat tipi (1 maliyet) |
| `PriceDate` | - |  | Fiyatın tarihi * |
| `CurrencyCode` | - |  | Para birimi |
| `Price` | - |  | Birim fiyat |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](02-urun.md#cditem) | Madde tipi ve kod birlikte |

## trPriceListHeader

Fiyat listesi başlıkları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PriceListHeaderID` | - |  | Fiyat listesinin kimliği * |
| `PriceListNumber` | - |  | Liste numarası * |
| `PriceListDate` | - |  | Liste tarihi * |
| `PriceGroupCode` | - |  | Fiyat grubu * |
| `ValidDate` | - |  | Geçerlilik başlangıcı * |
| `IsConfirmed` | bit |  | Liste onaylı mı? * |

## trPriceListLine

Fiyat listesi satırları

> Aynı ürünün eski ve yeni fiyatları birlikte durur. Ürüne doğrudan bağlarsanız satırlar çoğalır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PriceListHeaderID` | - |  | Fiyat listesinin kimliği * |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin * |
| `Price` | - |  | Birim fiyat |
| `ValidDate` | - |  | Geçerlilik başlangıcı * |
| `IsDisabled` | - |  | Fiyat iptal edilmiş mi? * |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PriceListHeaderID` | [`trPriceListHeader`](#trpricelistheader) | PriceListHeaderID = PriceListHeaderID |
| `ItemTypeCode, ItemCode` | [`cdItem`](02-urun.md#cditem) | Madde tipi ve kod birlikte |
