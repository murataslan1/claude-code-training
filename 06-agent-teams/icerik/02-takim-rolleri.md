# 02 — Takım Rolleri ve Ajan Arketipleri

## Giriş

Etkili bir Agent Teams yapısında her ajan, net tanımlanmış bir **rol** üstlenir. Belirsiz roller çakışmaya, tekrara veya boşluklara yol açar. Bu bölüm, en yaygın 5 ajan arketipini ve her birinin CLAUDE.md ile nasıl eşleştiğini öğretir.

---

## 5 Ajan Arketipi

### 1. Orchestrator (Koordinatör)

**Ne yapar:** Tüm takımı koordine eder. Görevi parçalara böler, sub-agent'lara dağıtır, çıktıları birleştirir.

**Sorumluluklar:**
- Görevi analiz etmek ve alt görevlere bölmek
- Her alt görevi doğru ajana atamak
- Paralel vs sıralı kararını vermek
- Sub-agent çıktılarını birleştirmek ve raporlamak
- Hata durumunda yeniden denemek veya kullanıcıyı bilgilendirmek

**Örnek prompt:**
```
Sen bu projenin koordinatörüsün. Aşağıdaki görevi analiz et ve
güvenlik, performans ve belge ajanlarına görevleri ata.
```

---

### 2. Analist (Araştırmacı)

**Ne yapar:** Belirli bir alanda derinlemesine analiz yapar. Bulgularını yapılandırılmış bir formatta çıktılar.

**Sorumluluklar:**
- Tanımlı alana odaklanmak (güvenlik / performans / kapsam)
- Bulguları sayısal veya kategorik olarak sınıflandırmak
- Yanlış pozitif/negatif riskini değerlendirmek
- Önceliklendirilmiş liste çıkarmak

**Örnek:** Güvenlik ajanı → SQL injection, XSS, açık port analizi

---

### 3. Üretici (Yazar)

**Ne yapar:** İçerik veya kod üretir. Analistin bulgularını, kullanıcının gereksinimlerini veya şablonları girdi olarak alır.

**Sorumluluklar:**
- Tanımlı bir çıktı formatında içerik üretmek
- Tutarlı ton ve stil korumak
- Verilen şablona ve kısıtlamalara uymak
- Ürettiği içeriği kendi denetlemek (self-review)

**Örnek:** Belge yazarı ajanı → üç farklı kitleye aynı konuyu açıklayan metinler üretir

---

### 4. Denetçi (Eleştirmen)

**Ne yapar:** Diğer ajanların çıktılarını inceler. Hata, tutarsızlık veya standart dışı unsurları işaretler.

