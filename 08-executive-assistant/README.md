# Modül 08: Executive Assistant — Claude Code ile Kişisel Asistan Kurulumu

Bu modül, Claude Code'u **kişisel yönetici asistanı / ikinci beyin** olarak yapılandırmayı öğretir. 3 aşamalı bir süreçle klasör yapısı, bağlam dosyaları, kurallar ve CLAUDE.md oluşturularak Claude Code tam bir asistan haline getirilir.

> **Kaynak:** Bu modülde kullanılan initialize prompt'u `initialize-prompt.md` dosyasında bulabilirsiniz.

---

## Ön Koşullar

Bu modüle başlamadan önce şunları tamamlamış olmalısınız:

- [ ] **Modül 01** — CLAUDE.md dosyası oluşturup kullandınız
- [ ] **Modül 02** — Permission modlarını anlıyorsunuz
- [ ] **Modül 04** — MCP, hooks ve agent modunu tanıyorsunuz
- [ ] **Modül 07** — Best practices ve skill/agent yapısını biliyorsunuz

---

## Öğrenme Hedefleri

Bu modülü tamamladığınızda:

| Beceri | Ölçüt |
|--------|-------|
| Executive Assistant kurulumu | Claude Code'u kişisel asistan olarak yapılandırabilmek |
| Bağlam dosyaları yönetimi | `context/` klasörüyle kişisel ve iş bilgilerini organize edebilmek |
| Onboarding süreci tasarımı | Kullanıcı bilgisi toplamak için aşamalı soru-cevap akışı kurabilmek |
| Karar kaydı tutma | Append-only decision log ile kararları izleyebilmek |
| Skill backlog oluşturma | Tekrarlayan iş akışlarını skill adayı olarak belirleyebilmek |
| Session summary kullanımı | Oturum kapanış şablonlarıyla bilgi sürekliliği sağlayabilmek |

---

## Modül Yapısı

```
08-executive-assistant/
├── README.md                    ← Bu dosya
├── initialize-prompt.md         ← Executive Assistant kurulum prompt'u
├── kavramlar.md                 ← Temel kavramlar ve mimari açıklama
└── uygulama.md                  ← Adım adım uygulama rehberi
```

---

## Kavramlar

### "İkinci Beyin" Nedir?

Claude Code'u kişisel asistan olarak yapılandırdığınızda şu bileşenler bir arada çalışır:

```
CLAUDE.md (Ana beyin dosyası)
├── context/           → Kim olduğunuz, ne yaptığınız, öncelikleriniz
├── .claude/rules/     → İletişim ve çalışma kuralları
├── .claude/skills/    → Tekrarlayan iş akışları (zamanla eklenir)
├── decisions/log.md   → Kararların kaydı (append-only)
├── templates/         → Oturum özeti ve diğer şablonlar
├── projects/          → Aktif projeler
├── references/        → SOP'lar ve örnek çıktılar
└── archives/          → Tamamlanan/eskiyen materyaller
```

### 3 Aşamalı Kurulum Süreci

| Aşama | Ne Yapılır | Açıklama |
|-------|-----------|----------|
| **Phase 1** | Klasör yapısı oluşturma | Git repo, iskelet dosyalar, şablonlar |
| **Phase 2** | Onboarding soruları | 6 bölümlük mülakat (birer birer sorulur) |
| **Phase 3** | Dosyaları doldurma | Cevaplara göre tüm bağlam ve kural dosyaları |

### Onboarding Bölümleri

1. **Hakkınızda** — İsim, rol, zaman dilimi, ana öncelik
2. **İş/Şirket** — Ürünler, gelir kaynakları, araçlar, MCP bağlantıları
3. **Ekip** — Ekip yapısı, kilit kişiler, iletişim kanalları
4. **Öncelikler ve Hedefler** — Odak alanları, deadlinelar, çeyreklik hedefler
5. **İletişim Tercihleri** — Format, ton, yazım kuralları
6. **Yardım İstenen Alanlar** — Tekrarlayan görevler, otomasyon fırsatları

---

## Uygulama Rehberi

### Adım 1: Hazırlık

Yeni bir klasör oluşturun ve Claude Code'u başlatın:

