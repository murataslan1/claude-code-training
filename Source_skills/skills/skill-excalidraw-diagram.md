> 📌 Bu dosya iki dilde sunulmuştur. / This file is presented in two languages.

---

# 🇬🇧 English

---
name: excalidraw-diagram
description: Use when someone asks to draw a diagram, make an Excalidraw diagram, or build an editable diagram. Default for all diagram requests.
---

## Workflow

### Step 1: Understand the request
Before generating anything, make sure you know:
- What concept or system are they diagramming?
- What are the major components or sections?
- What is the flow or relationship between them?

If the request is vague (e.g., "make a diagram of Docker"), ask 1-2 clarifying questions:
- What specific aspect? (architecture, networking, volumes, etc.)
- What level of detail? (high-level overview vs. detailed internals)

### Step 2: Research if needed
If you're not confident about the technical accuracy of the concept, research it before diagramming. Verify:
- Correct component names and relationships
- Proper hierarchy and nesting
- Accurate data flow direction

### Step 3: Plan the layout
Before writing any JSON, sketch the layout mentally:
- What are the major sections? (left-to-right or top-to-bottom)
- What is nested inside what?
- What arrows connect what?

Write down the section plan:
```
[Section A: w=170] --40px gap-- [Section B: w=170] --40px gap-- [Section C: w=640]
```

### Step 4: Generate elements
Build elements in order:
1. Outer boxes / containers first
2. Section header text
3. Nested elements (top to bottom within each section)
4. Arrows and arrow labels last

### Step 5: Save and deliver
1. Save to `[concept-slug].excalidraw` in the current directory
2. Show the full JSON in a code block so the user can copy it directly
3. Briefly describe what the diagram shows and what each color zone represents
4. Tell the user how to use the file:

> **How to view and edit your diagram:**
> - Go to excalidraw.com (free, no account needed)
> - Option A: Click the menu (top-left hamburger icon) > "Open" > select the `.excalidraw` file
> - Option B: Copy the JSON code block above, open excalidraw.com, and paste it with Ctrl+V / Cmd+V
> - Every element is fully editable -- drag to move, grab handles to resize, double-click to edit text

### Step 6: Handle feedback
If the user asks for changes:
- Shifting an element = update x/y on that element + all elements that depend on it
- Changing text = update both `text` and `originalText` fields
- Adding a zone = assign it a new color from the palette, keep spacing consistent
- If a diagram gets complex (20+ elements), build it section by section to avoid coordinate errors

---

## Critical Rule: Text Contrast

Text inside colored shapes must be readable. Use `#1e1e1e` (near-black) or `#343a40` (dark charcoal) for all text inside filled shapes. Never use the zone's stroke color for text sitting on that zone's background (e.g., yellow text on a yellow card is unreadable). Reserve the zone's strokeColor for shape borders and arrows only.

---

## Design Principles

**Color tells the story:** One color per logical zone. Everything in the "input" zone is blue. Everything in the "output" zone is green. The viewer should understand structure before reading a word.

**Nesting shows containment:** If X lives inside Y, X's box is drawn inside Y's box with consistent padding. Coordinates are absolute, not relative: `child_x = parent_x + padding`.

**Labels are short:** 2-5 words per label. Longer explanations become annotations with smaller fontSize and muted color (`#868e96`).

**White space is structure:** 15px minimum gap between siblings. 40px minimum between major sections.

**Arrows carry intent:** Color arrows to match purpose. Label every non-obvious arrow.

---

## Layout System

Always plan coordinates before writing JSON.

1. Identify major sections (left-to-right or top-to-bottom)
2. Assign fixed width and starting x to each section
3. Calculate gaps: 40-60px between major sections, 15-25px between siblings
4. Work top-to-bottom within sections: `next_y = current_y + current_height + gap`

**Padding rules:**
- Outer box to inner label: 8-10px top offset
- Outer box to nested box: 10-15px offset on all sides
- Sibling elements: 10-15px gap

**Text width trick:** Set text width = parent box width. Text centers automatically when `textAlign: "center"`.

