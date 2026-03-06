# Proje Bilgileri

## Proje Adı
[Projenizin adını buraya yazın]

## Teknoloji Stack'i
- **Dil:** [örn. Python 3.11 / TypeScript / Go]
- **Framework:** [örn. FastAPI / Next.js / Gin]
- **Veritabanı:** [örn. PostgreSQL / MongoDB / SQLite]
- **Test:** [örn. pytest / Jest / go test]

## Kurulum ve Çalıştırma

```bash
# Bağımlılıkları yükle
[örn. pip install -r requirements.txt]

# Geliştirme sunucusunu başlat
[örn. python main.py / npm run dev]

# Testleri çalıştır
[örn. pytest / npm test]
```

## Ekip Kuralları

- Commit mesajları İngilizce yazılır
- Her yeni özellik için branch açılır (`feature/ozellik-adi`)
- PR açılmadan main/master'a push yapılmaz
- Test coverage %80'in altına düşürülmez

## Claude Code İçin Özel Talimatlar

- `production` ortamını değiştiren komutları çalıştırmadan önce sor
- Bağımlılık eklemeden önce mevcut `requirements.txt` / `package.json` dosyasına bak
- Büyük yeniden yapılandırma (refactor) önerileri için önce bir plan sun, onay al
- Gizli bilgiler (API key, şifre) asla kod içine yazılmaz — `.env` kullan

## Sık Kullanılan Komutlar

```bash
# Lint
[örn. flake8 . / npm run lint]

# Format
[örn. black . / prettier --write .]

# Migration (varsa)
[örn. alembic upgrade head / npx prisma migrate dev]
```

## Bağlam

[Projenin ne yaptığını 2-3 cümleyle açıklayın. Örnek: "Bu uygulama küçük işletmeler için online randevu sistemidir. Müşteriler web üzerinden randevu alır, işletme sahibi takvimi yönetir."]
