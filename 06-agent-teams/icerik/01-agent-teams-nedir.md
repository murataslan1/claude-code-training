# 01 — Agent Teams Nedir?

## Giriş

Tek bir Claude oturumu güçlüdür. Dosyaları okur, kod yazar, komut çalıştırır. Ama bazı görevler **aynı anda birden fazla uzmana** ihtiyaç duyar. Agent Teams bu boşluğu doldurur.

---

## Temel Kavramlar

### Tek Oturum (Single Agent)

```
Kullanıcı ──► Claude
                │
                ├── Dosya okur
                ├── Kod yazar
                ├── Test çalıştırır
                └── Raporlar
```

Tek oturumda Claude her şeyi **sırayla** yapar. Bir iş bitmeden diğeri başlamaz. Context window dolduğunda dikkat dağılır.

### Agent Teams (Orchestrator + Sub-agents)

```
Kullanıcı ──► Orchestrator
                    │
        ┌──────────┼──────────┐
        ▼          ▼          ▼
   Ajan A      Ajan B      Ajan C
  (güvenlik) (performans) (belge)
        │          │          │
        └──────────┼──────────┘
                   ▼
              Orchestrator
              (birleştirir)
                   │
                   ▼
              Kullanıcı
```

Her ajan **uzman**, **odaklı** ve **bağımsız** çalışır. Orchestrator koordine eder ve sonuçları birleştirir.

---

## Orchestrator vs Sub-agent

| Özellik | Orchestrator | Sub-agent |
|---------|-------------|-----------|
| **Rolü** | Koordinatör, plan yapıcı | Uzman uygulayıcı |
| **Görevi** | Görevleri böler, dağıtır, birleştirir | Tek bir alana odaklanır |
| **Context** | Tüm sistemi bilir | Yalnızca kendi alanını bilir |
| **Çıktısı** | Birleşik sonuç | Alan-spesifik bulgu/artefakt |
| **CLAUDE.md** | Sistem mimarisini tanımlar | Kendi uzmanlığını tanımlar |
| **Permission** | `--dangerously-skip-permissions` kullanır | Sub-agent olarak çağrılır |

---

## Tek Oturum ile Karşılaştırma

### Ne Zaman Tek Oturum Yeterli?

- [ ] Görev tek bir dosya veya alan içinde
- [ ] Adımlar sıralı olmalı, paralel çalışmak anlamsız
- [ ] Sonuçlar birbirini etkilemiyor
- [ ] 30 dk'dan az sürecek iş

### Ne Zaman Agent Teams Gerekli?

- [ ] Farklı uzmanlıklar aynı anda çalışmalı (güvenlik + performans + belge)
- [ ] Büyük codebase analizi — context window sığmaz
- [ ] Birbirinden bağımsız N adet çıktı üretilecek
- [ ] Paralel çalışma 2×, 3× hız sağlar
- [ ] Her ajanın farklı CLAUDE.md kurallarına ihtiyacı var

---

## Somut Örnek: Kod Review

### Tek Oturum Yaklaşımı

```bash
claude "src/ klasöründeki tüm dosyaları güvenlik,
        performans ve belge açısından incele ve raporla"
```

**Sorunlar:**
- Claude sırayla her dosyayı inceler → yavaş
- Güvenlik + performans + belge aynı zihinsel frameworkte → odak kayması
- Büyük projede context window dolabilir

### Agent Teams Yaklaşımı

```bash
# Aynı anda 3 ajan çalışır
claude --dangerously-skip-permissions \
  "güvenlik ajanı ol, yalnızca src/auth/ ve src/api/ incelemeni iste" &

claude --dangerously-skip-permissions \
  "performans ajanı ol, yalnızca src/db/ ve src/cache/ incelemeni iste" &

claude --dangerously-skip-permissions \
  "belge ajanı ol, tüm public API'lerin docstring'ini kontrol et" &

wait
# Orchestrator sonuçları birleştirir
```

**Avantajlar:**
- 3× hız (paralel çalışma)
- Her ajan kendi alanında uzman
- Küçük context → daha doğru analiz

---

## Claude Code'da Sub-agent Başlatma

Claude Code, başka bir Claude oturumunu programatik olarak başlatabilir:

```bash
# Orchestrator script içinde sub-agent çağrısı
claude --dangerously-skip-permissions \
  --print \
  "$(cat ajan-gorev.md)" \
  > ajan-cikti.md &
```

- `--print` → etkileşimli değil, çıktıyı stdout'a yaz
- `&` → arka planda çalıştır (paralel için)
- `wait` → tüm arka plan işlerini bekle
- Çıktı dosyaya yazılır, orchestrator sonra okur

---

## Kontrol Listesi

Bu bölümü tamamlamadan bir sonrakine geçmeyin:

- [ ] Orchestrator ile sub-agent arasındaki farkı kendi cümlelerinizle açıklayabiliyorum
- [ ] Tek oturumun yetersiz kaldığı en az 2 senaryo sayabiliyorum
- [ ] `--print` ve `&` flag'lerinin ne işe yaradığını biliyorum
- [ ] Agent Teams'i kullanan bir senaryo hayal edebildim

---

## Tartışma Soruları

1. Mevcut iş akışlarınızda hangi görev Agent Teams'den en çok fayda görür? Neden?
2. Orchestrator'ın context'i büyük tutması bir dezavantaj mıdır? Nasıl yönetirsiniz?
3. Sub-agent'lar birbirinin çıktısını görmeden çalışırsa ne tür koordinasyon sorunları çıkabilir?
4. Tek oturum yerine Agent Teams kullanmanın maliyeti (API çağrısı, süre) nasıl değerlendirilmeli?
