# CLAUDE.md & Bellek Yönetimi Best Practices

CLAUDE.md, Claude Code'un en güçlü özelleştirme aracıdır. Anthropic ekibinin kendi deyişiyle, **"tek başına en etkili iyileştirme"** CLAUDE.md dosyasının doğru yapılandırılmasıdır. Bu bölümde CLAUDE.md'yi profesyonel seviyede kullanmayı öğreneceksiniz.

---

## 1. CLAUDE.md Neden Bu Kadar Önemli?

Claude Code her oturumda CLAUDE.md dosyasını otomatik okur. Bu dosyada yazdığınız her şey Claude'un **proje bilgisi** haline gelir. İyi yapılandırılmış bir CLAUDE.md:

- Claude'un doğru kararlar vermesini sağlar
- Tekrar eden talimatlardan kurtarır
- Ekip genelinde tutarlılık oluşturur
- Proje bağlamını koruyan bir "hafıza" işlevi görür

---

## 2. Ancestor ve Descendant Loading

CLAUDE.md dosyaları iki farklı mekanizmayla yüklenir:

### Ancestor Loading (Yukarı Yükleme)

Claude Code, çalıştırıldığı dizinden **yukarı doğru** tüm üst dizinlerdeki CLAUDE.md dosyalarını otomatik yükler.

```
/proje/                 ← CLAUDE.md (✅ yüklenir — ancestor)
├── frontend/           ← CLAUDE.md (✅ yüklenir — ancestor)
│   └── components/     ← 📍 Claude burada çalışıyor
└── backend/            ← CLAUDE.md (❌ yüklenmez — sibling)
```

**Kural:** Üst dizinler **her zaman** oturum başında yüklenir.

### Descendant Loading (Aşağı Yükleme — Lazy)

Alt dizinlerdeki CLAUDE.md dosyaları **sadece Claude o dizindeki dosyalara eriştiğinde** yüklenir.

```
/proje/                 ← CLAUDE.md (✅ hemen yüklenir)
├── frontend/           ← CLAUDE.md (⏳ Claude buradaki dosyaları açarsa yüklenir)
├── backend/            ← CLAUDE.md (⏳ Claude buradaki dosyaları açarsa yüklenir)
└── docs/               ← CLAUDE.md (⏳ Claude buradaki dosyaları açarsa yüklenir)
```

**Kural:** Alt dizinler **ihtiyaç duyulduğunda** (lazy) yüklenir.

### Sibling Kuralı

Kardeş dizinlerdeki CLAUDE.md dosyaları **hiçbir zaman** birbirini etkilemez. `frontend/CLAUDE.md` ve `backend/CLAUDE.md` birbirinden bağımsızdır.

---

## 3. Boyut ve Organizasyon Kuralları

### 150 Satır Kuralı

CLAUDE.md dosyasını **150 satırın altında** tutun (ideal: ~60 satır). Uzun CLAUDE.md dosyaları Claude'un talimatları tutarlı takip etme oranını düşürür.

### Taşma Durumunda: Topic Dosyaları

CLAUDE.md çok uzun olursa, konuları ayrı dosyalara bölün ve CLAUDE.md'den referans verin:

```markdown
# CLAUDE.md (root — kısa tutulmuş)

## Genel Kurallar
- TypeScript kullan, JavaScript değil
- Her commit mesajı İngilizce olacak
- Test kapsamı %80 altına düşmeyecek

## Detaylı Rehberler
- Kodlama standartları: docs/coding-standards.md'ye bak
- API tasarım kuralları: docs/api-guidelines.md'ye bak
- Test yazım kuralları: docs/testing-guide.md'ye bak
```

### Dosya Yerleşim Stratejisi

| Konum | İçerik | Örnek |
|-------|--------|-------|
| Root `CLAUDE.md` | Proje geneli kurallar, teknoloji kararları | "TypeScript kullan", "pnpm tercih et" |
| `frontend/CLAUDE.md` | Frontend'e özel kurallar | "React 19 kullan", "Tailwind class sırası" |
| `backend/CLAUDE.md` | Backend'e özel kurallar | "Express middleware sırası", "DB migration kuralları" |
| `CLAUDE.local.md` | Kişisel tercihler (git-ignored) | "Vim keybindings kullan", "Türkçe yorum yaz" |

---

## 4. CLAUDE.md vs Agent Memory

Claude Code'da birden fazla bellek sistemi vardır:

