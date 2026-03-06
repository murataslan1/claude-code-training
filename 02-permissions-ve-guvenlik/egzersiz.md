# Egzersiz: Permission Senaryoları

Bu alıştırmalarda farklı senaryolar için hangi permission modunun uygun olduğuna karar vermeyi öğreneceksiniz.

---

## Egzersiz 1: Senaryo Değerlendirmesi

Aşağıdaki senaryoların her biri için en uygun modu seçin ve gerekçenizi yazın.

**A)** Bir müşteri projesinin `src/` klasöründe gezinip güvenlik açığı olan kütüphane kullanımlarını raporlamak istiyorsunuz. Dosya değiştirmeyeceksiniz, sadece okuyacaksınız.

```
Mod: _______________
Gerekçe: _______________
```

**B)** GitHub Actions'ta her PR'da otomatik olarak test yazan bir pipeline kurmak istiyorsunuz. Claude, test dosyaları oluşturacak ve `npm test` komutunu çalıştıracak.

```
Mod: _______________
Gerekçe: _______________
```

**C)** Production sunucusuna bağlı bir terminal açtınız. Claude'a "nginx konfigürasyonunu optimize et" diyeceksiniz.

```
Mod: _______________
Gerekçe: _______________
```

**D)** Yeni bir özellik geliştiriyorsunuz. `feature/yeni-ozellik` branch'indesiniz, tüm değişiklikler commit'li. Claude'a birden fazla dosyada değişiklik yaptıracaksınız.

```
Mod: _______________
Gerekçe: _______________
```

---

## Egzersiz 2: CLAUDE.md Kısıtlama Yazma

Bir e-ticaret uygulaması üzerinde çalışıyorsunuz. Aşağıdaki kısıtlamaları CLAUDE.md formatında yazın:

- `orders` ve `payments` tablolarına doğrudan SQL yazılmamalı
- `config/production.yaml` dosyası değiştirilmemeli
- Her yeni API endpoint için mutlaka bir test yazılmalı
- Bağımlılık eklenirken önce `package.json`'ı kontrol et ve sor

```markdown
# CLAUDE.md — Kısıtlamalar bölümünüzü buraya yazın




```

---

## Egzersiz 3: Risk Analizi

Aşağıdaki komutu çalıştırmadan önce ne düşünürsünüz?

```bash
cd /var/www/myapp
claude --dangerously-skip-permissions "eski log dosyalarını temizle ve disk alanı açmak için kullanılmayan node_modules klasörlerini sil"
```

1. Bu komutun potansiyel riskleri nelerdir?

```
_______________
```

2. Daha güvenli nasıl çalıştırırsınız?

```
_______________
```

3. Bu görevi vermeden önce hangi adımı atarsınız?

```
_______________
```

---

## Egzersiz 4: Uygulamalı

> Bu egzersiz için bilgisayarınızda çalışmanız gerekiyor.

1. Bir test klasörü oluşturun:
   ```bash
   mkdir /tmp/claude-test && cd /tmp/claude-test
   git init
   ```

2. **Default modda** Claude'a şunu söyleyin:
   ```
   Bir "merhaba.py" dosyası oluştur, içine Hello World yazan basit bir Python scripti koy.
   ```
   Onay ekranını gözlemleyin. Kaç kez onay istedi?

3. Değişikliği commit edin:
   ```bash
   git add . && git commit -m "test commit"
   ```

4. **`--dangerously-skip-permissions` ile** Claude'a şunu söyleyin:
   ```
   merhaba.py dosyasını oku, sonra aynı işlevi yapan bir "merhaba.js" dosyası oluştur.
   ```
   Farkı gözlemleyin. Onay istedi mi?

---

## Cevap Anahtarı (Egzersiz 1)

| Senaryo | Önerilen Mod | Neden |
|---------|-------------|-------|
| A | Default | Sadece okuma — ama onay istemek ne yaptığını görmek için iyi |
| B | --dangerously-skip-permissions | CI ortamı izole, otomatik çalışması gerekiyor |
| C | Default (veya hiç yapma!) | Production sunucu — her adım gözlemlenmeli |
| D | Her ikisi de kabul edilebilir | Branch üzerinde ve commit'li — görece güvenli |
