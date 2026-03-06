#!/bin/bash
# =============================================================================
# Proje 1: Eğitim Üreticisi Orchestrator
# Kullanım: ./orchestrator.sh "Konu Adı"
# Örnek:    ./orchestrator.sh "Python Async Programlama"
# =============================================================================

set -e  # Hata olursa dur

KONU=${1:-"Örnek Konu"}
CIKTI_DIZINI="egitim-ciktisi"
HATA_LOG="hata-log.md"

# Renk kodları (terminal çıktısı için)
YESIL="\033[0;32m"
SARI="\033[1;33m"
KIRMIZI="\033[0;31m"
SIFIR="\033[0m"

echo -e "${YESIL}=== Eğitim Üreticisi Başlatıldı ===${SIFIR}"
echo "Konu: $KONU"
echo "Çıktı: $CIKTI_DIZINI/"
echo ""

# Çıktı dizinlerini oluştur
mkdir -p "$CIKTI_DIZINI/plan"
mkdir -p "$CIKTI_DIZINI/icerik"
mkdir -p "$CIKTI_DIZINI/projeler/proje-1"
mkdir -p "$CIKTI_DIZINI/projeler/proje-2"
mkdir -p "$CIKTI_DIZINI/sinavlar"

# =============================================================================
# EVRE 1: Müfredat Tasarımcısı (Sıralı — diğerleri bunu bekler)
# =============================================================================
echo -e "${SARI}--- EVRE 1: Müfredat Tasarımcısı ---${SIFIR}"

claude --dangerously-skip-permissions --print "
Sen bir eğitim müfredatı tasarımcısısın. '$KONU' konusu için bir eğitim modülü müfredatı oluştur.

Çıktın iki dosyaya gidecek (ayrı satırlarda belirt):

## DOSYA: plan/mufredat.md
İçerik:
- 5-6 ölçülebilir öğrenme hedefi (fiille başlayan)
- Toplam süre (~120-180 dk, 3 oturuma böl)
- Ön koşullar (ne bilmek gerekiyor)
- Modül yapısı (hangi bölümler olacak)

## DOSYA: modül-giris/README.md
İçerik:
- Modül giriş sayfası
- Önerilen sıra
- Nasıl kullanılır

Her iki dosyayı tam markdown içeriğiyle yaz. Türkçe kullan.
" > "$CIKTI_DIZINI/evre1-ham-cikti.md"

# Ham çıktıdan dosyaları ayır (basit versiyon)
# Gerçek kullanımda daha sofistike ayrıştırma yapılabilir
cp "$CIKTI_DIZINI/evre1-ham-cikti.md" "$CIKTI_DIZINI/plan/mufredat.md"
echo "✓ plan/mufredat.md yazıldı"
echo ""

# =============================================================================
# EVRE 2: İçerik Yazarı + Teknik Eğitmen (Paralel)
# =============================================================================
echo -e "${SARI}--- EVRE 2: Paralel İçerik Üretimi ---${SIFIR}"
echo "İçerik Yazarı ve Teknik Eğitmen aynı anda çalışıyor..."

# İçerik Yazarı Ajanı (arka planda)
claude --dangerously-skip-permissions --print "
Sen '$KONU' konusunda bir eğitim içerik yazarısın.
Müfredat bağlamı: $(cat $CIKTI_DIZINI/plan/mufredat.md)

Şu 3 içerik dosyasını yaz (her biri için tam markdown):

1. 01-$KONU-nedir.md
   - Giriş, temel kavramlar, neden önemli
   - Kontrol listesi (4-6 madde [ ] formatında)
   - Tartışma soruları (4-5 adet)

2. 02-temel-kavramlar.md
   - Kavramlar arası ilişkiler, terminoloji
   - Karşılaştırma tabloları
   - Kontrol listesi + tartışma soruları

3. 05-ornekler.md
   - 2-3 gerçek dünya örneği/vaka çalışması
   - Her örnek için: bağlam, çözüm, öğrenilen ders
   - Kontrol listesi + tartışma soruları

