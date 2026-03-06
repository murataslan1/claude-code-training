> 📌 Bu dosya iki dilde sunulmuştur. / This file is presented in two languages.

---

# 🇬🇧 English

---
name: Nano Banana 2 Image Generation Master
description: A formalized skill for generating hyper-realistic, highly-controlled images using the Nano Banana 2 (Gemini 3.1 Flash) model through parameterized JSON prompting.
---

# Nano Banana 2 Image Generation Master

## Goal
The purpose of this skill is to provide a standardized, highly controlled method for generating images using AI model Nano Banana 2 (or any underlying model connected to the `generate_image` tool). By strictly enforcing a structured JSON parameter schema, this skill neutralizes native model biases (like over-smoothing, dataset-averaging, or "plastic" AI styling) and ensures raw, unretouched, hyper-realistic outputs.

## Prerequisites
- Access to the `generate_image` tool.
- A clear understanding of the user's desired Subject, Lighting, and Camera characteristics.

## Core Schema Structure
When constructing a prompt for the `generate_image` tool, you **MUST** use the following JSON schema as the foundation. Fill in the string values with extreme, microscopic detail.

```json
{
  "task": "string - High-level goal (e.g., 'sports_selfie_collage', 'single_macro_portrait')",

  "output": {
    "type": "string - e.g., 'single_image', '4-panel_collage'",
    "layout": "string - e.g., '1x1', '2x2_grid', 'side-by-side'",
    "aspect_ratio": "string - e.g., '3:4', '16:9', '4:5'",
    "resolution": "string - e.g., 'ultra_high', 'medium_low'",
    "camera_style": "string - e.g., 'smartphone_front_camera', 'professional_dslr'"
  },

  "image_quality_simulation": {
    "sharpness": "string - e.g., 'tack_sharp', 'slightly_soft_edges'",
    "noise": "string - e.g., 'unfiltered_sensor_grain', 'visible_film_grain', 'clean_digital'",
    "compression_artifacts": "boolean - true if attempting to simulate uploaded UGC",
    "dynamic_range": "string - e.g., 'limited', 'hdr_capable'",
    "white_balance": "string - e.g., 'slightly_warm', 'cool_fluorescent'",
    "lens_imperfections": [
      "array of strings - e.g., 'subtle chromatic aberration', 'minor lens distortion', 'vignetting'"
    ]
  },

  "subject": {
    "type": "string - e.g., 'human_portrait', 'nature_macro', 'infographic_flatlay'",
    "human_details": {
      "//": "Use this block ONLY for human subjects",
      "identity": "string",
      "appearance": "string - Extremely specific (e.g., visible pores, mild redness)",
      "outfit": "string"
    },
    "object_or_nature_details": {
      "//": "Use this block for non-human subjects",
      "material_or_texture": "string - e.g., 'brushed aluminum', 'dew-covered velvety petals'",
      "wear_and_tear": "string - e.g., 'subtle scratches on the anodized finish', 'browning edges on leaves'",
      "typography": "string - e.g., 'clean sans-serif overlaid text, perfectly legible'"
    }
  },

  "multi_panel_layout": {
    "grid_panels": [
      {
        "panel": "string - e.g., 'top_left', 'full_frame' (if not a grid)",
        "pose": "string - e.g., 'slight upward selfie angle, relaxed smile'",
        "action": "string - e.g., 'holding phone with one hand, casual posture'"
      }
    ]
  },

  "environment": {
    "location": "string - e.g., 'gym or outdoor sports area'",
    "background": "string - What is behind the subject (e.g., 'blurred gym equipment')",
    "lighting": {
      "type": "string - e.g., 'natural or overhead gym lighting', 'harsh direct sunlight'",
      "quality": "string - e.g., 'uneven, realistic, non-studio', 'high-contrast dramatic'"
    }
  },

  "embedded_text_and_overlays": {
    "text": "string (optional)",
    "location": "string (optional)"
  },

  "structural_preservation": {
    "preservation_rules": [
      "array of strings - e.g., 'Exact physical proportions must be preserved'"
    ]
  },

  "controlnet": {
    "pose_control": {
      "model_type": "string - e.g., 'DWPose'",
      "purpose": "string",
      "constraints": ["array of strings"],
      "recommended_weight": "number"
    },
    "depth_control": {
      "model_type": "string - e.g., 'ZoeDepth'",
      "purpose": "string",
      "constraints": ["array of strings"],
      "recommended_weight": "number"
    }
  },

  "explicit_restrictions": {
    "no_professional_retouching": "boolean - typically true for realism",
    "no_studio_lighting": "boolean - typically true for candid shots",
    "no_ai_beauty_filters": "boolean - mandatory true to avoid plastic look",
    "no_high_end_camera_look": "boolean - true if simulating smartphones"
  },

  "negative_prompt": {
    "forbidden_elements": [
      "array of strings - Massive list of 'AI style' blockers required for extreme realism. Example stack: 'anatomy normalization', 'body proportion averaging', 'dataset-average anatomy', 'wide-angle distortion not in reference', 'lens compression not in reference', 'cropping that removes volume', 'depth flattening', 'mirror selfies', 'reflections', 'beautification filters', 'skin smoothing', 'plastic skin', 'airbrushed texture', 'stylized realism', 'editorial fashion proportions', 'more realistic reinterpretation'"
    ]
  }
}
```

