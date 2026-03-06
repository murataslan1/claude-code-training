> 📌 Bu dosya iki dilde sunulmuştur. / This file is presented in two languages.

---

# 🇬🇧 English

# CLAUDE.md — Frontend Website Rules

## Always Do First
- **Invoke the `frontend-design` skill** before writing any frontend code, every session, no exceptions.

## Reference Images
- If a reference image is provided: match layout, spacing, typography, and color exactly. Swap in placeholder content (images via `https://placehold.co/`, generic copy). Do not improve or add to the design.
- If no reference image: design from scratch with high craft (see guardrails below).
- Screenshot your output, compare against reference, fix mismatches, re-screenshot. Do at least 2 comparison rounds. Stop only when no visible differences remain or user says so.

## Local Server
- **Always serve on localhost** — never screenshot a `file:///` URL.
- Start the dev server: `node serve.mjs` (serves the project root at `http://localhost:3000`)
- `serve.mjs` lives in the project root. Start it in the background before taking any screenshots.
- If the server is already running, do not start a second instance.

## Screenshot Workflow
- **Always screenshot from localhost:** `node screenshot.mjs http://localhost:3000`
- Screenshots are saved automatically to `./temporary screenshots/screenshot-N.png` (auto-incremented, never overwritten).
- Optional label suffix: `node screenshot.mjs http://localhost:3000 label` → saves as `screenshot-N-label.png`
- `screenshot.mjs` lives in the project root. Use it as-is.
- After screenshotting, read the PNG from `temporary screenshots/` with the Read tool — Claude can see and analyze the image directly.
- When comparing, be specific: "heading is 32px but reference shows ~24px", "card gap is 16px but should be 24px"
- Check: spacing/padding, font size/weight/line-height, colors (exact hex), alignment, border-radius, shadows, image sizing

## Output Defaults
- Single `index.html` file, all styles inline, unless user says otherwise
- Tailwind CSS via CDN: `<script src="https://cdn.tailwindcss.com"></script>`
- Placeholder images: `https://placehold.co/WIDTHxHEIGHT`
- Mobile-first responsive

## Brand Assets
- Always check the `brand_assets/` folder before designing. It may contain logos, color guides, style guides, or images.
- If assets exist there, use them. Do not use placeholders where real assets are available.
- If a logo is present, use it. If a color palette is defined, use those exact values — do not invent brand colors.

## Anti-Generic Guardrails
- **Colors:** Never use default Tailwind palette (indigo-500, blue-600, etc.). Pick a custom brand color and derive from it.
- **Shadows:** Never use flat `shadow-md`. Use layered, color-tinted shadows with low opacity.
- **Typography:** Never use the same font for headings and body. Pair a display/serif with a clean sans. Apply tight tracking (`-0.03em`) on large headings, generous line-height (`1.7`) on body.
- **Gradients:** Layer multiple radial gradients. Add grain/texture via SVG noise filter for depth.
- **Animations:** Only animate `transform` and `opacity`. Never `transition-all`. Use spring-style easing.
- **Interactive states:** Every clickable element needs hover, focus-visible, and active states. No exceptions.
- **Images:** Add a gradient overlay (`bg-gradient-to-t from-black/60`) and a color treatment layer with `mix-blend-multiply`.
- **Spacing:** Use intentional, consistent spacing tokens — not random Tailwind steps.
- **Depth:** Surfaces should have a layering system (base → elevated → floating), not all sit at the same z-plane.

## Hard Rules
- Do not add sections, features, or content not in the reference
- Do not "improve" a reference design — match it
- Do not stop after one screenshot pass
- Do not use `transition-all`
- Do not use default Tailwind blue/indigo as primary color

---

# 🇹🇷 Türkçe

# CLAUDE.md — Frontend Web Sitesi Kuralları

## Her Zaman Önce Yap
- **Her oturumda**, frontend kodu yazmadan önce `frontend-design` skill'ini çağır. İstisna yok.

## Referans Görseller
- Referans görsel verilmişse: düzeni, boşlukları, tipografiyi ve renkleri birebir eşleştir. Yer tutucu içerik kullan (görseller için `https://placehold.co/`, genel metin). Tasarımı iyileştirme veya ekleme yapma.
- Referans görsel verilmemişse: sıfırdan yüksek kalitede tasarla (aşağıdaki koruma kurallarına bak).
- Çıktının ekran görüntüsünü al, referansla karşılaştır, uyumsuzlukları düzelt, tekrar ekran görüntüsü al. En az 2 karşılaştırma turu yap. Yalnızca görünür fark kalmadığında veya kullanıcı durmanı söylediğinde dur.

