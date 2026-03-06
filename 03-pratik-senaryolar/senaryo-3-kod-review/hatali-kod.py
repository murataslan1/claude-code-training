"""
Satış Raporlama Scripti
Amaç: Aylık satış verilerini analiz et ve rapor üret
"""

satis_verileri = [
    {"urun": "Laptop", "miktar": 5, "fiyat": 15000},
    {"urun": "Klavye", "miktar": 12, "fiyat": 450},
    {"urun": "Mouse", "miktar": 8, "fiyat": 220},
    {"urun": "Monitor", "miktar": 3, "fiyat": 8500},
    {"urun": "Kulaklık", "miktar": 15, "fiyat": 750},
]


def toplam_satis_hesapla(veriler):
    """Tüm ürünlerin toplam satış gelirini hesaplar."""
    toplam = 0
    # BUG 1: range(1, len(veriler)) ilk elemanı atlıyor
    for i in range(1, len(veriler)):
        urun = veriler[i]
        toplam += urun["miktar"] * urun["fiyat"]
    return toplam


def en_cok_satan_urun(veriler):
    """En çok satış geliri üreten ürünü döndürür."""
    if not veriler:
        return None

    en_iyi = veriler[0]
    for urun in veriler:
        # BUG 2: "product" anahtarı yok, veri "urun" kullanıyor
        # BUG 3: min() kullanılmış, max() olmalıydı
        if urun["miktar"] * urun["fiyat"] < en_iyi["miktar"] * en_iyi["fiyat"]:
            en_iyi = urun

    return en_iyi["product"]


def aylik_ortalama_hesapla(toplam, ay_sayisi):
    """Aylık ortalama satışı hesaplar."""
    # BUG 4: ZeroDivisionError kontrolü yok
    # BUG 5: str(toplam) + ay_sayisi — tip hatası (str + int)
    return str(toplam) + ay_sayisi


def rapor_yaz(veriler, dosya_adi="rapor.txt"):
    """Analiz sonuçlarını bir dosyaya yazar."""
    toplam = toplam_satis_hesapla(veriler)
    en_iyi = en_cok_satan_urun(veriler)
    ortalama = aylik_ortalama_hesapla(toplam, 3)  # 3 aylık dönem

    # BUG 6: with bloğu yok, dosya kapatılmıyor
    f = open(dosya_adi, "w", encoding="utf-8")
    f.write("=== AYLIK SATIS RAPORU ===\n\n")
    f.write(f"Toplam Satış Geliri: {toplam:,.2f} TL\n")
    f.write(f"En Çok Satan Ürün: {en_iyi}\n")
    f.write(f"3 Aylık Ortalama: {ortalama:,.2f} TL\n")
    f.write("\n--- Ürün Detayları ---\n")
    for urun in veriler:
        gelir = urun["miktar"] * urun["fiyat"]
        f.write(f"  {urun['urun']}: {urun['miktar']} adet x {urun['fiyat']} TL = {gelir:,.2f} TL\n")


if __name__ == "__main__":
    print("Satış raporu oluşturuluyor...")
    rapor_yaz(satis_verileri)
    print("Rapor 'rapor.txt' dosyasına yazıldı.")
