# Products and Variants

[← Home](../README.md) · [Türkçe](../../moduller/02-urun.md) · 31 tables

| Table | Description |
|---|---|
| [`cdItem`](#cditem) | Product, material, expense and service cards |
| [`cdItemDesc`](#cditemdesc) | Product names, one row per language |
| [`prItemVariant`](#pritemvariant) | Color and size variants of a product |
| [`prItemBarcode`](#pritembarcode) | Variant barcodes |
| [`cdColor`](#cdcolor) | Color definitions * |
| [`cdColorDesc`](#cdcolordesc) | Color names, one row per language |
| [`cdItemDim1`](#cditemdim1) | Definitions of the first dimension (usually the size) * |
| [`prItemAttribute`](#pritemattribute) | Attribute values given to products (such as brand or season) |
| [`cdItemAttributeDesc`](#cditemattributedesc) | Names of attribute values |
| [`ProductAttributes`](#productattributes) | View that lists the attribute codes of a product side by side * |
| [`ProductColorAttributes`](#productcolorattributes) | View that lists the colors of a product * |
| [`prItemNotes`](#pritemnotes) | Product notes * |
| [`cdItemAttributeTypeDesc`](#cditemattributetypedesc) | Names of attribute types |
| [`dfProductHierarchy`](#dfproducthierarchy) | Product hierarchy: each record is a combination of levels * |
| [`cdProductHierarchyLevelDesc`](#cdproducthierarchyleveldesc) | Names of hierarchy levels * |
| [`prProductLotBarcode`](#prproductlotbarcode) | Lot (assortment) barcodes * |
| [`prLotQty`](#prlotqty) | Size quantities in a lot * |
| [`cdBarcodeTypeDesc`](#cdbarcodetypedesc) | Barcode types: names * |
| [`cdItemAttribute`](#cditemattribute) | Item attribute values, such as the options of season or product group * |
| [`cdProductHierarchyLevel`](#cdproducthierarchylevel) | Product hierarchy values such as Women, Dress and Knitwear * |
| [`dfProductHierarchyLevelNames`](#dfproducthierarchylevelnames) | Names of the product hierarchy levels * |
| [`cdItemTaxGr`](#cditemtaxgr) | VAT groups * |
| [`prItemTaxGrAtt`](#pritemtaxgratt) | Purchase and sales rates of the VAT group * |
| [`cdBatch`](#cdbatch) | Batch and lot definitions * |
| [`cdItemTestType`](#cditemtesttype) | Test types for quality and return checks * |
| [`bsTextileCareSymbolGr`](#bstextilecaresymbolgr) | Groups of textile care symbols * |
| [`cdTextileCareSymbol`](#cdtextilecaresymbol) | Textile care symbols * |
| [`cdItemTextileCareTemplate`](#cditemtextilecaretemplate) | Textile care templates * |
| [`prItemTextileCareTemplateSymbol`](#pritemtextilecaretemplatesymbol) | Symbols in the textile care template * |
| [`prItemTextileCareSymbol`](#pritemtextilecaresymbol) | Textile care of the item by item, color, country and symbol group * |
| [`cdITAttributeDesc`](#cditattributedesc) | Names of attribute values * |

## cdItem

Product, material, expense and service cards

> The card has no name; the name is in `cdItemDesc`. Colors and sizes are in `prItemVariant`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type (1 product, 4 expense, 5 service) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ProductTypeCode` | - |  | Product type * |
| `ItemDimTypeCode` | - |  | Dimension type (number of dimensions tracked) |
| `ProductHierarchyID` | - |  | Place in the product hierarchy |
| `UnitOfMeasureCode1` | - |  | First unit of measure * |
| `ItemTaxGrCode` | - |  | Tax group * |
| `UseInternet` | - |  | Is it sold online? |
| `UseStore` | - |  | Is it used in stores? * |
| `IsBlocked` | - |  | Is it blocked? (0 active, 1 blocked) |
| `LastUpdatedDate` | datetime |  | Time of the last change * |
| `CreatedDate` | datetime |  | Creation time of the record * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProductHierarchyID` | [`dfProductHierarchy`](#dfproducthierarchy) | ProductHierarchyID = ProductHierarchyID |

## cdItemDesc

Product names, one row per language

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `LangCode` | - |  | Language code (such as TR, EN) |
| `ItemDescription` | - |  | Product name |
| `LastUpdatedDate` | datetime |  | Time of the last change * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Item type and code together |

## prItemVariant

Color and size variants of a product

> Six fields together identify a variant: `ItemTypeCode`, `ItemCode`, `ColorCode`, `ItemDim1Code`, `ItemDim2Code`, `ItemDim3Code`. There is no single variant number.

> If you join only on `ItemCode`, rows are multiplied by the number of colors and sizes.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used |
| `IsBlocked` | - |  | Is it blocked? (0 active, 1 blocked) * |
| `LastUpdatedDate` | datetime |  | Time of the last change * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Item type and code together |
| `ColorCode` | [`cdColor`](#cdcolor) | ColorCode = ColorCode |
| `ItemDim1Code` | [`cdItemDim1`](#cditemdim1) | ItemDim1Code = ItemDim1Code |

## prItemBarcode

Variant barcodes

> A variant can have more than one barcode. Joining it directly to a stock or sales line multiplies the rows; reduce it to one barcode first.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Barcode` | nvarchar | 30 | Barcode |
| `BarcodeTypeCode` | - |  | Barcode type |
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used |
| `ItemDim3Code` | nvarchar | 10 | Third dimension; empty text if not used |
| `Qty` | - |  | Quantity the barcode stands for |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode, ColorCode, ItemDim1Code, ItemDim2Code, ItemDim3Code` | [`prItemVariant`](#pritemvariant) | All six fields |

## cdColor

Color definitions *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color * |
| `ColorHex` | - |  | Hexadecimal value of the color * |
| `ColorCatalogCode1` | - |  | First color catalog code * |
| `ColorCatalogCode2` | - |  | Second color catalog code * |
| `ColorCatalogCode3` | - |  | Third color catalog code * |
| `IsBlocked` | - |  | Is it blocked? (0 active, 1 blocked) * |
| `CreatedUserName` | nvarchar | 20 | User who created the record * |
| `CreatedDate` | datetime |  | Creation time of the record * |
| `LastUpdatedUserName` | nvarchar | 20 | User who last changed the record * |
| `LastUpdatedDate` | datetime |  | Time of the last change * |
| `RowGuid` | uniqueidentifier |  | Unique ID of the row * |

## cdColorDesc

Color names, one row per language

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color |
| `LangCode` | - |  | Language code (such as TR, EN) |
| `ColorDescription` | - |  | Color name |
| `CreatedUserName` | nvarchar | 20 | User who created the record * |
| `CreatedDate` | datetime |  | Creation time of the record * |
| `LastUpdatedUserName` | nvarchar | 20 | User who last changed the record * |
| `LastUpdatedDate` | datetime |  | Time of the last change * |
| `RowGuid` | uniqueidentifier |  | Unique ID of the row * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ColorCode` | [`cdColor`](#cdcolor) | ColorCode = ColorCode |

## cdItemDim1

Definitions of the first dimension (usually the size) *

> Sorting the size code alphabetically gives the wrong order (L, M, S, XL). Use `SortOrder` in reports.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size * |
| `SortOrder` | - |  | Sort order of the size * |
| `ItemDimType1` | - |  | Dimension group field 1 * |
| `ItemDimType2` | - |  | Dimension group field 2 * |
| `ItemDimType3` | - |  | Dimension group field 3 * |
| `ItemDimType4` | - |  | Dimension group field 4 * |
| `ItemDimType5` | - |  | Dimension group field 5 * |
| `ItemDimType6` | - |  | Dimension group field 6 * |
| `ItemDimType7` | - |  | Dimension group field 7 * |
| `ItemDimType8` | - |  | Dimension group field 8 * |
| `ItemDimType9` | - |  | Dimension group field 9 * |
| `ItemDimType10` | - |  | Dimension group field 10 * |
| `IsBlocked` | - |  | Is it blocked? (0 active, 1 blocked) * |
| `CreatedUserName` | nvarchar | 20 | User who created the record * |
| `CreatedDate` | datetime |  | Creation time of the record * |
| `LastUpdatedUserName` | nvarchar | 20 | User who last changed the record * |
| `LastUpdatedDate` | datetime |  | Time of the last change * |
| `RowGuid` | uniqueidentifier |  | Unique ID of the row * |

## prItemAttribute

Attribute values given to products (such as brand or season)

> What each attribute type means differs by company. Check the product attribute types in the program before writing a number in a query.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type (1 product) * |
| `ItemCode` | nvarchar | 30 | Product (model) code |
| `AttributeTypeCode` | - |  | Attribute type (which attribute it is) |
| `AttributeCode` | - |  | Value code of the attribute |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Item type and code together |
| `AttributeTypeCode, AttributeCode` | [`cdItemAttributeDesc`](#cditemattributedesc) | Together with ItemTypeCode and LangCode |
| `AttributeTypeCode` | [`cdItemAttributeTypeDesc`](#cditemattributetypedesc) | Together with ItemTypeCode and LangCode |

## cdItemAttributeDesc

Names of attribute values

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AttributeTypeCode` | - |  | Attribute type (which attribute it is) |
| `AttributeCode` | - |  | Value code of the attribute |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `AttributeDescription` | - |  | Name of the attribute value |

## ProductAttributes

View that lists the attribute codes of a product side by side *

> Each attribute type is a separate column (such as `ProductAtt01`, `ProductAtt02`). For the name of the value, go to `cdItemAttributeDesc`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type (1 product) * |
| `ItemCode` | nvarchar | 30 | Product (model) code * |
| `ProductAtt01` | - |  | Value code of attribute 1 * |
| `ProductAtt05` | - |  | Value code of attribute 5 * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Item type and code together |
| `ProductAtt01` | [`cdItemAttributeDesc`](#cditemattributedesc) | ProductAtt01 = AttributeCode and AttributeTypeCode = 1 |

## ProductColorAttributes

View that lists the colors of a product *

> Used in operations per color, such as product image folders.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 30 | Product (model) code * |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`cdItem`](#cditem) | Together with ItemTypeCode = 1 |
| `ColorCode` | [`cdColor`](#cdcolor) | ColorCode = ColorCode |

## prItemNotes

Product notes *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type (1 product) * |
| `ItemCode` | nvarchar | 30 | Product (model) code * |
| `Notes` | - |  | Note text * |
| `LastUpdatedDate` | datetime |  | Time of the last change * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTypeCode, ItemCode` | [`cdItem`](#cditem) | Item type and code together |

## cdItemAttributeTypeDesc

Names of attribute types

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type (1 product) |
| `AttributeTypeCode` | - |  | Attribute type (which attribute it is) |
| `LangCode` | - |  | Language code (such as TR, EN) |
| `AttributeTypeDescription` | - |  | Name of the attribute type |

## dfProductHierarchy

Product hierarchy: each record is a combination of levels *

> Level names are in `cdProductHierarchyLevelDesc`. Each level needs a separate join.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProductHierarchyID` | - |  | Number of the hierarchy record * |
| `ProductHierarchyLevelCode01` | - |  | Level 1 code * |
| `ProductHierarchyLevelCode02` | - |  | Level 2 code * |
| `ProductHierarchyLevelCode03` | - |  | Level 3 code * |
| `ProductHierarchyLevelCode04` | - |  | Level 4 code * |
| `ProductHierarchyLevelCode05` | - |  | Level 5 code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ProductHierarchyLevelCode01` | [`cdProductHierarchyLevelDesc`](#cdproducthierarchyleveldesc) | ProductHierarchyLevelCode01 = ProductHierarchyLevelCode, the same for the other levels |

## cdProductHierarchyLevelDesc

Names of hierarchy levels *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ProductHierarchyLevelCode` | - |  | Level code * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `ProductHierarchyLevelDescription` | - |  | Level name * |

## prProductLotBarcode

Lot (assortment) barcodes *

> Empty in companies that do not use lots.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 30 | Product (model) code * |
| `ColorCode` | nvarchar | 10 | Color code; empty text for products without a color * |
| `LotCode` | - |  | Lot (assortment) code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LotCode` | [`prLotQty`](#prlotqty) | LotCode = LotCode |

## prLotQty

Size quantities in a lot *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LotCode` | - |  | Lot (assortment) code * |
| `ItemDim1Code` | nvarchar | 10 | First dimension, usually the size * |
| `ItemDim2Code` | nvarchar | 10 | Second dimension (such as length); empty text if not used * |
| `Qty` | - |  | Quantity in the lot * |

## cdBarcodeTypeDesc

Barcode types: names *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BarcodeTypeCode` | - |  | Barcode type * |
| `LangCode` | - |  | Language code (such as TR, EN) * |
| `BarcodeTypeDescription` | - |  | Name * |

## cdItemAttribute

Item attribute values, such as the options of season or product group *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTypeCode` | tinyint |  | Item type * |
| `AttributeTypeCode` | - |  | Attribute type * |
| `AttributeCode` | - |  | Attribute value * |

## cdProductHierarchyLevel

Product hierarchy values such as Women, Dress and Knitwear *

## dfProductHierarchyLevelNames

Names of the product hierarchy levels *

## cdItemTaxGr

VAT groups *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTaxGrCode` | - |  | VAT group code * |

## prItemTaxGrAtt

Purchase and sales rates of the VAT group *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemTaxGrCode` | - |  | VAT group code * |
| `PurcVatCode` | - |  | VAT code applied to purchases * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemTaxGrCode` | [`cdItemTaxGr`](#cditemtaxgr) | ItemTaxGrCode = ItemTaxGrCode |

## cdBatch

Batch and lot definitions *

## cdItemTestType

Test types for quality and return checks *

## bsTextileCareSymbolGr

Groups of textile care symbols *

## cdTextileCareSymbol

Textile care symbols *

## cdItemTextileCareTemplate

Textile care templates *

## prItemTextileCareTemplateSymbol

Symbols in the textile care template *

## prItemTextileCareSymbol

Textile care of the item by item, color, country and symbol group *

## cdITAttributeDesc

Names of attribute values *

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AttributeTypeCode` | - |  | Attribute type * |
| `AttributeCode` | - |  | Attribute value * |
| `AttributeDescription` | - |  | Name * |
