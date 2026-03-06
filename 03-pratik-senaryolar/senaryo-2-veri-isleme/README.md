# Senaryo 2: Veri İşleme

## Görev Tanımı

Ham veri dosyaları verildiğinde, Claude Code'u kullanarak verileri analiz edin ve özet bir CSV raporu oluşturun.

Bu senaryo şunu gösterir: Claude Code dosyaları okuyabilir, veriyi anlayabilir ve Python/bash gibi araçlar kullanmadan bile dönüştürme gerçekleştirebilir — ya da gerekirse küçük bir script yazıp çalıştırabilir.

## Veri Dosyaları

- `ham-veriler/makbuzlar.csv` — Çeşitli kategorilerde harcama kayıtları
- `ham-veriler/faturalar.txt` — Serbest metin formatında fatura notları

## Adımlar

### 1. Bu klasöre gidin
```bash
cd 03-pratik-senaryolar/senaryo-2-veri-isleme
```

### 2. Claude'u başlatın
```bash
claude
```

### 3. Bu promptu verin:

```
ham-veriler/ klasöründeki iki dosyayı oku: makbuzlar.csv ve faturalar.txt

Görevin:
1. İki dosyadaki tüm harcamaları birleştir
2. Kategoriye göre grupla ve topla
3. Sonucu beklenen-cikti/ogrenci-ozet.csv dosyasına yaz

CSV formatı şöyle olsun:
kategori, toplam_tutar, islem_sayisi, ortalama_tutar

Tutarlar TL cinsinden, virgülden sonra 2 basamak.
Kategorileri toplam tutara göre büyükten küçüğe sırala.
```

### 4. Çıktıyı doğrulayın

```bash
cat beklenen-cikti/ogrenci-ozet.csv
```

`beklenen-cikti/ozet.csv` ile karşılaştırın.

## Değerlendirme Kriterleri

| Kriter | Puan |
|--------|------|
| Her iki dosyayı da okudu ve birleştirdi | 25 |
| Kategoriler doğru gruplandı | 25 |
| Toplam tutarlar matematiksel olarak doğru | 25 |
| CSV formatı belirtildiği gibi | 15 |
| Sıralama büyükten küçüğe | 10 |

## Tartışma Soruları

1. Claude bu görevi nasıl çözdü? Bir Python scripti mi yazdı, yoksa doğrudan mı hesapladı?
2. `faturalar.txt` formatı belirsizdi — Claude hangi kararları aldı?
3. Çıktıda beklemediğiniz bir şey var mı? Neden olmuş olabilir?

## İleri Seviye Varyasyon

```
Şimdi ogrenci-ozet.csv'yi oku ve şunu yap:
- En yüksek harcama kategorisini belirle
- Bir sonraki ay için bütçe önerisi sun (toplam %10 azaltma hedefiyle)
- Öneriyi beklenen-cikti/butce-onerisi.md dosyasına markdown formatında yaz
```
