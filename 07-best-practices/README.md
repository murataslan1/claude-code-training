# Modül 07: Best Practices & Özelleştirme

Bu modül, Claude Code'u **profesyonel düzeyde** yapılandırmayı ve optimize etmeyi öğretir. Özel komutlar, sub-agent'lar, skill'ler, settings hiyerarşisi ve MCP yapılandırması gibi ileri düzey konuları kapsar.

> **Kaynak:** Bu modül [shanraisshan/claude-code-best-practice](https://github.com/shanraisshan/claude-code-best-practice) reposundaki yaklaşımlar temel alınarak hazırlanmıştır.

---

## Ön Koşullar

Bu modüle başlamadan önce şunları tamamlamış olmalısınız:

- [ ] **Modül 01** — CLAUDE.md dosyası oluşturup kullandınız
- [ ] **Modül 02** — Permission modlarını anlıyorsunuz
- [ ] **Modül 03** — En az 2 pratik senaryoyu tamamladınız
- [ ] **Modül 04** — MCP, hooks ve agent modunu tanıyorsunuz

---

## Öğrenme Hedefleri

Bu modülü tamamladığınızda:

| Beceri | Ölçüt |
|--------|-------|
| CLAUDE.md bellek yönetimi | Katmanlı CLAUDE.md yapısı tasarlayabilmek |
| Özel komutlar | `.claude/commands/` ile slash komut oluşturabilmek |
| Skill tanımlama | `.claude/skills/` ile bilgi modülleri yazabilmek |
| Sub-agent tanımlama | `.claude/agents/` ile özelleştirilmiş ajanlar oluşturabilmek |
| Settings yönetimi | 5 katmanlı ayar hiyerarşisini yapılandırabilmek |
| MCP optimizasyonu | "Start lean" felsefesiyle minimal MCP yapılandırması kurabilmek |
| Orkestrasyon | Command → Agent → Skill pipeline'ı tasarlayabilmek |

---

## Modül Yapısı

```
07-best-practices/
├── README.md                          ← Bu dosya
├── 01-claude-md-hafiza-yonetimi.md    ← CLAUDE.md & bellek yönetimi
├── 02-komutlar-ve-skills.md           ← Özel komutlar & skill'ler
├── 03-ozel-ajanlar.md                 ← Sub-agent tanımlama
├── 04-ayarlar-ve-izinler.md           ← Settings hiyerarşisi & izinler
├── 05-mcp-en-iyi-uygulamalar.md       ← MCP server best practices
├── 06-orkestrasyon-ve-is-akisi.md     ← Orkestrasyon mimarisi & iş akışları
└── uygulamali-proje/
    └── README.md                      ← Kapanış projesi
```

---

## Önerilen Sıra

### Oturum 1 (~45 dk) — Temel Yapılandırma
1. `01-claude-md-hafiza-yonetimi.md` → Bellek yönetimi stratejileri
2. `02-komutlar-ve-skills.md` → Komut ve skill oluşturma

### Oturum 2 (~30 dk) — Agent & Ayarlar
3. `03-ozel-ajanlar.md` → Sub-agent tanımlama
4. `04-ayarlar-ve-izinler.md` → Settings ve izin yapılandırması

### Oturum 3 (~15 dk) — MCP & Orkestrasyon
5. `05-mcp-en-iyi-uygulamalar.md` → MCP optimizasyonu
6. `06-orkestrasyon-ve-is-akisi.md` → Tüm parçaların birleşmesi

### Kapanış Projesi (~30 dk)
7. `uygulamali-proje/` → Öğrenilenlerin uygulanması

**Toplam tahmini süre: ~120 dk** (2 saat, molalar hariç)

---

## Modülden Modüle Bağlantılar

- **← Modül 01:** CLAUDE.md temelleri burada derinleşiyor
- **← Modül 02:** Permission modları, settings hiyerarşisinde detaylanıyor
- **← Modül 04:** MCP ve hooks konuları burada best practice seviyesine çıkıyor
- **← Modül 06:** Agent Teams konsepti, özel sub-agent tanımlarıyla genişliyor
