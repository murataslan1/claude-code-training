# Senaryo 1: Web Sitesi Prototipi

## Görev Tanımı

Bir marka rehberi verildiğinde, Claude Code'u kullanarak tek sayfalık bir web sitesi prototipi oluşturun.

Bu senaryo şunu gösterir: Claude Code sadece kod yazmakla kalmaz — bir belgeyi okuyup yorumlayabilir, görsel kararlar alabilir ve çalışır bir çıktı üretebilir.

## Ön Koşul

`marka-rehberi.md` dosyası bu klasörde hazır. Onu Claude'a okutacaksınız.

## Adımlar

### 1. Proje klasörüne gidin
```bash
cd 03-pratik-senaryolar/senaryo-1-web-prototipi
```

### 2. Claude'u başlatın
```bash
claude
```

### 3. Bu promptu verin (değiştirmeden yapıştırın):

```
marka-rehberi.md dosyasını oku. Ardından bu marka rehberini esas alarak
tek bir index.html dosyası oluştur. Dosya şunları içermeli:

- Marka renklerini kullanan bir header (logo metni + nav)
- Ürünü tanıtan bir hero bölümü (başlık, alt başlık, CTA butonu)
- 3 özelliği gösteren bir features bölümü
- Basit bir footer

Sadece HTML ve inline CSS kullan, harici kütüphane ekleme.
Dosyayı bu klasöre yaz: beklenen-cikti/ogrenci-cikti.html
```

### 4. Çıktıyı inceleyin

```bash
open beklenen-cikti/ogrenci-cikti.html
```

Tarayıcıda açın ve `beklenen-cikti/index.html` (referans çıktı) ile karşılaştırın.

## Değerlendirme Kriterleri

| Kriter | Puan |
|--------|------|
| Marka renkleri doğru kullanılmış | 20 |
| Hero bölümü mevcut ve mantıklı | 20 |
| 3 özellik gösteriliyor | 20 |
| Sayfa tarayıcıda açılıyor (hata yok) | 20 |
| Genel görsel uyum marka rehberiyle eşleşiyor | 20 |

## Tartışma Soruları

1. Claude marka rehberindeki hangi bilgileri kullandı, hangilerini yok saydı?
2. Promptunuzu nasıl değiştirirseniz daha iyi bir sonuç alırsınız?
3. Aynı görevi `--dangerously-skip-permissions` ile verseydiniz ne değişirdi?

## İleri Seviye Varyasyon

Temel görevi tamamladıktan sonra deneyin:

```
Oluşturduğun HTML sayfasına mobil uyumluluk ekle.
768px altında nav linkleri hamburger menüye dönüşsün.
Harici JS kütüphanesi kullanma.
```
