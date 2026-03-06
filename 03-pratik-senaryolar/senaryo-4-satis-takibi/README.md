# Senaryo 4: Satış Takip E-postası

## Görev Tanımı

Bir satış görüşmesinin ham notlarını alarak, şirketin standart e-posta şablonunu kullanan kişiselleştirilmiş bir takip e-postası ve görüşmeden çıkan aksiyon listesi oluşturun.

**Beceriler:** Yapılandırılmamış metni analiz etme, şablon doldurma, yapılandırılmış çıktı üretme

**Süre:** ~15 dakika

---

## Dosyalar

| Dosya | Açıklama |
|-------|----------|
| `gorusme-notu.txt` | Ham satış görüşme notu (input) |
| `email-sablon.md` | Şirketin standart e-posta şablonu (input) |
| `beklenen-cikti/takip-emaili.md` | Referans çıktı: kişiselleştirilmiş e-posta |
| `beklenen-cikti/aksiyon-listesi.md` | Referans çıktı: aksiyon tablosu |

---

## Adımlar

### 1. Dosyaları inceleyin

`gorusme-notu.txt` dosyasını açın. Gerçek bir görüşmeden alınmış gibi kısaltmalar, eksik cümleler ve düzensiz bir format içerdiğine dikkat edin.

### 2. Claude Code'u başlatın

Bu senaryo klasöründe terminal açın:

```bash
cd 03-pratik-senaryolar/senaryo-4-satis-takibi
claude
```

### 3. Aşağıdaki promptu verin

```
gorusme-notu.txt ve email-sablon.md dosyalarını oku.

Şunları oluştur:
1. beklenen-cikti/takip-emaili.md — şablonu doldurulmuş, kişiselleştirilmiş takip e-postası
2. beklenen-cikti/aksiyon-listesi.md — görüşmeden çıkan aksiyonlar tablosu:
   | Aksiyon | Sorumlu | Termin | Durum |

Görüşme notundan çıkarılamayan bilgileri [BELİRTİLMEDİ] olarak işaretle.
```

### 4. Çıktıyı değerlendirin

Claude'un ürettiği dosyaları `beklenen-cikti/` klasöründeki referans dosyalarla karşılaştırın.

---

## Değerlendirme Kriterleri

**Takip e-postası:**
- [ ] Müşteri adı (Kaan Demir) ve şirket adı (TechStart A.Ş.) doğru mu?
- [ ] Görüşme tarihi yer alıyor mu?
- [ ] En az 2 pain point (manuel raporlama, entegrasyon eksikliği) belirtilmiş mi?
- [ ] Sonraki adımlar (demo, teklif, teknik dok, referans müşteri) listelenmiş mi?
- [ ] E-posta şablonunun formatına uyulmuş mu?

**Aksiyon listesi:**
- [ ] Tablo formatı doğru mu? (Aksiyon, Sorumlu, Termin, Durum sütunları)
- [ ] Notlardan çıkarılabilen sorumlular atanmış mı? (Ayşe Yıldız, Burak Şahin)
- [ ] Bilinmeyen terminler [BELİRTİLMEDİ] olarak işaretlenmiş mi?
- [ ] CFO'nun dahil edilmesi gerektiği fark edilmiş mi?

---

## Öğrenme Çıktıları

Bu senaryo tamamlandığında şunları yapabileceksiniz:

1. **Ham, yapılandırılmamış metni** Claude'a doğrudan verip analiz ettirme
2. **Şablon tabanlı çıktı** üretme (placeholder'ları doldurma)
3. **Eksik bilgiyi** açıkça işaretleme (`[BELİRTİLMEDİ]`)
4. **Tek promptla birden fazla dosya** üretme

---

## Tartışma Soruları

- Claude hangi bilgileri notlardan doğrudan çıkardı, hangilerini çıkaramadı?
- Daha iyi bir çıktı için prompt nasıl geliştirilebilir?
- Bu iş akışı gerçek hayatta nasıl kullanılabilir? (ör. CRM entegrasyonu)
