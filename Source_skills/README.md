> 📌 Bu dosya iki dilde sunulmuştur. / This file is presented in two languages.

---

# 🇬🇧 English

# Source Skills — Reference Materials

This folder contains **skill definitions, rule files, guides, references, and helper scripts** used in Claude Code training.

---

## Folder Structure

```
Source_skills/
├── skills/           → Claude Code skill definition files (.claude/skills/ format)
├── claude-rules/     → CLAUDE.md rule files (project-level rules)
├── tutorials/        → Step-by-step instructional guides
├── references/       → Technical reference documents
└── scripts/          → Python helper scripts
```

---

## skills/ — Skill Definition Files

Customized capability files placed under `.claude/skills/` in Claude Code.

| File | Description | Related Module |
|------|-------------|----------------|
| `skill-video-to-website.md` | Skill for converting video to scroll-driven animated website (GSAP, canvas, Lenis) | 07 |
| `skill-excalidraw-diagram.md` | Skill for creating structured diagrams with Excalidraw | 07 |
| `skill-image-generation-nano-banana.md` | Skill for hyper-realistic image generation with Nano Banana 2 (Gemini) | 07 |
| `skill-frontend-design.md` | Professional frontend design skill (includes anti-AI-slop guardrails) | 07 |
| `skill-builder-meta.md` | Meta-skill that teaches how to create skills (discovery interview, build, audit) | 07 |

---

## claude-rules/ — CLAUDE.md Rule Files

Rule and configuration files placed in project-level `CLAUDE.md` or `.claude/rules/`.

| File | Description | Related Module |
|------|-------------|----------------|
| `claude-wat-framework.md` | WAT (Workflows, Agents, Tools) 3-layer architecture framework rules | 06, 07 |
| `claude-frontend-rules.md` | CLAUDE.md rules for frontend/web development projects | 03, 07 |
| `claude-n8n-workflow-builder.md` | n8n workflow builder MCP integration rules | 04, 07 |

---

## tutorials/ — Instructional Guides

Comprehensive guides with step-by-step instructions on specific topics.

| File | Description | Related Module |
|------|-------------|----------------|
| `tutorial-agentic-workflows-beginners.md` | Beginner guide explaining agentic workflows with simple analogies | 01, 06 |
| `tutorial-agentic-ai-workflow-guide.md` | Comprehensive guide on agentic AI workflow design (WAT framework, competitor analysis) | 06 |
| `tutorial-web-scraping-firecrawl.md` | Web scraping guide with Firecrawl MCP (3 use cases) | 04 |
| `tutorial-self-healing-n8n.md` | Self-healing workflow setup guide with n8n Cloud + Claude Code | 04 |
| `tutorial-professional-websites-hacks.md` | Building professional websites with Claude Code (5 practical hacks) | 03 |
| `tutorial-master-claude-code.md` | Comprehensive beginner guide covering 95% of Claude Code | 01 |

---

## references/ — Reference Documents

Technical details and schema references.

| File | Description | Related Module |
|------|-------------|----------------|
| `reference-skill-builder-technical.md` | Skill file technical reference (frontmatter, invocation, substitutions) | 07 |
| `reference-nano-banana-prompt-schema.md` | Nano Banana 2 image generation JSON schema reference | — |
| `reference-nano-banana-project.md` | Nano Banana 2 project organization document | — |

---

## scripts/ — Python Scripts

Helper scripts for image generation API integration.

| File | Description |
|------|-------------|
| `generate_fal.py` | Image generation with fal.ai API (prompt loading, task creation, download) |
| `get_fal_image.py` | Download previously generated image from fal.ai API |

---

## Relationship with Training Modules

| Module | Related files in this folder |
|--------|------------------------------|
| 01 - Core Concepts | `tutorial-master-claude-code.md`, `tutorial-agentic-workflows-beginners.md` |
| 03 - Practical Scenarios | `claude-frontend-rules.md`, `tutorial-professional-websites-hacks.md` |
| 04 - Advanced Topics | `claude-n8n-workflow-builder.md`, `tutorial-web-scraping-firecrawl.md`, `tutorial-self-healing-n8n.md` |
| 06 - Agent Teams | `claude-wat-framework.md`, `tutorial-agentic-ai-workflow-guide.md` |
| 07 - Best Practices | All skill files, `reference-skill-builder-technical.md` |

---

# 🇹🇷 Türkçe

# Source Skills — Kaynak Materyaller

Bu klasör, Claude Code eğitiminde kullanılan **skill tanımları, kural dosyaları, rehberler, referanslar ve yardımcı scriptleri** içerir.

---

## Klasör Yapısı

