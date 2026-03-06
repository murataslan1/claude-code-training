> 📌 Bu dosya iki dilde sunulmuştur. / This file is presented in two languages.

---

# 🇬🇧 English

---
name: frontend-design
description: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, or applications. Generates creative, polished code that avoids generic AI aesthetics.
license: Complete terms in LICENSE.txt
---

This skill guides creation of distinctive, production-grade frontend interfaces that avoid generic "AI slop" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.

The user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.

## Design Thinking

Before coding, understand the context and commit to a BOLD aesthetic direction:
- **Purpose**: What problem does this interface solve? Who uses it?
- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.
- **Constraints**: Technical requirements (framework, performance, accessibility).
- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?

**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.

Then implement working code (HTML/CSS/JS, React, Vue, etc.) that is:
- Production-grade and functional
- Visually striking and memorable
- Cohesive with a clear aesthetic point-of-view
- Meticulously refined in every detail

## Frontend Aesthetics Guidelines

Focus on:
- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.
- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.
- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.
- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.
- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.

NEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.

Interpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.

**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.

Remember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.

## Scroll-Driven Website Design Guidelines

When this skill is invoked for a scroll-driven animated website (used alongside `video-to-website`), follow these additional rules:

### Typography as Design
- Hero headings: **6rem minimum**, tight line-height (0.9-1.0), heavy weight (700-800)
- Section headings: **3rem minimum**, confident weight (600-700)
- Horizontal marquee text: **10-15vw**, uppercase, letterspaced
- Section labels: small (0.7rem), uppercase, letterspaced (0.15em+), muted color — like "001 / Features"
- Text hierarchy replaces card containers. Size, weight, and color ARE the structure

### No Cards, No Boxes
- **NEVER** use glassmorphism cards, frosted glass, or visible containers around text on scroll-driven sites
- Text sits directly on the background — clean, confident, editorial
- Readability comes from: font weight (600+), text-shadow if needed, and ensuring video frames have clean backgrounds at text scroll points
- The only acceptable "container" is generous padding on the section itself

### Color Zones
- Background color must shift between sections (light → dark → accent → light)
- Define color zones in CSS variables: `--bg-light`, `--bg-dark`, `--bg-accent`
- Text color inverts automatically: `--text-on-light`, `--text-on-dark`
- Transitions happen via GSAP, not CSS transitions

### Layout Variety
Every scroll-driven page needs at least 3 different layout patterns:
1. **Centered** — hero sections, CTAs
2. **Left-aligned** — feature descriptions with product on right
3. **Right-aligned** — alternate features
4. **Full-width** — horizontal marquee text, stats rows
5. **Split** — text on one side, supporting visual on the other

Never use the same layout for consecutive sections.

### Animation Choreography
- Every section must use a DIFFERENT entrance animation (fade-up, slide-left, slide-right, scale-up, clip-path reveal)
- Elements within a section enter with staggered delays (0.08-0.12s between items)
- Sequence: label first → heading → body text → CTA/button
- At least one section must pin (stay fixed) while its contents animate internally
- At least one oversized text element must move horizontally on scroll

### Stats & Numbers
- Display stats at **4rem+** font size
- Numbers MUST count up via GSAP (never appear statically)
- Use a suffix element for units (x, M, %, etc.) at a smaller size
- Labels below in small caps or uppercase muted text

---

# 🇹🇷 Türkçe

---
name: frontend-design
description: Yüksek tasarım kalitesine sahip özgün, üretime hazır frontend arayüzleri oluşturur. Kullanıcı web bileşenleri, sayfalar veya uygulamalar oluşturmak istediğinde bu skill'i kullanın. Genel yapay zeka estetiğinden kaçınan yaratıcı, cilalı kod üretir.
license: Tam koşullar LICENSE.txt dosyasında
---

Bu skill, genel "yapay zeka klişesi" estetiğinden kaçınan özgün, üretime hazır frontend arayüzlerinin oluşturulmasına rehberlik eder. Estetik detaylara ve yaratıcı tercihlere olağanüstü dikkat göstererek gerçek çalışan kod uygulayın.

Kullanıcı frontend gereksinimleri sağlar: oluşturulacak bir bileşen, sayfa, uygulama veya arayüz. Amaç, hedef kitle veya teknik kısıtlamalar hakkında bağlam bilgisi içerebilirler.