**Arrow labels:** Position as separate text elements, 20-25px above the arrow's midpoint y, with width and x matching the arrow.

**Coordinate math example:**
```
Section A: x=30,  w=170  -> right edge = 200
Gap:                        40px
Section B: x=240, w=170  -> right edge = 410
Gap:                        40px
Section C: x=450, w=600  -> right edge = 1050
```

---

## Color System

| Zone | Use for | strokeColor | backgroundColor |
|------|---------|-------------|-----------------|
| Blue | Input, source, external services | `#1971c2` | `#e7f5ff` |
| Yellow | Processing, transformation | `#f59f00` | `#fff9db` |
| Green | Output, containers, success | `#2f9e44` | `#d3f9d8` |
| Purple | Shared layers, infrastructure | `#862e9c` | `#f3d9fa` |
| Red | Host OS, warnings, errors | `#c92a2a` | `#ffe3e3` |
| Gray | Hardware, neutral containers | `#495057` | `#f8f9fa` |

For nested elements, vary the fill intensity:
- Outer: lightest (e.g., `#d3f9d8`)
- Inner: medium (e.g., `#8ce99a`)
- Deep inner: light-medium (e.g., `#b2f2bb`)

---

## Typography Scale

| Role | fontSize | fontFamily |
|------|----------|------------|
| Diagram title | 32-36 | 1 (Virgil) |
| Section header | 20-24 | 1 |
| Element label | 16-18 | 1 |
| Annotation | 14-15 | 1 |
| Small note | 12-13 | 1 |
| Code label | 14-16 | 3 (Cascadia) |

Text width = parent box width. Text x/y offset ~8-10px from box x/y for padding.

---

## Element Schema

Every element needs these base fields. Do not omit any.

### Base fields (all types)
```json
{
  "id": "unique-string",
  "type": "rectangle|ellipse|diamond|arrow|line|text|freedraw",
  "x": 0, "y": 0,
  "width": 100, "height": 50,
  "angle": 0,
  "strokeColor": "#1e1e1e",
  "backgroundColor": "transparent",
  "fillStyle": "solid",
  "strokeWidth": 2,
  "strokeStyle": "solid",
  "roughness": 1,
  "opacity": 100,
  "groupIds": [],
  "frameId": null,
  "roundness": null,
  "boundElements": [],
  "updated": 1,
  "link": null,
  "locked": false
}
```

### Text fields (add to base)
```json
{
  "text": "Label text",
  "fontSize": 16,
  "fontFamily": 1,
  "textAlign": "center",
  "verticalAlign": "top",
  "containerId": null,
  "originalText": "Label text",
  "lineHeight": 1.25
}
```

### Arrow fields (add to base)
```json
{
  "points": [[0, 0], [100, 0]],
  "lastCommittedPoint": null,
  "startBinding": null,
  "endBinding": null,
  "startArrowhead": null,
  "endArrowhead": "arrow"
}
```

### Key values
- **fontFamily:** 1 = Virgil (handwritten, default), 2 = Helvetica, 3 = Cascadia (monospace)
- **roughness:** 0 = smooth, 1 = slightly rough (default Excalidraw feel), 2 = very rough
- **fillStyle:** `"solid"` for clean diagrams, `"hachure"` for classic Excalidraw hatching
- **roundness:** `null` = sharp corners, `{"type": 3}` = rounded rectangles, `{"type": 2}` = curved arrows
- **strokeStyle:** `"solid"`, `"dashed"` (optional connections), `"dotted"`

---

## Common Patterns

### Labeled box
```
[Rect: x, y, w, h]
[Title text: x, y+10, w, fontSize=18]
[Subtitle: x, y+38, w, fontSize=14, strokeColor=#868e96]
```

### Nested container
```
[Host rect: x=0, y=0, w=640, h=500]
[Host label: x=0, y=10, w=640]
[Item 1: x=15, y=50, w=190, h=200]
[Item 2: x=225, y=50, w=190, h=200]
[Item 3: x=435, y=50, w=190, h=200]
```

