# Proje 2: Paralel Kod Denetimi

## Genel Bakış

Bu proje, **4 uzman ajanı paralel** çalıştırarak bir Python kod deposunu aynı anda denetler: güvenlik, stil, kapsam ve belge. Her ajan bağımsız çalışır; orchestrator sonunda raporları birleştirir.

> Bu proje, Modül 03 Senaryo 3'teki tek-ajan kod review'ının **Agent Teams versiyonudur.**

---

## Öğrenme Çıktıları

- [ ] 4 bağımsız analiz ajanını paralel çalıştırmak
- [ ] Her ajan için farklı CLAUDE.md yazmak
- [ ] Birleştirici ajan (5. ajan) ile sonuçları harmanlamamak
- [ ] Yanlış pozitif/negatif oranını tek-ajan ile karşılaştırmak

---

## Proje Yapısı

```
proje-2-kod-denetimi/
├── README.md                 ← Bu dosya
├── CLAUDE.md                 ← Orchestrator talimatları
└── baslangic-kodu/
    ├── orchestrator.sh        ← 4+1 ajan pipeline script
    └── test-deposu/
        ├── auth.py            ← Güvenlik açıkları içerir
        ├── data_processor.py  ← Performans sorunları içerir
        ├── utils.py           ← Stil/PEP8 ihlalleri içerir
        └── api_client.py      ← Eksik belge içerir
```

---

## Takım Yapısı

| Ajan | Uzmanlik | İncelediği | Çıktı |
|------|----------|-----------|-------|
| Güvenlik Ajanı | OWASP, injection, şifreleme | auth.py, api_client.py | guvenlik-rapor.md |
| Stil Ajanı | PEP8, isim kuralları, complexity | utils.py, tüm dosyalar | stil-rapor.md |
| Kapsam Ajanı | Test coverage, edge case | tüm .py dosyaları | kapsam-rapor.md |
| Belge Ajanı | Docstring, tip anotasyonu | tüm public fonksiyonlar | belge-rapor.md |
| **Birleştirici** | Çelişki çözümü, özet | 4 rapor | nihai-rapor.md |

---

## Kurulum

```bash
cd projeler/proje-2-kod-denetimi/baslangic-kodu
chmod +x orchestrator.sh

# Python gerekli (test deposu için)
python --version  # 3.x olmalı
```

---

## Nasıl Çalıştırılır

```bash
# Test deposunu denetle
./orchestrator.sh ./test-deposu

# Belirli bir dosyayı denetle
./orchestrator.sh ./test-deposu/auth.py
```

---

## Beklenen Çıktı

`denetim-raporlari/` dizininde:
- `guvenlik-rapor.md` — en az 3 güvenlik bulgusu
- `stil-rapor.md` — en az 5 PEP8 ihlali
- `kapsam-rapor.md` — test coverage boşlukları
- `belge-rapor.md` — eksik docstring listesi
- `nihai-rapor.md` — önceliklendirilmiş 10 maddelik eylem listesi

---

## Değerlendirme Rubriği (100 puan)

| Kriter | Puan | Açıklama |
|--------|------|----------|
| 4 ajan paralel çalıştı | 20 | `wait` ile senkronize edildi |
| Ajan kapsam sınırları | 20 | Hiçbir ajan başka ajanın dosyasına yazmadı |
| Güvenlik bulguları doğruluğu | 20 | En az 3 gerçek açık tespit edildi |
| Stil bulguları kapsamı | 15 | PEP8 ihlallerinin %80'i raporlandı |
| Nihai raporun tutarlılığı | 25 | Çelişki yok, öncelik açık |

---

## İleri Seviye Varyasyon

1. **Otomatik düzeltme:** Stil ajanını "raporla + otomatik düzelt" moduna al (dikkat: yazma izni gerekir)
2. **5. paralel ajan:** Bağımlılık güvenliği ajanı ekle — `requirements.txt` veya `pyproject.toml` kontrol eder
3. **Karşılaştırmalı test:** Aynı kodu tek ajan ile denetle, sonuçları karşılaştır
4. **CI entegrasyonu:** `orchestrator.sh`'ı GitHub Actions workflow'una ekle

---

## Tartışma Soruları

1. 4 ajan yerine 1 ajan tüm dosyaları inceleseydı, hangi sorunları daha iyi/kötü bulurdu?
2. Güvenlik ve stil ajanları çakışan bir bulgu raporlarsa (örn. güvensiz isim), birleştirici nasıl karar vermeli?
3. Bu pipeline'ın tek-ajan versiyonuna göre API maliyeti nasıl değişir? Bu fark kabul edilebilir mi?
4. Büyük bir codebase'de (1000+ dosya) bu pipeline nasıl ölçeklenir?