## Tasarım Düşüncesi

Kodlamadan önce bağlamı anlayın ve CESUR bir estetik yön benimseyin:
- **Amaç**: Bu arayüz hangi sorunu çözüyor? Kim kullanıyor?
- **Ton**: Bir uç nokta seçin: acımasızca minimal, maksimalist kaos, retro-fütüristik, organik/doğal, lüks/rafine, eğlenceli/oyuncak gibi, editöryal/dergi, brütalist/ham, art deco/geometrik, yumuşak/pastel, endüstriyel/faydacı vb. Seçebileceğiniz pek çok lezzet var. Bunları ilham olarak kullanın ama estetik yöne sadık bir tasarım yapın.
- **Kısıtlamalar**: Teknik gereksinimler (framework, performans, erişilebilirlik).
- **Farklılaşma**: Bunu UNUTULMAZyapan ne? Birinin hatırlayacağı tek şey ne?

**KRİTİK**: Net bir kavramsal yön seçin ve hassasiyetle uygulayın. Cesur maksimalizm ve rafine minimalizm her ikisi de işe yarar - önemli olan niyet, yoğunluk değil.

Ardından şu özelliklere sahip çalışan kodu (HTML/CSS/JS, React, Vue vb.) uygulayın:
- Üretime hazır ve işlevsel
- Görsel olarak çarpıcı ve akılda kalıcı
- Net bir estetik bakış açısıyla tutarlı
- Her detayında titizlikle rafine edilmiş

## Frontend Estetik Kuralları

Şunlara odaklanın:
- **Tipografi**: Güzel, benzersiz ve ilginç yazı tipleri seçin. Arial ve Inter gibi genel yazı tiplerinden kaçının; bunun yerine frontend estetiğini yükselten özgün tercihler yapın; beklenmedik, karakterli yazı tipi seçimleri. Özgün bir display yazı tipini rafine bir gövde yazı tipiyle eşleştirin.
- **Renk ve Tema**: Tutarlı bir estetiğe bağlanın. Tutarlılık için CSS değişkenleri kullanın. Keskin vurgularla baskın renkler, çekingen ve eşit dağılımlı paletlerden daha iyi performans gösterir.
- **Hareket**: Efektler ve mikro-etkileşimler için animasyonlar kullanın. HTML için yalnızca CSS çözümlerini tercih edin. React için mevcut olduğunda Motion kütüphanesini kullanın. Yüksek etkili anlara odaklanın: kademeli görünümlerle (animation-delay) iyi düzenlenmiş tek bir sayfa yüklemesi, dağınık mikro-etkileşimlerden daha fazla keyif verir. Sürpriz yapan scroll-tetikleme ve hover durumlarını kullanın.
- **Mekansal Kompozisyon**: Beklenmedik düzenler. Asimetri. Üst üste binme. Çapraz akış. Izgara kıran öğeler. Cömert negatif boşluk VEYA kontrollü yoğunluk.
- **Arka Planlar ve Görsel Detaylar**: Düz renklere varsayılan olmak yerine atmosfer ve derinlik oluşturun. Genel estetiğe uyan bağlamsal efektler ve dokular ekleyin. Gradyan ağları, gürültü dokuları, geometrik desenler, katmanlı şeffaflıklar, dramatik gölgeler, dekoratif kenarlıklar, özel imleçler ve gren kaplamaları gibi yaratıcı formlar uygulayın.

Aşırı kullanılan yazı tipi aileleri (Inter, Roboto, Arial, sistem yazı tipleri), klişe renk şemaları (özellikle beyaz arka planda mor gradyanlar), tahmin edilebilir düzenler ve bileşen kalıpları, bağlama özgü karakter barındırmayan şablonvari tasarım gibi genel yapay zeka üretimi estetikleri ASLA kullanmayın.

Yaratıcı yorumlayın ve bağlam için gerçekten tasarlanmış hissettiren beklenmedik tercihler yapın. Hiçbir tasarım aynı olmamalıdır. Açık ve koyu temalar, farklı yazı tipleri, farklı estetikler arasında çeşitlendirin. Nesiller boyunca ortak seçimlere (örneğin Space Grotesk) ASLA yakınsamayın.

