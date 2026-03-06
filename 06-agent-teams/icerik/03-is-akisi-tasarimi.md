# 03 — İş Akışı Tasarımı

## Giriş

Agent Teams'in gücü koordinasyondan gelir. Kötü tasarlanmış bir iş akışı, paralel çalışmanın avantajını yok eder veya veri tutarsızlığına yol açar. Bu bölümde, hangi görevlerin paralel, hangilerinin sıralı çalışması gerektiğine karar vermek için bir çerçeve öğrenirsiniz.

---

## Paralel vs Sıralı Karar Çerçevesi

### Temel Soru

> "Bu iki görev aynı anda başlayabilir mi?"

Yanıt "Evet" ise paralel. Yanıt "Hayır" ise sıralı.

### Karar Ağacı

```
Görev B, Görev A'nın çıktısına ihtiyaç duyuyor mu?
│
├── HAYIR ──► Aynı dosyaya mı yazıyorlar?
│             │
│             ├── HAYIR ──► PARALELEŞTİR ✓
│             └── EVET  ──► Yazma sırasını belirle (sıralı)
│
└── EVET  ──► SIRALI YAP (A bitmeden B başlamasın)
```

### Somut Örnekler

| Görev Çifti | Bağımlılık | Kararım |
|-------------|-----------|---------|
| Güvenlik analizi + Performans analizi | Yok, bağımsız | **Paralel** |
| İçerik yazımı + Sınav hazırlama | Evet (sınav içeriği referans alır) | **Sıralı** |
| 3 farklı kitle için belge üretimi | Yok, her biri bağımsız | **Paralel** |
| Kod analizi + Rapor birleştirme | Evet (birleştirme analizi bekler) | **Sıralı** |
| Test yazımı + Belge güncelleme | Yok (farklı dosyalar) | **Paralel** |

---

## İş Akışı Diyagramı: Standart 4-Evre Pattern

```
╔══════════════════════════════════════════════════════════╗
║                    ORCHESTRATOR                          ║
║  (Görevi alır, planı oluşturur, sonuçları birleştirir)  ║
╚══════════════════════════════════════════════════════════╝
                           │
                    ┌──────▼──────┐
                    │   EVRE 1   │  (Sıralı — temel hazırlık)
                    │  Ajan: A   │
                    └──────┬──────┘
                           │ A'nın çıktısı hazır
         ┌─────────────────┼─────────────────┐
         │                 │                 │
  ┌──────▼──────┐  ┌──────▼──────┐  ┌──────▼──────┐
  │   EVRE 2   │  │   EVRE 2   │  │   EVRE 2   │
  │  Ajan: B   │  │  Ajan: C   │  │  Ajan: D   │
  │ (paralel)  │  │ (paralel)  │  │ (paralel)  │
  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘
         │                 │                 │
         └─────────────────┼─────────────────┘
                           │ Tümü tamamlandı
                    ┌──────▼──────┐
                    │   EVRE 3   │  (Sıralı — birleştirme)
                    │ Ajan: E    │
                    └──────┬──────┘
                           │
                    ┌──────▼──────┐
                    │   SONUÇ    │
                    └─────────────┘
```

---

## Script Yapısı: Bash ile Evre Yönetimi

### Temel Pattern

```bash
#!/bin/bash
# orchestrator.sh

HEDEF=$1

echo "=== EVRE 1: Hazırlık ==="
claude --dangerously-skip-permissions --print \
  "$(cat evre1-talimat.md) Hedef: $HEDEF" \
  > evre1-cikti.md
echo "Evre 1 tamamlandı."

echo "=== EVRE 2: Paralel Analiz ==="
claude --dangerously-skip-permissions --print \
  "$(cat ajan-b-talimat.md) Bağlam: $(cat evre1-cikti.md)" \
  > ajan-b-cikti.md &

claude --dangerously-skip-permissions --print \
  "$(cat ajan-c-talimat.md) Bağlam: $(cat evre1-cikti.md)" \
  > ajan-c-cikti.md &

claude --dangerously-skip-permissions --print \
  "$(cat ajan-d-talimat.md) Bağlam: $(cat evre1-cikti.md)" \
  > ajan-d-cikti.md &

wait  # Tüm arka plan işlemlerini bekle
echo "Evre 2 tamamlandı."

echo "=== EVRE 3: Birleştirme ==="
claude --dangerously-skip-permissions --print \
  "Şu üç raporu birleştir:
   B Raporu: $(cat ajan-b-cikti.md)
   C Raporu: $(cat ajan-c-cikti.md)
   D Raporu: $(cat ajan-d-cikti.md)
   $(cat birlesim-talimat.md)" \
  > nihai-rapor.md

echo "Tamamlandı. Sonuç: nihai-rapor.md"
```