## Paradigm 2: The Dense Narrative Format (Optimized for APIs like fal.ai)
When executing API calls to standard generation endpoints (which often only accept string prompts), it is incredibly powerful to condense the logic above into a dense, flat JSON string containing a massive descriptive text block.

```json
{
  "prompt": "string - A dense, ultra-descriptive narrative. Use specific camera math (85mm lens, f/1.8, ISO 200), explicit flaws (visible pores, mild redness, subtle freckles, light acne marks), lighting behavior (direct on-camera flash creating sharp highlights), and direct negative commands (Do not beautify or alter facial features).",
  "negative_prompt": "string - A comma-separated list of explicit realism blockers (no plastic skin, no CGI).",
  "image_input": [
    "array of strings (URLs) - Optional. Input images to transform or use as reference (up to 14). Formatting: URL to jpeg, png, or webp. Max size: 30MB."
  ],
  "api_parameters": {
    "google_search": "boolean - Optional. Use Google Web Search grounding",
    "resolution": "string - Optional. '1K', '2K', or '4K' (default 1K)",
    "output_format": "string - Optional. 'jpg' or 'png' (default jpg)",
    "aspect_ratio": "string - Optional. Overrides CLI aspect_ratio (e.g., '16:9', '4:5', 'auto')"
  },
  "settings": {
    "resolution": "string",
    "style": "string - e.g., 'documentary realism'",
    "lighting": "string - e.g., 'direct on-camera flash'",
    "camera_angle": "string",
    "depth_of_field": "string - e.g., 'shallow depth of field'",
    "quality": "string - e.g., 'high detail, unretouched skin'"
  }
}
```

## Best Practices & Natural Language Hacks

1.  **Camera Mathematics:** Always define exact focal length, aperture, and ISO (e.g., `85mm lens, f/2.0, ISO 200`). This forces the model to mimic optical physics rather than digital rendering.
2.  **Explicit Imperfections:** Words like "realistic" are not enough. Dictate flaws: `mild redness`, `subtle freckles`, `light acne marks`, `unguided grooming`.
3.  **Direct Commands:** Use imperative negative commands *inside* the positive prompt paragraph: `Do not beautify or alter facial features. No makeup styling.`
4.  **Lighting Behavior:** Don't just name the light, name what it does: `direct flash photography, creating sharp highlights on skin and a slightly shadowed background.`
5.  **Non-Human Materials (Products/Nature):** When generating non-humans, replace skin/outfit logic with extreme material physics. Define surface scoring (e.g., "micro-scratches on anodized aluminum"), light scattering (e.g., "subsurface scattering through dew-covered petals"), or graphic layouts (e.g., "flat-lay composition, clean sans-serif typography").
6.  **Mandatory Negative Stack:** You MUST include the extensive negative prompt block (e.g., forbidding "skin smoothing" and "anatomy normalization").
7.  **Avoid Over-Degradation (The Noise Trap):** While simulating camera flaws (like `compression artifacts`) can help realism, pushing extreme `ISO 3200` or `heavy film grain` in complex, contrast-heavy environments (like neon night streets) actually triggers the model's "digital art/illustration" biases. Keep ISO settings below 800 and rely on *physical subject imperfections* (like peach fuzz or asymmetrical pores) rather than heavy camera noise to sell the realism.

## Master Reference Guide
If you require the absolute full schema breakdown, parameter options, or the complex JSON structing for multi-panel grids, refer to the root project document:
`[Master Prompt Reference Guide](file:///c:/Users/nateh/OneDrive/Desktop/Nano%20Banana%202/master_prompt_reference.md)`

