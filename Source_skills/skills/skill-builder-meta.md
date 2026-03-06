> 📌 Bu dosya iki dilde sunulmuştur. / This file is presented in two languages.

---

# 🇬🇧 English

---
name: skill-builder
description: Use when creating new skills, optimizing existing skills, or auditing skill quality. Guides skill development following Claude Code official best practices.
---

## What This Skill Does

Guides the creation and optimization of Claude Code skills using official best practices. Use this whenever:

- Building a new skill from scratch
- Optimizing or auditing an existing skill
- Deciding on advanced features (subagent execution, hooks, dynamic context, etc.)
- Troubleshooting a skill that isn't working correctly

For the complete technical reference on all frontmatter fields, advanced patterns, and troubleshooting, see [reference.md](reference.md).

## Quick Start: What Is a Skill?

A skill is a reusable set of instructions that tells Claude Code how to handle a specific task. Skills live in `.claude/skills/[skill-name]/SKILL.md` inside your project. When you type `/skill-name` or describe what you need in natural language, Claude loads the skill's instructions and follows them.

Think of skills as SOPs for Claude. Instead of re-explaining a workflow every conversation, you write it once and invoke it forever.

**How they work under the hood:**
- Your project's `CLAUDE.md` instructions are always loaded, every conversation
- Skill *descriptions* (from frontmatter) are always loaded so Claude knows what's available
- The full skill content only loads when the skill is actually invoked
- Once loaded, Claude follows the skill's instructions while still respecting your CLAUDE.md rules

---

## Mode 1: Build a New Skill

When building a new skill, run the **Discovery Interview** first. Do NOT start writing files until discovery is complete.

### Discovery Interview

Ask questions using AskUserQuestion, one round at a time. Each round covers one topic. Move to the next round only after the user answers. Keep going until you're 95% confident you understand the skill well enough to build it without further clarification.

**Round 1: Goal & Name**
*Why this matters: A clear goal prevents scope creep. The name becomes the `/slash-command`, so it needs to be memorable and specific.*

- What does this skill do? What problem does it solve or what workflow does it automate?
- What should we call it? (Suggest a name based on their answer -- lowercase, hyphens, max 64 chars)

**Round 2: Trigger**
*Why this matters: The `description` field is how Claude decides whether to load your skill. Bad trigger words mean Claude never uses it. Too broad means Claude fires it when you don't want it.*

- What would someone say to trigger this? (Get 2-3 natural language phrases)
- Should it be user-only (`/slash-command`), Claude-auto-invocable, or both?
- Does it accept arguments? If so, what? (e.g., a topic, a URL, a file path)

**Round 3: Step-by-Step Process**
*Why this matters: Claude follows instructions literally. Vague steps produce vague results. Specific steps produce consistent output every time.*

- Walk me through exactly what should happen from trigger to output. What's step 1? Step 2? Keep going.
- For each step: Does Claude do it directly, or delegate to a subagent/script?
- Does this need to be conversational (back-and-forth with the user) or is it a fire-and-forget task?

**Round 4: Inputs, Outputs & Dependencies**
*Why this matters: Skills that don't specify where to find inputs or where to put outputs produce inconsistent results. Nailing this down makes the skill reliable.*

- What inputs does the skill need? (Files, API responses, user arguments, live data)
- What does it produce? (Files, text output, structured data) Where do outputs go?
- Does it need external APIs, scripts, or tools? Which ones?
- Does it need reference files, style guides, templates, or examples?

**Round 5: Guardrails & Edge Cases**
*Why this matters: Skills without guardrails can produce unexpected behavior -- wrong outputs, unnecessary API costs, or actions you didn't intend.*

- What could go wrong? What are the common failure modes?
- What should this skill NOT do? Any hard boundaries?
- Are there cost concerns? (API calls, AI image generation, etc.)
- Any ordering or dependency constraints? (e.g., "must check X before doing Y")

**Round 6: Confirmation**
*Why this matters: Misunderstandings caught here save you from rebuilding the skill later.*

After all rounds, summarize your understanding back to the user in this format:

```
## Skill Summary: [name]

**Goal:** [one sentence]
**Trigger:** `/name` + [natural language phrases]
**Arguments:** [what it accepts, or "none"]

**Process:**
1. [step]
2. [step]
...

**Inputs:** [what it reads/needs]
**Outputs:** [what it produces + where]
**Dependencies:** [APIs, scripts, agents, reference files]
**Guardrails:** [what can go wrong, what to avoid]
```

Ask: "Does this capture it? Anything to add or change?" Only proceed to building once the user confirms.

**Skipping rounds:** If the user provides enough context upfront (e.g., they describe the full workflow in their first message), skip rounds that are already answered. Don't re-ask what you already know.

### Build Phase

Once discovery is complete, build the skill following these steps:

**Step 1: Choose the skill type**

- **Task skills** (most common) give step-by-step instructions for a specific action. Invoked with `/name` or natural language. Examples: generate a report, summarize a PR, deploy code.
- **Reference skills** add knowledge Claude applies to current work without performing an action. Examples: coding conventions, API patterns, style guides.

**Step 2: Configure frontmatter**

Set these fields based on what you learned in discovery:

- `name` -- Matches the directory name. Lowercase, hyphens, max 64 chars.
- `description` -- Written as: "Use when someone asks to [action], [action], or [action]." Include natural keywords from the trigger phrases.
- `disable-model-invocation: true` -- Set if the skill has side effects (file generation, API calls, costs money). Prevents Claude from auto-invoking.
- `argument-hint` -- Set if the skill accepts arguments. Shows in the `/` menu autocomplete.
- `context: fork` + `agent` -- Set if the skill is self-contained and doesn't need conversation history.
- `model` -- Set if a specific model capability is needed.
- `allowed-tools` -- Set if the skill should have restricted tool access.

Only set fields you actually need. Don't add frontmatter just because you can.

For the full field reference and invocation control matrix, see [reference.md](reference.md).

**Step 3: Write the skill content**

Structure task skills as:
1. **Context** -- Files to read, APIs to call, reference material to load
2. **Step-by-step workflow** -- Numbered steps. Each step tells Claude exactly what to do.
3. **Output format** -- What the result looks like. Include templates, file paths, structured formats.
4. **Notes** -- Edge cases, constraints, what to delegate, what NOT to do.

Content rules:
- Keep SKILL.md under 500 lines. Move detailed reference material to supporting files.
- Use `$ARGUMENTS` / `$N` for dynamic input from arguments.
- Use `!`command`` for dynamic context injection (preprocessing).
- Be specific about agent delegation -- include exact prompt text.
- Specify all file paths (inputs, outputs, scripts, references).

**Step 4: Add supporting files (if needed)**

If your skill needs detailed reference docs, examples, or scripts, add them alongside SKILL.md in the same directory. Reference them from SKILL.md so Claude knows they exist. Supporting files are NOT loaded automatically -- they load only when Claude needs them. See [reference.md](reference.md) for the full pattern.

**Step 5: Document in CLAUDE.md**

Your project's `CLAUDE.md` file is where Claude loads project-wide instructions every conversation. After creating a skill, add a brief entry so you (and your team) know what's available:

- Skill name and `/slash-command`
- Trigger phrases
- Brief description of what it does
- Output location (if it produces files)

This isn't required for the skill to work, but it keeps your project organized and helps Claude understand how skills fit into your broader workflow.

**Step 6: Test**

Test both invocation methods:

1. **Natural language** -- Say something matching the description. Does Claude load the skill?
   - If not, revise the `description` field to include the keywords you used
   - Try 2-3 different phrasings to verify it triggers reliably
2. **Direct invocation** -- Run `/skill-name` with test arguments
   - Verify `$ARGUMENTS` / `$N` are substituting correctly
   - Check that outputs go where expected
3. **Edge cases** -- Try invoking with missing arguments, unusual input, or empty input
4. **Character budget** -- If you have many skills, run `/context` to confirm your skill's description is being loaded. If it's not, your total descriptions may exceed the budget (see [reference.md](reference.md) for details).

