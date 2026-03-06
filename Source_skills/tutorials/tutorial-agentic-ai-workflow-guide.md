> 📌 Bu dosya iki dilde sunulmuştur. / This file is presented in two languages.

---

# 🇬🇧 English

# From Zero to Your First Agentic AI Workflow in 26 Minutes (Claude Code)

This guide covers everything you need to know about agentic workflows, including what they are, how they differ from traditional automation, and a complete step-by-step walkthrough of building your first agentic workflow using Claude Code in VS Code.

---

## I. What Are Agentic AI Workflows?

Agentic workflows represent a fundamental shift in how we build AI automations. Instead of manually configuring every step, you describe the outcome you want and the agent figures out the rest.

**Traditional Automation (tools like Make or n8n):** You drag nodes onto a canvas, configure each one, connect them, pass variables, test, fix errors, and repeat. You are building the entire thing manually, and if it breaks, you go back in and fix it yourself.

**Agentic Workflows:** You explain the problem and describe the outcome. The system reasons, adapts, asks clarifying questions, makes decisions, fixes itself when something breaks, and does research -- all to achieve the end goal you described.

**Think of it like hiring a talented developer.** You don't walk them through code line by line. You explain the problem, describe the desired outcome, and ask, "What else do you need from me?"

### The Navigation Analogy

Traditional automation is like using a paper map and compass. You figure out routes yourself, choose which streets to walk, and if you make a wrong turn, you course-correct manually.

Agentic workflows are like pulling out your phone, searching for a destination, and following the blue line. If you go off path, it recalculates and gets you back on track. Both get you to the same destination, but the experience is completely different.

---

## II. Key Concepts: Deterministic vs. Non-Deterministic

These are two critical terms in the AI automation space:

**Deterministic** means predictable. In automation, predictable is beautiful. Boring is beautiful. You know exactly what will happen every single time the automation runs. Traditional automation excels here for repetitive, predictable tasks.

**Non-deterministic** means that given an input, you don't know exactly what the output will be. There's variability, judgment, and AI. AI is non-deterministic by nature.

**Your job as an AI automation builder** is to make a non-deterministic process as deterministic as possible, because business processes are typically pretty deterministic (or at least aim to be).

Agentic workflows shine when tasks are too variable for traditional automation -- things that need judgment calls, dynamic decision-making, research, content creation, customer support, or lead generation. These are messy processes with lots of moving pieces, and the system actually gets better over time.

---

## III. The WAT Framework

The WAT Framework gives your agent structure. Without it, things get messy fast.

**Think of it like a school locker.** If you threw every piece of paper from every subject into a locker with zero organization, you could still get straight A's, but it would be tough. Binders, shelves, and folders make everything easier. WAT is that structure for your agent.

### W -- Workflows (The Instructions)

Workflows are instruction files written in **markdown** (natural language with formatting like pound signs for headers and asterisks for bold text). Think of a workflow like a job description or an SOP -- it tells the agent what to do.

**Example -- Competitor Analysis Workflow:**

1. Research businesses
2. Gather data from five competitor sources
3. Analyze findings
4. Analyze our business
5. Create a PDF report

The agent uses these guidelines to figure out how to achieve the end goal. As the agent works and gives you outputs, you can provide feedback ("I liked this but not that" or "change this"), and it will update the workflow file so it does better next time.

### A -- Agent (The Coordinator)

This is the actual AI -- Claude Code itself. It's the brain. It reads your workflows, looks at available tools, and makes decisions about which tool to use and when. If something breaks, it handles the error, researches the fix, and adapts.

**Think of this as a project manager.** You hand them instructions and they delegate tasks to the right tools and workflows. You don't have to figure out sequencing or logic.

### T -- Tools (The Workers)

Tools are **Python scripts** that do the actual work. Each tool has one specific job (scraping a website, generating a PDF, etc.). The agent calls these tools when needed based on the workflow instructions.

**Example tools for a research workflow:**

- Scrape a website
- Analyze findings
- Generate a PDF

Tools are automatically built by Claude Code, and if they fail, they get automatically updated and fixed. They're modular, so you can reuse a tool across different workflows.

