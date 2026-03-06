# Ara Sınav — Modül 06: Agent Teams

**Toplam Puan:** 100
**Süre:** 45 dakika
**İzin verilen:** Ders notları, `icerik/` dizini

---

## Bölüm A: Çoktan Seçmeli (5 × 8 = 40 puan)

Her soru için yalnızca bir doğru cevap seçin.

---

**Soru 1.** Bir orchestrator script'inde `wait` komutu ne işe yarar?

- A) Claude oturumunu belirtilen süre boyunca duraklatır
- B) Arka planda başlatılan tüm işlemler tamamlanana kadar script'i bekletir
- C) Bir sonraki ajan başlamadan önce kullanıcı onayı ister
- D) Sub-agent'ın context window'unu temizler

---

**Soru 2.** İki ajan paralel çalışırken hangisi **çakışan yazma** sorununa yol açar?

- A) Her ajan farklı bir dosyaya yazar
- B) Her ajan farklı bir alt dizine yazar
- C) İki ajan aynı dosyaya eş zamanlı yazar
- D) Ajanlar birbirinin çıktısını referans alır

---

**Soru 3.** Ajan-spesifik CLAUDE.md'de "Kısıtlamalar" bölümünün temel amacı nedir?

- A) Ajanın kullanabileceği araçları kısıtlamak
- B) API çağrı sınırlarını belirtmek
- C) Ajanın hangi dosyalara yazamayacağını ve hangi alanlara giremeyeceğini tanımlamak
- D) Orchestrator'ın ajanı durdurması için koşul belirtmek

---

**Soru 4.** Aşağıdaki görev çiftlerinden hangisi **kesinlikle sıralı** olmalıdır?

- A) Güvenlik analizi + Performans analizi
- B) 3 farklı kitleye belge yazımı
- C) Sınav hazırlama + İçerik yazımı (sınav içeriği referans alır)
- D) Stil denetimi + Belge denetimi

---

**Soru 5.** `claude --dangerously-skip-permissions --print "..." > cikti.md &` komutunda `--print` flag'i ne anlama gelir?

- A) Claude'un çıktısını renkli biçimde terminale yazar
- B) Claude'u etkileşimsiz modda çalıştırır; çıktıyı stdout'a yazar, onay istemez
- C) Sub-agent'ın tüm araç çağrılarını konsola yazdırır
- D) Çıktıyı JSON formatına dönüştürür

---

## Bölüm B: Açık Uç Sorular (2 × 30 = 60 puan)

---

**Soru 6.** (30 puan)

Bir yazılım şirketi şu sorunu yaşıyor: Her sprint sonunda yayına almadan önce 5 farklı kontrol yapılıyor (güvenlik, performans, erişilebilirlik, API uyumluluğu, belge güncelliği). Şu anda her kontrol manuel, sıralı yapılıyor ve 2 günü alıyor.

**Yapmanız gerekenler:**

a) Bu iş akışı için bir Agent Teams mimarisi tasarlayın. Kaç ajan, hangi roller? (10 puan)

b) Hangi kontroller paralel, hangisi sıralı olmalı? Gerekçelendirin. (10 puan)

c) Birleştirici ajan için CLAUDE.md'nin "Çıktı Formatı" bölümünü yazın. (10 puan)

```
Cevabınızı buraya yazın:
```

---

**Soru 7.** (30 puan)

Aşağıdaki orchestrator script'inde **3 hata** var. Her birini tespit edin, neden hata olduğunu açıklayın ve nasıl düzelteceğinizi yazın.

```bash
#!/bin/bash
HEDEF=$1

# Güvenlik Ajanı
claude --dangerously-skip-permissions --print \
  "güvenlik analizi yap: $HEDEF" \
  > rapor.md &

# Performans Ajanı
claude --dangerously-skip-permissions --print \
  "performans analizi yap: $HEDEF" \
  > rapor.md &

# Birleştirici (hemen başlatılıyor)
claude --dangerously-skip-permissions --print \
  "$(cat rapor.md) birleştir" \
  > nihai-rapor.md
```

```
Hata 1:
Hata 2:
Hata 3:
```

---

## Değerlendirme Kriterleri (Bölüm B)

**Soru 6 için:**

| Kriter | Puan |
|--------|------|
| Ajan sayısı ve rolleri mantıklı seçilmiş | 10 |
| Paralel/sıralı kararlar doğru gerekçelendirilmiş | 10 |
| CLAUDE.md bölümü eksiksiz ve net | 10 |

**Soru 7 için:**

| Kriter | Puan |
|--------|------|
| 3 hatanın tamamı tespit edildi | 15 |
| Her hata için doğru açıklama | 10 |
| Düzeltme önerileri uygulanabilir | 5 |
