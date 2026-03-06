# data_processor.py — Veri İşleme Modülü
# UYARI: Bu dosya kasıtlı performans sorunları içerir (eğitim amaçlı)

import time


def process_large_dataset(data):
    """Büyük veri setini işler."""
    result = []

    # BUG: O(n²) karmaşıklık — her eleman için listeyi baştan tarıyor
    for item in data:
        if item not in result:  # "in" operatörü listede O(n) → toplam O(n²)
            result.append(item)

    return result


def find_duplicates(records):
    """Tekrar eden kayıtları bulur."""
    duplicates = []

    # BUG: O(n²) — iç içe döngü, set kullanılabilirdi
    for i in range(len(records)):
        for j in range(len(records)):
            if i != j and records[i] == records[j]:
                if records[i] not in duplicates:
                    duplicates.append(records[i])

    return duplicates


def load_config(config_file):
    """Konfigürasyon dosyasını yükler."""
    # BUG: Dosya her çağrıda diskten okunuyor — cache yok
    with open(config_file, 'r') as f:
        import json
        return json.load(f)


def calculate_statistics(numbers):
    result = {}

    # BUG: Boş liste kontrolü yok → ZeroDivisionError
    result['mean'] = sum(numbers) / len(numbers)

    # BUG: sorted() her seferinde çağrılıyor — 3 kez sort
    result['median'] = sorted(numbers)[len(numbers) // 2]
    result['min'] = sorted(numbers)[0]
    result['max'] = sorted(numbers)[-1]

    # BUG: Gereksiz sleep — performans testi gibi görünüyor ama kaldı
    time.sleep(0.1)

    return result


def batch_process(items, processor_func):
    """Toplu işlem yapar."""
    results = []

    # BUG: Tek tek işliyor, batch API varsa kullanmıyor
    # BUG: Hata yönetimi yok — ilk hata tüm batch'i durdurur
    for item in items:
        result = processor_func(item)
        results.append(result)

    return results


def merge_datasets(*datasets):
    merged = []
    for dataset in datasets:
        # BUG: += yerine extend() kullanılmalı (veya liste comprehension)
        # Bu durumda aynı ama alışkanlık olarak yanlış
        for item in dataset:
            merged = merged + [item]  # Her iterasyonda yeni liste oluşturuyor
    return merged
