#!/bin/bash
# =============================================================================
# Proje 2: Paralel Kod Denetimi Orchestrator
# Kullanım: ./orchestrator.sh <dizin_veya_dosya>
# Örnek:    ./orchestrator.sh ./test-deposu
# =============================================================================

set -e

HEDEF=${1:-"./test-deposu"}
RAPOR_DIZINI="denetim-raporlari"

YESIL="\033[0;32m"
SARI="\033[1;33m"
KIRMIZI="\033[0;31m"
SIFIR="\033[0m"

echo -e "${YESIL}=== Paralel Kod Denetimi Başlatıldı ===${SIFIR}"
echo "Hedef: $HEDEF"
echo "Raporlar: $RAPOR_DIZINI/"
echo ""

# Rapor dizinini hazırla
mkdir -p "$RAPOR_DIZINI"

# =============================================================================
# EVRE 1: 4 Analiz Ajanı — Paralel
# =============================================================================
echo -e "${SARI}--- EVRE 1: 4 Ajan Paralel Başlatılıyor ---${SIFIR}"

# Güvenlik Ajanı
claude --dangerously-skip-permissions --print "
Sen bir güvenlik analisti ajanısın. Yalnızca güvenlik açıklarını raporla.

Hedef dizin: $HEDEF

İnceleme kapsamın:
- SQL injection, XSS, command injection riskleri
- Güvensiz şifre/token yönetimi
- Kimlik doğrulama/yetkilendirme açıkları
- Açık ağ bağlantıları ve şifresiz iletişim

Çıktı formatı (her bulgu için):
### [KRİTİK/YÜKSEK/ORTA] — Başlık
- Dosya: dosya.py:satır_no
- Açıklama: ...
- Öneri: ...

Başa: toplam bulgu sayısı özeti
Sona: öncelik listesi (kritikten başla)

Yalnızca $RAPOR_DIZINI/guvenlik-rapor.md dosyasına yaz.
" > "$RAPOR_DIZINI/guvenlik-rapor.md" &

GUVENLIK_PID=$!
echo "  ✦ Güvenlik Ajanı başlatıldı (PID: $GUVENLIK_PID)"

# Stil Ajanı
claude --dangerously-skip-permissions --print "
Sen bir Python stil analisti ajanısın. Yalnızca stil ve kod kalitesi sorunlarını raporla.

Hedef dizin: $HEDEF

İnceleme kapsamın:
- PEP8 ihlalleri (satır uzunluğu, girinti, boşluk)
- İsimlendirme kuralları (snake_case, UPPERCASE_CONSTANTS)
- Kullanılmayan import'lar ve değişkenler
- Yüksek cyclomatic complexity (>10)
- DRY ihlalleri (tekrar eden kod blokları)

Çıktı formatı:
### [YÜKSEK/DÜŞÜK] — Kural Adı
- Dosya: dosya.py:satır_no
- İhlal: ...
- Düzeltme: ...

Yalnızca $RAPOR_DIZINI/stil-rapor.md dosyasına yaz.
" > "$RAPOR_DIZINI/stil-rapor.md" &

STIL_PID=$!
echo "  ✦ Stil Ajanı başlatıldı (PID: $STIL_PID)"

# Kapsam Ajanı
claude --dangerously-skip-permissions --print "
Sen bir test kapsam analisti ajanısın. Yalnızca test coverage boşluklarını raporla.

Hedef dizin: $HEDEF

İnceleme kapsamın:
- Test edilmemiş public fonksiyon ve metodlar
- Edge case'ler (boş giriş, negatif değer, None, büyük veri)
- Hata yönetimi testleri (exception handling)
- Entegrasyon test boşlukları

Çıktı formatı:
### Fonksiyon Adı (dosya.py:satır)
- Test durumu: Hiç test yok / Kısmi test
- Eksik edge case'ler: ...
- Öneri: ...