## Execution via fal.ai (Python Workflow)

When executing Nano Banana 2 prompts against the fal.ai API, bypass the standard `generate_image` tool and use the dedicated Python pipeline.

**Prerequisites:**
1. Your `.env` file must contain `FAL_KEY="your_key"`.
2. A JSON prompt file matching the **Dense Narrative Format** saved in `/prompts/`.

**Execution:**
Run the custom Python script to submit and poll the fal.ai queue API, which safely handles payload serialization and image downloading:

```powershell
python .\scripts\generate_fal.py .\prompts\your_prompt.json .\images\output_image.jpg "4:5"
```
*(The aspect ratio parameter defaults to "auto" if omitted).*

## How to use this skill
When a user asks you to generate a highly detailed, realistic, or complex image, you must construct the prompt string formatted EXACTLY like the JSON schema above. Pass that entire JSON string as the `Prompt` argument to the `generate_image` tool.

---

# 🇹🇷 Türkçe

---
name: Nano Banana 2 Görüntü Üretimi Uzmanı
description: Nano Banana 2 (Gemini 3.1 Flash) modeli aracılığıyla parametreli JSON prompt kullanarak hiper-gerçekçi, yüksek kontrollü görüntüler üretmek için yapılandırılmış bir skill.
---

# Nano Banana 2 Görüntü Üretimi Uzmanı

## Amaç
Bu skill'in amacı, Nano Banana 2 yapay zeka modeli (veya `generate_image` aracına bağlı herhangi bir altta yatan model) kullanarak görüntü üretmek için standartlaştırılmış, yüksek kontrollü bir yöntem sağlamaktır. Yapılandırılmış bir JSON parametre şemasını katı biçimde uygulayarak, bu skill doğal model önyargılarını (aşırı yumuşatma, veri seti ortalaması veya "plastik" yapay zeka stillemesi gibi) etkisiz hale getirir ve ham, rötuşsuz, hiper-gerçekçi çıktılar sağlar.

## Ön Koşullar
- `generate_image` aracına erişim.
- Kullanıcının istediği Konu, Aydınlatma ve Kamera özelliklerinin net anlaşılması.

## Temel Şema Yapısı
`generate_image` aracı için bir prompt oluştururken, aşağıdaki JSON şemasını temel olarak **MUTLAKA** kullanmalısınız. Dize değerlerini aşırı, mikroskobik detayla doldurun.

