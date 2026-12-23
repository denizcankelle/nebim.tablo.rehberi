# Fiyat Modülü

[← Ana sayfa](../README.md) · 3 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`prItemBasePrice`](#pritembaseprice) | Ürünün temel fiyatları; her fiyat tipi ayrı satırdır * | 4 |
| [`trPriceListLine`](#trpricelistline) | Fiyat listesi satırları | 5 |
| [`trPriceListHeader`](#trpricelistheader) | Fiyat listesi başlıkları * | 6 |

## prItemBasePrice

Ürünün temel fiyatları; her fiyat tipi ayrı satırdır *

> Fiyatlar farklı para birimlerinde olabilir. `CurrencyCode` alanına bakmadan karşılaştırmayın.

> Fiyat tipi numaralarını firmalar farklı amaçlarla kullanabiliyor. Programdaki fiyat tipi tanımına bakın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu * |
| `BasePriceCode` | - |  | Temel fiyat tipi (anlamı firma tanımına bağlı) * |
| `CurrencyCode` | - |  | Para birimi * |
| `Price` | - |  | Birim fiyat * |

## trPriceListLine

Fiyat listesi satırları

> Aynı ürünün eski ve yeni fiyatları birlikte durur. Ürüne doğrudan bağlarsanız satırlar çoğalır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin * |
| `Price` | - |  | Birim fiyat * |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |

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