| Sistem | Kim Yazar | Kim Okur | Kapsam |
|--------|-----------|----------|--------|
| `CLAUDE.md` | Siz (manuel) | Ana Claude + tüm agent'lar | Proje |
| Auto-memory | Ana Claude (otomatik) | Sadece ana Claude | Proje başına, kullanıcı başına |
| `/memory` komutu | Siz (editör ile) | Sadece ana Claude | Proje başına, kullanıcı başına |
| Agent memory | Agent kendisi | Sadece o agent | Yapılandırılabilir |

### Agent Memory Scope'ları

Agent'lar için üç bellek kapsamı tanımlanabilir:

| Scope | Konum | Paylaşılır mı? | Versiyon kontrolü |
|-------|-------|-----------------|-------------------|
| `user` | `~/.claude/agent-memory/<name>/` | Hayır | Hayır |
| `project` | `.claude/agent-memory/<name>/` | Evet | Evet |
| `local` | `.claude/agent-memory-local/<name>/` | Hayır | Hayır |

Agent memory'de ilk 200 satır (`MEMORY.md`) agent'ın sistem prompt'una enjekte edilir. Taşma durumunda agent, topic dosyalarına böler.

---

## 5. Context Yönetimi

### `/compact` Kullanımı

Claude Code'un context penceresi dolmaya başladığında performans düşer. **Context'in yaklaşık %50'sine ulaştığınızda** `/compact` komutunu kullanın:

```
/compact
```

Bu komut, konuşma geçmişini özetleyerek context'i serbest bırakır.

### Otomatik Compact Ayarı

`settings.json` ile otomatik compact eşiğini ayarlayabilirsiniz:

```json
{
  "env": {
    "CLAUDE_AUTOCOMPACT_PCT_OVERRIDE": "80"
  }
}
```

Bu ayar, context %80'e ulaştığında otomatik compact yapılmasını sağlar.

---

## 6. Etkili CLAUDE.md Yazma İpuçları

### Yapılması Gerekenler

- **Kısa ve net kurallar yazın:** "TypeScript kullan" > "Mümkünse TypeScript kullanmayı tercih et"
- **Önceliklendirin:** En önemli kuralları başa koyun
- **Somut örnekler verin:** "Commit formatı: `feat: açıklama`"
- **Yasakları açıkça belirtin:** "production branch'e doğrudan push yapma"

### Kaçınılması Gerekenler

- Çok uzun açıklamalar (150 satır sınırını aşma)
- Belirsiz ifadeler ("genel olarak iyi kod yaz")
- Çelişkili kurallar
- Güncelliğini yitirmiş bilgiler

### Örnek: İyi Yapılandırılmış CLAUDE.md

```markdown
# Proje: E-Ticaret API

## Teknoloji
- Runtime: Node.js 20 + TypeScript 5.4
- Framework: Express.js
- DB: PostgreSQL + Prisma ORM
- Test: Vitest

## Kurallar
- Her endpoint için input validation (zod)
- Hata yanıtları RFC 7807 formatında
- DB migration'lar Prisma ile
- Commit formatı: conventional commits (feat/fix/chore)

## Yasaklar
- console.log ile debug yapma — logger kullan
- any tipini kullanma
- Raw SQL sorgusu yazma — Prisma kullan
- .env dosyasını commit'leme

## Komutlar
- Test: pnpm test
- Lint: pnpm lint
- Build: pnpm build
- Migration: pnpm prisma migrate dev
```

---

## Uygulama: Katmanlı CLAUDE.md Tasarımı

Aşağıdaki monorepo yapısı için katmanlı CLAUDE.md dosyaları tasarlayın:

```
my-saas/
├── CLAUDE.md           ← Root: genel kurallar
├── apps/
│   ├── web/
│   │   └── CLAUDE.md   ← Frontend kuralları
│   └── api/
│       └── CLAUDE.md   ← Backend kuralları
├── packages/
│   └── shared/
│       └── CLAUDE.md   ← Paylaşılan kütüphane kuralları
└── CLAUDE.local.md     ← Kişisel tercihler (git-ignored)
```

**Görev:**
1. Root `CLAUDE.md` — proje geneli 10 kural yazın
2. `apps/web/CLAUDE.md` — React/Next.js'e özel 5 kural yazın
3. `apps/api/CLAUDE.md` — API'ye özel 5 kural yazın
4. `CLAUDE.local.md` — kişisel 3 tercih yazın

**Kontrol Listesi:**
- [ ] Her dosya 50 satırın altında
- [ ] Dosyalar arasında çelişki yok
- [ ] Root dosyada teknoloji kararları var
- [ ] Local dosya `.gitignore`'a eklenmiş