**Sorumluluklar:**
- Çıktıyı kriterlere göre değerlendirmek
- Sorunları gerekçeli biçimde listelemek
- "Geçti/Kaldı" kararı vermek (ve eşiği belgelemek)
- İyileştirme önerileri sunmak (ama uygulamak değil — bu Üretici'nin işi)

**Örnek:** Kod kalite denetçisi → Üretici'nin yazdığı kodu stil, kapsam ve güvenlik açısından değerlendirir

---

### 5. Birleştirici (Editör)

**Ne yapar:** Birden fazla ajanın çıktısını alır, çelişkileri çözer ve tutarlı bir bütün üretir.

**Sorumluluklar:**
- Çıktılar arası çelişkileri tespit etmek
- Öncelik sırasına göre kararlar almak
- Tekrarlanan içeriği kaldırmak
- Nihai formatı standartlaştırmak

**Örnek:** Rapor editörü → güvenlik + performans + belge raporlarını birleştirerek yönetici özeti hazırlar

---

## Rol-CLAUDE.md Eşleştirme Tablosu

| Ajan Tipi | CLAUDE.md'de Ne Olmalı | Ne Olmamalı |
|-----------|----------------------|-------------|
| **Orchestrator** | Tüm ajan rollerinin listesi, hangi dosyaya yazıldığı | Kendi analiz yapması, çıktı üretmesi |
| **Analist** | Analiz alanı, çıktı formatı, hangi dosyalara bakacağı | Başka alan analizi, düzeltme yapması |
| **Üretici** | Çıktı formatı, ton/stil, kısıtlamalar, hedef kitle | Analiz yapması, denetlemesi |
| **Denetçi** | Denetim kriterleri, eşik değerleri, karar formatı | İçerik üretmesi, orijinal kodu değiştirmesi |
| **Birleştirici** | Öncelik sırası, çelişki çözüm kuralları, nihai format | Yeni analiz, yeni içerik üretmesi |

---

## Takım Kompozisyonu Örnekleri

### Küçük Takım (2 ajan)
```
Orchestrator + Analist
```
Kullanım: Tekil bir alanda derinlemesine inceleme

### Standart Takım (3-4 ajan)
```
Orchestrator + [2-3 Uzman Ajan]
```
Kullanım: Paralel analiz veya üretim, tek birleştirme noktası

### Fabrika Modeli (5+ ajan)
```
Orchestrator + [N Üretici] + Denetçi + Birleştirici
```
Kullanım: Yüksek hacimli içerik üretimi veya kapsamlı denetim

---

## Rol Tasarım Hataları

### Hata 1: Çakışan Sorumluluklar
```
❌ Her iki ajan da "güvenlik kontrolü yap ve kodu düzelt" diyor
✓  Bir ajan kontrol eder, diğeri düzeltir
```

### Hata 2: Çok Geniş Rol
```
❌ "Her şeyi incele ve gerekirse düzelt"
✓  "Yalnızca src/auth/ klasöründeki SQL sorgu güvenliğini incele"
```

### Hata 3: Belirsiz Çıktı Formatı
```
❌ "Bulduklarını yaz"
✓  "Bulguları JSON formatında yaz: {dosya, satır, hata_tipi, açıklama}"
```

### Hata 4: Döngüsel Bağımlılık
```
❌ Ajan A, Ajan B'nin çıktısını bekliyor; Ajan B, Ajan A'nın çıktısını bekliyor
✓  Orchestrator bağımlılık sırasını açıkça belirler
```

---

## Pratik Egzersiz

Aşağıdaki senaryoyu okuyun ve uygun takım kompozisyonunu tasarlayın:

> Bir SaaS uygulamasının 200 dosyalık codebase'ini inceleyeceksiniz. Amaç: yayına almadan önce güvenlik açıklarını bulmak, performans darboğazlarını tespit etmek, API belgelerini doğrulamak ve yöneticiye tek sayfalık özet sunmak.

```
Takımım:
1. Orchestrator → ?
2. Ajan A → ?
3. Ajan B → ?
4. Ajan C → ?
5. Ajan D → ?
```

---

## Kontrol Listesi

- [ ] 5 ajan arketipini ve sorumluluklarını listeleyebiliyorum
- [ ] Verilen bir senaryo için hangi arketiplerin gerekli olduğuna karar verebiliyorum
- [ ] Rol çakışmasını nasıl önleyeceğimi biliyorum
- [ ] CLAUDE.md'de her arketip için ne yazılması gerektiğini söyleyebiliyorum

---

## Tartışma Soruları

1. Orchestrator'ın kendisi de analiz yapabilir mi? Bu ne zaman avantajlı, ne zaman sorunlu?
2. "Denetçi" ve "Birleştirici" rolleri tek bir ajanda birleştirilebilir mi? Tradeoff nedir?
3. Aynı ajan birden fazla arketipi üstlenirse ne tür sorunlar çıkabilir?
4. Gerçek hayattaki yazılım geliştirme ekiplerinin rolleriyle bu ajan arketipleri nasıl örtüşüyor?
5. Bir ajan görevi reddetmeli mi? Ne zaman ve nasıl?