**ÖNEMLİ**: Uygulama karmaşıklığını estetik vizyonla eşleştirin. Maksimalist tasarımlar, kapsamlı animasyonlar ve efektlerle ayrıntılı kod gerektirir. Minimalist veya rafine tasarımlar kısıtlama, hassasiyet ve boşluk, tipografi ve ince detaylara dikkatli ilgi gerektirir. Zarafet, vizyonu iyi uygulamaktan gelir.

Unutmayın: Claude olağanüstü yaratıcı çalışma yapabilir. Geride durmayın, kalıpların dışında düşünüp özgün bir vizyona tam olarak bağlandığınızda gerçekten neler yaratılabileceğini gösterin.

## Scroll-Odaklı Web Sitesi Tasarım Kuralları

Bu skill, scroll-odaklı animasyonlu bir web sitesi için çağrıldığında (`video-to-website` ile birlikte kullanılır), şu ek kuralları izleyin:

### Tasarım Olarak Tipografi
- Hero başlıkları: **minimum 6rem**, sıkı satır yüksekliği (0.9-1.0), ağır kalınlık (700-800)
- Bölüm başlıkları: **minimum 3rem**, güvenli kalınlık (600-700)
- Yatay kayan yazı metni: **10-15vw**, büyük harf, harf aralıklı
- Bölüm etiketleri: küçük (0.7rem), büyük harf, harf aralıklı (0.15em+), soluk renk — "001 / Özellikler" gibi
- Metin hiyerarşisi kart konteynerlerinin yerini alır. Boyut, kalınlık ve renk yapının kendisiDİR

### Kart Yok, Kutu Yok
- Scroll-odaklı sitelerde metin etrafında glassmorphism kartları, buzlu cam veya görünür konteynerler ASLA kullanmayın
- Metin doğrudan arka plan üzerinde durur — temiz, güvenli, editöryal
- Okunabilirlik şunlardan gelir: yazı tipi kalınlığı (600+), gerekirse text-shadow ve metin scroll noktalarında video karelerinin temiz arka planlara sahip olduğundan emin olmak
- Kabul edilebilir tek "konteyner" bölümün kendisindeki cömert dolgu

### Renk Bölgeleri
- Arka plan rengi bölümler arasında değişmelidir (açık → koyu → vurgu → açık)
- CSS değişkenlerinde renk bölgeleri tanımlayın: `--bg-light`, `--bg-dark`, `--bg-accent`
- Metin rengi otomatik olarak tersine döner: `--text-on-light`, `--text-on-dark`
- Geçişler CSS geçişleri ile değil, GSAP ile gerçekleşir

### Düzen Çeşitliliği
Her scroll-odaklı sayfa en az 3 farklı düzen kalıbına ihtiyaç duyar:
1. **Ortalanmış** — hero bölümleri, CTA'lar
2. **Sola hizalı** — sağda ürün ile özellik açıklamaları
3. **Sağa hizalı** — alternatif özellikler
4. **Tam genişlik** — yatay kayan yazı metni, istatistik satırları
5. **Bölünmüş** — bir tarafta metin, diğer tarafta destekleyici görsel

Ardışık bölümler için asla aynı düzeni kullanmayın.

### Animasyon Koreografisi
- Her bölüm FARKLI bir giriş animasyonu kullanmalıdır (fade-up, slide-left, slide-right, scale-up, clip-path reveal)
- Bir bölüm içindeki öğeler kademeli gecikmelerle girer (öğeler arası 0.08-0.12sn)
- Sıralama: önce etiket → başlık → gövde metni → CTA/buton
- En az bir bölüm sabitlenirken (fixed kalır) içeriği dahili olarak animasyon yapmalıdır
- En az bir büyük boy metin öğesi scroll ile yatay olarak hareket etmelidir

### İstatistikler ve Sayılar
- İstatistikleri **4rem+** yazı tipi boyutunda gösterin
- Sayılar GSAP ile yukarı sayMALIDIR (asla statik görünmez)
- Birimler için (x, M, % vb.) daha küçük boyutta bir son ek öğesi kullanın
- Alttaki etiketler küçük büyük harf veya büyük harf soluk metin
