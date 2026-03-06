> 📌 Bu dosya iki dilde sunulmuştur. / This file is presented in two languages.

---

# 🇬🇧 English

# Master 95% of Claude Code (as a beginner)

This guide summarizes the key concepts, the WAT framework, and the steps for building, testing, and deploying AI automations using Claude Code.

---

## 1. Interface & Setup

Claude Code allows you to build complex coding projects and automations inside your local development environment (IDE).

- **The Environment:** The tutorial uses **Visual Studio Code (VS Code)**.
- **The Extension:** Search for and install the "Claude Code" extension in the VS Code marketplace.
- **Access Requirements:** Requires a paid Anthropic plan (Claude Pro or Team). You must sign in with your Anthropic account within the extension.
- **Layout:**
  - **Left Side (Explorer):** This is where your file structure lives (Workflows, Tools, Prompts).
  - **Right Side (Agent):** The chat interface where you interact with Claude Code to plan and execute tasks.
- **Bypass Permissions:** For faster builds, you can enable "Bypass Permissions" in the extension settings. This allows the agent to edit files without asking for approval on every single step.

---

## 2. The WAT Framework

To build reliable AI automations, use a three-layer structure called the **WAT Framework**. This separates probabilistic reasoning (AI) from deterministic execution (Code).

### Layer 1: Workflows (/workflows)

- **Format:** `.md` (Markdown) files.
- **Purpose:** These are the SOPs (Standard Operating Procedures). They define the objective, required inputs, tool sequences, and how to handle edge cases in plain English.
- **Analogy:** This is the "manager" telling the worker exactly what steps to take.

### Layer 2: Agent (claude.md)

- **Format:** `.md` (Markdown) system prompt.
- **Purpose:** This is the core instruction set for Claude Code. It tells the agent how to navigate the folders, which tools to use, and how to follow the WAT framework.
- **Self-Healing:** The agent is instructed to read errors, refactor tools, and update workflows if a process fails.

### Layer 3: Tools (/tools)

- **Format:** `.py` (Python) files.
- **Purpose:** Actual code that executes actions (e.g., scraping a site, sending an email, querying a database).
- **Security:** API keys and secrets are **never** stored in these files. They are kept in a `.env` file to prevent exposure.

---

## 3. Planning & Building the Automation

Before writing a single line of code, you must move into **Plan Mode** in the Claude Code interface.

1. **The Brain Dump:** Describe your goal clearly (e.g., "Scrape YouTube channels in the AI niche and create a branded slide deck").
2. **Iterative Questioning:** In Plan Mode, the agent will ask clarifying questions about frequency, data points, and delivery methods.
3. **To-Do List:** Once the plan is accepted, the agent creates a checklist and executes it step-by-step (creating folders, writing Python scripts, and setting up workflows).

---

## 4. Superpowers: MCPs & Skills

Claude Code can be extended with external capabilities to handle tasks it can't do natively.

- **MCP (Model Context Protocol) Servers:** Think of this as an "App Store" for AI. It provides a universal port to connect to services like Gmail, Google Calendar, or Slack without writing individual API integrations for every tiny task.
- **Skills:** These are dynamic, reusable instructions or custom prompts (e.g., a "Canvas Design" skill) that Claude loads only when needed.
  - **Local Skills:** Installed for a specific project.
  - **Global Skills:** Installed across your entire Claude Code instance for use in any project.

**Skills vs. Projects:** Projects provide static background knowledge that's always loaded when you start chats within them. Skills provide specialized procedures that activate dynamically when needed and work everywhere across Claude.

**Skills vs. MCP:** MCP connects Claude to external services and data sources. Skills provide procedural knowledge — instructions for how to complete specific tasks or workflows. You can use both together: MCP connections give Claude access to tools, while Skills teach Claude how to use those tools effectively.

---

## 5. Testing & Optimization

Building the automation is only half the battle. You must test and refine the logic.

- **Initial Run:** Execute the workflow in a test environment to identify missing dependencies or API errors.
- **Error Resolution:** If a tool fails, copy the terminal error and paste it back into the Claude Code chat. The agent will analyze the log, fix the Python script, and re-run the test.
- **Branding & Assets:** You can drag and drop assets (like logos or images) into your project folder and instruct the agent to incorporate them into the final deliverables (PDFs, Slide Decks, etc.).

---

## 6. Deploying to Production (Modal)