### Hata Yönetimi Ekleme

```bash
# Ajan başarısız olursa devam etme
claude --dangerously-skip-permissions --print \
  "$(cat ajan-b-talimat.md)" \
  > ajan-b-cikti.md
if [ $? -ne 0 ]; then
  echo "HATA: Ajan B başarısız oldu. İş akışı durdu."
  exit 1
fi
```

---

## Çakışan Yazma Sorunu ve Çözümleri

### Problem

```
Ajan B → proje-rapor.md'ye yazar
Ajan C → proje-rapor.md'ye yazar (aynı anda)
Sonuç: Bozuk dosya / veri kaybı
```

### Çözüm 1: Ajan-spesifik çıktı dosyaları

```bash
# Her ajana ayrı dosya ata
ajan-b-cikti.md
ajan-c-cikti.md
ajan-d-cikti.md
# Birleştirici ajan bunları okur → nihai-rapor.md'ye yazar
```

### Çözüm 2: Ayrı alt dizinler

```bash
mkdir -p ciktilar/ajan-b ciktilar/ajan-c ciktilar/ajan-d
# Her ajan kendi dizinine yazar
# Orchestrator birleştirir
```

### Çözüm 3: Timestamp ile benzersiz ad

```bash
ZAMAN=$(date +%Y%m%d-%H%M%S)
> ciktilar/ajan-b-$ZAMAN.md
```

---

## Bağımlılık Haritası Oluşturma

Büyük sistemlerde görevi başlamadan bağımlılık haritası çizin:

```
Görev Listesi:
A: Müfredat oluştur
B: İçerik yaz (A gerektiriyor)
C: Sınav hazırla (B gerektiriyor)
D: Teknik bölüm yaz (A gerektiriyor, B'den bağımsız)
E: Birleştir (B ve D gerektiriyor)
F: Son denetim (C ve E gerektiriyor)

Bağımlılık Haritası:
A → B → E → F
A → D → E → F
B → C → F
```

Bu harita, hangi görevlerin paralel çalışabileceğini açıkça gösterir:
- **B ve D** paralel çalışır (her ikisi de sadece A'ya bağlı)
- **E** B ve D'yi bekler
- **C** yalnızca B'yi bekler — E ile paralel çalışabilir

---

## Kontrol Listesi

- [ ] Paralel/sıralı karar ağacını kendi sözcüklerimle açıklayabilirim
- [ ] `wait` komutunun ne işe yaradığını biliyorum
- [ ] Çakışan yazma sorununu en az 2 yöntemle çözebiliyorum
- [ ] Verilen bir görev listesi için bağımlılık haritası çizebiliyorum
- [ ] Basit bir orchestrator.sh yazabiliyorum

---

## Tartışma Soruları

1. `wait` komutu olmadan paralel çalışma ne tür sorunlara yol açar? Test ederek görebilir misiniz?
2. Bağımlılık haritası hazırlamanın maliyeti nedir? Küçük projelerde buna değer mi?
3. Bir ajan beklediğinizden çok daha uzun sürerse ne yaparsınız?
4. Orchestrator'ın kendisi bir hata yapıp yanlış ajan atarsa ne olur? Bu riski nasıl azaltırsınız?
5. Script tabanlı orchestration yerine bir Python veya Node.js orchestrator'ın avantajları neler olur?
