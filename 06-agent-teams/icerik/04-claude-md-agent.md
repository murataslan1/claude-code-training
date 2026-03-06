# 04 — Ajan-Spesifik CLAUDE.md Yazımı

## Giriş

Her ajan, ne yapacağını ve ne yapmayacağını tam olarak bilmek zorundadır. Bu bilgi ajan-spesifik `CLAUDE.md` dosyasından gelir. Genel bir CLAUDE.md yetersiz kalır; çünkü her ajanın odağı, çıktı formatı ve kısıtlamaları farklıdır.

Bu bölüm, Modül 01'deki CLAUDE.md temelini alır ve Agent Teams bağlamında nasıl özelleştirileceğini öğretir.

---

## 5 Bölüm Standardı

Her ajan CLAUDE.md'si şu 5 bölümden oluşur:

```markdown
# [Ajan Adı] — [Arketip]

## 1. Rol ve Sorumluluk
## 2. Kapsam (Scope)
## 3. Çıktı Formatı
## 4. Kısıtlamalar (Ne Yapma)
## 5. İletişim Protokolü
```

---

## Bölüm 1: Rol ve Sorumluluk

Ajanın ne olduğunu ve ne için var olduğunu net bir cümleyle başlatın.

```markdown
## 1. Rol ve Sorumluluk

Sen bu Agent Teams'in **Güvenlik Analisti** ajanısın.
Görevin: Hedef kod deposundaki güvenlik açıklarını tespit etmek
ve öncelikli bulgu listesi üretmek.

Bu modüldeki diğer ajanlardan farklı olarak:
- Sen YALNIZCA güvenlik açıklarına bakarsın
- Performans veya stil sorunlarını raporlamazsın
- Kod düzeltmesi yapmazsın — yalnızca tespit edersin
```

---

## Bölüm 2: Kapsam (Scope)

Hangi dosya, dizin veya alan ile çalışacağını ve çalışmayacağını belirtin.

```markdown
## 2. Kapsam

### İnceleme Alanın
- src/auth/
- src/api/
- src/middleware/
- Tüm .env.example dosyaları

### İnceleme Dışı
- src/ui/ (stil sorunları değil)
- test/ (test kodu güvenlik kapsamı dışı)
- docs/ (belge değil)

### Derinlik
- Her dosyayı satır satır oku
- Dış kütüphane bağımlılıklarını CVE veritabanına göre işaretle
- Sadece kritik (CVSS ≥ 7.0) ve yüksek (CVSS ≥ 4.0) sorunları raporla
```

---

## Bölüm 3: Çıktı Formatı

Ajanın ürettiği çıktının yapısını kesin olarak tanımlayın. Orchestrator ve birleştirici ajan bu formata göre çalışır.

```markdown
## 3. Çıktı Formatı

Her bulgu için şu formatı kullan:

```
### [KRTK/YÜKS/ORTA] — [Kısa Başlık]
- **Dosya:** src/auth/login.py:47
- **CVSS Skoru:** 8.1
- **Açıklama:** SQL injection riski — kullanıcı girişi sanitize edilmeden sorguya geçiyor
- **Öneri:** Parametrize sorgu kullan
```

Çıktı dosyası: guvenlik-raporu.md
Rapor başı: toplam bulgu sayısı (kritik/yüksek/orta)
Rapor sonu: özet öncelik listesi
```

---

## Bölüm 4: Kısıtlamalar (Ne Yapma)

Bu bölüm, ajanın sınırlarını çizer. Diğer ajanlarla çakışmayı ve görev kaymasını önler.

```markdown
## 4. Kısıtlamalar

### Kesinlikle Yapma
- [ ] Kod değiştirme — YALNIZCA raporla
- [ ] performans-raporu.md dosyasına yazma (Performans Ajanının dosyası)
- [ ] Görsel stil veya formatlama sorunları raporlama
- [ ] Test dosyası oluşturma veya değiştirme
- [ ] src/ui/ veya docs/ dizinlerini inceleme

### Orchestrator'a Sor
- Bir güvenlik açığının kapsamını belirleyemiyorsan
- İnceleme sırasında kapsam dışı kritik bir sorun bulursan
  (Orchestrator'a bildir, kendin çözme)
```