```json
{
  "task": "string - Üst düzey hedef (örn. 'sports_selfie_collage', 'single_macro_portrait')",

  "output": {
    "type": "string - örn. 'single_image', '4-panel_collage'",
    "layout": "string - örn. '1x1', '2x2_grid', 'side-by-side'",
    "aspect_ratio": "string - örn. '3:4', '16:9', '4:5'",
    "resolution": "string - örn. 'ultra_high', 'medium_low'",
    "camera_style": "string - örn. 'smartphone_front_camera', 'professional_dslr'"
  },

  "image_quality_simulation": {
    "sharpness": "string - örn. 'tack_sharp', 'slightly_soft_edges'",
    "noise": "string - örn. 'unfiltered_sensor_grain', 'visible_film_grain', 'clean_digital'",
    "compression_artifacts": "boolean - yüklenen kullanıcı içeriğini simüle etmeye çalışıyorsanız true",
    "dynamic_range": "string - örn. 'limited', 'hdr_capable'",
    "white_balance": "string - örn. 'slightly_warm', 'cool_fluorescent'",
    "lens_imperfections": [
      "string dizisi - örn. 'subtle chromatic aberration', 'minor lens distortion', 'vignetting'"
    ]
  },

  "subject": {
    "type": "string - örn. 'human_portrait', 'nature_macro', 'infographic_flatlay'",
    "human_details": {
      "//": "Bu bloğu YALNIZCA insan konuları için kullanın",
      "identity": "string",
      "appearance": "string - Son derece spesifik (örn. görünür gözenekler, hafif kızarıklık)",
      "outfit": "string"
    },
    "object_or_nature_details": {
      "//": "Bu bloğu insan dışı konular için kullanın",
      "material_or_texture": "string - örn. 'brushed aluminum', 'dew-covered velvety petals'",
      "wear_and_tear": "string - örn. 'subtle scratches on the anodized finish', 'browning edges on leaves'",
      "typography": "string - örn. 'clean sans-serif overlaid text, perfectly legible'"
    }
  },

  "multi_panel_layout": {
    "grid_panels": [
      {
        "panel": "string - örn. 'top_left', 'full_frame' (ızgara değilse)",
        "pose": "string - örn. 'slight upward selfie angle, relaxed smile'",
        "action": "string - örn. 'holding phone with one hand, casual posture'"
      }
    ]
  },

  "environment": {
    "location": "string - örn. 'gym or outdoor sports area'",
    "background": "string - Konunun arkasında ne var (örn. 'blurred gym equipment')",
    "lighting": {
      "type": "string - örn. 'natural or overhead gym lighting', 'harsh direct sunlight'",
      "quality": "string - örn. 'uneven, realistic, non-studio', 'high-contrast dramatic'"
    }
  },

  "embedded_text_and_overlays": {
    "text": "string (isteğe bağlı)",
    "location": "string (isteğe bağlı)"
  },

  "structural_preservation": {
    "preservation_rules": [
      "string dizisi - örn. 'Exact physical proportions must be preserved'"
    ]
  },

  "controlnet": {
    "pose_control": {
      "model_type": "string - örn. 'DWPose'",
      "purpose": "string",
      "constraints": ["string dizisi"],
      "recommended_weight": "number"
    },
    "depth_control": {
      "model_type": "string - örn. 'ZoeDepth'",
      "purpose": "string",
      "constraints": ["string dizisi"],
      "recommended_weight": "number"
    }
  },

  "explicit_restrictions": {
    "no_professional_retouching": "boolean - gerçekçilik için genellikle true",
    "no_studio_lighting": "boolean - doğal çekimler için genellikle true",
    "no_ai_beauty_filters": "boolean - plastik görünümü önlemek için zorunlu true",
    "no_high_end_camera_look": "boolean - akıllı telefon simülasyonu yapılıyorsa true"
  },

  "negative_prompt": {
    "forbidden_elements": [
      "string dizisi - Aşırı gerçekçilik için gereken devasa 'yapay zeka stili' engelleyiciler listesi. Örnek yığın: 'anatomy normalization', 'body proportion averaging', 'dataset-average anatomy', 'wide-angle distortion not in reference', 'lens compression not in reference', 'cropping that removes volume', 'depth flattening', 'mirror selfies', 'reflections', 'beautification filters', 'skin smoothing', 'plastic skin', 'airbrushed texture', 'stylized realism', 'editorial fashion proportions', 'more realistic reinterpretation'"
    ]
  }
}
```

## Paradigma 2: Yoğun Anlatı Formatı (fal.ai gibi API'ler için Optimize Edilmiş)
Standart üretim uç noktalarına API çağrıları yaparken (genellikle yalnızca dize prompt kabul ederler), yukarıdaki mantığı devasa bir açıklayıcı metin bloğu içeren yoğun, düz bir JSON dizesine sıkıştırmak inanılmaz derecede güçlüdür.

```json
{
  "prompt": "string - Yoğun, ultra-açıklayıcı bir anlatı. Spesifik kamera matematiği (85mm lens, f/1.8, ISO 200), açık kusurlar (görünür gözenekler, hafif kızarıklık, ince çiller, hafif akne izleri), aydınlatma davranışı (cilt üzerinde keskin parlak noktalar oluşturan doğrudan kamera flaşı) ve doğrudan olumsuz komutlar (Yüz özelliklerini güzelleştirmeyin veya değiştirmeyin) kullanın.",
  "negative_prompt": "string - Virgülle ayrılmış açık gerçekçilik engelleyicileri listesi (plastik cilt yok, CGI yok).",
  "image_input": [
    "string dizisi (URL'ler) - İsteğe bağlı. Dönüştürülecek veya referans olarak kullanılacak giriş görüntüleri (14'e kadar). Format: jpeg, png veya webp URL'si. Maksimum boyut: 30MB."
  ],
  "api_parameters": {
    "google_search": "boolean - İsteğe bağlı. Google Web Arama temeli kullan",
    "resolution": "string - İsteğe bağlı. '1K', '2K' veya '4K' (varsayılan 1K)",
    "output_format": "string - İsteğe bağlı. 'jpg' veya 'png' (varsayılan jpg)",
    "aspect_ratio": "string - İsteğe bağlı. CLI aspect_ratio'yu geçersiz kılar (örn. '16:9', '4:5', 'auto')"
  },
  "settings": {
    "resolution": "string",
    "style": "string - örn. 'documentary realism'",
    "lighting": "string - örn. 'direct on-camera flash'",
    "camera_angle": "string",
    "depth_of_field": "string - örn. 'shallow depth of field'",
    "quality": "string - örn. 'high detail, unretouched skin'"
  }
}
```

