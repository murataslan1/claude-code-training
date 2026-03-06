# Proje 3: Belge Fabrikası

## Genel Bakış

Aynı teknik içeriği **3 farklı kitleye** aynı anda açıklayan bir belge fabrikası kurarsınız: son kullanıcı, teknik kullanıcı ve API geliştirici. Ardından bir editör ajanı üç versiyonu tutarlı bir belge setine dönüştürür.

---

## Öğrenme Çıktıları

- [ ] Farklı kitleler için farklı CLAUDE.md yazmak
- [ ] Paralel üretim + birleştirme evresi tasarlamak
- [ ] "Aynı bilgi, farklı dil" problemini Agent Teams ile çözmek
- [ ] Editör ajanının çelişki çözme kurallarını tanımlamak

---

## Proje Yapısı

```
proje-3-belge-fabrikasi/
├── README.md                  ← Bu dosya
├── CLAUDE.md                  ← Orchestrator talimatları
└── baslangic-kodu/
    ├── orchestrator.sh         ← 3+1 ajan pipeline
    └── sablon-seti/
        ├── teknik-ozet.md     ← Belgelenecek özellik özeti
        ├── son-kullanici-sablonu.md
        ├── teknik-kullanici-sablonu.md
        └── api-gelistirici-sablonu.md
```

---

## Takım Yapısı

| Ajan | Hedef Kitle | Ton | Çıktı |
|------|------------|-----|-------|
| Son Kullanıcı Yazarı | Teknik olmayan kullanıcı | Basit, adım adım | kullanici-belgesi.md |
| Teknik Kullanıcı Yazarı | Geliştiriciler (uygulayan) | Kavramsal, konfigürasyon odaklı | teknik-belge.md |
| API Geliştirici Yazarı | API entegratörleri | Endpoint odaklı, kod örnekli | api-belge.md |
| **Editör Birleştirici** | — | — | belge-seti/README.md |

---

## Kurulum

```bash
cd projeler/proje-3-belge-fabrikasi/baslangic-kodu
chmod +x orchestrator.sh
```

---

## Nasıl Çalıştırılır

```bash
# Belgelenecek özelliği girin (teknik-ozet.md'yi düzenleyin, sonra:)
./orchestrator.sh "OAuth 2.0 Entegrasyonu"

# Çıktılar belge-seti/ dizininde
ls belge-seti/
```

---

## Beklenen Çıktı

```
belge-seti/
├── README.md               ← Editör özeti + hangi kitleye hangi belge
├── kullanici-belgesi.md    ← Teknik jargon yok, ekran adımları
├── teknik-belge.md         ← Mimari, konfigürasyon, troubleshooting
└── api-belge.md            ← Endpoint tabloları, curl örnekleri, migration
```

---

## Değerlendirme Rubriği (100 puan)

| Kriter | Puan | Açıklama |
|--------|------|----------|
| 3 ajan paralel çalıştı | 15 | Tamamı `wait` ile senkronize |
| Kitle uygunluğu | 30 | Her belge hedef kitlesine uygun dil/format |
| Bilgi tutarlılığı | 25 | Üç belgede çelişen bilgi yok |
| Editör kararları | 20 | Çelişki varsa gerekçeli çözüm var |
| Belge tamamlığı | 10 | Her şablondaki tüm bölümler dolu |

---

## İleri Seviye Varyasyon

1. **4. kitle ekle:** "Yönetici özeti" ajanı — teknik detay yok, iş değeri odaklı 1 sayfa
2. **Denetçi ajan:** Her belgeyi hedef kitleye uygunluk için otomatik puanlayan ek ajan
3. **Çok dil:** Aynı yapıyla Türkçe + İngilizce versiyonları eş zamanlı üretin (6 ajan)
4. **Geri bildirim döngüsü:** Editörün "yetersiz" bulduğu belgeyi ilgili yazara geri gönder

---

## Tartışma Soruları

1. Editör ajanı çelişen bilgiyle karşılaşırsa (örn. Ajan A "3 adım" der, Ajan B "5 adım") nasıl karar vermeli?
2. Belge yazarı ajanları birbirinin çıktısını okusaydı ne değişirdi? Bu iyi mi kötü mü?
3. "Aynı bilgiyi 3 kitleye anlat" görevi için Agent Teams mi yoksa tek ajan + prompt engineering mi daha etkili?
4. Bu fabrika modelini hangi gerçek iş sürecinizde kullanırsınız?
