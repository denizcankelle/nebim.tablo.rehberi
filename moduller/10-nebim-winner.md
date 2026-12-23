# Nebim Winner Modülü

[← Ana sayfa](../README.md) · 33 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`tbStok`](#tbstok) | Nebim Winner stok kartları; her renk ve beden ayrı karttır | 8 |
| [`tbRenk`](#tbrenk) | Nebim Winner renk tanımları * | 2 |
| [`tbStokBarkodu`](#tbstokbarkodu) | Nebim Winner stok barkodları * | 1 |
| [`tbStokFiyati`](#tbstokfiyati) | Nebim Winner stok fiyatları; her fiyat tipi ayrı satırdır | 3 |
| [`tbStokSinifi`](#tbstoksinifi) | Nebim Winner stok kartının sınıf bilgileri; stok başına tek satır * | 1 |
| [`tbStokSayim`](#tbstoksayim) | Nebim Winner stok sayım kayıtları * | 1 |
| [`tbStokMuhasebeEntegrasyon`](#tbstokmuhasebeentegrasyon) | Nebim Winner stokların mağaza bazında muhasebe hesapları | 3 |
| [`tbStokFisiMaster`](#tbstokfisimaster) | Nebim Winner stok fişi başlıkları * | 1 |
| [`tbStokFisiDetayi`](#tbstokfisidetayi) | Nebim Winner stok hareketleri: bütün giriş, çıkış, satış ve iade satırları | 19 |
| [`tbStokKurumBedeli`](#tbstokkurumbedeli) | Nebim Winner satırda kurumun karşıladığı indirimler * | 2 |
| [`tbFisTipi`](#tbfistipi) | Nebim Winner fiş tipi tanımları * | 1 |
| [`tbDepo`](#tbdepo) | Nebim Winner depo ve mağaza tanımları | 3 |
| [`tbDepoTipi`](#tbdepotipi) | Nebim Winner depo tipleri * | 1 |
| [`tbAlisveris`](#tbalisveris) | Nebim Winner mağaza satış ve iade fişleri | 18 |
| [`tbAlisverisSiparis`](#tbalisverissiparis) | Nebim Winner mağaza siparişleri | 3 |
| [`tbOdeme`](#tbodeme) | Nebim Winner mağaza satışlarının ödemeleri | 7 |
| [`tbOdemeSekli`](#tbodemesekli) | Nebim Winner ödeme şekilleri * | 2 |
| [`tbAVHediyeCeki`](#tbavhediyeceki) | Nebim Winner alışverişte verilen hediye çekleri * | 3 |
| [`tbKasiyer`](#tbkasiyer) | Nebim Winner kasiyerler * | 2 |
| [`tbSatici`](#tbsatici) | Nebim Winner satıcılar (satış elemanları) * | 1 |
| [`tbSaticiMagaza`](#tbsaticimagaza) | Nebim Winner satıcıların çalıştığı mağazalar * | 2 |
| [`tbMusteri`](#tbmusteri) | Nebim Winner perakende müşteri kartları * | 2 |
| [`tbFirma`](#tbfirma) | Nebim Winner firma (cari) kartları | 2 |
| [`tbFirmaHareketi`](#tbfirmahareketi) | Nebim Winner firma (cari) hareketleri | 12 |
| [`tbFirmaSinifi`](#tbfirmasinifi) | Nebim Winner firma kartının sınıf bilgileri * | 1 |
| [`tbFirmaYetkilisi`](#tbfirmayetkilisi) | Nebim Winner firmanın yetkili kişileri * | 1 |
| [`tbSiparis`](#tbsiparis) | Nebim Winner firma siparişleri * | 1 |
| [`tbNakitKasa`](#tbnakitkasa) | Nebim Winner nakit kasa hareketleri * | 1 |
| [`tbCekSenet`](#tbceksenet) | Nebim Winner çek ve senetler * | 1 |
| [`tbCekSenetBordro`](#tbceksenetbordro) | Nebim Winner çek ve senet bordroları * | 1 |
| [`tbHesapPlani`](#tbhesapplani) | Nebim Winner muhasebe hesap planı * | 3 |
| [`tbMuhasebeFisi`](#tbmuhasebefisi) | Nebim Winner muhasebe fişi satırları * | 6 |
| [`tbPersonel`](#tbpersonel) | Nebim Winner personel kartları * | 2 |

## tbStok

Nebim Winner stok kartları; her renk ve beden ayrı karttır

> Nebim Winner, V3 öncesi programdır; tabloları V3 veritabanında bulunmaz.

> Alan adının ilk harfleri tipi gösterir: `n` tam sayı, `s` metin, `l` tutar veya miktar, `dte` tarih, `b` evet/hayır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nStokID` | - |  | Stok kartının numarası |
| `sKodu` | - |  | Stok kodu |
| `sAciklama` | - |  | Stok adı |
| `sModel` | - |  | Model kodu * |
| `sRenk` | - |  | Renk kodu * |
| `sBirimCinsi1` | - |  | Birinci ölçü birimi * |
| `lAsgariMiktar` | - |  | En az stok miktarı * |
| `nStokTipi` | - |  | Stok tipi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sRenk` | [`tbRenk`](#tbrenk) | sRenk = sRenk |

## tbRenk

Nebim Winner renk tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sRenk` | - |  | Renk kodu * |
| `sRenkAdi` | - |  | Renk adı * |

## tbStokBarkodu

Nebim Winner stok barkodları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nStokID` | - |  | Stok kartının numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokFiyati

Nebim Winner stok fiyatları; her fiyat tipi ayrı satırdır

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nStokID` | - |  | Stok kartının numarası * |
| `sFiyatTipi` | - |  | Fiyat tipi * |
| `lFiyat` | - |  | Fiyat * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokSinifi

Nebim Winner stok kartının sınıf bilgileri; stok başına tek satır *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nStokID` | - |  | Stok kartının numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokSayim

Nebim Winner stok sayım kayıtları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nStokID` | - |  | Stok kartının numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokMuhasebeEntegrasyon

Nebim Winner stokların mağaza bazında muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nStokID` | - |  | Stok kartının numarası * |
| `sSubeMagaza` | - |  | Şube veya mağaza kodu |
| `dteKayitTarihi` | - |  | Kayıt tarihi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbStokFisiMaster

Nebim Winner stok fişi başlıkları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nFirmaID` | - |  | Firma (cari) kartının numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbStokFisiDetayi

Nebim Winner stok hareketleri: bütün giriş, çıkış, satış ve iade satırları

> Stok, `lGirisMiktar1` eksi `lCikisMiktar1` toplamıdır.

> Satış ve iade ayrımı `nGirisCikis` ile yapılır: 3 satış, 4 iade.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nStokID` | - |  | Stok kartının numarası |
| `nIslemID` | - |  | Satırın işlem numarası * |
| `nAlisverisID` | - |  | Alışverişin (satış fişinin) numarası * |
| `nFirmaID` | - |  | Firma (cari) kartının numarası * |
| `nMusteriID` | - |  | Müşteri kartının numarası * |
| `sDepo` | - |  | Depo (mağaza) kodu |
| `sFisTipi` | - |  | Fiş tipi kodu |
| `lFisNo` | - |  | Fiş numarası * |
| `dteFisTarihi` | - |  | Fiş tarihi |
| `dteIslemTarihi` | - |  | İşlem tarihi |
| `nGirisCikis` | - |  | Hareketin yönü (3 satış, 4 iade) |
| `bSatisMi` | - |  | Satış hareketi mi? * |
| `lGirisMiktar1` | - |  | Giren miktar |
| `lCikisMiktar1` | - |  | Çıkan miktar |
| `lCikisTutar` | - |  | Çıkış tutarı * |
| `lBrutFiyat` | - |  | Brüt birim fiyat * |
| `sSaticiRumuzu` | - |  | Satıcı kodu * |
| `sKasiyerRumuzu` | - |  | Kasiyer kodu * |
| `sAciklama` | - |  | Satır açıklaması * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |
| `nAlisverisID` | [`tbAlisveris`](#tbalisveris) | nAlisverisID = nAlisverisID |
| `sDepo` | [`tbDepo`](#tbdepo) | sDepo = sDepo |
| `nMusteriID` | [`tbMusteri`](#tbmusteri) | Müşteri kartının numarası |
| `sFisTipi` | [`tbFisTipi`](#tbfistipi) | sFisTipi = sFisTipi |
| `sSaticiRumuzu` | [`tbSatici`](#tbsatici) | sSaticiRumuzu = sSaticiRumuzu |
| `sKasiyerRumuzu` | [`tbKasiyer`](#tbkasiyer) | sKasiyerRumuzu = sKasiyerRumuzu |

## tbStokKurumBedeli

Nebim Winner satırda kurumun karşıladığı indirimler *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nIslemID` | - |  | Stok hareketinin işlem numarası * |
| `lIndirimTutari` | - |  | İndirim tutarı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nIslemID` | [`tbStokFisiDetayi`](#tbstokfisidetayi) | nIslemID = nIslemID |

## tbFisTipi

Nebim Winner fiş tipi tanımları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sFisTipi` | - |  | Fiş tipi kodu * |

## tbDepo

Nebim Winner depo ve mağaza tanımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sDepo` | - |  | Depo (mağaza) kodu |
| `sAciklama` | - |  | Depo adı |
| `sDepoTipi` | - |  | Depo tipi * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sDepoTipi` | [`tbDepoTipi`](#tbdepotipi) | sDepoTipi = sDepoTipi |

## tbDepoTipi

Nebim Winner depo tipleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sDepoTipi` | - |  | Depo tipi * |

## tbAlisveris

Nebim Winner mağaza satış ve iade fişleri

> İade satırlarının tutarı da artı yazılır; net ciro için `nGirisCikis` = 4 olanları çıkarın.

> `KPR` tipi fişler kapora kaydıdır, ciroya katılmaz.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nAlisverisID` | - |  | Alışverişin (satış fişinin) numarası |
| `sMagaza` | - |  | Mağaza kodu |
| `sFisTipi` | - |  | Fiş tipi kodu |
| `nGirisCikis` | - |  | Hareketin yönü (3 satış, 4 iade) |
| `dteFaturaTarihi` | - |  | Fatura tarihi |
| `lFaturaNo` | - |  | Fatura numarası * |
| `nMusteriID` | - |  | Müşteri kartının numarası * |
| `sKasiyerRumuzu` | - |  | Kasiyer kodu * |
| `lToplamMiktar` | - |  | Toplam miktar * |
| `lMalBedeli` | - |  | İskonto öncesi mal tutarı * |
| `lMalIskontoTutari` | - |  | Satır iskontoları toplamı * |
| `lDipIskontoTutari` | - |  | Fiş altı iskontosu * |
| `lNetTutar` | - |  | KDV dahil net tutar * |
| `lKdv1` | - |  | 1. KDV oranının tutarı * |
| `lKdv2` | - |  | 2. KDV oranının tutarı * |
| `lKdv3` | - |  | 3. KDV oranının tutarı * |
| `lKdv4` | - |  | 4. KDV oranının tutarı * |
| `lKdv5` | - |  | 5. KDV oranının tutarı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sMagaza` | [`tbDepo`](#tbdepo) | sMagaza = sDepo |
| `nMusteriID` | [`tbMusteri`](#tbmusteri) | Müşteri kartının numarası |
| `sFisTipi` | [`tbFisTipi`](#tbfistipi) | sFisTipi = sFisTipi |
| `sKasiyerRumuzu` | [`tbKasiyer`](#tbkasiyer) | sKasiyerRumuzu = sKasiyerRumuzu |

## tbAlisverisSiparis

Nebim Winner mağaza siparişleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nAlisverisID` | - |  | Alışverişin (satış fişinin) numarası * |
| `nStokID` | - |  | Stok kartının numarası * |
| `sSaticiRumuzu` | - |  | Satıcı kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nAlisverisID` | [`tbAlisveris`](#tbalisveris) | nAlisverisID = nAlisverisID |
| `nStokID` | [`tbStok`](#tbstok) | nStokID = nStokID |

## tbOdeme

Nebim Winner mağaza satışlarının ödemeleri

> `sKartNo` kart bilgisi içerebilir; raporlara eklemeyin.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nAlisverisID` | - |  | Alışverişin (satış fişinin) numarası |
| `sOdemeSekli` | - |  | Ödeme şekli * |
| `lOdemeTutar` | - |  | Ödenen tutar * |
| `dteOdemeTarihi` | - |  | Ödeme tarihi |
| `sMagaza` | - |  | Mağaza kodu * |
| `sKasiyerRumuzu` | - |  | Kasiyer kodu * |
| `sKartNo` | - |  | Kart veya hediye çeki numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nAlisverisID` | [`tbAlisveris`](#tbalisveris) | nAlisverisID = nAlisverisID |
| `sOdemeSekli` | [`tbOdemeSekli`](#tbodemesekli) | sOdemeSekli = sOdemeSekli |

## tbOdemeSekli

Nebim Winner ödeme şekilleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sOdemeSekli` | - |  | Ödeme şekli * |
| `nOdemeTipi` | - |  | Ödeme tipi (2 kredi kartı) * |

## tbAVHediyeCeki

Nebim Winner alışverişte verilen hediye çekleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nAlisverisID` | - |  | Alışverişin (satış fişinin) numarası * |
| `lTutar` | - |  | Çekin tutarı * |
| `sHediyeCekiSeriNo` | - |  | Çekin seri numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nAlisverisID` | [`tbAlisveris`](#tbalisveris) | nAlisverisID = nAlisverisID |

## tbKasiyer

Nebim Winner kasiyerler *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sKasiyerRumuzu` | - |  | Kasiyer kodu * |
| `sDepo` | - |  | Depo (mağaza) kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sDepo` | [`tbDepo`](#tbdepo) | sDepo = sDepo |

## tbSatici

Nebim Winner satıcılar (satış elemanları) *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sSaticiRumuzu` | - |  | Satıcı kodu * |

## tbSaticiMagaza

Nebim Winner satıcıların çalıştığı mağazalar *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sSaticiRumuzu` | - |  | Satıcı kodu * |
| `sMagaza` | - |  | Mağaza kodu * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `sSaticiRumuzu` | [`tbSatici`](#tbsatici) | sSaticiRumuzu = sSaticiRumuzu |

## tbMusteri

Nebim Winner perakende müşteri kartları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sEvIl` | - |  | Ev adresinin ili * |
| `sIsIl` | - |  | İş adresinin ili * |

## tbFirma

Nebim Winner firma (cari) kartları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nFirmaID` | - |  | Firma (cari) kartının numarası * |
| `sKodu` | - |  | Firma kodu |

## tbFirmaHareketi

Nebim Winner firma (cari) hareketleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nHareketID` | - |  | Hareketin numarası * |
| `nFirmaID` | - |  | Firma (cari) kartının numarası |
| `dteIslemTarihi` | - |  | İşlem tarihi * |
| `dteValorTarihi` | - |  | Vade (valör) tarihi * |
| `sCariIslem` | - |  | Cari işlem kodu * |
| `sEvrakNo` | - |  | Evrak numarası * |
| `sAciklama` | - |  | Açıklama * |
| `lMalHizmetTutari` | - |  | Mal veya hizmet tutarı * |
| `nKdvOrani` | - |  | KDV oranı * |
| `nIskontoYuzdesi` | - |  | İskonto yüzdesi * |
| `lBorcTutar` | - |  | Borç tutarı * |
| `lAlacakTutar` | - |  | Alacak tutarı * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbFirmaSinifi

Nebim Winner firma kartının sınıf bilgileri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nFirmaID` | - |  | Firma (cari) kartının numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbFirmaYetkilisi

Nebim Winner firmanın yetkili kişileri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nFirmaID` | - |  | Firma (cari) kartının numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbSiparis

Nebim Winner firma siparişleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nFirmaID` | - |  | Firma (cari) kartının numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbNakitKasa

Nebim Winner nakit kasa hareketleri *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nFirmaID` | - |  | Firma (cari) kartının numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbCekSenet

Nebim Winner çek ve senetler *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nVerenID` | - |  | Çeki veren firmanın numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nVerenID` | [`tbFirma`](#tbfirma) | nVerenID = nFirmaID |

## tbCekSenetBordro

Nebim Winner çek ve senet bordroları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nFirmaID` | - |  | Firma (cari) kartının numarası * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nFirmaID` | [`tbFirma`](#tbfirma) | nFirmaID = nFirmaID |

## tbHesapPlani

Nebim Winner muhasebe hesap planı *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nHesapID` | - |  | Hesabın numarası * |
| `sKodu` | - |  | Hesap kodu * |
| `sAciklama` | - |  | Hesap adı * |

## tbMuhasebeFisi

Nebim Winner muhasebe fişi satırları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `nHesapID` | - |  | Hesabın numarası * |
| `dteFisTarihi` | - |  | Fiş tarihi * |
| `lBorcTutar` | - |  | Borç tutarı * |
| `lAlacakTutar` | - |  | Alacak tutarı * |
| `lGirenMiktar` | - |  | Giren miktar * |
| `lCikanMiktar` | - |  | Çıkan miktar * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `nHesapID` | [`tbHesapPlani`](#tbhesapplani) | nHesapID = nHesapID |

## tbPersonel

Nebim Winner personel kartları *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `sAdi` | - |  | Ad * |
| `sSoyadi` | - |  | Soyad * |
