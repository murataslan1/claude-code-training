# Modül 02: Permissions ve Güvenlik

Claude Code, araçları çalıştırmadan önce onay isteyip istemeyeceğini belirleyen farklı permission modlarıyla çalışır. Bu modları anlamak hem güvenlik hem de verimlilik açısından kritiktir.

## Permission Modları

| Mod | Komut | Onay İster mi? | Ne Zaman Kullanılır? |
|-----|-------|----------------|----------------------|
| **Default** | `claude` | Her araç çağrısında | Günlük kullanım, yeni projelerde |
| **Auto-approve** | `claude --dangerously-skip-permissions` | Hayır | CI/CD, izole ortam, güvenilir otomasyon |
| **Belirli araçları onayla** | settings.json ile | Seçici | Özel politikalar |

---

## Default Mod

```bash
claude
```

Her dosya yazma, her komut çalıştırma için Claude sizden onay ister. Ekranda şu gibi mesajlar görürsünüz:

```
Claude wants to run: npm install express
Allow? [y/n]:
```

**Avantajları:** Ne yaptığını tam olarak görürsünüz. Yanlış bir komutun çalışmasını engelleyebilirsiniz.

**Dezavantajları:** Uzun süreçlerde (50+ araç çağrısı) onay vermek yorucu olabilir.

---

## `--dangerously-skip-permissions` Modu

```bash
claude --dangerously-skip-permissions
```

Bu bayrak (flag) tüm onay isteklerini devre dışı bırakır. Claude dosya yazar, komut çalıştırır, her şeyi yapar — sormadan.

### Neden "dangerously" (tehlikeli) deniyor?

Çünkü yanlış bir prompt ile yanlış bir klasörde çalıştırıldığında:
- İstenmediğiniz dosyaları silebilir
- Konfigürasyon dosyalarının üzerine yazabilir
- Üretim ortamını etkileyebilir

### Güvenli Kullanım Senaryoları

**1. CI/CD Pipeline**
```yaml
# GitHub Actions örneği
- name: Claude Code ile kod analizi
  run: |
    claude --dangerously-skip-permissions \
      "src/ klasörünü analiz et, güvenlik açıklarını raporla"
```
Neden güvenli: CI ortamı izole, production'a doğrudan erişimi yok.

**2. Docker Konteyneri**
```dockerfile
RUN claude --dangerously-skip-permissions \
    "bağımlılıkları yükle ve testleri çalıştır"
```
Neden güvenli: Konteyner tek seferlik, dispose edilebilir.

**3. Yedeklenmiş Geliştirme Ortamı**
```bash
# Git commit aldıktan SONRA, branch üzerinde
git checkout -b feature/deneme
claude --dangerously-skip-permissions "bu özelliği uygula"
# Beğenmezsen: git checkout main && git branch -D feature/deneme
```
Neden güvenli: Git geçmişi her zaman geri dönüş noktası sağlar.

### Kullanmayın — Eğer:
- Doğrudan `main` branch üzerindeyseniz ve commit almadıysanız
- Production sunucusuna SSH ile bağlıysanız
- Hangi dosyaların değiştirileceğinden emin değilseniz
- Promptunuzu henüz test etmediyseniz

---

## Güvenlik İpuçları

### 1. CLAUDE.md ile Kısıtlama Ekleyin
```markdown
# CLAUDE.md
## Kısıtlamalar
- `production` etiketli servislere dokunma
- `.env` dosyalarını asla değiştirme
- `DROP TABLE` veya `DELETE FROM` içeren SQL çalıştırma
```

### 2. Önce Default Modda Test Edin
Yeni bir otomasyon senaryosu denerken önce default modda çalıştırın. Ne yapacağını görün, sonra `--dangerously-skip-permissions` ile tekrarlayın.

### 3. Çalışma Dizinini Kontrol Edin
```bash
pwd  # Neredeyim?
claude --dangerously-skip-permissions "..."
```
Yanlış klasörde olmadığınızdan emin olun.

---

## Özet

> `--dangerously-skip-permissions` güçlü bir araçtır. İzole, yedeklenmiş ve kontrollü ortamlarda verimliliği büyük ölçüde artırır. Ancak ne yaptığını anlamadan günlük kullanımda çalıştırmak risklidir.

Bir sonraki adım: `egzersiz.md` dosyasındaki alıştırmaları tamamlayın.