```
Source_skills/
├── skills/           → Claude Code skill tanım dosyaları (.claude/skills/ formatında)
├── claude-rules/     → CLAUDE.md kural dosyaları (proje bazlı kurallar)
├── tutorials/        → Adım adım öğretici rehberler
├── references/       → Teknik referans dokümanları
└── scripts/          → Python yardımcı scriptler
```

---

## skills/ — Skill Tanım Dosyaları

Claude Code'da `.claude/skills/` altına yerleştirilen özelleştirilmiş yetenek dosyaları.

| Dosya | Açıklama | İlgili Modül |
|-------|----------|--------------|
| `skill-video-to-website.md` | Videoyu scroll-driven animasyonlu web sitesine çeviren skill (GSAP, canvas, Lenis) | 07 |
| `skill-excalidraw-diagram.md` | Excalidraw ile yapılandırılmış diyagram oluşturma skill'i | 07 |
| `skill-image-generation-nano-banana.md` | Nano Banana 2 (Gemini) ile hiper-gerçekçi görsel üretim skill'i | 07 |
| `skill-frontend-design.md` | Profesyonel frontend tasarım skill'i (anti-AI-slop guardrail'ler dahil) | 07 |
| `skill-builder-meta.md` | Skill oluşturmayı öğreten meta-skill (discovery interview, build, audit) | 07 |

---

## claude-rules/ — CLAUDE.md Kural Dosyaları

Proje bazlı `CLAUDE.md` veya `.claude/rules/` altına yerleştirilen kural ve yapılandırma dosyaları.

| Dosya | Açıklama | İlgili Modül |
|-------|----------|--------------|
| `claude-wat-framework.md` | WAT (Workflows, Agents, Tools) 3 katmanlı mimari framework kuralları | 06, 07 |
| `claude-frontend-rules.md` | Frontend/web geliştirme projeleri için CLAUDE.md kuralları | 03, 07 |
| `claude-n8n-workflow-builder.md` | n8n workflow builder MCP entegrasyonu kuralları | 04, 07 |

---

## tutorials/ — Öğretici Rehberler

Belirli konularda adım adım ilerleyen kapsamlı rehberler.

| Dosya | Açıklama | İlgili Modül |
|-------|----------|--------------|
| `tutorial-agentic-workflows-beginners.md` | Agentic workflow'ları basit analogilerle anlatan başlangıç rehberi | 01, 06 |
| `tutorial-agentic-ai-workflow-guide.md` | Agentic AI workflow tasarımı kapsamlı rehber (WAT framework, rakip analizi) | 06 |
| `tutorial-web-scraping-firecrawl.md` | Firecrawl MCP ile web scraping rehberi (3 kullanım senaryosu) | 04 |
| `tutorial-self-healing-n8n.md` | n8n Cloud + Claude Code ile self-healing workflow kurulum rehberi | 04 |
| `tutorial-professional-websites-hacks.md` | Claude Code ile profesyonel web sitesi oluşturma (5 pratik hack) | 03 |
| `tutorial-master-claude-code.md` | Claude Code'un %95'ini öğreten kapsamlı başlangıç rehberi | 01 |

---

## references/ — Referans Dokümanları

Teknik detay ve şema referansları.

| Dosya | Açıklama | İlgili Modül |
|-------|----------|--------------|
| `reference-skill-builder-technical.md` | Skill dosyası teknik referansı (frontmatter, invocation, substitutions) | 07 |
| `reference-nano-banana-prompt-schema.md` | Nano Banana 2 görsel üretim JSON şema referansı | — |
| `reference-nano-banana-project.md` | Nano Banana 2 proje organizasyon dokümanı | — |

---

## scripts/ — Python Scriptler

Görsel üretim API entegrasyonu için yardımcı scriptler.

| Dosya | Açıklama |
|-------|----------|
| `generate_fal.py` | fal.ai API ile görsel üretim (prompt yükleme, task oluşturma, indirme) |
| `get_fal_image.py` | fal.ai API'den daha önce üretilmiş görseli indirme |

---

## Eğitim Modülleriyle İlişki

| Modül | Bu klasördeki ilgili dosyalar |
|-------|-------------------------------|
| 01 - Temel Kavramlar | `tutorial-master-claude-code.md`, `tutorial-agentic-workflows-beginners.md` |
| 03 - Pratik Senaryolar | `claude-frontend-rules.md`, `tutorial-professional-websites-hacks.md` |
| 04 - İleri Konular | `claude-n8n-workflow-builder.md`, `tutorial-web-scraping-firecrawl.md`, `tutorial-self-healing-n8n.md` |
| 06 - Agent Teams | `claude-wat-framework.md`, `tutorial-agentic-ai-workflow-guide.md` |
| 07 - Best Practices | Tüm skill dosyaları, `reference-skill-builder-technical.md` |
