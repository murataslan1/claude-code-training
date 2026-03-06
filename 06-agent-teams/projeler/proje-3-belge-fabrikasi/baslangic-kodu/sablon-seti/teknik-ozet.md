# Teknik Özet: Belgelenecek Özellik

> Bu dosyayı, belgelemek istediğiniz özelliğin teknik özetiyle doldurun.
> Ardından `./orchestrator.sh "Özellik Adı"` komutunu çalıştırın.

---

## Örnek: OAuth 2.0 Entegrasyonu

### Özellik Adı
OAuth 2.0 ile Üçüncü Taraf Giriş (Google, GitHub)

### Ne Yapar
Kullanıcıların kendi hesap parolaları yerine Google veya GitHub hesaplarıyla giriş yapmasını sağlar. Uygulama kullanıcı parolasını saklamaz; kimlik doğrulama OAuth sağlayıcısı tarafından yapılır.

### Teknik Akış

1. Kullanıcı "Google ile Giriş Yap" butonuna tıklar
2. Uygulama, Google'ın auth URL'sine yönlendirir (state parametresi ile)
3. Kullanıcı Google'da oturum açar ve izin verir
4. Google, callback URL'ye authorization code gönderir
5. Sunucu, authorization code'u access token ile değiştirir
6. Sunucu, token ile kullanıcı bilgilerini Google API'den çeker
7. Uygulama, kendi session'ını oluşturur

### API Endpoint'leri

| Endpoint | Metod | Açıklama |
|----------|-------|----------|
| `/auth/google` | GET | Google OAuth başlatır |
| `/auth/github` | GET | GitHub OAuth başlatır |
| `/auth/callback` | GET | OAuth callback (code, state parametresi alır) |
| `/auth/token` | POST | Token yenileme |
| `/auth/logout` | POST | Oturumu kapatır |

### Konfigürasyon Parametreleri

```yaml
oauth:
  google:
    client_id: "YOUR_GOOGLE_CLIENT_ID"
    client_secret: "YOUR_GOOGLE_CLIENT_SECRET"
    redirect_uri: "https://yourdomain.com/auth/callback"
    scopes: ["email", "profile"]
  github:
    client_id: "YOUR_GITHUB_CLIENT_ID"
    client_secret: "YOUR_GITHUB_CLIENT_SECRET"
    redirect_uri: "https://yourdomain.com/auth/callback"
    scopes: ["user:email"]
  session:
    ttl_minutes: 60
    refresh_enabled: true
```

### Önemli Notlar

- `state` parametresi CSRF koruması için zorunludur
- Access token'lar sunucu tarafında şifrelenmiş olarak saklanmalıdır
- v1'den v2'ye geçişte: `redirect_url` → `redirect_uri` olarak değişti
- Rate limit: Google API için saatte 10.000 istek

### Bilinen Kısıtlamalar

- Mobil uygulamalar için PKCE akışı ayrıca yapılandırılmalıdır
- Kurumsal Google Workspace hesapları ek `hd` parametresi gerektirir

---

## Kendi Özelliğiniz için Şablon

Bu bölümü silin ve kendi özellik özetinizi yazın. Dahil etmeniz gerekenler:
- Özelliğin amacı ve ne yaptığı
- Teknik akış (adım adım)
- API endpoint'leri (varsa)
- Konfigürasyon parametreleri
- Önemli kısıtlamalar veya özel durumlar
