# 05 — Gerçek Dünya Örnekleri

## Giriş

Bu bölümde, Agent Teams'i üretime hazır senaryolarda nasıl uygulayacağınızı üç vaka çalışmasıyla öğrenirsiniz. Üçüncü vaka özeldir: bu modülün kendisi bir Agent Teams pipeline'ı ile üretilmiştir.

---

## Vaka 1: Yazılım Geliştirme Ekibi — Yayın Öncesi Kalite Kapısı

### Bağlam

Bir SaaS şirketi, her büyük sürüm öncesinde 3 farklı ekibin ayrı ayrı yaptığı incelemeyi (güvenlik, performans, belge) Agent Teams ile otomatikleştirmek istiyor.

### Önceki Durum

```
Yayın öncesi süreç:
├── Güvenlik ekibi → 2-3 gün
├── Performans ekibi → 1-2 gün (güvenlik sonrası)
└── Belge ekibi → 1 gün (her ikisi sonrası)
Toplam: 4-6 gün, 3 ayrı toplantı, 3 ayrı rapor
```

### Agent Teams Çözümü

```bash
#!/bin/bash
# release-gate.sh

SURUM=$1
REPO_YOLU=$2

echo "Sürüm $SURUM kalite kapısı başlatılıyor..."

# 3 ajan paralel çalışır
claude --dangerously-skip-permissions --print \
  "$(cat guvenlik-talimat.md) Hedef: $REPO_YOLU" \
  > guvenlik-rapor.md &

claude --dangerously-skip-permissions --print \
  "$(cat performans-talimat.md) Hedef: $REPO_YOLU" \
  > performans-rapor.md &

claude --dangerously-skip-permissions --print \
  "$(cat belge-talimat.md) Hedef: $REPO_YOLU" \
  > belge-rapor.md &

wait

# Birleştirici ajan
claude --dangerously-skip-permissions --print \
  "Aşağıdaki 3 raporu birleştir, çelişkileri çöz, yönetici özeti hazırla.
   RAPOR 1 (Güvenlik): $(cat guvenlik-rapor.md)
   RAPOR 2 (Performans): $(cat performans-rapor.md)
   RAPOR 3 (Belge): $(cat belge-rapor.md)" \
  > release-$SURUM-rapor.md

echo "Tamamlandı. Rapor: release-$SURUM-rapor.md"
```

### Sonuçlar

| Metrik | Öncesi | Sonrası |
|--------|--------|---------|
| Süre | 4-6 gün | ~45 dakika |
| Rapor sayısı | 3 ayrı | 1 birleşik |
| Tutarsızlık riski | Yüksek | Düşük |
| Ekip yorgunluğu | Yüksek | Düşük |

### Öğrenilen Dersler

- Güvenlik ajanına fazla geniş izin verince çok fazla yanlış pozitif üretti → kapsam daraltıldı
- Paralel çalışırken ajanlar zaman zaman aynı dosyayı raporluyordu → birleştirici ajanın görevi bunu çözmek
- Birleştirici ajan için net "çelişki çözüm kuralları" yazılmadan önce raporlar tutarsızdı

---

## Vaka 2: Destek Ops — Çok Kanallı Bilgi Tabanı Güncellemesi

### Bağlam

Bir teknoloji şirketinin müşteri destek ekibi, ürün güncellemelerinde 3 farklı kitleye (son kullanıcı, teknik kullanıcı, API geliştiricisi) yönelik belge güncellemesi yapması gerekiyor. Manuel süreç haftalarca sürüyor.

### Agent Teams Mimarisi

```
Orchestrator
(yeni özellik changelog'unu alır)
     │
     ├──► Son Kullanıcı Yazarı
     │    → basit dil, ekran görüntüsü adımları, SSS
     │
     ├──► Teknik Kullanıcı Yazarı
     │    → kavramsal açıklama, konfigürasyon örnekleri
     │
     └──► API Geliştirici Yazarı
          → endpoint değişiklikleri, örnek kod, migration kılavuzu

     Sonra:
     └──► Editör Birleştirici
          → tutarlılık, çapraz referanslar, yayın formatı
```

### Her Ajanın CLAUDE.md'sindeki Kilit Kural

**Son Kullanıcı Yazarı:**
```markdown
## Dil Kuralları
- Teknik jargon yok. "Token" yerine "güvenlik kodu" kullan.
- Her adımı kullanıcının göreceği ekran metni ile yaz.
- Maksimum cümle uzunluğu: 20 kelime.
```

**API Geliştirici Yazarı:**
```markdown
## Çıktı Formatı
- Her değişiklik için: öncesi/sonrası kod bloğu (gerçek dil, çalışır örnek)
- Breaking change ise BREAKING: etiketi ekle
- Migration adımlarını numaralı liste yap
```

### Pratik Öğrenme Noktaları

Bu vaka özellikle şunu gösterir: **aynı bilgiyi farklı kitlelere açıklamak**, her ajan için farklı CLAUDE.md gerektirir. Tek bir "her şeyi yaz" ajanı ne kadar yetersiz kalır, pratik olarak görülür.

