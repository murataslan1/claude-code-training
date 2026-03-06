# Senaryo 3: Kod Review ve Bug Düzeltme

## Görev Tanımı

Hatalı bir Python scripti verildiğinde, Claude Code'u kullanarak hataları bulun, açıklayın ve düzeltin.

Bu senaryo şunu gösterir: Claude Code sadece kod **yazmaz**, mevcut kodu analiz eder, hata türlerini tanımlar ve düzeltilmiş versiyonu üretir.

## Scriptın Amacı

`hatali-kod.py` dosyası bir satış raporlama scriptidir. Satış verilerini içeren bir listeyi alıp:
- Toplam satışı hesaplar
- En çok satan ürünü bulur
- Aylık ortalamayı hesaplar
- Sonuçları bir dosyaya yazar

**Sorun:** Script çeşitli bug'lar içeriyor ve çalıştırıldığında hata veriyor ya da yanlış sonuç üretiyor.

## Adımlar

### 1. Bu klasöre gidin
```bash
cd 03-pratik-senaryolar/senaryo-3-kod-review
```

### 2. Scripti çalıştırın (hatayı görün)
```bash
python hatali-kod.py
```

### 3. Claude'u başlatın
```bash
claude
```

### 4. Bu promptu verin:

```
hatali-kod.py dosyasını oku.

Bu Python scripti bir satış raporlama aracı olması gerekiyor ama çalışmıyor.
Şunları yap:

1. Tüm bug'ları listele (her biri için: satır numarası, hata türü, açıklama)
2. Düzeltilmiş kodu hatali-kod.py'nin üzerine yaz
3. Düzeltme sonrası scripti çalıştır ve çıktının mantıklı olduğunu doğrula

Hataları düzeltirken scriptin orijinal amacını koru, yeniden yazmak yerine minimum değişiklik yap.
```

### 5. Sonucu doğrulayın

Düzeltilen script hatasız çalışmalı ve anlamlı bir rapor üretmelidir.

## Beklenen Bug Listesi

> Eğitmene not: Katılımcılar kendi listelerini oluşturduktan sonra bu listeyi açın.

<details>
<summary>Bug'ları Göster (Spoiler)</summary>

1. **Satır 12** — `ZeroDivisionError`: Toplam satış sıfır kontrolü yok, boş liste gönderilirse hata
2. **Satır 18** — `off-by-one`: `range(len(sales))` yerine `range(1, len(sales))` kullanılmış, ilk eleman atlanıyor
3. **Satır 24** — `KeyError`: Sözlük anahtarı `"product"` ama veri `"urun"` kullanıyor
4. **Satır 31** — `mantık hatası`: `max()` yerine `min()` kullanılmış — en az satan ürünü buluyor
5. **Satır 37** — `TypeError`: String ve integer toplama — `str(total) + count` yerine `total / count` olması lazım
6. **Satır 45** — `dosya kapatma eksik`: `f.close()` çağrılmıyor (ya da `with` kullanılmıyor)

</details>

## Değerlendirme Kriterleri

| Kriter | Puan |
|--------|------|
| 6 bug'dan en az 5'ini tespit etti | 30 |
| Her bug için net açıklama verdi | 20 |
| Düzeltilmiş kod çalışıyor (hata yok) | 30 |
| Doğru sonucu üretiyor | 20 |

## Tartışma Soruları

1. Claude hataları hangi sırayla buldu? Önce syntax mi, mantık mı?
2. Claude scripti düzeltirken orijinal kodu ne kadar korudu?
3. Claude'un bulduğu ama listede olmayan ek sorunlar var mıydı?