Türkçe, kontrol listesi [ ] formatı, net başlıklar.
" > "$CIKTI_DIZINI/icerik/icerik-yazari-cikti.md" &

ICERIK_YAZARI_PID=$!

# Teknik Eğitmen Ajanı (arka planda, aynı anda)
claude --dangerously-skip-permissions --print "
Sen '$KONU' konusunda bir teknik eğitmenisin.
Müfredat bağlamı: $(cat $CIKTI_DIZINI/plan/mufredat.md)

Şu içerikleri yaz:

1. 03-is-akisi.md — Pratik iş akışı ve karar çerçeveleri
2. 04-yapilandirma.md — Teknik yapılandırma ve en iyi pratikler
3. projeler/proje-1/README.md — 100 puanlık rubrikli pratik proje
4. projeler/proje-2/README.md — İleri seviye pratik proje

Her dosya için kontrol listesi [ ] ve tartışma soruları (4-5 adet) ekle.
Türkçe kullan.
" > "$CIKTI_DIZINI/teknik-egitmen-cikti.md" &

TEKNIK_EGITMEN_PID=$!

# Her iki ajanın tamamlanmasını bekle
wait $ICERIK_YAZARI_PID
echo "✓ İçerik Yazarı tamamlandı"

wait $TEKNIK_EGITMEN_PID
echo "✓ Teknik Eğitmen tamamlandı"
echo ""

# =============================================================================
# EVRE 3: Değerlendirme Uzmanı (Evre 2 sonrası)
# =============================================================================
echo -e "${SARI}--- EVRE 3: Değerlendirme Uzmanı ---${SIFIR}"

claude --dangerously-skip-permissions --print "
Sen bir eğitim değerlendirme uzmanısın. '$KONU' eğitim modülü için sınav materyalleri hazırla.

Müfredat: $(cat $CIKTI_DIZINI/plan/mufredat.md)

Şu üç dosyayı oluştur:

## sinavlar/ara-sinav.md
- 5 çoktan seçmeli soru (her biri 8 puan = 40 puan)
- 2 açık uç soru (her biri 30 puan = 60 puan)
- Toplam: 100 puan

## sinavlar/final-degerlendirme.md
- Pratik proje tanımı
- 5 kriterli değerlendirme rubriği (toplam 100 puan)

## sinavlar/cevap-anahtari.md
- Tüm doğru cevaplar
- Açık uç sorular için örnek cevap

Türkçe kullan. Sorular öğrenme hedeflerini ölçmeli.
" > "$CIKTI_DIZINI/sinavlar/sinav-ham-cikti.md"

cp "$CIKTI_DIZINI/sinavlar/sinav-ham-cikti.md" "$CIKTI_DIZINI/sinavlar/ara-sinav.md"
echo "✓ sinavlar/ dizini tamamlandı"
echo ""

# =============================================================================
# EVRE 4: Kalite Denetimi ve Özet
# =============================================================================
echo -e "${SARI}--- EVRE 4: Kalite Denetimi ---${SIFIR}"

claude --dangerously-skip-permissions --print "
Üretilen '$KONU' eğitim modülünü denetle.

Kontrol et:
1. Her içerik dosyasında kontrol listesi var mı?
2. Her içerik dosyasında tartışma soruları var mı?
3. Proje README'lerinde 100 puanlık rubrik var mı?
4. Sınav soruları öğrenme hedefleriyle uyumlu mu?

Bulgularını kalite-raporu.md formatında yaz.
Sorun yoksa 'TÜM KONTROLLER GEÇTİ' yaz.
" > "$CIKTI_DIZINI/kalite-raporu.md"

echo "✓ Kalite denetimi tamamlandı"
echo ""

# =============================================================================
# SONUÇ
# =============================================================================
echo -e "${YESIL}=== Eğitim Modülü Üretimi Tamamlandı ===${SIFIR}"
echo ""
echo "Çıktı dizini: $CIKTI_DIZINI/"
echo ""
ls -la "$CIKTI_DIZINI/"
echo ""
echo "Kalite raporu:"
cat "$CIKTI_DIZINI/kalite-raporu.md"