---

## Vaka 3: Bu Modülün Kendisi (META Örnek)

### Bağlam

Bu eğitim modülü (Modül 06), aşağıda açıklanan 4 ajanlı bir takım tarafından üretilmiştir. Bu "meta" örnek, Agent Teams'i soyut değil, somut ve doğrulanabilir biçimde anlamanızı sağlar.

### Kullanılan Mimari

```
Evre 1 (Sıralı):
  Müfredat Tasarımcısı Ajanı
  └── plan/mufredat.md
  └── 06-agent-teams/README.md

Evre 2 (Paralel — birbirini beklemez):
  İçerik Yazarı Ajanı          Teknik Eğitmen Ajanı
  ├── icerik/01                  ├── icerik/03
  ├── icerik/02                  ├── icerik/04
  └── icerik/05                  └── projeler/ (tüm dizinler)

Evre 3 (Paralel — Evre 2 sonrası):
  Değerlendirme Uzmanı Ajanı
  ├── sinavlar/ara-sinav.md
  ├── sinavlar/final-degerlendirme.md
  └── sinavlar/cevap-anahtari.md

Evre 4 (Sıralı):
  Kalite Denetçisi (Orchestrator rolüne döner)
  └── Ana README.md güncelleme
```

### Neden Bu Tasarım?

| Karar | Gerekçe |
|-------|---------|
| Evre 1 sıralı | Müfredat olmadan içerik tutarsız olur; diğer ajanlar müfredatı referans alır |
| Evre 2 paralel | İçerik yazarı ve teknik eğitmen farklı dosyalara yazıyor → çakışma yok |
| Evre 3 Evre 2 sonrası | Sınav soruları içeriği referans alır; içerik olmadan sınavlar boşta kalır |
| Evre 4 en son | Kalite denetimi ancak tüm içerik hazır olduğunda yapılabilir |

### İçerik Yazarı Ajanının CLAUDE.md'si

```markdown
# İçerik Yazarı Ajanı

## Görev
Modül 06 için kavramsal içerik dosyaları yaz.
Dosyalar: icerik/01, icerik/02, icerik/05

## Stil
- Türkçe, teknik ama anlaşılır
- Her dosyada: giriş, ana içerik, kontrol listesi, tartışma soruları
- Kontrol listesi: [ ] formatında, 4-6 madde
- Tartışma soruları: 4-5 adet, açık uçlu

## Kısıtlamalar
- icerik/03 ve icerik/04 dosyalarına dokunma (Teknik Eğitmen yazıyor)
- projeler/ dizinine dokunma
- sinavlar/ dizinine dokunma
```

### Doğrulama

Bu modülü okuyan biri şunu yapabilir:

```bash
# Bu modülün üretildiği git geçmişine bakın
git log --all --oneline egitim/06-agent-teams/

# Farklı dosyaların aynı anda oluşturulduğunu görün
git log --follow egitim/06-agent-teams/icerik/01-agent-teams-nedir.md
git log --follow egitim/06-agent-teams/icerik/03-is-akisi-tasarimi.md
```

---

## Üç Vakanın Karşılaştırması

| Boyut | Vaka 1 (Yazılım) | Vaka 2 (Destek Ops) | Vaka 3 (Bu Modül) |
|-------|-----------------|---------------------|-------------------|
| Ajan sayısı | 3 + birleştirici | 3 + editör | 4 + orchestrator |
| Paralellik | Tam paralel | Tam paralel | Karma (sıralı + paralel) |
| Çıktı | Tek rapor | 3 kitleye belge | Eğitim modülü |
| Bağımlılık var mı? | Hayır (ajanlar bağımsız) | Hayır | Evet (Evre 1 → Evre 2) |
| Rekabetçi yazma riski | Yok | Yok | Yok (dosyalar ayrılmış) |

---

## Kontrol Listesi

- [ ] Her üç vakanın neden Agent Teams kullandığını açıklayabilirim
- [ ] Vaka 3'teki evre kararlarının (sıralı/paralel) gerekçesini biliyorum
- [ ] Kendi iş yerimde Agent Teams kullanabileceğim bir senaryo belirledim
- [ ] Tek ajanla çözülemeyen ama Agent Teams ile çözülen durumu somutlaştırabildim

---

## Tartışma Soruları

1. Vaka 1'de birleştirici ajan olmasaydı ne tür sorunlar çıkardı?
2. Vaka 2'de editör ajanı yerine orchestrator bu birleştirmeyi yapabilir miydi? Fark ne olurdu?
3. Vaka 3 (bu modülün kendisi) bir insan eğitimci tarafından yapılsaydı, hangi adımlar paralel yapılabilirdi?
4. Agent Teams'in "tek noktadan başarısızlık" (single point of failure) riski nerede?
5. Bu üç vakayı inceledikten sonra kendi organizasyonunuzda hangi süreci Agent Teams ile değiştirirdiniz?
