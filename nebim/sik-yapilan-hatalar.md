# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## 1. Yalnızca `ItemCode` ile birleştirmek

`prItemBarcode`, `prItemVariant` ve `trStock` tablolarında bir ürünün her rengi ve bedeni ayrı satırdır. Fatura satırını bunlara yalnızca `ItemCode` ile bağlarsanız miktarlar katlanır. Altı alanın hepsini yazın:

```sql
SELECT v.ItemCode, v.ColorCode, v.ItemDim1Code, b.Barcode
FROM dbo.prItemVariant v
LEFT JOIN dbo.prItemBarcode b
       ON b.ItemTypeCode = v.ItemTypeCode AND b.ItemCode = v.ItemCode AND b.ColorCode = v.ColorCode
      AND b.ItemDim1Code = v.ItemDim1Code AND b.ItemDim2Code = v.ItemDim2Code AND b.ItemDim3Code = v.ItemDim3Code
WHERE v.ItemTypeCode = 1;
```

Bir varyantın birden çok barkodu da olabilir. Miktar topluyorsanız barkodu önce tek satıra indirin ([örnek](raporlar/02-kullanilabilir-stok.sql)).

## 2. Ad tablosunda dili yazmamak

`cdItemDesc`, `cdCurrAccDesc`, `cdWarehouseDesc` gibi tablolarda her dil ayrı satırdır. `LangCode = 'TR'` koşulunu `WHERE` içine değil birleştirmeye yazın; yoksa Türkçe adı girilmemiş kayıtlar sonuçtan düşer.

```sql
SELECT i.ItemCode, d.ItemDescription
FROM dbo.cdItem i
LEFT JOIN dbo.cdItemDesc d ON d.ItemTypeCode = i.ItemTypeCode AND d.ItemCode = i.ItemCode AND d.LangCode = 'TR'
WHERE i.ItemTypeCode = 1;
```

## 3. Cari hesabı yalnızca koduyla bağlamak

Aynı kod hem tedarikçide hem müşteride bulunabilir. `CurrAccTypeCode` ve `CurrAccCode` alanlarını birlikte kullanın.

## 4. İadeyi iki kez düşmek ya da hiç düşmemek

Satış ve iade faturaları aynı tablodadır, `IsReturn` ayırır. İade satırlarında miktar eksi yazılmış olabilir. Önce kendi verinize bakın:

```sql
SELECT h.IsReturn, COUNT(*) AS SATIR, MIN(l.Qty1) AS EN_AZ, MAX(l.Qty1) AS EN_COK
FROM dbo.trInvoiceHeader h
JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
GROUP BY h.IsReturn;
```

İkisinde de doğru çalışan yol, mutlak değeri alıp işareti `IsReturn` alanından vermektir: `CASE WHEN h.IsReturn = 1 THEN -ABS(l.Qty1) ELSE ABS(l.Qty1) END`.

## 5. Süreci (`ProcessCode`) seçmemek

`trInvoiceHeader` satış, alış ve masraf faturalarını birlikte tutar; `trOrderHeader` ve `trShipmentHeader` da böyledir. Koşulsuz toplam, satışla alışı karıştırır. Kodlar [ayrı sayfadadır](tablolar.md#süreç-kodları-processcode).

## 6. `Qty1 * Price` çarpımını ciro sanmak

Bu çarpım iskontoları içermez ve farklı para birimlerini karıştırır. Net tutar için `AllInvoices` görünümündeki `Doc_NetAmount` alanını kullanın ([örnek](raporlar/09-net-ciro.sql)).

## 7. Para birimlerini karıştırmak

`Doc_NetAmount` belgenin para birimindedir. Para birimine göre gruplamadan toplarsanız lira ile dolar aynı sayıda birleşir. Aynı tutarın yerel para karşılığı `Loc_NetAmount` * alanındadır; ikisini birbiriyle toplamayın.

```sql
SELECT h.DocCurrencyCode, SUM(ABS(a.Doc_NetAmount)) AS TOPLAM
FROM dbo.trInvoiceHeader h
JOIN dbo.AllInvoices a ON a.InvoiceHeaderID = h.InvoiceHeaderID
WHERE h.IsReturn = 0 AND h.ProcessCode = 'WS'
GROUP BY h.DocCurrencyCode;
```

## 8. Stoku tarih aralığıyla hesaplamak

`trStock` bakiye değil hareket tutar. Stok, en baştan istenen güne kadarki bütün hareketlerin toplamıdır. Başlangıç tarihi koyarsanız yalnızca o dönemin net hareketini bulursunuz.

## 9. Boş değeri `NULL` sanmak

Kullanılmayan kodlar çoğunlukla boş metin, boş tarihler `1900-01-01` olarak durur. `ColorCode IS NULL` yerine `ColorCode = ''`, tarih için `> '1900-01-01'` yazın.

## 10. Tablolara elle yazmak

`INSERT` ve `UPDATE` ile fiş oluşturmayın. Nebim bekleyen miktarları (`stOrder` gibi), stok hareketlerini ve numara sayaçlarını birlikte günceller. Kayıt için Nebim'in Integrator servisini kullanın. Rapor için de yalnızca okuma yetkisi olan bir SQL kullanıcısı açtırın.

## 11. Yoldaki transferi satılabilir stok saymak

Mağazaya transferde mal, gönderen depodan irsaliyeyle çıkar; alan depoya ancak onaylanınca girer. Arada hiçbir deponun stoğunda görünmez. Toplam stok eksik çıkıyorsa [onay bekleyen transferlere](raporlar/08-onay-bekleyen-transferler.sql), onaydan sonra fark varsa [transfer farklarına](raporlar/13-transfer-farklari.sql) bakın.
