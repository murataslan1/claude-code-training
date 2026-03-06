# Görev Dağılımı — Eğitim Üreticisi

Bu tablo, hangi ajanın hangi dosyayı ürettiğini ve hangi evrede çalıştığını gösterir.

---

## Evre-Ajan Matrisi

| Dosya | Sorumlu Ajan | Evre | Bağımlılık |
|-------|-------------|------|-----------|
| `plan/mufredat.md` | Müfredat Tasarımcısı | 1 | Yok |
| `modül-giris/README.md` | Müfredat Tasarımcısı | 1 | Yok |
| `icerik/01-*.md` | İçerik Yazarı | 2 | Evre 1 |
| `icerik/02-*.md` | İçerik Yazarı | 2 | Evre 1 |
| `icerik/05-*.md` | İçerik Yazarı | 2 | Evre 1 |
| `icerik/03-*.md` | Teknik Eğitmen | 2 | Evre 1 |
| `icerik/04-*.md` | Teknik Eğitmen | 2 | Evre 1 |
| `projeler/proje-1/README.md` | Teknik Eğitmen | 2 | Evre 1 |
| `projeler/proje-2/README.md` | Teknik Eğitmen | 2 | Evre 1 |
| `sinavlar/ara-sinav.md` | Değerlendirme Uzmanı | 3 | Evre 2 |
| `sinavlar/final-degerlendirme.md` | Değerlendirme Uzmanı | 3 | Evre 2 |
| `sinavlar/cevap-anahtari.md` | Değerlendirme Uzmanı | 3 | Evre 2 |
| `kalite-raporu.md` | Orchestrator | 4 | Evre 3 |

---

## Paralel Güvenlik Analizi

Evre 2'deki iki ajan neden güvenle paralel çalışabilir?

| Kontrol | Durum |
|---------|-------|
| Aynı dosyaya yazıyorlar mı? | ❌ Hayır — dosyalar ayrı |
| Birbirinin çıktısına ihtiyaçları var mı? | ❌ Hayır — her ikisi de sadece Evre 1'e bağımlı |
| Aynı dizine yazıyorlar mı? | ⚠️ Evet (icerik/) ama farklı dosyalar |
| Çakışma riski? | ❌ Yok — dosya adları önceden belirlenmiş |

---

## Bağımlılık Diyagramı

```
Kullanıcı
    │
    ▼
[Evre 1] Müfredat Tasarımcısı
    │ mufredat.md hazır
    │
    ├─────────────────┐
    ▼                 ▼
[Evre 2]           [Evre 2]
İçerik Yazarı   Teknik Eğitmen
(icerik/01,02,05)  (icerik/03,04
                    projeler/)
    │                 │
    └────────┬────────┘
             │ Her ikisi tamamlandı
             ▼
       [Evre 3]
  Değerlendirme Uzmanı
    (sinavlar/)
             │
             ▼
       [Evre 4]
    Kalite Denetimi
    (orchestrator)
```

---

## Çakışma Önleme Kuralları

1. Her ajan yalnızca kendisine atanan dosyalara yazar
2. Evre 2'deki ajanlar `icerik/` dizininde farklı dosyaları alır
3. Orchestrator dizin yapısını ajanlardan ÖNCE oluşturur
4. Çıktı dosya adları script'te sabit — ajan dinamik ad üretemez

---

## Zaman Çizelgesi (Tahmini)

```
t=0          t=2dk         t=7dk         t=12dk        t=15dk
│            │             │             │              │
▼            ▼             ▼             ▼              ▼
Başlat    Evre 1 bitti  Evre 2 bitti  Evre 3 bitti  Tamamlandı
          Ajan 1 ✓       Ajan 2 ✓      Ajan 4 ✓
                         Ajan 3 ✓
```

Toplam süre ≈ 12-18 dakika (konu karmaşıklığına bağlı)

Tek ajan ile tahmin: ~35-50 dakika (sıralı)
Agent Teams kazanımı: ~2.5-3× hız
