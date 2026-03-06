# Modül 04: İleri Konular

Bu modül, Claude Code'u daha güçlü senaryolarda kullananlar için hazırlanmıştır. Temel kavramları ve pratik senaryoları tamamladıktan sonra buraya geçin.

---

## 1. MCP (Model Context Protocol)

MCP, Claude Code'un harici araçlara ve servislere bağlanmasını sağlayan protokoldür. MCP sunucuları aracılığıyla Claude'a şunları yapabilirsiniz:

- Özel veritabanlarınıza bağlanma
- Şirket içi API'lere erişim
- Tarayıcı otomasyonu
- Özel araç setleri ekleme

### MCP Sunucusu Ekleme

```bash
# MCP sunucusu kurulumu (örnek: filesystem sunucusu)
claude mcp add filesystem npx @modelcontextprotocol/server-filesystem /izin/verilen/klasor

# Kurulu sunucuları listele
claude mcp list

# MCP bağlantısını test et
claude "mevcut MCP araçlarını listele"
```

### Örnek Kullanım Senaryoları

| Senaryo | MCP Sunucusu | Ne Yapar |
|---------|-------------|----------|
| Veritabanı sorgu | postgres-mcp | Claude doğrudan SQL sorgular |
| Web tarama | playwright-mcp | Claude sayfaları açar, form doldurur |
| GitHub | github-mcp | PR açar, issue yönetir |
| Slack | slack-mcp | Mesaj gönderir, kanal okur |

---

## 2. Hooks (Kancalar)

Hooks, belirli Claude Code olaylarında otomatik çalışan shell komutlarıdır. Kodunuzu entegre kontroller, otomatik formatlamalar ve iş akışı tetikleyicileri için kullanabilirsiniz.

### Hook Türleri

| Hook | Tetikleyici | Kullanım Örneği |
|------|------------|-----------------|
| `PreToolUse` | Araç çalıştırılmadan önce | Tehlikeli komutları engelle |
| `PostToolUse` | Araç çalıştıktan sonra | Formatla, test et |
| `Stop` | Claude durduğunda | Bildirim gönder |
| `SubagentStop` | Alt ajan durduğunda | Log yaz |

### Hook Yapılandırması

`~/.claude/settings.json` dosyasına ekleyin:

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Write",
        "hooks": [
          {
            "type": "command",
            "command": "echo 'Dosya yazıldı: ' && date >> /tmp/claude-log.txt"
          }
        ]
      }
    ]
  }
}
```

Bu modüldeki `hooks-ornegi/pre-commit-hook.sh` dosyası, bir git pre-commit entegrasyonu örneği içeriyor.

---

## 3. Agent Modu ve Uzun Süreli Görevler

Claude Code, karmaşık ve uzun süreli görevler için "agent" modunda çalışabilir. Bu modda Claude:
- Görevi küçük adımlara böler
- Her adımı gerçekleştirir
- Sonuçları değerlendirir ve gerekirse yönünü değiştirir
- Tamamlandığında raporlar

### Agent Modunu Tetikleyen Promptlar

Agent modu için prompt yazarken şunları dahil edin:

- Birden fazla dosyayı kapsayan görevler
- "Ve sonra...", "Ardından..." ifadeleri
- Doğrulama gerektiren adımlar

**Örnek:**
```
src/ klasöründeki tüm Python dosyalarını tara.
Her dosyada kullanılmayan import'ları bul.
Bulduklarını sil ve dosyayı kaydet.
Sonunda kaç dosyada kaç import sildiğini raporla.
```

### CI/CD Entegrasyonu

```yaml
# .github/workflows/claude-review.yml
name: Claude Code Review

on:
  pull_request:
    types: [opened, synchronize]

jobs:
  review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Claude Code Kurulum
        run: npm install -g @anthropic-ai/claude-code

      - name: Kod İnceleme
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          claude --dangerously-skip-permissions \
            "Bu PR'daki değişiklikleri incele. \
             Güvenlik açıkları, performans sorunları \
             ve en iyi uygulama ihlallerini raporla."
```

---

## 4. Çoklu Claude Oturumu (Paralel Çalışma)

Birbirinden bağımsız görevler için birden fazla terminal açıp paralel Claude oturumu çalıştırabilirsiniz:

```bash
# Terminal 1: Frontend
cd frontend/ && claude "component testlerini yaz"

# Terminal 2: Backend (aynı anda)
cd backend/ && claude "API endpoint'leri için integration testleri yaz"
```

> **Not:** Aynı dosya üzerinde eş zamanlı çalışmaktan kaçının. Git merge çakışmalarına yol açar.

---

## Önerilen Kaynaklar

- [Claude Code Resmi Dokümantasyon](https://docs.anthropic.com/claude-code)
- [MCP Sunucu Listesi](https://modelcontextprotocol.io/servers)
- Hooks yapılandırması için: `claude hooks --help`
