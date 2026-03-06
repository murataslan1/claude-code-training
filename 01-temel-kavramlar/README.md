# Modül 01: Temel Kavramlar

## Claude Code Nedir?

Claude Code, Anthropic'in geliştirdiği bir terminal tabanlı yapay zeka asistanıdır. Doğrudan kod tabanınızda çalışır: dosya okur, yazar, komut çalıştırır ve proje bağlamını anlayarak size yardımcı olur.

Temel farkı: Claude Code bir sohbet penceresinde değil, **kendi projenizin içinde** çalışır.

## Kurulum

```bash
# npm ile global kurulum
npm install -g @anthropic-ai/claude-code

# Doğrulama
claude --version

# İlk çalıştırma (API key için yönlendirir)
claude
```

## Temel Komutlar

| Komut | Açıklama |
|-------|----------|
| `claude` | Interactive mod — sohbet başlar |
| `claude "görev tanımı"` | Tek satır görev ver |
| `claude --print "görev"` | Çıktıyı ekrana bas, kaydetme |
| `claude --help` | Tüm seçenekleri listele |
| `/clear` | Konuşma geçmişini temizle |
| `/exit` | Claude Code'dan çık |
| `/help` | Slash komutlarını listele |

## CLAUDE.md: Proje Bağlamı

CLAUDE.md, Claude Code'un proje klasörünüzde aradığı özel bir dosyadır. Her oturumda otomatik olarak okunur. İçine yazılan her şey Claude'un "proje bilgisi" haline gelir.

**Ne zaman kullanılır?**
- Ekip kurallarını belirtmek için ("Her commit mesajı İngilizce olacak")
- Teknoloji kararlarını kaydetmek için ("Bu projede TypeScript kullanıyoruz, JavaScript değil")
- Yasaklı işlemleri tanımlamak için ("production veritabanına doğrudan bağlanma")
- Sık kullanılan komutları listelemek için

**Dosyayı oluşturma:**
```bash
# Proje kök dizininde
touch CLAUDE.md
claude  # Claude artık bu dosyayı okuyacak
```

Bu modülde verilen `ornek-CLAUDE.md` dosyasını kendi projenize kopyalayıp düzenleyebilirsiniz.

## İlk Alıştırma

1. Bir test klasörü oluşturun:
   ```bash
   mkdir test-proje && cd test-proje
   ```
2. `ornek-CLAUDE.md` dosyasını buraya kopyalayın ve `CLAUDE.md` olarak kaydedin.
3. `claude` komutunu çalıştırın.
4. Claude'a şunu söyleyin:
   ```
   Bu proje hakkında ne biliyorsun? CLAUDE.md'yi oku ve özetle.
   ```

## Kontrol Listesi

- [ ] `claude --version` çalışıyor
- [ ] CLAUDE.md oluşturdum ve Claude okudu
- [ ] `/help` komutu ile slash komutlarını gördüm
- [ ] Bir dosya oluşturmasını istedim ve başardım
