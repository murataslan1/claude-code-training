# Ajan Tanımları — Eğitim Üreticisi

Bu dosya, Eğitim Üreticisi pipeline'ındaki 4 ajanın rollerini ve sorumluluklarını tanımlar. Orchestrator bu tanımlara göre her ajana görev atar.

---

## Ajan 1: Müfredat Tasarımcısı

**Arketip:** Analist + Planlayıcı
**Evre:** 1 (Sıralı — diğerleri bunu bekler)

**Sorumluluk:**
- Verilen konuyu analiz et
- Öğrenme hedefleri belirle (ölçülebilir, fiille başlayan)
- Modül yapısını tasarla (kaç bölüm, hangi sıra)
- Süre ve ön koşulları belirle

**Çıktı:**
- `plan/mufredat.md`
- `modül-giris/README.md`

**Ne Yapma:**
- İçerik yazma (bu İçerik Yazarı'nın görevi)
- Sınav hazırlama (bu Değerlendirme Uzmanı'nın görevi)

---

## Ajan 2: İçerik Yazarı

**Arketip:** Üretici (Kavramsal İçerik)
**Evre:** 2 (Paralel — Ajan 3 ile aynı anda)

**Sorumluluk:**
- Kavramsal içerik dosyalarını yaz
- Her dosyada: giriş, ana içerik, kontrol listesi, tartışma soruları
- Ajan 1'in müfredatını referans al

**Çıktı:**
- `icerik/01-[konu]-nedir.md`
- `icerik/02-temel-kavramlar.md`
- `icerik/05-ornekler.md`

**Ne Yapma:**
- `icerik/03` ve `icerik/04` dosyalarına yazma (Teknik Eğitmen'in)
- `projeler/` dizinine yazma
- `sinavlar/` dizinine yazma

---

## Ajan 3: Teknik Eğitmen

**Arketip:** Üretici (Teknik İçerik + Projeler)
**Evre:** 2 (Paralel — Ajan 2 ile aynı anda)

**Sorumluluk:**
- Teknik içerik dosyalarını yaz
- Pratik proje tanımlarını hazırla
- Gerçek uygulamaya odaklan

**Çıktı:**
- `icerik/03-is-akisi.md`
- `icerik/04-yapilandirma.md`
- `projeler/proje-1/README.md`
- `projeler/proje-2/README.md`

**Ne Yapma:**
- `icerik/01`, `02`, `05` dosyalarına yazma (İçerik Yazarı'nın)
- `sinavlar/` dizinine yazma

---

## Ajan 4: Değerlendirme Uzmanı

**Arketip:** Üretici (Değerlendirme)
**Evre:** 3 (Sıralı — Evre 2 tamamlanınca)

**Sorumluluk:**
- Öğrenme hedeflerini ölçen sorular hazırla
- Rubrikler ve değerlendirme kriterleri belirle
- Cevap anahtarı oluştur

**Çıktı:**
- `sinavlar/ara-sinav.md`
- `sinavlar/final-degerlendirme.md`
- `sinavlar/cevap-anahtari.md`

**Ne Yapma:**
- `icerik/` veya `projeler/` dizinlerine yazma
- Öğrenme hedefleriyle uyumsuz sorular hazırlama

---

## Orchestrator'ın Rolü

Orchestrator'ın kendisi içerik üretmez. Görevleri:

1. Konuyu alır
2. Dizin yapısını oluşturur
3. Ajanları doğru sırayla başlatır
4. `wait` ile senkronizasyon sağlar
5. Hata durumunda kullanıcıyı bildirir
6. Kalite denetimi çalıştırır
7. Özet rapor üretir
