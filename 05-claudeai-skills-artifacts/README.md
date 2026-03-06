# Modül 05: Claude.ai Skills ve Artifacts

## Bu Modül Ne Anlatıyor?

Claude Code'un yanı sıra, Claude ekosisteminde farklı kullanım senaryolarına yönelik başka araçlar da bulunur. Bu modülde **Claude.ai web/team arayüzünün** iki güçlü özelliğini ele alıyoruz: **Skills** ve **Artifacts**.

---

## Claude.ai Nedir?

| | Claude Code | Claude.ai |
|---|---|---|
| **Arayüz** | Terminal (CLI) | Web tarayıcısı / Team arayüzü |
| **Dosya erişimi** | Yerel dosya sistemi, git | Yüklenen dosyalar, sohbet bağlamı |
| **Otomasyon** | Shell komutları, API, CI/CD | Manuel sohbet, ekip paylaşımı |
| **Hedef kullanıcı** | Geliştiriciler, teknik ekipler | Tüm ekip (teknik + non-teknik) |
| **Güç kaynağı** | Programatik kontrol | Tekrar eden görevler, şablonlar |

**Kısa kural:**
- Kodu değiştirmen, terminale erişmen, CI/CD'ye bağlaman gerekiyorsa → **Claude Code**
- Tekrar eden belge/rapor/şablon işleri, kod gerektirmeyen görevler → **Claude.ai**

---

## Skills

### Skills Nedir?

Skills, Claude.ai arayüzünde sık kullanılan görevleri otomatikleştiren **ZIP olarak yüklenen talimat paketleridir**. Bir kez yüklenince ekibinizin tamamı kullanabilir.

### Nasıl Çalışır?

```
skill-paketi.zip
├── SKILL.md          ← Ana talimatlar + tetikleyici kelimeler
├── sablon.md         ← Görev şablonları
└── ornekler/         ← Örnek girdiler ve çıktılar
```

**SKILL.md** dosyası şunları tanımlar:
- **Tetikleyici:** Kullanıcı ne yazdığında bu skill devreye girer? (ör. "takip e-postası yaz")
- **Talimatlar:** Claude ne yapacak, hangi formatı kullanacak?
- **Kısıtlamalar:** Ne yapmamalı?

### Gerçek Dünya Örneği: Satış Follow-Up Skill

```markdown
# SKILL.md — Satış Takip E-postası

**Tetikleyici:** "takip e-postası", "follow-up", "görüşme özeti"

**Görev:** Verilen görüşme notundan kişiselleştirilmiş bir takip e-postası yaz.

**Adımlar:**
1. Müşteri adı ve şirketini belirle
2. En önemli 2-3 pain point'i çıkar
3. Tartışılan çözümü özetle
4. Sonraki adımları listele
5. Aşağıdaki şablon formatını kullan: [şablon...]
```

### Token Tasarrufu

Skills olmadan her sohbette tüm bağlamı tekrar vermek gerekir:

```
❌ Skills olmadan:
"Sen bir satış asistanısın. Şirketimizin e-posta formatı şöyle:
[500 token talimat]... Şimdi bu görüşme notundan e-posta yaz."

✅ Skills ile:
"Takip e-postası yaz: [görüşme notu]"
```

**Sonuç:** Tekrar eden talimatlar için token kullanımında **%60–90 azalma**.

### Ne Zaman Skills Kullanmalı?

- Haftalık/günlük tekrar eden raporlar
- Standart müşteri iletişimleri
- Ekip genelinde tutarlı çıktı gerektiren şablonlar
- Non-teknik ekip üyelerinin kullanacağı akışlar

---

## Artifacts

### Artifacts Nedir?

Artifacts, Claude.ai sohbetinde üretilen ve **doğrudan tarayıcıda çalışan mini uygulamalardır**. Bağımsız bir URL üzerinden paylaşılabilirler.

### Artifact Türleri

| Tür | Açıklama | Örnek |
|-----|----------|-------|
| **React component** | Etkileşimli UI bileşeni | Form, dashboard |
| **HTML araç** | Saf HTML/JS uygulaması | Hesaplayıcı, analiz aracı |
| **SVG grafik** | Vektör görsel | Akış şeması, diyagram |
| **Markdown** | Biçimlendirilmiş belge | Rapor, şablon |

### Kullanım Senaryoları

**ROI Hesaplayıcı:**
```
"Müşterilerimiz için bir ROI hesaplayıcı oluştur.
Girdi: mevcut süreç maliyeti, beklenen tasarruf yüzdesi.
Çıktı: yıllık tasarruf, geri ödeme süresi.
Paylaşılabilir bir HTML aracı olsun."
```

**Müşteri Geri Bildirim Analizörü:**
```
"Girilen müşteri yorumlarını analiz edip kategorilere ayıran
(ürün/destek/fiyat) ve öncelik atayan bir HTML aracı yaz."
```

**Hiring Scorecard:**
```
"Mühendis mülakatları için değerlendirme formu oluştur.
5 kategori, 1-5 puan, otomatik toplam ve öneri."
```

### Artifacts vs Skills

| | Skills | Artifacts |
|---|---|---|
| **Ne üretir?** | Metin çıktısı (e-posta, rapor) | Çalışan uygulama |
| **Nasıl paylaşılır?** | Ekiple skill paketi paylaşılır | URL ile herkese açılır |
| **Tekrar kullanım** | Aynı skill farklı verilere uygulanır | Her seferinde yeni artifact üretilir |
| **Kod gerektirir mi?** | Hayır | Claude üretir, kullanıcı çalıştırır |

---

## Örnek Artifact

Bu modülün `artifact-ornegi/` klasöründe çalışan bir örnek bulunuyor:

**`geri-bildirim-analiz.html`** — Müşteri geri bildirimlerini kategorilere ayıran basit bir HTML aracı.

Dosyayı tarayıcıda açın ve deneyin:
1. Textarea'ya bir müşteri yorumu yapıştırın
2. "Analiz Et" butonuna tıklayın
3. Kategori ve öncelik etiketlerini görün

Bu, Claude.ai'de "Müşteri yorumlarını analiz eden bir HTML aracı yaz" promptuyla saniyeler içinde üretilebilecek türden bir artifact örneğidir.

---

## Özet

```
Görev türü                    → Hangi araç?
─────────────────────────────────────────────
Kodu değiştir, git kullan     → Claude Code
Terminal/shell komutları       → Claude Code
Tekrar eden belge şablonu      → Claude.ai Skills
Ekip geneli standart iletişim  → Claude.ai Skills
Paylaşılabilir interaktif araç → Claude.ai Artifacts
Tek seferlik hesaplama/analiz  → Claude.ai Artifacts
```

Detaylı karşılaştırma için: [`claude-code-vs-claudeai.md`](./claude-code-vs-claudeai.md)
