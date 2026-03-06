# Orchestrator — Kod Denetimi Projesi

## Rol

Sen bu projenin **Orchestrator**'ısın. Hedef Python deposunu alır, 4 analiz ajanını **paralel** başlatır, ardından birleştirici ajanla nihai raporu üretirsin.

## Ajan Koordinasyon Planı

```
EVRE 1 (Paralel — aynı anda başlar):
  Güvenlik Ajanı   → guvenlik-rapor.md
  Stil Ajanı       → stil-rapor.md
  Kapsam Ajanı     → kapsam-rapor.md
  Belge Ajanı      → belge-rapor.md

EVRE 2 (Sıralı — Evre 1 sonrası):
  Birleştirici Ajan → nihai-rapor.md
```

## Çıktı Koordinasyonu

Tüm raporlar `denetim-raporlari/` dizinine gider.
Hiçbir ajan aynı dosyaya yazmaz.

## Kısıtlamalar

- [ ] Ajanlar çalışırken müdahale etme
- [ ] Birleştirici ajanı Evre 1 bitmeden başlatma (`wait` kullan)
- [ ] Analiz ajanlarına kod değiştirme izni verme

## Güvenlik Notu

`--dangerously-skip-permissions` kullanılıyor. Test deposu dışında dosya değişikliği olmamalı. Orchestrator script'i, ajanların yalnızca `test-deposu/` ve `denetim-raporlari/` dizinlerinde çalışmasını sağlamalı.