### How WAT Works Together

When you give the agent a task like "research Company X's pricing and create a PDF report":

1. The agent reads the workflow (instructions)
2. It looks at available tools and decides the sequence
3. Calls **web search tool** to find relevant info
4. Calls **scrape website tool** to pull content from URLs
5. Calls **analyze findings tool** to synthesize everything
6. Calls **generate PDF tool** to create the branded report

The agent reasons and makes decisions the whole time based on what the workflow says. You're not mapping it out step by step.

---

## IV. Setting Up Your Environment

### Step 1: Install Visual Studio Code (VS Code)

Go to Google and search for "VS Code" or "Visual Studio Code." Download and install it. This is where you'll use Claude Code.

### Step 2: Install the Claude Code Extension

1. Open VS Code
2. Go to the left-hand menu bar and click on **Extensions**
3. Search for **"Claude Code"**
4. Click on it and hit **Install**
5. It will prompt you to sign in with your Anthropic/Claude subscription

**Important:** You need a paid Claude subscription (Pro or Max) to use Claude Code with Opus 4.5.

### Step 3: Create a Project Folder

1. Go to the **Explorer** on the left-hand side
2. Click **Open Folder**
3. Create or select a blank folder (e.g., "first-agentic-workflow")
4. Close any extra panels and open Claude Code from the top menu

Your workspace should now have: files on the left side, and the Claude Code chat interface on the right. Think of the chat as your typical ChatGPT or Claude interface -- this is where the agent lives. The left side is where workflows and tools will appear.

---

## V. Initializing Your Project

### The CLAUDE.md File

This is your **onboarding document** for the agent. It catches Claude Code up to speed on how you want to work. It explains the WAT Framework structure and includes:

- **How to operate:** First look in existing tools, then learn and adapt when things fail (read errors, fix scripts, reset)
- **Self-improvement loop:** When errors occur (e.g., rate limiting on an API), the agent digs into the docs, discovers solutions like batch endpoints, refactors the tool, verifies it works, and updates the workflow so the error never happens again
- **File structure:** Folders for temporary files, tools, and workflows

**To initialize:** Drag the CLAUDE.md file into your project's left-hand panel, then tell Claude Code:

> "Hey Claude, I just dropped in a CLAUDE.md file that explains how I want you to work in this project. Go ahead and initialize the project and get everything set up and ask me any questions if you have any."

Claude Code will read the file, create your folder structure (temporary, tools, workflows), and ask any clarifying questions.

### Understanding Permission Modes

Claude Code has four permission modes:

| Mode | Description |
|------|-------------|
| **Bypass Permissions** | Agent executes everything without asking (enable in Settings > Claude Code > "Allow dangerously bypass permissions") |
| **Ask Before Edits** | Agent asks before making changes |
| **Edit Automatically** | Agent edits files without asking |
| **Plan Mode** | Agent builds a plan and asks questions before executing |

**Recommended flow:** Start in **Plan Mode** to build a solid plan with questions. Once you're confident, switch to **Bypass Permissions** to let it execute.

---

## VI. Building a Workflow: Competitor Research (Full Walkthrough)

### Phase 1: Planning (Use Plan Mode)

Start in **Plan Mode** and describe what you want in natural language:

> "Hey Claude, I've got an idea for a workflow. I want a branded PDF at the end -- I'll give you my company logo and brand guidelines, and the output should have my logo, colors, and typography. It's a competitor analysis and research workflow. I want to give you information about my business, and based on that, you need to find competitors, find areas to improve my business, see what's working well for them, and build me a good way to keep tabs on the market."

Claude Code will think, research, and then ask clarifying questions.

### Phase 2: Answering Agent Questions

The agent asked about four areas:

1. **Discovery:** How should competitors be identified? (Provided list / Auto-discover based on business info / Hybrid) -- chose **Auto-discover**
2. **Business Information:** What to collect? (Company description, products/pricing, target market, key features) -- chose **All**
3. **Analysis:** What aspects to analyze? (Products, pricing, marketing, messaging) -- chose **All**
4. **Branding:** Use existing assets or provide new ones? -- chose **Provide new branding**

