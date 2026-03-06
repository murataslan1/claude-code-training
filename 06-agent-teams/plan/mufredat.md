# Modül 06 Müfredatı: Agent Teams

## Öğrenme Hedefleri

Bu modülü tamamlayan katılımcı şunları yapabilecektir:

1. **Açıklamak** — Orchestrator ve sub-agent arasındaki farkı, sorumluluklarını ve iletişim yöntemini açıklar
2. **Sınıflandırmak** — Verilen bir görevi paralel veya sıralı görev olarak doğru kategorize eder; gerekçesini belgeler
3. **Tasarlamak** — En az 3 uzmanlaşmış rol içeren bir ajan takımının mimari diyagramını çizer
4. **Yazmak** — Tek bir ajan için 5 standart bölümü kapsayan CLAUDE.md dosyası hazırlar
5. **Çalıştırmak** — `orchestrator.sh` script'ini kullanarak gerçek bir multi-agent iş akışını başlatır ve tamamlar
6. **Değerlendirmek** — Tamamlanmış bir Agent Teams mimarisinin güçlü ve zayıf yönlerini 5 kriterli rubrik ile değerlendirir

---

## Süre

| Oturum | İçerik | Süre |
|--------|--------|------|
| Oturum 1 | Kavramsal temel (01, 02) | 60 dk |
| Oturum 2 | Tasarım + ilk proje (03, 04, Proje 2) | 75 dk |
| Oturum 3 | Vaka çalışmaları + final (05, Proje 3) | 50 dk |
| **Toplam** | | **~185 dk** |

> Hızlı katılımcılar için kısa versiyon: Oturum 1 + Proje 2 ≈ 90 dk

---

## Ön Koşullar

### Zorunlu
| Modül | Konu | Neden Gerekli |
|-------|------|---------------|
| Modül 01 | CLAUDE.md yazımı | Her ajan kendi CLAUDE.md'sine sahip; temel formatı bilmek şart |
| Modül 02 | `--dangerously-skip-permissions` | Orchestrator script bu modu kullanır; güvenlik sınırlarını bilmeden kullanmak tehlikeli |
| Modül 04, Bölüm 3 | Agent modu | Single-agent deneyimi olmadan multi-agent koordinasyonu soyut kalır |
| Modül 04, Bölüm 4 | Paralel oturumlar | Agent Teams'in elle yönetilen versiyonunu anlamak, script'e geçişi kolaylaştırır |

### Tavsiye Edilen
| Modül | Konu | Neden Faydalı |
|-------|------|---------------|
| Modül 03, Senaryo 3 | Kod review senaryosu | Proje 2 bu senaryonun multi-agent versiyonudur |
| Modül 03, Senaryo 1 | Web prototipi | Paralel görev kavramının somut örneği |

---

## Bağlantı Haritası

```
Modül 01 (CLAUDE.md)
    │
    ▼
Her ajan kendi CLAUDE.md'sine sahip (icerik/04)
    │
    ▼
Modül 02 (Permissions)
    │
    ▼
Orchestrator --dangerously-skip-permissions kullanır (projeler/ tüm orchestrator.sh)
    │
    ▼
Modül 04, Bölüm 3 (Agent Modu)
    │
    ▼
Single agent → Orchestrator (icerik/01)
    │
    ▼
Modül 04, Bölüm 4 (Paralel Oturum)
    │
    ▼
Manuel paralel → Script'le paralel (icerik/03)
```

---

## Değerlendirme Yapısı

| Bileşen | Ağırlık | Açıklama |
|---------|---------|----------|
| Ara sınav | 30% | Çoktan seçmeli + açık uç sorular |
| Proje 2 (kod denetimi) | 35% | Çalışan 4-ajan takımı kurma |
| Final değerlendirme | 35% | Tasarım + uygulama + sunum |

---

## Materyaller ve Araçlar

- Claude Code kurulu ve çalışır (`claude --version`)
- Bash/zsh terminal
- Python 3.x (Proje 2 test deposu için)
- Git (opsiyonel, Proje 2 deposu için)

---

## Eğitmen Notları

Bu modülün içeriği bizzat bir Agent Teams pipeline'ı ile üretilmiştir (bkz. `proje-1-egitim-ureticisi/`). Katılımcılara bu "meta" gerçeği anlatmak, soyut konsepti somutlaştırır ve motivasyon sağlar.

**Önerilen açılış:** "Bu sayfayı okuduğunuzda, bunu yazan Claude değil, dört farklı Claude ajanından oluşan bir takımdı."