If issues arise, see Troubleshooting in [reference.md](reference.md).

### Complete Example

Here's a minimal but complete skill you can use as a starting template:

**File:** `.claude/skills/meeting-notes/SKILL.md`

```yaml
---
name: meeting-notes
description: Use when someone asks to summarize meeting notes, recap a meeting, or format meeting minutes.
argument-hint: [topic or date]
---

## What This Skill Does

Takes raw meeting notes and produces a structured summary with action items.

## Steps

1. Ask the user to paste their raw meeting notes (or provide a file path).
2. Extract the following from the notes:
   - **Attendees** -- Who was in the meeting
   - **Key decisions** -- What was decided
   - **Action items** -- Who owes what, with deadlines if mentioned
   - **Open questions** -- Anything unresolved
3. Format the output using the template below.
4. If $ARGUMENTS is provided, use it as the meeting title. Otherwise, infer a title from the content.

## Output Template

# Meeting: [title]
**Date:** [date if mentioned, otherwise "Not specified"]
**Attendees:** [comma-separated list]

## Key Decisions
- [decision]

## Action Items
- [ ] [person]: [task] (due: [date or "TBD"])

## Open Questions
- [question]

## Notes

- Keep summaries concise. Don't add commentary or embellish.
- If notes are too vague to extract action items, flag that to the user instead of making them up.
```

---

## Mode 2: Audit an Existing Skill

Use this checklist to audit any existing skill. Read the skill file first before running through the checklist. Fix issues before marking the audit complete.

### Frontmatter Audit