Additional follow-up questions included frequency (**monthly**), output format (**PDF only**), and API cost budget (**recommended/middle approach**).

### Phase 3: Reviewing the Plan

Claude Code produced a comprehensive implementation plan including:

**Tech Stack:**

- Claude Sonnet for AI processing
- Firecrawl and Perplexity for web research
- ReportLab for PDF generation
- Matplotlib for chart generation

**Folder Structure:**

- `brand_assets/` -- for logo and brand guidelines
- `workflows/` -- competitor analysis workflow file
- `tools/` -- five Python tools

**Five Tools to Be Built:**

1. Collect business info
2. Discover competitors
3. Research competitors
4. Analyze competitors
5. Generate competitor PDF

**Edge Case Handling:** Blocked scraping, insufficient competitors, rate limiting, invalid brand assets, data completeness issues

**Cost Estimates:** First run approximately $1.50, subsequent runs cheaper due to caching, adding new competitors approximately $0.50

### Phase 4: Adding Brand Assets

Before executing, drag your logo and brand guidelines files into the left-hand panel, then tell Claude:

> "That plan looks good. The only change I want to make is about the brand guidelines and assets. I just dropped in two files -- [logo file] and [brand guidelines file]. Those are the ones I want you to use for the branded PDF. Look at those, extract the information, and make sure the logo and colors appear on the final output."

Claude Code will extract colors, typography, and logo info, then update the plan accordingly.

### Phase 5: Execution (Switch to Bypass Permissions)

Accept the plan and let Claude Code build everything. It will create a to-do list and start building all scripts, workflows, and tools, then test the workflow.

---

## VII. Running the Workflow

### Setting Up API Keys

The workflow requires two API keys:

1. **Anthropic API Key:** Go to your Claude Developer Platform, create a new key
2. **Firecrawl API Key:** Go to Firecrawl's dashboard and grab your API key

Place both keys in the `.env` file that Claude Code creates (copy from `.env.example`).

### Installing Dependencies

Ask Claude Code to install the required dependencies -- it can run the commands directly for you.

### Context Management

