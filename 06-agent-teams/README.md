# Modül 06: Agent Teams

Bu modül, birden fazla Claude ajanını bir **takım** olarak koordine etmeyi öğretir. Tek bir Claude oturumunun sınırlarını aşarak paralel, uzmanlaşmış ve birbirini destekleyen ajan ekipleri kurarsınız.

> **Meta Not:** Bu modülün içeriği bizzat bir Agent Teams yaklaşımıyla üretilmiştir. Dört uzman ajan paralel ve sıralı evrelerde çalışarak bu materyalleri oluşturdu. Ayrıntılar için `proje-1-egitim-ureticisi/` dizinine bakın.

---

## Ön Koşullar

Bu modüle başlamadan önce şunları tamamlamış olmalısınız:

- [ ] **Modül 01** — CLAUDE.md dosyası yazıp kullanıyorsunuz
- [ ] **Modül 02** — `--dangerously-skip-permissions` ne zaman güvenli, biliyorsunuz
- [ ] **Modül 04, Bölüm 3-4** — Tek agent modunu ve paralel oturumları deneyimlediniz

---

## Modül Yapısı

```
06-agent-teams/
├── plan/
│   └── mufredat.md          ← Öğrenme hedefleri, süre, bağlantı haritası
├── icerik/
│   ├── 01-agent-teams-nedir.md
│   ├── 02-takim-rolleri.md
│   ├── 03-is-akisi-tasarimi.md
│   ├── 04-claude-md-agent.md
│   └── 05-gercek-dunya-ornekleri.md
├── projeler/
│   ├── proje-1-egitim-ureticisi/   ← META: bu modülü üretenin kendisi
│   ├── proje-2-kod-denetimi/       ← 4 paralel ajan ile kod analizi
│   └── proje-3-belge-fabrikasi/    ← 3 kitleye belge üretimi
└── sinavlar/
    ├── ara-sinav.md
    ├── final-degerlendirme.md
    └── cevap-anahtari.md
```

---

## Önerilen Sıra

### Oturum 1 (~60 dk) — Kavramsal Temel
1. `plan/mufredat.md` → Öğrenme hedeflerine göz atın
2. `icerik/01-agent-teams-nedir.md` → Orchestrator vs sub-agent
3. `icerik/02-takim-rolleri.md` → 5 ajan arketipi

### Oturum 2 (~75 dk) — Tasarım ve Yapılandırma
4. `icerik/03-is-akisi-tasarimi.md` → Paralel/sıralı kararlar
5. `icerik/04-claude-md-agent.md` → Ajan-spesifik CLAUDE.md yazımı
6. `projeler/proje-2-kod-denetimi/` → İlk pratik proje

### Oturum 3 (~50 dk) — İleri Uygulamalar
7. `icerik/05-gercek-dunya-ornekleri.md` → Vaka çalışmaları
8. `projeler/proje-3-belge-fabrikasi/` → Belge fabrikası projesi
9. `sinavlar/final-degerlendirme.md` → Final değerlendirme

---

## Hızlı Başlangıç

```bash
# Modül dizinine gidin
cd 06-agent-teams/projeler/proje-2-kod-denetimi/baslangic-kodu

# Orchestrator'ı çalıştırılabilir yapın
chmod +x orchestrator.sh

# Takımı başlatın
./orchestrator.sh "src/ klasörünü analiz et"
```

---

## Bu Modülde Öğrenecekleriniz

| Beceri | Ölçüt |
|--------|-------|
| Orchestrator tasarımı | 3 farklı ajan rolü tanımlamak |
| Paralel görev dağıtımı | Bağımsız görevleri eş zamanlı çalıştırmak |
| Ajan-spesifik CLAUDE.md | Her ajan için özelleştirilmiş talimat seti |
| İş akışı güvenliği | Çakışan yazma işlemlerini önlemek |
| Sistem entegrasyonu | Çıktıları birleştiren orchestrator script |

---

## Modülden Modüle Bağlantılar

- **← Modül 04:** Tek agent modunun multi-agent'a nasıl evrildiğini görün
- **← Modül 01:** Her ajan kendi CLAUDE.md'sine sahiptir — Modül 01 temel şablon
- **← Modül 02:** Orchestrator script `--dangerously-skip-permissions` kullanır — Modül 02 güvenlik sınırlarını çizer
