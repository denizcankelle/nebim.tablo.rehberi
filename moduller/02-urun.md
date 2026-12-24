# Ürün ve Varyant Modülü

[← Ana sayfa](../README.md) · 31 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`cdItem`](#cditem) | Ürün, malzeme, masraf ve hizmet kartları | 12 |
| [`cdItemDesc`](#cditemdesc) | Ürün adları, her dil için ayrı satır | 5 |
| [`prItemVariant`](#pritemvariant) | Ürünün renk ve beden varyantları | 8 |
| [`prItemBarcode`](#pritembarcode) | Varyant barkodları | 9 |
| [`cdColor`](#cdcolor) | Renk tanımları * | 11 |
| [`cdColorDesc`](#cdcolordesc) | Renk adları, her dil için ayrı satır | 8 |
| [`cdItemDim1`](#cditemdim1) | Birinci boyutun (çoğunlukla beden) tanımları * | 18 |
| [`prItemAttribute`](#pritemattribute) | Ürünlere verilen özellik değerleri (marka, sezon gibi) | 4 |
| [`cdItemAttributeDesc`](#cditemattributedesc) | Özellik değerlerinin adları | 4 |
| [`ProductAttributes`](#productattributes) | Ürünün özellik kodlarını yan yana veren görünüm * | 4 |
| [`ProductColorAttributes`](#productcolorattributes) | Ürünün renklerini listeleyen görünüm * | 2 |
| [`prItemNotes`](#pritemnotes) | Ürün notları * | 4 |
| [`cdItemAttributeTypeDesc`](#cditemattributetypedesc) | Özellik tiplerinin adları * | 4 |
| [`dfProductHierarchy`](#dfproducthierarchy) | Ürün hiyerarşisi: her kayıt, düzeylerin bir birleşimidir * | 6 |
| [`cdProductHierarchyLevelDesc`](#cdproducthierarchyleveldesc) | Hiyerarşi düzeylerinin adları * | 3 |
| [`prProductLotBarcode`](#prproductlotbarcode) | Lot (asorti) barkodları * | 3 |
| [`prLotQty`](#prlotqty) | Bir lotun içindeki beden adetleri * | 4 |
| [`cdBarcodeTypeDesc`](#cdbarcodetypedesc) | Barkod tipleri: adları * | 3 |
| [`cdItemAttribute`](#cditemattribute) | Ürün özelliği değerleri: sezonun, ürün grubunun seçenekleri gibi * | 3 |
| [`cdProductHierarchyLevel`](#cdproducthierarchylevel) | Ürün hiyerarşisi değerleri: Kadın, Elbise, Triko gibi * | 0 |
| [`dfProductHierarchyLevelNames`](#dfproducthierarchylevelnames) | Ürün hiyerarşisi seviyelerinin adları * | 0 |
| [`cdItemTaxGr`](#cditemtaxgr) | KDV grupları * | 1 |
| [`prItemTaxGrAtt`](#pritemtaxgratt) | KDV grubunun alış ve satış oranları * | 2 |
| [`cdBatch`](#cdbatch) | Parti ve lot tanımları * | 0 |
| [`cdItemTestType`](#cditemtesttype) | Kalite ve iade kontrolü test tipleri * | 0 |
| [`bsTextileCareSymbolGr`](#bstextilecaresymbolgr) | Yıkama talimatı sembol grupları * | 0 |
| [`cdTextileCareSymbol`](#cdtextilecaresymbol) | Yıkama talimatı sembolleri * | 0 |
| [`cdItemTextileCareTemplate`](#cditemtextilecaretemplate) | Hazır yıkama talimatı şablonları * | 0 |
| [`prItemTextileCareTemplateSymbol`](#pritemtextilecaretemplatesymbol) | Yıkama talimatı şablonundaki semboller * | 0 |
| [`prItemTextileCareSymbol`](#pritemtextilecaresymbol) | Ürünün yıkama talimatı; ürün, renk, ülke ve sembol grubu bazında * | 0 |
| [`cdITAttributeDesc`](#cditattributedesc) | Özellik değerlerinin adları * | 3 |

## cdItem

Ürün, malzeme, masraf ve hizmet kartları

> Kartta ad yoktur, ad `cdItemDesc` tablosundadır. Renk ve bedenler `prItemVariant` tablosundadır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün, 4 masraf, 5 hizmet) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ProductTypeCode` | - |  | Ürün tipi * |
| `ItemDimTypeCode` | - |  | Boyut tipi (kaç boyutla izlendiği) |
| `ProductHierarchyID` | - |  | Ürün hiyerarşisindeki yeri |
| `UnitOfMeasureCode1` | - |  | Birinci ölçü birimi * |
| `ItemTaxGrCode` | - |  | Vergi grubu * |
| `UseInternet` | - |  | İnternette satılıyor mu? |
| `UseStore` | - |  | Mağazada kullanılıyor mu? * |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ProductHierarchyID` | [`dfProductHierarchy`](#dfproducthierarchy) | ProductHierarchyID = ProductHierarchyID |

## cdItemDesc

Ürün adları, her dil için ayrı satır

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) |
| `ItemDescription` | - |  | Ürün adı |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Madde tipi ve kod birlikte |

## prItemVariant

Ürünün renk ve beden varyantları

> Bir varyantı altı alan birlikte tanımlar: `ItemTypeCode`, `ItemCode`, `ColorCode`, `ItemDim1Code`, `ItemDim2Code`, `ItemDim3Code`. Tek bir varyant numarası yoktur.

> Yalnızca `ItemCode` ile birleştirirseniz satırlar renk ve beden sayısı kadar çoğalır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) * |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Madde tipi ve kod birlikte |
| `ColorCode` | [`cdColor`](#cdcolor) | ColorCode = ColorCode |
| `ItemDim1Code` | [`cdItemDim1`](#cditemdim1) | ItemDim1Code = ItemDim1Code |

## prItemBarcode

Varyant barkodları

> Bir varyantın birden çok barkodu olabilir. Stok ya da satış satırına doğrudan bağlarsanız satırlar çoğalır; önce tek barkoda indirin.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Barcode` | nvarchar | 30 | Barkod |
| `BarcodeTypeCode` | - |  | Barkod tipi |
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin |
| `ItemDim3Code` | nvarchar | 10 | Üçüncü boyut; kullanılmıyorsa boş metin |
| `Qty` | - |  | Barkodun karşılık geldiği miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](#pritemvariant) | Altı alanın hepsi |

## cdColor

Renk tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin * |
| `ColorHex` | - |  | Rengin onaltılık (hex) değeri * |
| `ColorCatalogCode1` | - |  | Birinci renk katalog kodu * |
| `ColorCatalogCode2` | - |  | İkinci renk katalog kodu * |
| `ColorCatalogCode3` | - |  | Üçüncü renk katalog kodu * |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) * |
| `CreatedUserName` | nvarchar | 20 | Kaydı oluşturan kullanıcı * |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı * |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı * |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |
| `RowGuid` | uniqueidentifier |  | Satırın tekil kimliği * |

## cdColorDesc

Renk adları, her dil için ayrı satır

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) |
| `ColorDescription` | - |  | Renk adı |
| `CreatedUserName` | nvarchar | 20 | Kaydı oluşturan kullanıcı * |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı * |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı * |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |
| `RowGuid` | uniqueidentifier |  | Satırın tekil kimliği * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ColorCode` | [`cdColor`](#cdcolor) | ColorCode = ColorCode |

## cdItemDim1

Birinci boyutun (çoğunlukla beden) tanımları *

> Beden kodunu alfabetik sıralamak yanlış sonuç verir (L, M, S, XL). Rapor sıralaması için `SortOrder` kullanın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden * |
| `SortOrder` | - |  | Bedenin sırası * |
| `ItemDimType1` | - |  | 1. boyut grubu alanı * |
| `ItemDimType2` | - |  | 2. boyut grubu alanı * |
| `ItemDimType3` | - |  | 3. boyut grubu alanı * |
| `ItemDimType4` | - |  | 4. boyut grubu alanı * |
| `ItemDimType5` | - |  | 5. boyut grubu alanı * |
| `ItemDimType6` | - |  | 6. boyut grubu alanı * |
| `ItemDimType7` | - |  | 7. boyut grubu alanı * |
| `ItemDimType8` | - |  | 8. boyut grubu alanı * |
| `ItemDimType9` | - |  | 9. boyut grubu alanı * |
| `ItemDimType10` | - |  | 10. boyut grubu alanı * |
| `IsBlocked` | - |  | Kullanıma kapalı mı? (0 açık, 1 kapalı) * |
| `CreatedUserName` | nvarchar | 20 | Kaydı oluşturan kullanıcı * |
| `CreatedDate` | datetime |  | Kaydın oluşturulma zamanı * |
| `LastUpdatedUserName` | nvarchar | 20 | Kaydı son değiştiren kullanıcı * |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |
| `RowGuid` | uniqueidentifier |  | Satırın tekil kimliği * |

## prItemAttribute

Ürünlere verilen özellik değerleri (marka, sezon gibi)

> Hangi özellik tipinin ne anlama geldiği firmaya göre değişir. Numarayı sorguya yazmadan önce programdaki ürün özellik tiplerine bakın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu |
| `AttributeTypeCode` | - |  | Özellik tipi (hangi özellik olduğu) |
| `AttributeCode` | - |  | Özelliğin değer kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Madde tipi ve kod birlikte |
| `AttributeTypeCode, AttributeCode` | [`cdItemAttributeDesc`](#cditemattributedesc) | ItemTypeCode ve LangCode ile birlikte |
| `AttributeTypeCode` | [`cdItemAttributeTypeDesc`](#cditemattributetypedesc) | ItemTypeCode ve LangCode ile birlikte |

## cdItemAttributeDesc

Özellik değerlerinin adları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AttributeTypeCode` | - |  | Özellik tipi (hangi özellik olduğu) |
| `AttributeCode` | - |  | Özelliğin değer kodu |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `AttributeDescription` | - |  | Özellik değerinin adı |

## ProductAttributes

Ürünün özellik kodlarını yan yana veren görünüm *

> Her özellik tipi ayrı sütundur (`ProductAtt01`, `ProductAtt02` gibi). Değerin adı için `cdItemAttributeDesc` tablosuna gidin.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu * |
| `ProductAtt01` | - |  | 1 numaralı özelliğin değer kodu * |
| `ProductAtt05` | - |  | 5 numaralı özelliğin değer kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Madde tipi ve kod birlikte |
| `ProductAtt01` | [`cdItemAttributeDesc`](#cditemattributedesc) | ProductAtt01 = AttributeCode ve AttributeTypeCode = 1 |

## ProductColorAttributes

Ürünün renklerini listeleyen görünüm *

> Ürün resmi klasörü gibi renk bazında işlemlerde kullanılır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu * |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`cdItem`](#cditem) | ItemTypeCode = 1 ile birlikte |
| `ColorCode` | [`cdColor`](#cdcolor) | ColorCode = ColorCode |

## prItemNotes

Ürün notları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) * |
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu * |
| `Notes` | - |  | Not metni * |
| `LastUpdatedDate` | datetime |  | Son değişiklik zamanı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Madde tipi ve kod birlikte |

## cdItemAttributeTypeDesc

Özellik tiplerinin adları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi (1 ürün) |
| `AttributeTypeCode` | - |  | Özellik tipi (hangi özellik olduğu) |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) |
| `AttributeTypeDescription` | - |  | Özellik tipinin adı |

## dfProductHierarchy

Ürün hiyerarşisi: her kayıt, düzeylerin bir birleşimidir *

> Düzey adları `cdProductHierarchyLevelDesc` tablosundadır. Her düzey için ayrı birleştirme gerekir.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProductHierarchyID` | - |  | Hiyerarşi kaydının numarası * |
| `ProductHierarchyLevelCode01` | - |  | 1. düzey kodu * |
| `ProductHierarchyLevelCode02` | - |  | 2. düzey kodu * |
| `ProductHierarchyLevelCode03` | - |  | 3. düzey kodu * |
| `ProductHierarchyLevelCode04` | - |  | 4. düzey kodu * |
| `ProductHierarchyLevelCode05` | - |  | 5. düzey kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ProductHierarchyLevelCode01` | [`cdProductHierarchyLevelDesc`](#cdproducthierarchyleveldesc) | ProductHierarchyLevelCode01 = ProductHierarchyLevelCode, diğer düzeyler de aynı |

## cdProductHierarchyLevelDesc

Hiyerarşi düzeylerinin adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProductHierarchyLevelCode` | - |  | Düzey kodu * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `ProductHierarchyLevelDescription` | - |  | Düzey adı * |

## prProductLotBarcode

Lot (asorti) barkodları *

> Lot kullanmayan firmada boştur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 30 | Ürün (model) kodu * |
| `ColorCode` | nvarchar | 10 | Renk kodu; renksiz üründe boş metin * |
| `LotCode` | - |  | Lot (asorti) kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `LotCode` | [`prLotQty`](#prlotqty) | LotCode = LotCode |

## prLotQty

Bir lotun içindeki beden adetleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LotCode` | - |  | Lot (asorti) kodu * |
| `ItemDim1Code` | nvarchar | 10 | Birinci boyut, çoğunlukla beden * |
| `ItemDim2Code` | nvarchar | 10 | İkinci boyut (boy gibi); kullanılmıyorsa boş metin * |
| `Qty` | - |  | Lottaki adet * |

## cdBarcodeTypeDesc

Barkod tipleri: adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BarcodeTypeCode` | - |  | Barkod tipi * |
| `LangCode` | - |  | Dil kodu (TR, EN gibi) * |
| `BarcodeTypeDescription` | - |  | Adı * |

## cdItemAttribute

Ürün özelliği değerleri: sezonun, ürün grubunun seçenekleri gibi *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Madde tipi * |
| `AttributeTypeCode` | - |  | Özellik türü * |
| `AttributeCode` | - |  | Özellik değeri * |

## cdProductHierarchyLevel

Ürün hiyerarşisi değerleri: Kadın, Elbise, Triko gibi *

## dfProductHierarchyLevelNames

Ürün hiyerarşisi seviyelerinin adları *

## cdItemTaxGr

KDV grupları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTaxGrCode` | - |  | KDV grubu kodu * |

## prItemTaxGrAtt

KDV grubunun alış ve satış oranları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemTaxGrCode` | - |  | KDV grubu kodu * |
| `PurcVatCode` | - |  | Alışta uygulanan KDV kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemTaxGrCode` | [`cdItemTaxGr`](#cditemtaxgr) | ItemTaxGrCode = ItemTaxGrCode |

## cdBatch

Parti ve lot tanımları *

## cdItemTestType

Kalite ve iade kontrolü test tipleri *

## bsTextileCareSymbolGr

Yıkama talimatı sembol grupları *

## cdTextileCareSymbol

Yıkama talimatı sembolleri *

## cdItemTextileCareTemplate

Hazır yıkama talimatı şablonları *

## prItemTextileCareTemplateSymbol

Yıkama talimatı şablonundaki semboller *

## prItemTextileCareSymbol

Ürünün yıkama talimatı; ürün, renk, ülke ve sembol grubu bazında *

## cdITAttributeDesc

Özellik değerlerinin adları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AttributeTypeCode` | - |  | Özellik türü * |
| `AttributeCode` | - |  | Özellik değeri * |
| `AttributeDescription` | - |  | Adı * |