### Arrow with label
```
[Arrow: x=start_x, y=mid_y, width=gap_width, points=[[0,0],[gap_width,0]]]
[Label: x=start_x, y=mid_y-25, width=gap_width, textAlign=center]
```

---

## JSON Wrapper

Every diagram uses this shell:
```json
{
  "type": "excalidraw",
  "version": 2,
  "source": "https://excalidraw.com",
  "elements": [ ... ],
  "appState": {
    "gridSize": null,
    "viewBackgroundColor": "#ffffff"
  },
  "files": {}
}
```

---

# 🇹🇷 Türkçe

---
name: excalidraw-diagram
description: Birisi diyagram çizmek, Excalidraw diyagramı yapmak veya düzenlenebilir diyagram oluşturmak istediğinde kullanılır. Tüm diyagram talepleri için varsayılan skill.
---

## İş Akışı

### Adım 1: Talebi anla
Herhangi bir şey üretmeden önce şunları bildiğinizden emin olun:
- Hangi kavram veya sistem diyagramlanıyor?
- Ana bileşenler veya bölümler nelerdir?
- Aralarındaki akış veya ilişki nedir?

Talep belirsizse (örn. "Docker diyagramı yap"), 1-2 netleştirici soru sorun:
- Hangi belirli yön? (mimari, ağ yapısı, volume'lar vb.)
- Hangi detay seviyesi? (üst düzey genel bakış vs. ayrıntılı iç yapı)

### Adım 2: Gerekirse araştır
Kavramın teknik doğruluğundan emin değilseniz, diyagramlamadan önce araştırın. Doğrulayın:
- Doğru bileşen adları ve ilişkiler
- Uygun hiyerarşi ve iç içe geçme
- Doğru veri akışı yönü

### Adım 3: Düzeni planla
JSON yazmadan önce düzeni zihinsel olarak çizin:
- Ana bölümler nelerdir? (soldan sağa veya yukarıdan aşağıya)
- Neyin içinde ne var?
- Hangi oklar neyi bağlıyor?

Bölüm planını yazın:
```
[Bölüm A: w=170] --40px boşluk-- [Bölüm B: w=170] --40px boşluk-- [Bölüm C: w=640]
```

### Adım 4: Öğeleri oluştur
Öğeleri sırayla oluşturun:
1. Önce dış kutular / konteynerler
2. Bölüm başlık metni
3. İç içe öğeler (her bölüm içinde yukarıdan aşağıya)
4. Oklar ve ok etiketleri en son

### Adım 5: Kaydet ve teslim et
1. Geçerli dizinde `[kavram-slug].excalidraw` olarak kaydedin
2. Kullanıcının doğrudan kopyalayabilmesi için tam JSON'u bir kod bloğunda gösterin
3. Diyagramın neyi gösterdiğini ve her renk bölgesinin neyi temsil ettiğini kısaca açıklayın
4. Kullanıcıya dosyayı nasıl kullanacağını söyleyin:

> **Diyagramınızı nasıl görüntüler ve düzenlersiniz:**
> - excalidraw.com'a gidin (ücretsiz, hesap gerekmez)
> - Seçenek A: Menüyü (sol üst hamburger simgesi) > "Open" > `.excalidraw` dosyasını seçin
> - Seçenek B: Yukarıdaki JSON kod bloğunu kopyalayın, excalidraw.com'u açın ve Ctrl+V / Cmd+V ile yapıştırın
> - Her öğe tamamen düzenlenebilir -- sürükleyerek taşıyın, tutamaçlardan boyutlandırın, çift tıklayarak metni düzenleyin

### Adım 6: Geri bildirimi işle
Kullanıcı değişiklik isterse:
- Bir öğeyi kaydırmak = o öğe + bağlı tüm öğelerde x/y güncelle
- Metin değiştirmek = hem `text` hem `originalText` alanlarını güncelle
- Bölge eklemek = paletten yeni bir renk ata, boşlukları tutarlı tut
- Bir diyagram karmaşıklaşırsa (20+ öğe), koordinat hatalarını önlemek için bölüm bölüm oluşturun

---

## Kritik Kural: Metin Kontrastı

Renkli şekillerin içindeki metin okunabilir olmalıdır. Dolgulu şekillerin içindeki tüm metinler için `#1e1e1e` (neredeyse siyah) veya `#343a40` (koyu kömür) kullanın. Bir bölgenin arka planı üzerinde duran metin için o bölgenin çizgi rengini asla kullanmayın (örn. sarı kartta sarı metin okunamaz). Bölgenin strokeColor'ını yalnızca şekil kenarlıkları ve oklar için ayırın.

---

## Tasarım İlkeleri

**Renk hikayeyi anlatır:** Her mantıksal bölge için bir renk. "Girdi" bölgesindeki her şey mavi. "Çıktı" bölgesindeki her şey yeşil. İzleyici, tek bir kelime okumadan önce yapıyı anlamalıdır.

**İç içe geçme, kapsama ilişkisini gösterir:** X, Y'nin içinde yaşıyorsa, X'in kutusu Y'nin kutusu içinde tutarlı dolgu ile çizilir. Koordinatlar mutlaktır, göreceli değil: `child_x = parent_x + padding`.

**Etiketler kısadır:** Etiket başına 2-5 kelime. Daha uzun açıklamalar, daha küçük fontSize ve soluk renk (`#868e96`) ile dipnot haline gelir.

**Boşluk yapıdır:** Kardeş öğeler arasında minimum 15px boşluk. Ana bölümler arasında minimum 40px.

**Oklar niyet taşır:** Okları amaca göre renklendirin. Her belirsiz oku etiketleyin.

---

## Düzen Sistemi

JSON yazmadan önce daima koordinatları planlayın.

1. Ana bölümleri belirleyin (soldan sağa veya yukarıdan aşağıya)
2. Her bölüme sabit genişlik ve başlangıç x değeri atayın
3. Boşlukları hesaplayın: ana bölümler arasında 40-60px, kardeşler arasında 15-25px
4. Bölümler içinde yukarıdan aşağıya çalışın: `sonraki_y = mevcut_y + mevcut_yükseklik + boşluk`

**Dolgu kuralları:**
- Dış kutudan iç etikete: 8-10px üst kaydırma
- Dış kutudan iç içe kutuya: tüm kenarlarda 10-15px kaydırma
- Kardeş öğeler: 10-15px boşluk

**Metin genişliği ipucu:** Metin genişliğini = üst kutu genişliği olarak ayarlayın. `textAlign: "center"` olduğunda metin otomatik olarak ortalanır.

**Ok etiketleri:** Ayrı metin öğeleri olarak konumlandırın, okun orta nokta y'sinin 20-25px üstünde, genişlik ve x okla eşleşsin.

**Koordinat matematiği örneği:**
```
Bölüm A: x=30,  w=170  -> sağ kenar = 200
Boşluk:                    40px
Bölüm B: x=240, w=170  -> sağ kenar = 410
Boşluk:                    40px
Bölüm C: x=450, w=600  -> sağ kenar = 1050
```

---

## Renk Sistemi

| Bölge | Kullanım Alanı | strokeColor | backgroundColor |
|-------|---------------|-------------|-----------------|
| Mavi | Girdi, kaynak, harici servisler | `#1971c2` | `#e7f5ff` |
| Sarı | İşleme, dönüştürme | `#f59f00` | `#fff9db` |
| Yeşil | Çıktı, konteynerler, başarı | `#2f9e44` | `#d3f9d8` |
| Mor | Paylaşılan katmanlar, altyapı | `#862e9c` | `#f3d9fa` |
| Kırmızı | Ana işletim sistemi, uyarılar, hatalar | `#c92a2a` | `#ffe3e3` |
| Gri | Donanım, nötr konteynerler | `#495057` | `#f8f9fa` |

İç içe öğeler için dolgu yoğunluğunu değiştirin:
- Dış: en açık (örn. `#d3f9d8`)
- İç: orta (örn. `#8ce99a`)
- Derin iç: açık-orta (örn. `#b2f2bb`)

---

## Tipografi Ölçeği

| Rol | fontSize | fontFamily |
|-----|----------|------------|
| Diyagram başlığı | 32-36 | 1 (Virgil) |
| Bölüm başlığı | 20-24 | 1 |
| Öğe etiketi | 16-18 | 1 |
| Dipnot | 14-15 | 1 |
| Küçük not | 12-13 | 1 |
| Kod etiketi | 14-16 | 3 (Cascadia) |

Metin genişliği = üst kutu genişliği. Metin x/y kaydırması, dolgu için kutu x/y'den ~8-10px.

---

## Öğe Şeması

Her öğe bu temel alanlara ihtiyaç duyar. Hiçbirini atlamayın.

### Temel alanlar (tüm türler)
```json
{
  "id": "benzersiz-dize",
  "type": "rectangle|ellipse|diamond|arrow|line|text|freedraw",
  "x": 0, "y": 0,
  "width": 100, "height": 50,
  "angle": 0,
  "strokeColor": "#1e1e1e",
  "backgroundColor": "transparent",
  "fillStyle": "solid",
  "strokeWidth": 2,
  "strokeStyle": "solid",
  "roughness": 1,
  "opacity": 100,
  "groupIds": [],
  "frameId": null,
  "roundness": null,
  "boundElements": [],
  "updated": 1,
  "link": null,
  "locked": false
}
```

### Metin alanları (temele eklenir)
```json
{
  "text": "Etiket metni",
  "fontSize": 16,
  "fontFamily": 1,
  "textAlign": "center",
  "verticalAlign": "top",
  "containerId": null,
  "originalText": "Etiket metni",
  "lineHeight": 1.25
}
```

### Ok alanları (temele eklenir)
```json
{
  "points": [[0, 0], [100, 0]],
  "lastCommittedPoint": null,
  "startBinding": null,
  "endBinding": null,
  "startArrowhead": null,
  "endArrowhead": "arrow"
}
```

### Temel değerler
- **fontFamily:** 1 = Virgil (el yazısı, varsayılan), 2 = Helvetica, 3 = Cascadia (monospace)
- **roughness:** 0 = düzgün, 1 = hafif pürüzlü (varsayılan Excalidraw hissi), 2 = çok pürüzlü
- **fillStyle:** Temiz diyagramlar için `"solid"`, klasik Excalidraw tarama için `"hachure"`
- **roundness:** `null` = keskin köşeler, `{"type": 3}` = yuvarlatılmış dikdörtgenler, `{"type": 2}` = eğri oklar
- **strokeStyle:** `"solid"`, `"dashed"` (isteğe bağlı bağlantılar), `"dotted"`

---

## Yaygın Kalıplar

### Etiketli kutu
```
[Dikdörtgen: x, y, w, h]
[Başlık metni: x, y+10, w, fontSize=18]
[Alt başlık: x, y+38, w, fontSize=14, strokeColor=#868e96]
```

### İç içe konteyner
```
[Ana dikdörtgen: x=0, y=0, w=640, h=500]
[Ana etiket: x=0, y=10, w=640]
[Öğe 1: x=15, y=50, w=190, h=200]
[Öğe 2: x=225, y=50, w=190, h=200]
[Öğe 3: x=435, y=50, w=190, h=200]
```

### Etiketli ok
```
[Ok: x=başlangıç_x, y=orta_y, width=boşluk_genişliği, points=[[0,0],[boşluk_genişliği,0]]]
[Etiket: x=başlangıç_x, y=orta_y-25, width=boşluk_genişliği, textAlign=center]
```

---

## JSON Sarmalayıcı

Her diyagram bu kabuk yapıyı kullanır:
```json
{
  "type": "excalidraw",
  "version": 2,
  "source": "https://excalidraw.com",
  "elements": [ ... ],
  "appState": {
    "gridSize": null,
    "viewBackgroundColor": "#ffffff"
  },
  "files": {}
}
```
