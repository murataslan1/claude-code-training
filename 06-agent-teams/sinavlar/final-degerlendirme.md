# Final Değerlendirme — Modül 06: Agent Teams

**Toplam Puan:** 100
**Süre:** 90 dakika
**Format:** Pratik proje + sözlü değerlendirme

---

## Görev Tanımı

Sizi bir teknoloji şirketine danışman olarak atandınız. Şirket, yazarlarına verilen teknik konular için 4 farklı çıktı üretmek istiyor:

1. Blog yazısı (genel kamu)
2. Teknik makale (yazılımcılar)
3. Yönetici özeti (C-level)
4. Sosyal medya başlık seti (pazarlama)

Şu an bu 4 çıktı tek bir Claude oturumunda sırayla üretiliyor. Göreviniz bu iş akışını Agent Teams ile yeniden tasarlamak ve çalışan bir prototype sunmak.

---

## Teslim Edilecekler

### 1. Mimari Belgesi (20 puan)
`mimari.md` dosyası oluşturun. İçermesi gerekenler:
- Takım üyelerinin listesi (isim, arketip, sorumluluk)
- Hangi görevler paralel, hangisi sıralı (bağımlılık haritası)
- Her ajanın çıktı dosyası

### 2. CLAUDE.md Dosyaları (25 puan)
Her ajan için ayrı CLAUDE.md yazın (5 bölüm standardı):
- Orchestrator CLAUDE.md
- En az 2 ajan CLAUDE.md (kendi seçiminiz)

### 3. Çalışan Orchestrator Script (35 puan)
`orchestrator.sh` dosyası:
- Girdi: konu başlığı
- En az 3 ajan paralel çalışmalı
- `wait` ile senkronizasyon
- Hata yönetimi (başarısız ajan durumu)
- Çıktılar ayrı dosyalara yazılmalı

### 4. Örnek Çalıştırma Çıktısı (20 puan)
Script'i gerçekten çalıştırın:
- Konu: "Yapay Zeka ve Yazılım Geliştirme"
- Çıktı dosyalarını kaydedin
- Konsol çıktısının ekran görüntüsünü veya log'unu ekleyin

---

## Değerlendirme Rubriği

### 1. Mimari Belgesi (20 puan)

| Kriter | 5 | 3 | 1 |
|--------|---|---|---|
| Ajan rolleri net ve çakışmasız | Tümü net, kapsam kesin | Çoğu net, küçük örtüşme | Belirsiz veya örtüşen roller |
| Bağımlılık haritası doğru | Tüm bağımlılıklar doğru | 1-2 bağımlılık eksik/yanlış | Harita yok veya yanlış |
| Çıktı dosyaları belgelenmiş | Her ajan için tam liste | Kısmi liste | Belgeleme yok |
| Paralel/sıralı karar gerekçeli | Her karar açıklanmış | Çoğu açıklanmış | Gerekçe yok |

### 2. CLAUDE.md Dosyaları (25 puan)

| Kriter | Puan |
|--------|------|
| Her CLAUDE.md 5 bölümü içeriyor | 10 |
| Kısıtlamalar bölümü çakışmayı önlüyor | 8 |
| Çıktı formatı birleştirici için yeterince net | 7 |

### 3. Çalışan Orchestrator Script (35 puan)

| Kriter | Puan |
|--------|------|
| Script hatasız çalışıyor (`set -e` ile) | 10 |
| En az 3 ajan gerçekten paralel (`&` + `wait`) | 10 |
| Ajanlar ayrı dosyalara yazıyor (çakışma yok) | 8 |
| Hata durumu yönetiliyor | 7 |

### 4. Örnek Çalıştırma Çıktısı (20 puan)

| Kriter | Puan |
|--------|------|
| Script gerçekten çalıştırıldı (log kanıtı var) | 8 |
| 4 çıktı dosyası üretildi | 7 |
| Çıktı kalitesi kabul edilebilir | 5 |

---

## Geçme Kriteri

Toplam 60 puan ve üzeri geçer. Orchestrator script'in en az bir kez hatasız çalışması zorunludur.

---

## Sözlü Değerlendirme Soruları (Eğitmen için)

Eğitmen, teslimatı inceledikten sonra şu sorulardan 2-3 tanesini sorabilir:

1. Mimari tasarımınızda en zor karar neydi? Neden?
2. Eğer bir ajan tutarsız sonuç üretirse ne yaparsınız?
3. Bu pipeline'ı 10× ölçeklendirmeniz gerekse ne değişir?
4. Tek ajan alternatifiyle karşılaştırınca maliyet/fayda analizi nasıl?
5. CLAUDE.md'deki hangi kısıtlama en kritik? Neden?

---

## Teslim Formatı

```
final-proje/
├── mimari.md
├── CLAUDE-orchestrator.md
├── CLAUDE-ajan-1.md          (isim serbest)
├── CLAUDE-ajan-2.md          (isim serbest)
├── orchestrator.sh
└── ornek-cikti/
    ├── blog-yazisi.md
    ├── teknik-makale.md
    ├── yonetici-ozeti.md
    ├── sosyal-medya.md
    └── konsol-log.txt
```
