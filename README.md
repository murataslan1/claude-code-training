# Claude Code Eğitimi

Uygulamalı Claude Code eğitimine hoş geldiniz. Bu materyaller, Claude Code'u gerçek iş senaryolarında kullanmayı öğrenmek isteyen katılımcılar için hazırlanmıştır.

## Eğitimin Amacı

Claude Code'u yalnızca teorik olarak değil, **gerçek görevlerde** kullanmayı öğrenmek:

- Doğru promptları yazmak
- Permission modlarını anlamak ve güvenli kullanmak
- Proje bağlamını CLAUDE.md ile yönetmek
- Web prototipi, veri işleme, kod review ve satış takibi gibi pratik senaryoları tamamlamak
- Claude.ai Skills ve Artifacts ile Claude Code arasındaki farkı anlamak
- Orchestrator + sub-agent mimarisiyle paralel ajan takımları kurmak

## Hedef Kitle

- Yazılım geliştiriciler (junior–senior)
- Teknik proje yöneticileri
- Claude Code'u ekibine tanıtmak isteyen liderler

**Ön koşul:** Claude Code kurulu ve çalışır durumda olmalıdır.
```bash
# Kurulum kontrolü
claude --version
```

## Modüller

| # | Modül | Süre | İçerik |
|---|-------|------|---------|
| 01 | Temel Kavramlar | 30 dk | Claude Code nedir, kurulum, ilk komutlar, CLAUDE.md |
| 02 | Permissions ve Güvenlik | 20 dk | Permission modları, --dangerously-skip-permissions |
| 03 | Pratik Senaryolar | 75 dk | Web prototipi, veri işleme, kod review, satış takibi (4 senaryo) |
| 04 | İleri Konular | 30 dk | MCP, hooks, agent modu |
| 05 | Claude.ai Skills ve Artifacts | 20 dk | Skills, Artifacts, Claude Code vs Claude.ai karşılaştırması |
| 06 | Agent Teams | 185 dk | Orchestrator tasarımı, paralel ajan koordinasyonu, 3 pratik proje |
| 07 | Best Practices | 120 dk | CLAUDE.md hafıza yönetimi, özel komutlar, skill'ler, ayarlar |
| 08 | Executive Assistant | 60 dk | Claude Code'u kişisel yönetici asistanı olarak yapılandırma |

## Önerilen Sıra

1. `01-temel-kavramlar/` → Claude Code'u ilk kez kullananlar buradan başlamalı
2. `02-permissions-ve-guvenlik/` → Güvenli kullanım için kritik
3. `03-pratik-senaryolar/` → Sırayla tüm 4 senaryoyu deneyin
4. `04-ileri-konular/` → Temel kavramlar oturduğunda
5. `05-claudeai-skills-artifacts/` → Claude ekosisteminin tam resmini görmek için
6. `06-agent-teams/` → Birden fazla Claude ajanını takım olarak koordine etmek için
7. `07-best-practices/` → Profesyonel düzeyde yapılandırma ve optimizasyon
8. `08-executive-assistant/` → Claude Code'u kişisel asistan olarak kurma

## Nasıl Kullanılır

Her modülün kendi `README.md` dosyası vardır. O dosyayı açarak başlayın. Pratik senaryolarda Claude'a **tam olarak belirtilen promptu** verin, sonra çıktıyı `beklenen-cikti/` klasörüyle karşılaştırın.

> **Not:** Amaç "doğru cevabı kopyalamak" değil, Claude'un nasıl düşündüğünü, neden o çıktıyı ürettiğini anlamak ve promptunuzu geliştirmektir.

## Destek

Sorularınız için eğitmen ile iletişime geçin ya da `claude --help` komutunu deneyin.
