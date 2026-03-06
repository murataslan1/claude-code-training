# API Geliştirici Belgesi Şablonu

Bu şablon, API Geliştirici Yazarı ajanına rehberlik eder.

---

## [Özellik Adı] — API Referansı

### Kimlik Doğrulama

```
Authorization: Bearer {access_token}
```

---

### Endpoint'ler

#### GET /[endpoint]

**Açıklama:** [Ne yapar]

**Parametreler:**
| Parametre | Zorunlu | Tip | Açıklama |
|-----------|---------|-----|----------|
| `param1` | Evet | string | [Açıklama] |
| `param2` | Hayır | int | [Açıklama] |

**Örnek İstek (curl):**
```bash
curl -X GET "https://api.example.com/v1/[endpoint]?param1=deger" \
  -H "Authorization: Bearer TOKEN"
```

**Örnek Yanıt:**
```json
{
  "status": "success",
  "data": {
    "field1": "value1"
  }
}
```

---

### Hata Kodları

| HTTP Kodu | Kod | Açıklama |
|-----------|-----|----------|
| 400 | INVALID_REQUEST | [Ne anlama gelir] |
| 401 | UNAUTHORIZED | Token geçersiz veya süresi dolmuş |
| 429 | RATE_LIMITED | İstek limiti aşıldı |

---

### Rate Limiting

- Limit: [X] istek / [süre]
- Header: `X-RateLimit-Remaining`

---

### Migration Kılavuzu (v1 → v2)

| v1 | v2 | Değişiklik |
|----|-----|-----------|
| `eski_alan` | `yeni_alan` | Yeniden adlandırıldı |
| `redirect_url` | `redirect_uri` | RFC 6749 uyumu |