Yalnızca $RAPOR_DIZINI/kapsam-rapor.md dosyasına yaz.
" > "$RAPOR_DIZINI/kapsam-rapor.md" &

KAPSAM_PID=$!
echo "  ✦ Kapsam Ajanı başlatıldı (PID: $KAPSAM_PID)"

# Belge Ajanı
claude --dangerously-skip-permissions --print "
Sen bir kod belge analisti ajanısın. Yalnızca belgeleme sorunlarını raporla.

Hedef dizin: $HEDEF

İnceleme kapsamın:
- Eksik docstring'ler (tüm public fonksiyon, class, metod)
- Eksik tip anotasyonları (parametre ve dönüş tipi)
- Güncel olmayan yorumlar (yanlış veya yanıltıcı)
- Module-level docstring eksikliği

Çıktı formatı:
### [EKSİK/YETERSİZ] — dosya.py:FonksiyonAdi
- Sorun: ...
- Öneri: ...
- Örnek docstring:
  '''Kısa açıklama. Args: ... Returns: ...'''

Yalnızca $RAPOR_DIZINI/belge-rapor.md dosyasına yaz.
" > "$RAPOR_DIZINI/belge-rapor.md" &

BELGE_PID=$!
echo "  ✦ Belge Ajanı başlatıldı (PID: $BELGE_PID)"

echo ""
echo "4 ajan paralel çalışıyor, tamamlanması bekleniyor..."

# Tüm ajanları bekle
wait $GUVENLIK_PID && echo -e "  ${YESIL}✓ Güvenlik Ajanı tamamlandı${SIFIR}"
wait $STIL_PID     && echo -e "  ${YESIL}✓ Stil Ajanı tamamlandı${SIFIR}"
wait $KAPSAM_PID   && echo -e "  ${YESIL}✓ Kapsam Ajanı tamamlandı${SIFIR}"
wait $BELGE_PID    && echo -e "  ${YESIL}✓ Belge Ajanı tamamlandı${SIFIR}"

echo ""

# =============================================================================
# EVRE 2: Birleştirici Ajan (Evre 1 sonrası)
# =============================================================================
echo -e "${SARI}--- EVRE 2: Birleştirici Ajan ---${SIFIR}"

claude --dangerously-skip-permissions --print "
Sen bir kod denetim editörüsün. Aşağıdaki 4 raporu birleştir ve tutarlı bir nihai rapor oluştur.

## GÜVENLİK RAPORU
$(cat $RAPOR_DIZINI/guvenlik-rapor.md)

## STİL RAPORU
$(cat $RAPOR_DIZINI/stil-rapor.md)

## KAPSAM RAPORU
$(cat $RAPOR_DIZINI/kapsam-rapor.md)

## BELGE RAPORU
$(cat $RAPOR_DIZINI/belge-rapor.md)

Nihai raporun formatı:
1. Yönetici Özeti (3-5 cümle)
2. Kritik Bulgular (acil düzeltme gerektirenler)
3. Öncelikli Eylem Listesi (10 madde, öncelik sırasında)
4. Kategori Bazlı Özet Tablo
5. Sonraki Adımlar

Çelişen bilgiler varsa (iki ajan aynı sorunu farklı şiddette raporlamışsa):
- Daha yüksek şiddeti seç
- Footnote ile çelişkiyi belirt

Yalnızca $RAPOR_DIZINI/nihai-rapor.md dosyasına yaz.
" > "$RAPOR_DIZINI/nihai-rapor.md"

echo -e "  ${YESIL}✓ Nihai rapor hazır${SIFIR}"
echo ""

# =============================================================================
# SONUÇ
# =============================================================================
echo -e "${YESIL}=== Kod Denetimi Tamamlandı ===${SIFIR}"
echo ""
echo "Raporlar:"
ls -la "$RAPOR_DIZINI/"
echo ""
echo "Nihai rapor özeti:"
echo "---"
head -20 "$RAPOR_DIZINI/nihai-rapor.md"