## Yerel Sunucu
- **Her zaman localhost üzerinden sun** — asla `file:///` URL'sinin ekran görüntüsünü alma.
- Geliştirme sunucusunu başlat: `node serve.mjs` (proje kök dizinini `http://localhost:3000` adresinde sunar)
- `serve.mjs` proje kök dizinindedir. Herhangi bir ekran görüntüsü almadan önce arka planda başlat.
- Sunucu zaten çalışıyorsa, ikinci bir örnek başlatma.

## Ekran Görüntüsü Workflow'u
- **Her zaman localhost'tan ekran görüntüsü al:** `node screenshot.mjs http://localhost:3000`
- Ekran görüntüleri otomatik olarak `./temporary screenshots/screenshot-N.png` konumuna kaydedilir (otomatik artan numara, asla üzerine yazılmaz).
- İsteğe bağlı etiket eki: `node screenshot.mjs http://localhost:3000 label` → `screenshot-N-label.png` olarak kaydedilir
- `screenshot.mjs` proje kök dizinindedir. Olduğu gibi kullan.
- Ekran görüntüsü aldıktan sonra, Read tool'u ile `temporary screenshots/` klasöründen PNG'yi oku — Claude görseli doğrudan görebilir ve analiz edebilir.
- Karşılaştırırken spesifik ol: "başlık 32px ama referansta ~24px görünüyor", "kart aralığı 16px ama 24px olmalı"
- Kontrol et: boşluk/padding, yazı boyutu/ağırlığı/satır yüksekliği, renkler (tam hex kodu), hizalama, border-radius, gölgeler, görsel boyutları

## Varsayılan Çıktı Ayarları
- Kullanıcı aksini belirtmedikçe, tüm stiller satır içi olacak şekilde tek `index.html` dosyası
- CDN üzerinden Tailwind CSS: `<script src="https://cdn.tailwindcss.com"></script>`
- Yer tutucu görseller: `https://placehold.co/WIDTHxHEIGHT`
- Mobile-first responsive tasarım

## Marka Varlıkları
- Tasarıma başlamadan önce her zaman `brand_assets/` klasörünü kontrol et. Logo, renk kılavuzu, stil kılavuzu veya görseller içerebilir.
- Orada varlıklar varsa kullan. Gerçek varlıklar mevcutken yer tutucu kullanma.
- Logo varsa kullan. Renk paleti tanımlanmışsa, tam o değerleri kullan — marka renkleri uydurma.

## Sıradan Tasarıma Karşı Koruma Kuralları
- **Renkler:** Varsayılan Tailwind paletini (indigo-500, blue-600 vb.) asla kullanma. Özel bir marka rengi seç ve ondan türet.
- **Gölgeler:** Düz `shadow-md` asla kullanma. Düşük opaklıkla katmanlı, renkle tonlanmış gölgeler kullan.
- **Tipografi:** Başlıklar ve gövde metni için asla aynı yazı tipini kullanma. Bir display/serif yazı tipini temiz bir sans ile eşleştir. Büyük başlıklarda sıkı harf aralığı (`-0.03em`), gövde metninde geniş satır yüksekliği (`1.7`) uygula.
- **Gradientler:** Birden fazla radial gradient katmanla. Derinlik için SVG noise filtresiyle doku/taneciklik ekle.
- **Animasyonlar:** Yalnızca `transform` ve `opacity` animasyonu yap. Asla `transition-all` kullanma. Spring tarzı easing kullan.
- **Etkileşim durumları:** Her tıklanabilir öğenin hover, focus-visible ve active durumları olmalı. İstisna yok.
- **Görseller:** Gradient overlay (`bg-gradient-to-t from-black/60`) ve `mix-blend-multiply` ile renk işleme katmanı ekle.
- **Boşluklar:** Rastgele Tailwind adımları değil, bilinçli ve tutarlı boşluk token'ları kullan.
- **Derinlik:** Yüzeylerin bir katmanlama sistemi olmalı (taban → yükseltilmiş → yüzen), hepsi aynı z düzleminde olmamalı.

## Kesin Kurallar
- Referansta olmayan bölüm, özellik veya içerik ekleme
- Referans tasarımı "iyileştirme" — birebir eşleştir
- Tek bir ekran görüntüsü turundan sonra durma
- `transition-all` kullanma
- Varsayılan Tailwind blue/indigo'yu birincil renk olarak kullanma
