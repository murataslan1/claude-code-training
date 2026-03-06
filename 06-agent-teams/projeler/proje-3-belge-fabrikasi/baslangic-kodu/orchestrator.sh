#!/bin/bash
# =============================================================================
# Proje 3: Belge Fabrikası Orchestrator
# Kullanım: ./orchestrator.sh "Özellik Adı"
# Örnek:    ./orchestrator.sh "OAuth 2.0 Entegrasyonu"
# =============================================================================

set -e

OZELLIK=${1:-"Özellik Adı"}
KAYNAK_OZET="sablon-seti/teknik-ozet.md"
BELGE_SETI="belge-seti"

YESIL="\033[0;32m"
SARI="\033[1;33m"
SIFIR="\033[0m"

echo -e "${YESIL}=== Belge Fabrikası Başlatıldı ===${SIFIR}"
echo "Özellik: $OZELLIK"
echo "Kaynak özet: $KAYNAK_OZET"
echo ""

# Çıktı dizinini hazırla
mkdir -p "$BELGE_SETI"

# Teknik özet var mı kontrol et
if [ ! -f "$KAYNAK_OZET" ]; then
  echo "HATA: $KAYNAK_OZET bulunamadı."
  echo "Önce sablon-seti/teknik-ozet.md dosyasını doldurun."
  exit 1
fi

TEKNIK_OZET=$(cat "$KAYNAK_OZET")

# =============================================================================
# EVRE 1: 3 Belge Yazarı — Paralel
# =============================================================================
echo -e "${SARI}--- EVRE 1: 3 Yazar Paralel Başlatılıyor ---${SIFIR}"

# Son Kullanıcı Yazarı
claude --dangerously-skip-permissions --print "
Sen bir teknik yazar ajanısın. Hedef kitlen: teknik olmayan son kullanıcılar.

Belgelenecek özellik: $OZELLIK
Teknik özet (referans):
$TEKNIK_OZET

Kuralların:
- Teknik jargon yok. 'Token' yerine 'güvenlik kodu', 'endpoint' yerine 'adres' kullan.
- Her adımı kullanıcının göreceği buton/ekran metni ile yaz.
- Cümle uzunluğu maksimum 20 kelime.
- Yapı: Giriş → Ne İşe Yarar → Nasıl Kullanılır (adım adım) → SSS (3 soru)

Çıktı: $BELGE_SETI/kullanici-belgesi.md
Yalnızca bu dosyaya yaz.
" > "$BELGE_SETI/kullanici-belgesi.md" &

KULLANICI_PID=$!
echo "  ✦ Son Kullanıcı Yazarı başlatıldı"

# Teknik Kullanıcı Yazarı
claude --dangerously-skip-permissions --print "
Sen bir teknik yazar ajanısın. Hedef kitlen: yazılım geliştiriciler (özelliği uygulayan).

Belgelenecek özellik: $OZELLIK
Teknik özet (referans):
$TEKNIK_OZET

Kuralların:
- Kavramsal mimari açıklaması ile başla
- Konfigürasyon seçenekleri tablosu ekle
- 'Best practices' ve 'anti-pattern' bölümü ekle
- Troubleshooting bölümü (3-5 yaygın hata ve çözümü)
- Gerçek konfigürasyon örnekleri (çalışır kod/YAML)

Çıktı: $BELGE_SETI/teknik-belge.md
Yalnızca bu dosyaya yaz.
" > "$BELGE_SETI/teknik-belge.md" &

TEKNIK_PID=$!
echo "  ✦ Teknik Kullanıcı Yazarı başlatıldı"

# API Geliştirici Yazarı
claude --dangerously-skip-permissions --print "
Sen bir teknik yazar ajanısın. Hedef kitlen: API entegrasyon geliştiricileri.

Belgelenecek özellik: $OZELLIK
Teknik özet (referans):
$TEKNIK_OZET

Kuralların:
- Her endpoint için: HTTP metodu, URL, parametreler, örnek istek/yanıt
- curl ve Python örneği ekle (her ikisi de çalışır olmalı)
- Breaking change varsa BREAKING: etiketi ekle
- Migration kılavuzu: önceki versiyondan geçiş adımları
- Rate limiting, authentication, error code tablosu

Çıktı: $BELGE_SETI/api-belge.md
Yalnızca bu dosyaya yaz.
" > "$BELGE_SETI/api-belge.md" &

API_PID=$!
echo "  ✦ API Geliştirici Yazarı başlatıldı"

echo ""
echo "3 yazar paralel çalışıyor..."

wait $KULLANICI_PID && echo -e "  ${YESIL}✓ Kullanıcı belgesi tamamlandı${SIFIR}"
wait $TEKNIK_PID    && echo -e "  ${YESIL}✓ Teknik belge tamamlandı${SIFIR}"
wait $API_PID       && echo -e "  ${YESIL}✓ API belgesi tamamlandı${SIFIR}"

echo ""

# =============================================================================
# EVRE 2: Editör Birleştirici (Evre 1 sonrası)
# =============================================================================
echo -e "${SARI}--- EVRE 2: Editör Birleştirici ---${SIFIR}"

claude --dangerously-skip-permissions --print "
Sen bir teknik editör ajanısın. '$OZELLIK' özelliği için hazırlanan 3 belgeyi inceleyip belge seti README'si oluştur.

## KULLANICI BELGESİ
$(cat $BELGE_SETI/kullanici-belgesi.md)

## TEKNİK BELGE
$(cat $BELGE_SETI/teknik-belge.md)

## API BELGESİ
$(cat $BELGE_SETI/api-belge.md)

Görevin:
1. Her belgeyi orijinal hedef kitlesi açısından değerlendir (1-10 puan)
2. Çelişen bilgileri tespit et ve listele
3. Belge seti README'si oluştur:
   - Hangi kitleye hangi belge (tablo)
   - Tespit edilen çelişkiler ve çözümü
   - Belge setinin genel değerlendirmesi

Çıktı: $BELGE_SETI/README.md
Yalnızca bu dosyaya yaz. Diğer 3 belgeyi DEĞIŞTIRME.
" > "$BELGE_SETI/README.md"

echo -e "  ${YESIL}✓ Editör tamamlandı${SIFIR}"
echo ""

# =============================================================================
# SONUÇ
# =============================================================================
echo -e "${YESIL}=== Belge Fabrikası Tamamlandı ===${SIFIR}"
echo ""
echo "Üretilen belge seti:"
ls -la "$BELGE_SETI/"
echo ""
echo "Editör özeti:"
echo "---"
head -30 "$BELGE_SETI/README.md"