Once the automation works locally, you need to host it in the cloud so it can run automatically on a schedule (Cron) or via a trigger (Webhook).

- **Hosting Platform:** The tutorial uses **Modal**, a serverless infrastructure for Python.
- **Benefits:** You only pay for the seconds the code is actually running. It handles the "computers in the cloud" for you.
- **Deployment Steps:**
  1. Install the Modal client via Claude Code.
  2. Instruct the agent: "Push this workflow to Modal to run every Monday at 6 AM."
  3. **Security Review:** Always ask the agent to perform a security review before deploying to ensure no API keys or vulnerabilities are exposed.
- **Monitoring:** Use the Modal dashboard to check logs and track execution history. If a cloud run fails, paste the Modal logs back into Claude Code to fix the deployment.

---
---

# 🇹🇷 Türkçe

# Claude Code'un %95'ine Hakim Olun (yeni başlayan olarak)

Bu rehber, Claude Code kullanarak yapay zeka otomasyonları oluşturma, test etme ve yayınlama adımlarını, temel kavramları ve WAT framework'ünü özetlemektedir.

---

## 1. Arayüz ve Kurulum

Claude Code, yerel geliştirme ortamınızda (IDE) karmaşık kodlama projeleri ve otomasyonlar oluşturmanıza olanak tanır.

- **Ortam:** Bu eğitim **Visual Studio Code (VS Code)** kullanmaktadır.
- **Extension:** VS Code marketplace'te "Claude Code" extension'ını arayın ve kurun.
- **Erişim Gereksinimleri:** Ücretli bir Anthropic planı gerektirir (Claude Pro veya Team). Extension içinden Anthropic hesabınızla giriş yapmanız gerekmektedir.
- **Düzen:**
  - **Sol Taraf (Explorer):** Dosya yapınızın bulunduğu yerdir (Workflow'lar, Tool'lar, Prompt'lar).
  - **Sağ Taraf (Agent):** Görevleri planlamak ve yürütmek için Claude Code ile etkileşim kurduğunuz sohbet arayüzüdür.
- **Bypass Permissions:** Daha hızlı geliştirme için extension ayarlarında "Bypass Permissions" seçeneğini etkinleştirebilirsiniz. Bu, agent'ın her adımda onay istemeden dosyaları düzenlemesini sağlar.

---

## 2. WAT Framework

Güvenilir yapay zeka otomasyonları oluşturmak için **WAT Framework** adlı üç katmanlı bir yapı kullanın. Bu, olasılıksal muhakemeyi (yapay zeka) deterministik yürütmeden (kod) ayırır.

### Katman 1: Workflow'lar (/workflows)

- **Format:** `.md` (Markdown) dosyaları.
- **Amaç:** Bunlar SOP'lardır (Standart İşlem Prosedürleri). Hedefi, gerekli girdileri, tool sıralamasını ve uç durumların nasıl ele alınacağını sade bir dille tanımlarlar.
- **Benzetme:** Bu, işçiye tam olarak hangi adımları atması gerektiğini söyleyen "yönetici"dir.

### Katman 2: Agent (claude.md)

- **Format:** `.md` (Markdown) system prompt.
- **Amaç:** Claude Code için temel talimat setidir. Agent'a klasörlerde nasıl gezineceğini, hangi tool'ları kullanacağını ve WAT framework'ünü nasıl takip edeceğini söyler.
- **Kendi Kendini Onarma:** Agent, bir süreç başarısız olduğunda hataları okumak, tool'ları yeniden düzenlemek ve workflow'ları güncellemek üzere talimatlandırılmıştır.

### Katman 3: Tool'lar (/tools)

- **Format:** `.py` (Python) dosyaları.
- **Amaç:** Eylemleri yürüten gerçek kod (örneğin bir siteyi scrape etme, e-posta gönderme, veritabanı sorgulama).
- **Güvenlik:** API key'ler ve gizli bilgiler bu dosyalarda **asla** saklanmaz. İfşayı önlemek için bir `.env` dosyasında tutulurlar.

---

## 3. Planlama ve Otomasyonu Oluşturma

Tek bir satır kod yazmadan önce Claude Code arayüzünde **Plan Mode**'a geçmelisiniz.

1. **Beyin Fırtınası:** Hedefinizi net bir şekilde tanımlayın (örneğin "Yapay zeka alanındaki YouTube kanallarını scrape et ve markalı bir slayt sunumu oluştur").
2. **Yinelemeli Sorular:** Plan Mode'da agent, sıklık, veri noktaları ve teslimat yöntemleri hakkında açıklayıcı sorular soracaktır.
3. **Yapılacaklar Listesi:** Plan kabul edildikten sonra agent bir kontrol listesi oluşturur ve adım adım yürütür (klasör oluşturma, Python script'leri yazma ve workflow'ları kurma).

---

## 4. Süper Güçler: MCP'ler ve Skill'ler

Claude Code, kendi başına yapamadığı görevleri yerine getirmek için harici yeteneklerle genişletilebilir.

- **MCP (Model Context Protocol) Server'ları:** Bunu yapay zeka için bir "App Store" olarak düşünün. Her küçük görev için ayrı ayrı API entegrasyonları yazmak zorunda kalmadan Gmail, Google Calendar veya Slack gibi servislere bağlanmak için evrensel bir port sağlar.
- **Skill'ler:** Claude'un yalnızca gerektiğinde yüklediği dinamik, yeniden kullanılabilir talimatlar veya özel prompt'lardır (örneğin bir "Canvas Design" skill'i).
  - **Local Skill'ler:** Belirli bir proje için kurulur.
  - **Global Skill'ler:** Herhangi bir projede kullanılmak üzere tüm Claude Code örneğinize kurulur.

