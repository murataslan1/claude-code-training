> 📌 Bu dosya iki dilde sunulmuştur. / This file is presented in two languages.

---

# 🇬🇧 English

# Nano Banana 2 - Gemini Project Organizer

This document tracks our progress, generated assets, and custom scripts for the Nano Banana 2 image generation project using Anti-Gravity and Gemini 3.1 Pro.

## Project Structure

It is critical to **always keep prompts and images organized** within the project directory.

- `/images/` - All generated images must be saved here. Keep them organized by category if necessary.
- `/prompts/` - Saved JSON prompt configurations corresponding to the generated images must be stored here.
- `/scripts/` - Utility scripts for batch processing, API interaction, or prompt generation.
- `master_prompt_reference.md` - The compiled JSON schema and guide (To be created).

## Image Generation Workflow

Whenever the user requests to generate an image, you must use the **Nano Banana image generation skill**.

1. Use the skill to generate the image based on the user's requirements.
2. Save the resulting image to the correctly categorized subfolder inside the `/images/` directory (e.g., `/images/infographics/`). **If a specific category cannot be determined, save it to `/images/miscellaneous/`.** This is mandatory for every single generation.
3. Save the corresponding prompt configuration to the `/prompts/` directory, mirroring the exact same subfolder used for the image (e.g., `/prompts/infographics/` or `/prompts/miscellaneous/`).
4. **Parallel Processing:** When you are processing multiple images at the same time, you MUST run their generation commands in parallel to save time.

## Current Phase: Schema Validation

**Goal:** Generate complex test images using the newly designed JSON schema to validate its effectiveness. Ensure that any output generated is properly filed according to the project structure.

## Scripts Log

| Script Name | Purpose | Status |
|-------------|---------|--------|
| `generate_fal.py` | Python script to hit fal.ai API, poll, and download image safely | Active |

---
---

# 🇹🇷 Türkçe

# Nano Banana 2 - Gemini Proje Organizatörü

Bu belge, Anti-Gravity ve Gemini 3.1 Pro kullanılarak yürütülen Nano Banana 2 görüntü oluşturma projesindeki ilerlememizi, üretilen varlıkları ve özel script'lerimizi takip eder.

## Proje Yapısı

Proje dizini içinde **prompt'ları ve görüntüleri her zaman düzenli tutmak** kritik öneme sahiptir.

- `/images/` - Oluşturulan tüm görüntüler buraya kaydedilmelidir. Gerekirse kategoriye göre düzenli tutun.
- `/prompts/` - Oluşturulan görüntülere karşılık gelen kaydedilmiş JSON prompt yapılandırmaları burada saklanmalıdır.
- `/scripts/` - Toplu işleme, API etkileşimi veya prompt oluşturma için yardımcı script'ler.
- `master_prompt_reference.md` - Derlenmiş JSON schema ve kılavuz (Oluşturulacak).

## Görüntü Oluşturma İş Akışı

Kullanıcı bir görüntü oluşturma isteğinde bulunduğunda, **Nano Banana görüntü oluşturma skill'ini** kullanmanız gerekir.

1. Kullanıcının gereksinimlerine göre görüntüyü oluşturmak için skill'i kullanın.
2. Ortaya çıkan görüntüyü `/images/` dizini içindeki doğru kategorize edilmiş alt klasöre kaydedin (ör. `/images/infographics/`). **Belirli bir kategori belirlenemiyorsa, `/images/miscellaneous/` klasörüne kaydedin.** Bu, her bir oluşturma işlemi için zorunludur.
3. Karşılık gelen prompt yapılandırmasını `/prompts/` dizinine kaydedin; görüntü için kullanılan alt klasörün birebir aynısını yansıtın (ör. `/prompts/infographics/` veya `/prompts/miscellaneous/`).
4. **Paralel İşleme:** Aynı anda birden fazla görüntü işliyorsanız, zaman kazanmak için oluşturma komutlarını paralel olarak çalıştırmanız ZORUNLUDUR.

## Mevcut Aşama: Schema Doğrulaması

**Hedef:** Yeni tasarlanan JSON schema'nın etkinliğini doğrulamak için karmaşık test görüntüleri oluşturun. Üretilen herhangi bir çıktının proje yapısına uygun şekilde dosyalandığından emin olun.

## Script Günlüğü

| Script Adı | Amacı | Durum |
|------------|-------|-------|
| `generate_fal.py` | fal.ai API'sine istek gönderen, sorgulayan ve görüntüyü güvenli şekilde indiren Python script'i | Aktif |