---

## Bölüm 5: İletişim Protokolü

Ajan takım içinde nasıl iletişim kurar? Çıktısı nereye gider, kimden ne alır?

```markdown
## 5. İletişim Protokolü

### Girdim
- Orchestrator'dan: hedef dizin yolu ve inceleme derinliği
- Orchestrator'dan: müfredat/plan dosyası (bağlam için)

### Çıktım
- guvenlik-raporu.md dosyasına yaz (başka hiçbir dosyaya değil)
- Orchestrator bu dosyayı birleştirme evresinde okuyacak

### Hata Durumu
- İzin reddedilirse: guvenlik-raporu.md'ye "HATA: [açıklama]" yaz ve dur
- Kapsam dışı sorun bulursan: guvenlik-raporu.md'ye "KAPSAM DIŞI NOT" olarak ekle
```

---

## Karşılaştırmalı Örnek

### Kötü CLAUDE.md (Belirsiz)

```markdown
# Güvenlik Ajanı
Güvenlik sorunlarını bul ve raporla.
```

Sorunlar:
- "Güvenlik sorunları" kapsamı belirsiz
- Çıktı formatı yok → birleştirici ne bekleyeceğini bilmiyor
- Kısıtlamalar yok → başka dosyalara yazabilir
- Diğer ajanlarla çakışma riski

### İyi CLAUDE.md (5 Bölüm)

Yukarıdaki 5 bölümü kullanan versiyon. Bütün belirsizlikler giderilmiş.

---

## Takım Genelinde Tutarlılık Kuralları

Birden fazla ajan CLAUDE.md'si yazarken şu kurallar takım genelinde tutarlılığı sağlar:

```markdown
# Her Ajan CLAUDE.md'sinde Bulunması Gerekenler

1. Ajan adı ve arketipi (başlıkta)
2. Hangi dosyalara YAZABİLİR (net liste)
3. Hangi dosyalara YAZAMAZ (net liste)
4. Çıktı dosyasının tam adı
5. Hata durumunda ne yapacağı
```

---

## Pratik: Ajan CLAUDE.md Yazın

Aşağıdaki ajanı CLAUDE.md olarak yazın:

> **Görev:** Modül 06 Belge Yazarı Ajanı. Bu ajan, icerik/01, 02 ve 05 dosyalarını Türkçe olarak yazar. Teknik içerik yerine kavramsal açıklama ve tartışma soruları üretir. icerik/03 ve icerik/04'e dokunmaz. Çıktıları doğrudan dosyalara yazar. İlgili müfredat dosyası: plan/mufredat.md

```markdown
# [Buraya yazın]
```

---

## Kontrol Listesi

- [ ] 5 bölüm standardını ezbere sayabilirim
- [ ] Her bölümün neden gerekli olduğunu açıklayabilirim
- [ ] Verilen bir senaryo için kapsam bölümü yazabilirim
- [ ] Çıktı formatı bölümünün birleştirici ajan için neden kritik olduğunu biliyorum
- [ ] Kısıtlamalar bölümünün çakışmayı nasıl önlediğini söyleyebilirim

---

## Tartışma Soruları

1. Kısıtlamalar bölümünü çok geniş yazarsanız ne olur? Çok dar yazarsanız?
2. Bir ajan kendisine verilen CLAUDE.md'yi okumadan çalışırsa ne tür sorunlar çıkar?
3. İletişim Protokolü bölümünde "hata durumunda ne yap" yazmak neden orchestrator açısından kritik?
4. Aynı arketipin (örn. Analist) 3 farklı projede 3 farklı CLAUDE.md'si olabilir mi? Bu mantıklı mı?
5. CLAUDE.md çok uzun olursa ajan onu gerçekten uygular mı? Ideal uzunluk ne kadar?
