# Cevap Anahtarı — Modül 06 Ara Sınav

> **Yalnızca Eğitmen Versiyonu**
> Bu dosyayı katılımcılarla paylaşmayın.

---

## Bölüm A: Çoktan Seçmeli

| Soru | Doğru Cevap | Açıklama |
|------|------------|----------|
| 1 | **B** | `wait`, arka planda (`&`) başlatılan tüm job'ları bekler. Bu olmadan birleştirici ajan boş dosyaları okur. |
| 2 | **C** | Aynı dosyaya eş zamanlı yazma → race condition → bozuk veya eksik veri. |
| 3 | **C** | Kısıtlamalar bölümü rol sınırlarını çizer. Diğer seçenekler (araç limiti, API limiti, durdurma koşulu) CLAUDE.md'nin sorumluluk alanında değil. |
| 4 | **C** | Sınav, içeriği referans alır → içerik olmadan sınav boşta kalır. Diğer üç çift birbirinden bağımsız. |
| 5 | **B** | `--print`, etkileşimsiz (non-interactive) modu etkinleştirir. Claude çıktısını stdout'a yazar, onay sormaz. Orchestrator script'lerde zorunludur. |

---

## Bölüm B: Açık Uç — Örnek Cevaplar

### Soru 6 — Model Cevap

**a) Agent Teams Mimarisi:**

```
Orchestrator (koordinatör)
├── Güvenlik Ajanı (OWASP analizi)
├── Performans Ajanı (profiling, query analizi)
├── Erişilebilirlik Ajanı (WCAG kontrol)
├── API Uyumluluk Ajanı (breaking change tespiti)
├── Belge Ajanı (changelog, docstring kontrol)
└── Birleştirici Ajan (5 raporu harmanlama)
```

Toplam: 5 uzman ajan + 1 birleştirici + orchestrator = 7 bileşen

**b) Paralel/Sıralı Karar:**

Paralel (birbirinden bağımsız):
- Güvenlik, Performans, Erişilebilirlik, API Uyumluluk, Belge → Tümü aynı kodu inceler, birbirinin çıktısına ihtiyaç duymaz → paralel

Sıralı:
- Birleştirici → 5 raporun tamamını bekler → zorunlu sıralı

Gerekçe: 5 ajan paralel çalışırsa 2 gün → ~40-60 dakika. Birleştirici ancak sonra başlayabilir.

**c) Birleştirici CLAUDE.md Çıktı Formatı:**

```markdown
## 3. Çıktı Formatı

# Sprint Yayın Kalite Raporu

## Yönetici Özeti (3 cümle)
## Kritik Bulgular (yayını engelleyen)
## Öncelikli Eylem Listesi
| # | Bulgu | Kaynak Ajan | Şiddet | Sorumlu |
|---|-------|------------|--------|---------|

## Kategori Özeti
| Kategori | Bulgu Sayısı | Durum |
...

## Sonuç: YAYINA HAZIR / YAYINA HAZIR DEĞİL
```

---

### Soru 7 — Hata Analizi

**Hata 1: İki ajan aynı `rapor.md` dosyasına yazıyor**

```bash
# Yanlış
> rapor.md &   # Güvenlik Ajanı
> rapor.md &   # Performans Ajanı — çakışma!
```

Düzeltme:
```bash
> guvenlik-rapor.md &
> performans-rapor.md &
```

---

**Hata 2: Birleştirici, `wait` olmadan hemen başlatılıyor**

```bash
# Yanlış — ajanlar henüz çalışıyor olabilir
claude ... "$(cat rapor.md) birleştir" > nihai-rapor.md
```

Düzeltme:
```bash
wait  # İki ajan tamamlanana kadar bekle
claude ... birleştir
```

---

**Hata 3: Birleştirici boş veya tek bir rapor dosyası okuyor**

```bash
# Yanlış — iki ayrı dosya var ama yalnızca rapor.md okunuyor
"$(cat rapor.md) birleştir"
```

Düzeltme:
```bash
"Güvenlik: $(cat guvenlik-rapor.md)
Performans: $(cat performans-rapor.md)
Bu iki raporu birleştir."
```

---

## Final Değerlendirme — Değerlendirici Notları

Orchestrator script değerlendirirken dikkat edilecekler:

1. **`set -e` var mı?** — Hata yönetimi için kritik
2. **`&` ve `wait` doğru sırada mı?** — En sık yapılan hata: `wait` atlanıyor
3. **Çıktı dosyaları çakışıyor mu?** — Her ajan ayrı dosyaya yazmalı
4. **`--print` flag'i kullanılıyor mu?** — Etkileşimsiz mod için zorunlu
5. **Sub-agent'lar hedef dizini doğru alıyor mu?** — Değişken geçirme

### Geçme Sınırı Tartışması

Orchestrator script çalışmıyorsa (madde 3 sıfır puan) → maksimum 65 puan → geçer mi?
- 65 ≥ 60 olduğundan teknik olarak geçer
- Ama pratik beceri eksik — eğitmen takdirinde yeniden deneme önerilebilir

### Sık Yapılan Hatalar

- CLAUDE.md'de "ne yapma" yerine "ne yapabilir" yazılması (yanlış — kısıtlamalar açık olmalı)
- Birleştirici ajanın Evre 1'de başlatılması (bağımlılık ihlali)
- Orchestrator'ın kendi de analiz yapmaya çalışması (rol kayması)
- `--print` flag'i unutmak → script etkileşimli modda takılıp kalır