**Skill'ler ve Project'ler Karşılaştırması:** Project'ler, içlerinde sohbet başlattığınızda her zaman yüklenen statik arka plan bilgisi sağlar. Skill'ler ise gerektiğinde dinamik olarak etkinleşen ve Claude'un her yerinde çalışan özelleşmiş prosedürler sağlar.

**Skill'ler ve MCP Karşılaştırması:** MCP, Claude'u harici servislere ve veri kaynaklarına bağlar. Skill'ler prosedürel bilgi sağlar -- belirli görevlerin veya workflow'ların nasıl tamamlanacağına dair talimatlar. Her ikisini birlikte kullanabilirsiniz: MCP bağlantıları Claude'a tool'lara erişim verir, Skill'ler ise Claude'a bu tool'ları etkili bir şekilde nasıl kullanacağını öğretir.

---

## 5. Test ve Optimizasyon

Otomasyonu oluşturmak savaşın sadece yarısıdır. Mantığı test etmeniz ve iyileştirmeniz gerekir.

- **İlk Çalıştırma:** Eksik bağımlılıkları veya API hatalarını belirlemek için workflow'u bir test ortamında çalıştırın.
- **Hata Çözümü:** Bir tool başarısız olursa, terminal hatasını kopyalayın ve Claude Code sohbetine yapıştırın. Agent günlüğü analiz edecek, Python script'ini düzeltecek ve testi yeniden çalıştıracaktır.
- **Markalama ve Varlıklar:** Varlıkları (logolar veya görseller gibi) proje klasörünüze sürükleyip bırakabilir ve agent'a bunları nihai çıktılara (PDF'ler, Slayt Sunumları vb.) dahil etmesini söyleyebilirsiniz.

---

## 6. Üretime Yayınlama (Modal)

Otomasyon yerel olarak çalıştığında, bir zamanlamaya (Cron) veya bir tetikleyiciye (Webhook) göre otomatik olarak çalışabilmesi için onu bulutta barındırmanız gerekir.

- **Barındırma Platformu:** Bu eğitim, Python için sunucusuz bir altyapı olan **Modal**'ı kullanmaktadır.
- **Avantajlar:** Yalnızca kodun gerçekten çalıştığı saniyeler için ödeme yaparsınız. "Buluttaki bilgisayarlar" işini sizin için halleder.
- **Yayınlama Adımları:**
  1. Modal client'ını Claude Code aracılığıyla kurun.
  2. Agent'a talimat verin: "Bu workflow'u her Pazartesi sabah 6'da çalışması için Modal'a gönder."
  3. **Güvenlik İncelemesi:** Yayınlamadan önce her zaman agent'dan hiçbir API key veya güvenlik açığının ifşa olmadığından emin olmak için bir güvenlik incelemesi yapmasını isteyin.
- **İzleme:** Günlükleri kontrol etmek ve yürütme geçmişini takip etmek için Modal dashboard'unu kullanın. Bulut çalıştırması başarısız olursa, yayınlamayı düzeltmek için Modal günlüklerini Claude Code'a yapıştırın.