- [ ] `name` matches the directory name
- [ ] `description` uses natural keywords someone would actually say when they need this skill
- [ ] `description` is specific enough to avoid false triggers but broad enough to catch real requests
- [ ] `disable-model-invocation: true` is set if the skill has side effects (generates files, calls APIs, sends messages, costs money)
- [ ] `argument-hint` is set if the skill accepts arguments via `/name`
- [ ] `allowed-tools` is set if the skill should NOT have access to all tools
- [ ] `context: fork` is used if the skill is self-contained and produces verbose output
- [ ] `model` is set only if a specific model capability is needed
- [ ] No unnecessary fields are set (don't add frontmatter just because you can)

### Content Audit

- [ ] Total SKILL.md is under 500 lines (detailed reference moved to supporting files)
- [ ] Clear step-by-step workflow with numbered steps (for task skills)
- [ ] Output format is specified with templates or examples
- [ ] All file paths and locations are documented
- [ ] Agent delegation instructions include the actual prompt text to send
- [ ] Notes section covers edge cases, constraints, and what NOT to do
- [ ] No vague instructions -- every step tells Claude exactly what to do
- [ ] String substitutions (`$ARGUMENTS`, `$N`) are used where the skill takes input

### Integration Audit

- [ ] Skill is documented in CLAUDE.md (recommended, not required)
- [ ] Supporting files (if any) are referenced from SKILL.md, not orphaned
- [ ] Scripts (if any) have correct file paths and are executable
- [ ] API keys (if any) are stored in environment variables, never hardcoded

### Quality Audit

- [ ] A beginner could follow the instructions without prior context
- [ ] Instructions are actionable, not abstract
- [ ] Delegates to subagents when appropriate to keep main context clean
- [ ] Doesn't duplicate information that lives elsewhere (CLAUDE.md, other skills)
- [ ] Output paths follow a predictable convention

### Optimization Opportunities

After running the audit, check [reference.md](reference.md) for advanced features that could improve the skill: `context: fork`, `allowed-tools`, dynamic context injection, hooks, and supporting files.

---

## Recommended Conventions

Adapt these to fit your project:

- Skills live in `.claude/skills/[skill-name]/SKILL.md`
- Output files go in a predictable location (e.g., `output/[skill-name]/`)
- API keys go in environment variables, never hardcoded in skill files
- Document all active skills in your project's CLAUDE.md
- Frontmatter `description` is written as: "Use when someone asks to [action], [action], or [action]."

## Important Notes

- Always read an existing skill before optimizing it. Never propose changes to a skill you haven't read.
- When building a new skill, check if a similar skill already exists that could be extended instead.
- For advanced patterns (subagent execution, hooks, permissions), see [reference.md](reference.md).

---

# 🇹🇷 Türkçe

---
name: skill-builder
description: Yeni skill'ler oluştururken, mevcut skill'leri optimize ederken veya skill kalitesini denetlerken kullanılır. Claude Code resmi en iyi uygulamalarını takip ederek skill geliştirmeye rehberlik eder.
---

## Bu Skill Ne Yapar

Claude Code resmi en iyi uygulamalarını kullanarak skill oluşturma ve optimizasyonuna rehberlik eder. Şu durumlarda kullanın:

- Sıfırdan yeni bir skill oluşturma
- Mevcut bir skill'i optimize etme veya denetleme
- Gelişmiş özellikler hakkında karar verme (alt ajan yürütme, hook'lar, dinamik bağlam vb.)
- Doğru çalışmayan bir skill'de sorun giderme

Tüm frontmatter alanları, gelişmiş kalıplar ve sorun giderme hakkında tam teknik referans için [reference.md](reference.md) dosyasına bakın.

## Hızlı Başlangıç: Skill Nedir?

Skill, Claude Code'a belirli bir görevi nasıl yerine getireceğini söyleyen yeniden kullanılabilir talimatlar kümesidir. Skill'ler projenizin içinde `.claude/skills/[skill-adı]/SKILL.md` konumunda bulunur. `/skill-adı` yazdığınızda veya ihtiyacınızı doğal dilde tanımladığınızda, Claude skill'in talimatlarını yükler ve izler.

Skill'leri Claude için SOP'lar (Standart Operasyon Prosedürleri) olarak düşünün. Her sohbette bir iş akışını yeniden açıklamak yerine, bir kez yazarsınız ve sonsuza dek çağırırsınız.

**Perde arkasında nasıl çalışırlar:**
- Projenizin `CLAUDE.md` talimatları her sohbette her zaman yüklenir
- Skill *açıklamaları* (frontmatter'dan) her zaman yüklenir, böylece Claude neyin mevcut olduğunu bilir
- Skill'in tam içeriği yalnızca skill gerçekten çağrıldığında yüklenir
- Yüklendikten sonra Claude, CLAUDE.md kurallarınıza saygı göstermeye devam ederken skill'in talimatlarını izler

---

## Mod 1: Yeni Bir Skill Oluştur

Yeni bir skill oluştururken, önce **Keşif Görüşmesi**'ni yapın. Keşif tamamlanana kadar dosya yazmaya BASLAMAYIN.

### Keşif Görüşmesi

AskUserQuestion kullanarak sorular sorun, her seferde bir tur. Her tur bir konuyu kapsar. Kullanıcı yanıtladıktan sonra bir sonraki tura geçin. Skill'i daha fazla açıklama olmadan oluşturmaya yetecek kadar iyi anladığınıza %95 güvenene kadar devam edin.

**Tur 1: Hedef ve İsim**
*Bunun önemi: Net bir hedef kapsam kaymasını önler. İsim `/eğik-çizgi-komutu` olur, bu nedenle akılda kalıcı ve spesifik olmalıdır.*

- Bu skill ne yapıyor? Hangi sorunu çözüyor veya hangi iş akışını otomatikleştiriyor?
- Adı ne olsun? (Yanıtlarına göre bir isim önerin -- küçük harf, tire, maksimum 64 karakter)

**Tur 2: Tetikleyici**
*Bunun önemi: `description` alanı, Claude'un skill'inizi yükleyip yüklemeyeceğine nasıl karar verdiğidir. Kötü tetikleyici kelimeler Claude'un asla kullanmayacağı anlamına gelir. Çok geniş ise Claude istemediğiniz zamanda tetikler.*

- Bunu tetiklemek için biri ne der? (2-3 doğal dil ifadesi alın)
- Yalnızca kullanıcı mı (`/eğik-çizgi-komutu`), Claude-otomatik-çağrılabilir mi, yoksa her ikisi mi olmalı?
- Argüman kabul ediyor mu? Ediyorsa ne? (örn. bir konu, bir URL, bir dosya yolu)

**Tur 3: Adım Adım Süreç**
*Bunun önemi: Claude talimatları birebir izler. Belirsiz adımlar belirsiz sonuçlar üretir. Spesifik adımlar her seferinde tutarlı çıktı üretir.*

- Tetiklemeden çıktıya kadar tam olarak ne olması gerektiğini anlatın. Adım 1 ne? Adım 2? Devam edin.
- Her adım için: Claude bunu doğrudan mı yapıyor, yoksa bir alt ajan/betiğe mi devrediyor?
- Bunun etkileşimli mi (kullanıcıyla karşılıklı) yoksa bir-at-ve-unut görevi mi olması gerekiyor?

**Tur 4: Girdiler, Çıktılar ve Bağımlılıklar**
*Bunun önemi: Girdilerin nerede bulunacağını veya çıktıların nereye konulacağını belirtmeyen skill'ler tutarsız sonuçlar üretir. Bunu netleştirmek skill'i güvenilir kılar.*

- Skill hangi girdilere ihtiyaç duyuyor? (Dosyalar, API yanıtları, kullanıcı argümanları, canlı veriler)
- Ne üretiyor? (Dosyalar, metin çıktısı, yapılandırılmış veriler) Çıktılar nereye gidiyor?
- Harici API'lere, betiklere veya araçlara ihtiyacı var mı? Hangilerine?
- Referans dosyalarına, stil kılavuzlarına, şablonlara veya örneklere ihtiyacı var mı?

**Tur 5: Korkuluklar ve Uç Durumlar**
*Bunun önemi: Korkuluksuz skill'ler beklenmedik davranışlar üretebilir -- yanlış çıktılar, gereksiz API maliyetleri veya niyet etmediğiniz eylemler.*

- Ne ters gidebilir? Yaygın hata modları nelerdir?
- Bu skill ne YAPMAMALI? Kesin sınırlar var mı?
- Maliyet endişeleri var mı? (API çağrıları, yapay zeka görüntü üretimi vb.)
- Sıralama veya bağımlılık kısıtlamaları var mı? (örn. "Y'yi yapmadan önce X'i kontrol etmeli")

**Tur 6: Onay**
*Bunun önemi: Burada yakalanan yanlış anlamalar, skill'i daha sonra yeniden oluşturmaktan kurtarır.*

Tüm turlardan sonra, anlayışınızı kullanıcıya şu formatta özetleyin:

```
## Skill Özeti: [isim]

**Hedef:** [bir cümle]
**Tetikleyici:** `/isim` + [doğal dil ifadeleri]
**Argümanlar:** [ne kabul ettiği veya "yok"]

**Süreç:**
1. [adım]
2. [adım]
...

**Girdiler:** [ne okuyor/neye ihtiyaç duyuyor]
**Çıktılar:** [ne üretiyor + nereye]
**Bağımlılıklar:** [API'ler, betikler, ajanlar, referans dosyaları]
**Korkuluklar:** [ne ters gidebilir, nelerden kaçınılmalı]
```

Sorun: "Bunu doğru yakaladım mı? Eklemek veya değiştirmek istediğiniz bir şey var mı?" Yalnızca kullanıcı onayladıktan sonra oluşturmaya geçin.

**Turları atlama:** Kullanıcı baştan yeterli bağlam sağlarsa (örn. ilk mesajlarında tam iş akışını tanımlarlarsa), zaten yanıtlanmış turları atlayın. Zaten bildiğinizi tekrar sormayın.

### Oluşturma Aşaması

Keşif tamamlandıktan sonra, şu adımları izleyerek skill'i oluşturun:

**Adım 1: Skill türünü seçin**

- **Görev skill'leri** (en yaygın) belirli bir eylem için adım adım talimatlar verir. `/isim` veya doğal dil ile çağrılır. Örnekler: rapor oluşturma, PR özetleme, kod dağıtma.
- **Referans skill'leri** Claude'un bir eylem gerçekleştirmeden mevcut çalışmaya uyguladığı bilgiyi ekler. Örnekler: kodlama kuralları, API kalıpları, stil kılavuzları.

**Adım 2: Frontmatter'ı yapılandırın**

Keşifte öğrendiklerinize göre bu alanları ayarlayın:

- `name` -- Dizin adıyla eşleşir. Küçük harf, tire, maksimum 64 karakter.
- `description` -- Şöyle yazılır: "Birisi [eylem], [eylem] veya [eylem] yapmak istediğinde kullanılır." Tetikleyici ifadelerden doğal anahtar kelimeler ekleyin.
- `disable-model-invocation: true` -- Skill'in yan etkileri varsa ayarlayın (dosya oluşturma, API çağrıları, para harcama). Claude'un otomatik çağırmasını önler.
- `argument-hint` -- Skill argüman kabul ediyorsa ayarlayın. `/` menü otomatik tamamlamada gösterilir.
- `context: fork` + `agent` -- Skill bağımsızsa ve sohbet geçmişine ihtiyaç duymuyorsa ayarlayın.
- `model` -- Belirli bir model yeteneği gerekiyorsa ayarlayın.
- `allowed-tools` -- Skill'in kısıtlı araç erişimine sahip olması gerekiyorsa ayarlayın.

Yalnızca gerçekten ihtiyaç duyduğunuz alanları ayarlayın. Yapabilirsiniz diye frontmatter eklemeyin.

Tam alan referansı ve çağırma kontrol matrisi için [reference.md](reference.md) dosyasına bakın.

**Adım 3: Skill içeriğini yazın**

Görev skill'lerini şu şekilde yapılandırın:
1. **Bağlam** -- Okunacak dosyalar, çağrılacak API'ler, yüklenecek referans materyali
2. **Adım adım iş akışı** -- Numaralı adımlar. Her adım Claude'a tam olarak ne yapacağını söyler.
3. **Çıktı formatı** -- Sonucun neye benzediği. Şablonlar, dosya yolları, yapılandırılmış formatlar ekleyin.
4. **Notlar** -- Uç durumlar, kısıtlamalar, neyin devredileceği, ne YAPILMAMASI gerektiği.

İçerik kuralları:
- SKILL.md'yi 500 satırın altında tutun. Ayrıntılı referans materyalini destekleyici dosyalara taşıyın.
- Argümanlardan dinamik girdi için `$ARGUMENTS` / `$N` kullanın.
- Dinamik bağlam enjeksiyonu (ön işleme) için `!`komut`` kullanın.
- Ajan devri konusunda spesifik olun -- tam prompt metnini ekleyin.
- Tüm dosya yollarını (girdiler, çıktılar, betikler, referanslar) belirtin.

**Adım 4: Destekleyici dosyalar ekleyin (gerekirse)**

Skill'iniz ayrıntılı referans belgeleri, örnekler veya betikler gerektiriyorsa, bunları SKILL.md'nin yanına aynı dizine ekleyin. Claude'un varlıklarını bilmesi için SKILL.md'den referans verin. Destekleyici dosyalar otomatik olarak YÜKLENMEZler -- yalnızca Claude ihtiyaç duyduğunda yüklenirler. Tam kalıp için [reference.md](reference.md) dosyasına bakın.

**Adım 5: CLAUDE.md'de belgeleyin**

Projenizin `CLAUDE.md` dosyası, Claude'un her sohbette proje genelindeki talimatları yüklediği yerdir. Bir skill oluşturduktan sonra, sizin (ve ekibinizin) neyin mevcut olduğunu bilmesi için kısa bir giriş ekleyin:

- Skill adı ve `/eğik-çizgi-komutu`
- Tetikleyici ifadeler
- Ne yaptığının kısa açıklaması
- Çıktı konumu (dosya üretiyorsa)

Bu skill'in çalışması için gerekli değildir, ancak projenizi düzenli tutar ve Claude'un skill'lerin daha geniş iş akışınıza nasıl uyduğunu anlamasına yardımcı olur.

**Adım 6: Test edin**

Her iki çağırma yöntemini de test edin:

1. **Doğal dil** -- Açıklamaya uyan bir şey söyleyin. Claude skill'i yüklüyor mu?
   - Yüklemiyorsa, kullandığınız anahtar kelimeleri eklemek için `description` alanını revize edin
   - Güvenilir şekilde tetiklendiğini doğrulamak için 2-3 farklı ifade deneyin
2. **Doğrudan çağırma** -- Test argümanlarıyla `/skill-adı` çalıştırın
   - `$ARGUMENTS` / `$N` değerlerinin doğru yerine geçtiğini doğrulayın
   - Çıktıların beklenen yere gittiğini kontrol edin
3. **Uç durumlar** -- Eksik argümanlar, alışılmadık girdi veya boş girdi ile çağırmayı deneyin
4. **Karakter bütçesi** -- Çok sayıda skill'iniz varsa, skill açıklamanızın yüklendiğini onaylamak için `/context` çalıştırın. Yüklenmiyorsa, toplam açıklamalarınız bütçeyi aşıyor olabilir (ayrıntılar için [reference.md](reference.md) dosyasına bakın).

Sorunlar ortaya çıkarsa, [reference.md](reference.md) içindeki Sorun Giderme bölümüne bakın.

### Tam Örnek

Başlangıç şablonu olarak kullanabileceğiniz minimal ama tam bir skill:

**Dosya:** `.claude/skills/meeting-notes/SKILL.md`

```yaml
---
name: meeting-notes
description: Birisi toplantı notlarını özetlemek, toplantıyı özetlemek veya toplantı tutanaklarını biçimlendirmek istediğinde kullanılır.
argument-hint: [konu veya tarih]
---

## Bu Skill Ne Yapar

Ham toplantı notlarını alır ve eylem maddeleri içeren yapılandırılmış bir özet üretir.

## Adımlar

1. Kullanıcıdan ham toplantı notlarını yapıştırmasını (veya bir dosya yolu sağlamasını) isteyin.
2. Notlardan şunları çıkarın:
   - **Katılımcılar** -- Toplantıda kimler vardı
   - **Önemli kararlar** -- Ne kararlaştırıldı
   - **Eylem maddeleri** -- Kim neyi borçlu, varsa son tarihlerle
   - **Açık sorular** -- Çözülmemiş herhangi bir şey
3. Aşağıdaki şablonu kullanarak çıktıyı biçimlendirin.
4. $ARGUMENTS sağlanmışsa, toplantı başlığı olarak kullanın. Aksi takdirde içerikten bir başlık çıkarın.

## Çıktı Şablonu

# Toplantı: [başlık]
**Tarih:** [belirtilmişse tarih, aksi halde "Belirtilmedi"]
**Katılımcılar:** [virgülle ayrılmış liste]

## Önemli Kararlar
- [karar]

## Eylem Maddeleri
- [ ] [kişi]: [görev] (son tarih: [tarih veya "BELİRLENECEK"])

## Açık Sorular
- [soru]

## Notlar

- Özetleri kısa tutun. Yorum eklemeyin veya süslemeyin.
- Notlar eylem maddelerini çıkarmak için çok belirsizse, uydurmak yerine bunu kullanıcıya bildirin.
```

---

## Mod 2: Mevcut Bir Skill'i Denetle

Herhangi bir mevcut skill'i denetlemek için bu kontrol listesini kullanın. Kontrol listesini uygulamadan önce skill dosyasını okuyun. Denetimi tamamlandı olarak işaretlemeden önce sorunları düzeltin.

### Frontmatter Denetimi

- [ ] `name` dizin adıyla eşleşiyor
- [ ] `description` birisinin bu skill'e ihtiyaç duyduğunda gerçekten söyleyeceği doğal anahtar kelimeleri kullanıyor
- [ ] `description` yanlış tetiklemeleri önleyecek kadar spesifik ama gerçek talepleri yakalayacak kadar geniş
- [ ] Skill'in yan etkileri varsa `disable-model-invocation: true` ayarlanmış (dosya oluşturma, API çağrıları, mesaj gönderme, para harcama)
- [ ] Skill `/isim` ile argüman kabul ediyorsa `argument-hint` ayarlanmış
- [ ] Skill'in tüm araçlara erişimi OLMAMASI gerekiyorsa `allowed-tools` ayarlanmış
- [ ] Skill bağımsızsa ve ayrıntılı çıktı üretiyorsa `context: fork` kullanılıyor
- [ ] `model` yalnızca belirli bir model yeteneği gerekiyorsa ayarlanmış
- [ ] Gereksiz alanlar ayarlanmamış (yapabilirsiniz diye frontmatter eklemeyin)

### İçerik Denetimi

- [ ] Toplam SKILL.md 500 satırın altında (ayrıntılı referans destekleyici dosyalara taşınmış)
- [ ] Numaralı adımlarla net adım adım iş akışı (görev skill'leri için)
- [ ] Çıktı formatı şablonlar veya örneklerle belirtilmiş
- [ ] Tüm dosya yolları ve konumlar belgelenmiş
- [ ] Ajan devir talimatları gönderilecek gerçek prompt metnini içeriyor
- [ ] Notlar bölümü uç durumları, kısıtlamaları ve YAPILMAMASI gerekenleri kapsıyor
- [ ] Belirsiz talimat yok -- her adım Claude'a tam olarak ne yapacağını söylüyor
- [ ] Skill'in girdi aldığı yerlerde dize ikame (`$ARGUMENTS`, `$N`) kullanılıyor

### Entegrasyon Denetimi

- [ ] Skill CLAUDE.md'de belgelenmiş (önerilir, zorunlu değil)
- [ ] Destekleyici dosyalar (varsa) SKILL.md'den referans verilmiş, öksüz kalmamış
- [ ] Betikler (varsa) doğru dosya yollarına sahip ve çalıştırılabilir
- [ ] API anahtarları (varsa) ortam değişkenlerinde saklanıyor, asla doğrudan kodlanmamış

### Kalite Denetimi

- [ ] Bir başlangıç seviyesi kullanıcı önceden bağlam olmadan talimatları izleyebilir
- [ ] Talimatlar eyleme dönüştürülebilir, soyut değil
- [ ] Ana bağlamı temiz tutmak için uygun olduğunda alt ajanlara devrediyor
- [ ] Başka yerlerde (CLAUDE.md, diğer skill'ler) bulunan bilgiyi tekrarlamıyor
- [ ] Çıktı yolları öngörülebilir bir kuralı izliyor

### Optimizasyon Fırsatları

Denetimi çalıştırdıktan sonra, skill'i geliştirebilecek gelişmiş özellikler için [reference.md](reference.md) dosyasını kontrol edin: `context: fork`, `allowed-tools`, dinamik bağlam enjeksiyonu, hook'lar ve destekleyici dosyalar.

---

## Önerilen Kurallar

Bunları projenize uyacak şekilde uyarlayın:

- Skill'ler `.claude/skills/[skill-adı]/SKILL.md` konumunda bulunur
- Çıktı dosyaları öngörülebilir bir konuma gider (örn. `output/[skill-adı]/`)
- API anahtarları ortam değişkenlerinde saklanır, asla skill dosyalarında doğrudan kodlanmaz
- Tüm aktif skill'leri projenizin CLAUDE.md dosyasında belgeleyin
- Frontmatter `description` şöyle yazılır: "Birisi [eylem], [eylem] veya [eylem] yapmak istediğinde kullanılır."

## Önemli Notlar

- Bir skill'i optimize etmeden önce daima mevcut skill'i okuyun. Okumadığınız bir skill için asla değişiklik önermeyin.
- Yeni bir skill oluştururken, bunun yerine genişletilebilecek benzer bir skill'in zaten mevcut olup olmadığını kontrol edin.
- Gelişmiş kalıplar (alt ajan yürütme, hook'lar, izinler) için [reference.md](reference.md) dosyasına bakın.