```bash
mkdir my-assistant && cd my-assistant
claude
```

### Adım 2: Initialize Prompt'u Çalıştırma

`initialize-prompt.md` dosyasındaki prompt'u Claude Code'a verin. Bu prompt Claude'a şunları yaptırır:

1. **Klasör yapısını oluşturur** — Git repo, tüm dizinler ve şablon dosyalar
2. **Size sorular sorar** — 6 bölüm, her bölüm tek tek
3. **Dosyaları doldurur** — Cevaplarınıza göre tüm yapılandırma

> **Önemli:** Prompt'u olduğu gibi kopyalayıp yapıştırın. Claude her aşamayı sırayla tamamlayacak.

### Adım 3: Onboarding Sorularını Cevaplayın

Claude size bölüm bölüm sorular soracak. Her bölümü cevaplayın:

- **Atlamak isterseniz:** "Skip" veya "Bunu sonra dolduracağım" deyin
- **Detay vermek istemezseniz:** Kısa cevaplar yeterli, Claude eksikleri placeholder ile dolduracak

### Adım 4: Sonuçları İnceleyin

Claude tüm dosyaları oluşturduktan sonra şunları gösterecek:

1. Oluşturulan dosya ve klasörlerin ağaç görünümü
2. Her dosyanın tek satırlık özeti
3. "Skills to Build" backlog listesi
4. Bakım rehberi (maintenance cheat sheet)

### Adım 5: Doğrulama

Kurulum sonrası kontrol edin:

```bash
# Dosya yapısını görün
tree -a --dirsfirst

# CLAUDE.md'nin 150 satırdan kısa olduğunu doğrulayın
wc -l CLAUDE.md

# Git commit yapıldığını kontrol edin
git log --oneline
```

---

## Bakım Rehberi

Kurulumdan sonra asistanınızı güncel tutmak için:

| Sıklık | Eylem |
|--------|-------|
| **Haftalık** | Gerek yok — auto-memory günlük öğrenmeleri halleder |
| **Aylık** | `context/current-priorities.md` dosyasına göz atın, odağınız değiştiyse güncelleyin |
| **Çeyreklik** | `context/goals.md` dosyasını yeni hedeflerle güncelleyin |
| **Gerektiğinde** | `decisions/log.md`'ye karar ekleyin, referans dosyaları ekleyin, yeni skill oluşturun |

> **İpucu:** Claude'a "Bunu hatırla: her zaman X'i tercih ederim" derseniz, bu bilgiyi tüm gelecek konuşmalarda kullanacaktır.

---

## Alıştırma

1. `initialize-prompt.md` dosyasını okuyun ve 3 aşamayı anlayın
2. Yeni bir klasörde prompt'u çalıştırın ve tüm onboarding sürecini tamamlayın
3. Oluşan dosya yapısını inceleyin — hangi dosya ne işe yarıyor?
4. `CLAUDE.md` dosyasını açın ve `@` import'larının nasıl çalıştığını gözlemleyin
5. Decision log'a test bir karar ekleyin
6. Skill backlog listesinden bir tanesini skill olarak oluşturmayı deneyin (Modül 07'deki bilgilerle)

## Kontrol Listesi

- [ ] Initialize prompt'u çalıştırdım ve tüm dosyalar oluştu
- [ ] Onboarding sorularını cevapladım
- [ ] `CLAUDE.md` dosyasının yapısını inceledim
- [ ] `context/` klasöründeki dosyaların içeriğini doğruladım
- [ ] Decision log'un nasıl çalıştığını anladım
- [ ] Bakım rehberini not aldım
- [ ] En az 1 skill oluşturmayı denedim (opsiyonel)

---

## Modülden Modüle Bağlantılar

- **← Modül 01:** CLAUDE.md temelleri, burada tam bir asistan yapılandırmasına dönüşüyor
- **← Modül 04:** MCP bağlantıları, asistanın araçlarla entegrasyonunu sağlıyor
- **← Modül 07:** Skill ve agent yapıları, asistanın yeteneklerini genişletiyor
- **→ Sonraki adım:** Backlog'daki skill'leri oluşturarak asistanınızı geliştirin