Watch the **context indicator** at the bottom of Claude Code. When it goes over 60%, clear the conversation using `/clear` to avoid **context rot** (the model's quality degrades as conversations get too long).

### Running the Analysis

After clearing, give Claude Code a prompt with basic business info:

> "Hey Claude, I need you to help me run a competitor analysis. My business is called [Business Name] and we basically help you [description]. We're starting to see competitors pop up, so I want to understand our opportunities and what we need to be doing better."

Claude Code will automatically find the competitor analysis workflow, read it, and start executing. It will ask follow-up questions to build a complete business profile, which it stores in a `business_profile.json` file for future reference.

### Self-Healing in Action

During execution, the agent may encounter errors (e.g., unicode encoding issues). It reads the error, identifies the fix, updates the tool script, and continues -- all without your intervention. This is the self-improvement loop at work.

### Output Files Created

- `business_profile.json` -- all saved business information
- `competitors/` folder -- individual files for each competitor
- `analysis_history/` folder -- data from each analysis run
- Final **branded PDF report**

---

## VIII. Iterating and Improving

The first run won't be perfect. In the demo, the logo wasn't visible because it was white on a white background, and charts had similar issues. The fix was simple:

> "That's great, but we can't see the charts or logos. I'm assuming because they're the same color as the background. Investigate and fix these issues."

Claude Code identified multiple problems in the PDF generator, fixed them, and regenerated the report using **cached data** (no new research needed). The improved report included visible logos, proper color contrast, and readable charts.

**Key takeaway:** You have to run the workflow a few times to discover holes. Once discovered, Claude Code fixes them, and you get to a battle-tested workflow. Each iteration makes it smarter and more reliable.

---

## IX. Key Takeaways

**The initial setup takes effort, but it pays off.** Yes, the agent asks a lot of questions upfront. But think about how good it gets once it has all that information. Each run makes it smarter.

**You don't need to know code.** You never had to look at API documentation, figure out how to prompt a competitive analysis, or learn how to generate PDFs or charts. The agent handled all of that.

**Caching saves time and money.** After the first run, the agent saves competitor data and business profiles. Future runs only need to check for new information, dramatically reducing cost and time.

**Natural language is all you need.** Every interaction -- from planning to execution to debugging -- happened through plain conversational language.

**Plan first, execute second.** Use Plan Mode to build a solid plan with questions, then switch to Bypass Permissions to let it run. This keeps you in control while still moving fast.

---

# 🇹🇷 Türkçe

# Sıfırdan İlk Agentic AI Workflow'unuza 26 Dakikada (Claude Code)

Bu rehber, agentic workflow'lar hakkında bilmeniz gereken her şeyi kapsar: ne oldukları, geleneksel otomasyondan nasıl farklılaştıkları ve Claude Code kullanarak VS Code'da ilk agentic workflow'unuzu oluşturmanın adım adım tam anlatımı.

---

## I. Agentic AI Workflow'lar Nedir?

Agentic workflow'lar, AI otomasyonlarını nasıl oluşturduğumuza dair köklü bir değişimi temsil eder. Her adımı manuel olarak yapılandırmak yerine, istediğiniz sonucu tanımlarsınız ve agent gerisini çözer.

**Geleneksel Otomasyon (Make veya n8n gibi araçlar):** Düğümleri bir tuvale sürüklersiniz, her birini yapılandırırsınız, bağlarsınız, değişkenleri geçirirsiniz, test edersiniz, hataları düzeltirsiniz ve tekrarlarsınız. Her şeyi manuel olarak oluşturuyorsunuz ve bozulursa geri dönüp kendiniz düzeltiyorsunuz.

**Agentic Workflow'lar:** Sorunu açıklarsınız ve sonucu tanımlarsınız. Sistem akıl yürütür, uyum sağlar, açıklayıcı sorular sorar, kararlar alır, bir şey bozulduğunda kendini düzeltir ve araştırma yapar -- hepsi tanımladığınız nihai hedefe ulaşmak için.

**Bunu yetenekli bir geliştirici kiralamak gibi düşünün.** Kodu satır satır anlatmazsınız. Sorunu açıklarsınız, istenen sonucu tanımlarsınız ve "Benden başka neye ihtiyacın var?" diye sorarsınız.

### Navigasyon Benzetmesi

Geleneksel otomasyon, kağıt harita ve pusula kullanmak gibidir. Rotaları kendiniz çözersiniz, hangi sokaklardan yürüyeceğinizi seçersiniz ve yanlış bir dönüş yaparsanız manuel olarak düzeltirsiniz.

Agentic workflow'lar ise telefonunuzu çıkarıp bir hedef aramak ve mavi çizgiyi takip etmek gibidir. Yoldan çıkarsanız, yeniden hesaplar ve sizi tekrar doğru yola sokar. Her ikisi de sizi aynı hedefe götürür, ama deneyim tamamen farklıdır.

---

## II. Temel Kavramlar: Deterministik ve Non-Deterministik

Bunlar, AI otomasyon alanındaki iki kritik terimdir:

**Deterministik**, tahmin edilebilir demektir. Otomasyonda tahmin edilebilirlik güzeldir. Sıkıcılık güzeldir. Otomasyon her çalıştığında tam olarak ne olacağını bilirsiniz. Geleneksel otomasyon, tekrarlayan ve tahmin edilebilir görevlerde burada öne çıkar.

**Non-deterministik**, bir girdi verildiğinde çıktının tam olarak ne olacağını bilmediğiniz anlamına gelir. Değişkenlik, yargı ve AI vardır. AI doğası gereği non-deterministiktir.

**AI otomasyon geliştiricisi olarak sizin göreviniz**, non-deterministik bir süreci mümkün olduğunca deterministik hale getirmektir, çünkü iş süreçleri genellikle oldukça deterministiktir (veya en azından öyle olmayı hedefler).

Agentic workflow'lar, görevler geleneksel otomasyon için çok değişken olduğunda parlak: yargı gerektiren şeyler, dinamik karar verme, araştırma, içerik oluşturma, müşteri desteği veya potansiyel müşteri üretimi. Bunlar birçok hareketli parçası olan karmaşık süreçlerdir ve sistem zamanla gerçekten daha iyi hale gelir.

---

## III. WAT Framework

WAT Framework, agent'ınıza yapı kazandırır. Bu olmadan işler hızla karmaşıklaşır.

**Bunu bir okul dolabı gibi düşünün.** Her dersin her kağıdını hiç düzenlemeden bir dolaba atsanız, yine de tüm derslerden tam not alabilirsiniz ama zor olurdu. Klasörler, raflar ve dosyalıklar her şeyi kolaylaştırır. WAT, agent'ınız için o yapıdır.

### W -- Workflows (Talimatlar)

Workflow'lar, **markdown** formatında yazılmış talimat dosyalarıdır (başlıklar için diyez işaretleri ve kalın metin için yıldız işaretleri gibi biçimlendirmeli doğal dil). Bir workflow'u iş tanımı veya SOP gibi düşünün -- agent'a ne yapması gerektiğini söyler.

**Örnek -- Rakip Analizi Workflow'u:**

1. İşletmeleri araştır
2. Beş rakip kaynağından veri topla
3. Bulguları analiz et
4. Kendi işletmemizi analiz et
5. PDF raporu oluştur

Agent, nihai hedefe nasıl ulaşılacağını çözmek için bu yönergeleri kullanır. Agent çalışıp size çıktılar verdikçe, geri bildirim sağlayabilirsiniz ("Bunu beğendim ama bunu beğenmedim" veya "bunu değiştir") ve bir sonraki sefer daha iyi yapması için workflow dosyasını güncelleyecektir.

### A -- Agent (Koordinatör)

Bu, gerçek AI'dır -- Claude Code'un kendisi. Beyindir. Workflow'larınızı okur, mevcut araçlara bakar ve hangi aracı ne zaman kullanacağına dair kararlar alır. Bir şey bozulursa, hatayı ele alır, düzeltmeyi araştırır ve uyum sağlar.

**Bunu bir proje yöneticisi olarak düşünün.** Talimatları verirsiniz ve görevleri doğru araçlara ve workflow'lara delege ederler. Sıralamayı veya mantığı çözmeniz gerekmez.

### T -- Tools (İşçiler)

Araçlar, asıl işi yapan **Python betikleridir**. Her aracın belirli bir görevi vardır (web sitesi kazıma, PDF oluşturma vb.). Agent, workflow talimatlarına göre gerektiğinde bu araçları çağırır.

**Bir araştırma workflow'u için örnek araçlar:**

- Web sitesi kazıma
- Bulguları analiz etme
- PDF oluşturma

Araçlar Claude Code tarafından otomatik olarak oluşturulur ve başarısız olurlarsa otomatik olarak güncellenir ve düzeltilir. Modülerdir, bu nedenle bir aracı farklı workflow'larda yeniden kullanabilirsiniz.

### WAT Birlikte Nasıl Çalışır

Agent'a "X Şirketinin fiyatlandırmasını araştır ve bir PDF raporu oluştur" gibi bir görev verdiğinizde:

1. Agent workflow'u (talimatları) okur
2. Mevcut araçlara bakar ve sırayı belirler
3. İlgili bilgileri bulmak için **web arama aracını** çağırır
4. URL'lerden içerik çekmek için **web sitesi kazıma aracını** çağırır
5. Her şeyi sentezlemek için **bulgu analiz aracını** çağırır
6. Markalı raporu oluşturmak için **PDF oluşturma aracını** çağırır

Agent, workflow'un söylediklerine göre tüm süreç boyunca akıl yürütür ve kararlar alır. Adım adım haritalamak zorunda değilsiniz.

---

## IV. Ortamınızı Kurma

### Adım 1: Visual Studio Code (VS Code) Kurulumu

Google'a gidin ve "VS Code" veya "Visual Studio Code" arayın. İndirin ve kurun. Claude Code'u burada kullanacaksınız.

### Adım 2: Claude Code Eklentisini Yükleme

1. VS Code'u açın
2. Sol menü çubuğuna gidin ve **Extensions** sekmesine tıklayın
3. **"Claude Code"** arayın
4. Tıklayın ve **Install** düğmesine basın
5. Anthropic/Claude aboneliğinizle oturum açmanız istenecektir

**Önemli:** Claude Code'u Opus 4.5 ile kullanmak için ücretli bir Claude aboneliğine (Pro veya Max) ihtiyacınız var.

### Adım 3: Proje Klasörü Oluşturma

1. Sol taraftaki **Explorer** sekmesine gidin
2. **Open Folder** tıklayın
3. Boş bir klasör oluşturun veya seçin (ör. "first-agentic-workflow")
4. Ekstra panelleri kapatın ve üst menüden Claude Code'u açın

Çalışma alanınızda şimdi şunlar olmalı: sol tarafta dosyalar ve sağ tarafta Claude Code sohbet arayüzü. Sohbeti tipik ChatGPT veya Claude arayüzünüz gibi düşünün -- agent burada yaşar. Sol taraf, workflow'ların ve araçların görüneceği yerdir.

---

## V. Projenizi Başlatma

### CLAUDE.md Dosyası

Bu, agent için **oryantasyon belgenizdir**. Claude Code'u nasıl çalışmak istediğiniz konusunda bilgilendirir. WAT Framework yapısını açıklar ve şunları içerir:

- **Nasıl çalışılır:** Önce mevcut araçlara bakın, sonra başarısızlıklarda öğrenin ve uyum sağlayın (hataları okuyun, betikleri düzeltin, sıfırlayın)
- **Kendini geliştirme döngüsü:** Hatalar oluştuğunda (ör. bir API'de hız sınırlaması), agent dokümanlara dalır, toplu endpoint'ler gibi çözümler keşfeder, aracı yeniden düzenler, çalıştığını doğrular ve hatanın bir daha oluşmaması için workflow'u günceller
- **Dosya yapısı:** Geçici dosyalar, araçlar ve workflow'lar için klasörler

**Başlatmak için:** CLAUDE.md dosyasını projenizin sol paneline sürükleyin, ardından Claude Code'a söyleyin:

> "Hey Claude, bu projede nasıl çalışmanı istediğimi açıklayan bir CLAUDE.md dosyası bıraktım. Projeyi başlat, her şeyi kur ve soruların varsa sor."

Claude Code dosyayı okuyacak, klasör yapınızı oluşturacak (geçici, araçlar, workflow'lar) ve açıklayıcı sorular soracaktır.

### İzin Modlarını Anlama

Claude Code'un dört izin modu vardır:

| Mod | Açıklama |
|------|-------------|
| **Bypass Permissions** | Agent sormadan her şeyi yürütür (Settings > Claude Code > "Allow dangerously bypass permissions" ile etkinleştirin) |
| **Ask Before Edits** | Agent değişiklik yapmadan önce sorar |
| **Edit Automatically** | Agent sormadan dosyaları düzenler |
| **Plan Mode** | Agent yürütmeden önce bir plan oluşturur ve sorular sorar |

**Önerilen akış:** Sorularla sağlam bir plan oluşturmak için **Plan Mode** ile başlayın. Emin olduğunuzda, yürütmesi için **Bypass Permissions**'a geçin.

---

## VI. Workflow Oluşturma: Rakip Araştırması (Tam Anlatım)

### Aşama 1: Planlama (Plan Mode Kullanın)

**Plan Mode** ile başlayın ve ne istediğinizi doğal dilde açıklayın:

> "Hey Claude, bir workflow fikrim var. Sonunda markalı bir PDF istiyorum -- sana şirket logomu ve marka yönergelerimi vereceğim, çıktıda logom, renklerim ve tipografim olmalı. Bu bir rakip analizi ve araştırma workflow'u. Sana işletmem hakkında bilgi vermek istiyorum ve buna dayanarak rakipleri bulmanı, işletmemi iyileştirmek için alanlar bulmanı, onlar için neyin iyi çalıştığını görmenı ve pazarı takip etmem için iyi bir yol oluşturmanı istiyorum."

Claude Code düşünecek, araştıracak ve ardından açıklayıcı sorular soracaktır.

### Aşama 2: Agent Sorularını Yanıtlama

Agent dört alan hakkında sordu:

1. **Keşif:** Rakipler nasıl tanımlanmalı? (Sağlanan liste / İşletme bilgilerine göre otomatik keşif / Hibrit) -- **Otomatik keşif** seçildi
2. **İşletme Bilgisi:** Ne toplanmalı? (Şirket açıklaması, ürünler/fiyatlandırma, hedef pazar, temel özellikler) -- **Hepsi** seçildi
3. **Analiz:** Hangi yönler analiz edilmeli? (Ürünler, fiyatlandırma, pazarlama, mesajlaşma) -- **Hepsi** seçildi
4. **Marka:** Mevcut varlıkları mı kullan yoksa yenilerini mi sağla? -- **Yeni marka sağla** seçildi

Ek takip soruları: sıklık (**aylık**), çıktı formatı (**yalnızca PDF**) ve API maliyet bütçesi (**önerilen/orta yaklaşım**).

### Aşama 3: Planı İnceleme

Claude Code, şunları içeren kapsamlı bir uygulama planı üretti:

**Teknoloji Yığını:**

- AI işleme için Claude Sonnet
- Web araştırması için Firecrawl ve Perplexity
- PDF oluşturma için ReportLab
- Grafik oluşturma için Matplotlib

**Klasör Yapısı:**

- `brand_assets/` -- logo ve marka yönergeleri için
- `workflows/` -- rakip analizi workflow dosyası
- `tools/` -- beş Python aracı

**Oluşturulacak Beş Araç:**

1. İşletme bilgisi toplama
2. Rakip keşfi
3. Rakip araştırması
4. Rakip analizi
5. Rakip PDF'i oluşturma

**Uç Durum Yönetimi:** Engellenmiş kazıma, yetersiz rakip, hız sınırlaması, geçersiz marka varlıkları, veri bütünlüğü sorunları

**Maliyet Tahminleri:** İlk çalıştırma yaklaşık 1,50$, sonraki çalıştırmalar önbellek sayesinde daha ucuz, yeni rakip ekleme yaklaşık 0,50$

### Aşama 4: Marka Varlıklarını Ekleme

Yürütmeden önce, logo ve marka yönergeleri dosyalarınızı sol panele sürükleyin, ardından Claude'a söyleyin:

> "Plan iyi görünüyor. Yapmak istediğim tek değişiklik marka yönergeleri ve varlıklarla ilgili. İki dosya bıraktım -- [logo dosyası] ve [marka yönergeleri dosyası]. Markalı PDF için kullanmanı istediğim bunlar. Bunlara bak, bilgileri çıkar ve logonun ve renklerin son çıktıda görünmesini sağla."

Claude Code renkleri, tipografiyi ve logo bilgilerini çıkaracak, ardından planı buna göre güncelleyecektir.

### Aşama 5: Yürütme (Bypass Permissions'a Geçin)

Planı onaylayın ve Claude Code'un her şeyi oluşturmasına izin verin. Bir yapılacaklar listesi oluşturacak ve tüm betikleri, workflow'ları ve araçları oluşturmaya başlayacak, ardından workflow'u test edecektir.

---

## VII. Workflow'u Çalıştırma

### API Key'leri Ayarlama

Workflow iki API key gerektirir:

1. **Anthropic API Key:** Claude Developer Platform'a gidin, yeni bir anahtar oluşturun
2. **Firecrawl API Key:** Firecrawl'ın paneline gidin ve API key'inizi alın

Her iki anahtarı da Claude Code'un oluşturduğu `.env` dosyasına yerleştirin (`.env.example`'dan kopyalayın).

### Bağımlılıkları Yükleme

Claude Code'dan gerekli bağımlılıkları yüklemesini isteyin -- komutları doğrudan sizin için çalıştırabilir.

### Bağlam Yönetimi

Claude Code'un alt kısmındaki **bağlam göstergesini** izleyin. %60'ı aştığında, **context rot**'u (sohbetler çok uzadığında modelin kalitesi düşer) önlemek için sohbeti `/clear` kullanarak temizleyin.

### Analizi Çalıştırma

Temizledikten sonra Claude Code'a temel işletme bilgisiyle bir istem verin:

> "Hey Claude, bir rakip analizi çalıştırmama yardım etmeni istiyorum. İşletmemin adı [İşletme Adı] ve temel olarak [açıklama] yapıyoruz. Rakipler ortaya çıkmaya başladı, bu yüzden fırsatlarımızı ve neyi daha iyi yapmamız gerektiğini anlamak istiyorum."

Claude Code otomatik olarak rakip analizi workflow'unu bulacak, okuyacak ve yürütmeye başlayacaktır. Eksiksiz bir işletme profili oluşturmak için takip soruları soracak ve bunu gelecek referans için bir `business_profile.json` dosyasında saklayacaktır.

### Kendi Kendini Onarma Pratikte

Yürütme sırasında agent hatalarla karşılaşabilir (ör. unicode kodlama sorunları). Hatayı okur, düzeltmeyi belirler, araç betiğini günceller ve devam eder -- hepsi sizin müdahaleniz olmadan. Bu, kendi kendini geliştirme döngüsünün pratikte çalışmasıdır.

### Oluşturulan Çıktı Dosyaları

- `business_profile.json` -- tüm kaydedilmiş işletme bilgileri
- `competitors/` klasörü -- her rakip için ayrı dosyalar
- `analysis_history/` klasörü -- her analiz çalıştırmasından veriler
- Son **markalı PDF raporu**

---

## VIII. Yineleme ve İyileştirme

İlk çalıştırma mükemmel olmayacaktır. Demoda, logo beyaz arka plan üzerinde beyaz olduğu için görünmüyordu ve grafiklerde benzer sorunlar vardı. Düzeltme basitti:

> "Bu harika ama grafikleri ve logoları göremiyoruz. Arka planla aynı renkte oldukları için olduğunu varsayıyorum. Araştır ve bu sorunları düzelt."

Claude Code, PDF oluşturucusunda birden fazla sorun tespit etti, düzeltti ve raporu **önbelleğe alınmış veri** kullanarak yeniden oluşturdu (yeni araştırma gerekmedi). Geliştirilmiş rapor, görünür logolar, uygun renk kontrastı ve okunabilir grafikler içeriyordu.

**Önemli çıkarım:** Açıkları keşfetmek için workflow'u birkaç kez çalıştırmanız gerekir. Keşfedildikten sonra Claude Code bunları düzeltir ve savaşta test edilmiş bir workflow'a sahip olursunuz. Her yineleme onu daha akıllı ve güvenilir yapar.

---

## IX. Temel Çıkarımlar

**İlk kurulum çaba gerektirir ama karşılığını verir.** Evet, agent başlangıçta çok soru sorar. Ama tüm bu bilgilere sahip olduktan sonra ne kadar iyi hale geldiğini düşünün. Her çalıştırma onu daha akıllı yapar.

**Kod bilmenize gerek yok.** API dokümantasyonuna bakmak, rekabet analizi için nasıl prompt yazılacağını çözmek veya PDF ve grafik oluşturmayı öğrenmek zorunda kalmadınız. Agent bunların hepsini halletti.

**Önbellek zaman ve para tasarrufu sağlar.** İlk çalıştırmadan sonra, agent rakip verilerini ve işletme profillerini kaydeder. Gelecekteki çalıştırmalar yalnızca yeni bilgileri kontrol etmek zorundadır, bu da maliyeti ve zamanı dramatik olarak azaltır.

**Doğal dil yeterlidir.** Planlamadan yürütmeye, hata ayıklamadan her etkileşime kadar her şey düz konuşma diliyle gerçekleşti.

**Önce planla, sonra yürüt.** Sorularla sağlam bir plan oluşturmak için Plan Mode kullanın, ardından çalıştırması için Bypass Permissions'a geçin. Bu, hızlı hareket ederken sizi kontrol altında tutar.