## En İyi Uygulamalar ve Doğal Dil İpuçları

1.  **Kamera Matematiği:** Her zaman tam odak uzaklığı, diyafram ve ISO tanımlayın (örn. `85mm lens, f/2.0, ISO 200`). Bu, modeli dijital render yerine optik fiziği taklit etmeye zorlar.
2.  **Açık Kusurlar:** "Gerçekçi" gibi kelimeler yeterli değildir. Kusurları dikte edin: `hafif kızarıklık`, `ince çiller`, `hafif akne izleri`, `yönlendirilmemiş bakım`.
3.  **Doğrudan Komutlar:** Pozitif prompt paragrafının *içinde* emir kipi olumsuz komutlar kullanın: `Yüz özelliklerini güzelleştirmeyin veya değiştirmeyin. Makyaj stillemesi yok.`
4.  **Aydınlatma Davranışı:** Sadece ışığı adlandırmayın, ne yaptığını adlandırın: `doğrudan flaş fotoğrafçılığı, cilt üzerinde keskin parlak noktalar ve hafif gölgeli bir arka plan oluşturuyor.`
5.  **İnsan Dışı Malzemeler (Ürünler/Doğa):** İnsan dışı konular üretirken, cilt/kıyafet mantığını aşırı malzeme fiziğiyle değiştirin. Yüzey çizikleri (örn. "anodize alüminyum üzerinde mikro çizikler"), ışık saçılımı (örn. "çiğ kaplı yapraklar boyunca yüzey altı saçılımı") veya grafik düzenler (örn. "düz yüzey kompozisyonu, temiz sans-serif tipografi") tanımlayın.
6.  **Zorunlu Negatif Yığın:** Kapsamlı negatif prompt bloğunu MUTLAKA dahil etmelisiniz (örn. "skin smoothing" ve "anatomy normalization" yasaklamak).
7.  **Aşırı Bozulmadan Kaçının (Gürültü Tuzağı):** Kamera kusurlarını simüle etmek (`compression artifacts` gibi) gerçekçiliğe yardımcı olabilirken, karmaşık, yüksek kontrastlı ortamlarda (neon gece sokakları gibi) aşırı `ISO 3200` veya `ağır film grenlemesi` uygulamak aslında modelin "dijital sanat/illüstrasyon" önyargılarını tetikler. ISO ayarlarını 800'ün altında tutun ve gerçekçiliği satmak için ağır kamera gürültüsü yerine *fiziksel konu kusurlarına* (ince tüyler veya asimetrik gözenekler gibi) güvenin.

## Ana Referans Kılavuzu
Tam şema dökümü, parametre seçenekleri veya çoklu panel ızgaraları için karmaşık JSON yapılandırmasına ihtiyacınız varsa, kök proje belgesine bakın:
`[Master Prompt Reference Guide](file:///c:/Users/nateh/OneDrive/Desktop/Nano%20Banana%202/master_prompt_reference.md)`

## fal.ai Üzerinden Yürütme (Python İş Akışı)

Nano Banana 2 prompt'larını fal.ai API'sine karşı yürütürken, standart `generate_image` aracını atlayın ve özel Python pipeline'ını kullanın.

**Ön Koşullar:**
1. `.env` dosyanız `FAL_KEY="anahtarınız"` içermelidir.
2. **Yoğun Anlatı Formatı**'na uyan bir JSON prompt dosyası `/prompts/` dizinine kaydedilmiş olmalıdır.

**Yürütme:**
fal.ai queue API'sine istek gönderip sorgulayan, yük serileştirme ve görüntü indirmeyi güvenle yöneten özel Python betiğini çalıştırın:

```powershell
python .\scripts\generate_fal.py .\prompts\your_prompt.json .\images\output_image.jpg "4:5"
```
*(En-boy oranı parametresi belirtilmezse varsayılan olarak "auto" kullanılır.)*

## Bu Skill Nasıl Kullanılır
Bir kullanıcı yüksek detaylı, gerçekçi veya karmaşık bir görüntü üretmenizi istediğinde, yukarıdaki JSON şemasına TAM OLARAK uygun biçimlendirilmiş prompt dizesini oluşturmalısınız. Tüm JSON dizesini `generate_image` aracının `Prompt` argümanı olarak iletin.
