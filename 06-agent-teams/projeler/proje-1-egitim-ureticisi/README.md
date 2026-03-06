# Proje 1: Eğitim Üreticisi (META Örnek)

## Genel Bakış

Bu proje, Agent Teams'i kullanarak **başka bir eğitim modülü üretmeyi** öğretir. Tam anlamıyla "meta" bir örnektir: bu modülün içeriği bizzat bu proje ile üretilmiştir.

> **Amaç:** Bir Agent Teams pipeline'ı kurarak, verilen bir konu için eksiksiz eğitim materyali üretin.

---

## Öğrenme Çıktıları

Bu projeyi tamamlayan katılımcı şunları yapabilecektir:

- [ ] 4 ajanı sıralı ve paralel evrelerde koordine etmek
- [ ] Her ajan için uzmanlaşmış CLAUDE.md yazmak
- [ ] Evreler arası veri bağımlılığını yönetmek
- [ ] Meta özyinelemeli (recursive) bir pipeline kurmak

---

## Proje Yapısı

```
proje-1-egitim-ureticisi/
├── README.md                 ← Bu dosya
├── CLAUDE.md                 ← Orchestrator talimatları
└── baslangic-kodu/
    ├── orchestrator.sh        ← Çalıştırılabilir pipeline script
    ├── ajan-tanimlari.md     ← 4 ajanın rol tanımları
    └── gorev-dagilimi.md     ← Evre yapısı ve görev atama tablosu
```

---

## Kurulum

```bash
cd projeler/proje-1-egitim-ureticisi/baslangic-kodu

# Script'i çalıştırılabilir yapın
chmod +x orchestrator.sh

# Gerekliler
# - ANTHROPIC_API_KEY ortam değişkeni ayarlı olmalı
# - claude CLI kurulu olmalı
```

---

## Nasıl Çalıştırılır

```bash
# Temel kullanım
./orchestrator.sh "Python Async Programlama"

# Çıktılar ./egitim-ciktisi/ dizinine yazılır
ls egitim-ciktisi/
```

---

## Pipeline Mimarisi

```
Kullanıcı: ./orchestrator.sh "Konu Adı"
                │
                ▼
         [EVRE 1 — Sıralı]
    Müfredat Tasarımcısı Ajanı
    → plan/mufredat.md
    → modül-giris/README.md
                │
                ├──────────────────────┐
                ▼                      ▼
         [EVRE 2 — Paralel]     [EVRE 2 — Paralel]
    İçerik Yazarı Ajanı      Teknik Eğitmen Ajanı
    → icerik/01, 02, 05      → icerik/03, 04
                                → projeler/
                │                      │
                └──────────┬───────────┘
                           ▼
                    [EVRE 3 — Sıralı]
               Değerlendirme Uzmanı Ajanı
               → sinavlar/ara-sinav.md
               → sinavlar/final.md
               → sinavlar/cevap-anahtari.md
                           │
                           ▼
                    [EVRE 4 — Sıralı]
                  Kalite Denetçisi
                → Ana README güncelleme
                → Tutarlılık kontrolü
```

---

## Beklenen Çıktı

Başarılı bir çalıştırma sonrası `egitim-ciktisi/` dizininde şunlar olmalı:

```
egitim-ciktisi/
├── plan/
│   └── mufredat.md
├── modül-giris/
│   └── README.md
├── icerik/
│   ├── 01-[konu]-nedir.md
│   ├── 02-temel-kavramlar.md
│   ├── 03-is-akisi.md
│   ├── 04-yapilandirma.md
│   └── 05-ornekler.md
├── projeler/
│   ├── proje-1/README.md
│   └── proje-2/README.md
└── sinavlar/
    ├── ara-sinav.md
    ├── final-degerlendirme.md
    └── cevap-anahtari.md
```

---

## Değerlendirme Rubriği (100 puan)

| Kriter | Puan | Açıklama |
|--------|------|----------|
| Pipeline çalıştı | 20 | `orchestrator.sh` hatasız tamamlandı |
| 4 evre doğru sırada | 20 | Evre bağımlılıkları korundu |
| Her ajan kendi kapsamında | 20 | Ajan sınır ihlali yok (başka dosyaya yazmadı) |
| Çıktı kalitesi | 25 | Üretilen eğitim materyali kullanılabilir |
| CLAUDE.md uyumu | 15 | Her ajan tanımlı kurallara uydu |

---

## İleri Seviye Varyasyon

Temel projeyi tamamladıktan sonra deneyebilirsiniz:

1. **5. ajan ekle:** İnternatif (interactivity) tasarımcısı — her içerik dosyasına quiz soruları ekler
2. **Çıktı doğrulama:** Kalite denetçisi ajanına "üretilen içerik en az 500 kelime olmalı" kriteri ekle
3. **Döngüsel kalite:** Denetçi ajanı yetersiz bulursa, ilgili ajanı yeniden çalıştır (max 2 yineleme)

---

## Tartışma Soruları

1. Bu projeyi (eğitim üreticisini) tek bir Claude oturumunda yapabilir miydiniz? Hangi sorunlarla karşılaşırdınız?
2. Evre 1 olmadan Evre 2'yi başlatırsanız ne olur? Deneyin.
3. 4. ajan (Kalite Denetçisi) olmadan çıktı kalitesi nasıl etkilenir?
4. Bu pipeline'ı gerçek organizasyonunuza uyarlamak için hangi ajanları değiştirirdiniz?
