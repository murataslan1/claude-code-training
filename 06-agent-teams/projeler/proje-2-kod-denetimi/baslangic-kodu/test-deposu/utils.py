# utils.py — Yardımcı Fonksiyonlar
# UYARI: Bu dosya kasıtlı stil/PEP8 ihlalleri içerir (eğitim amaçlı)

import os, sys, json  # BUG: Birden fazla import aynı satırda (PEP8 E401)
import re
from datetime import datetime,timedelta  # BUG: Boşluk eksik (PEP8 E231)

MAX_retry_count = 3  # BUG: Sabit UPPERCASE olmalı: MAX_RETRY_COUNT
defaultTimeout=30    # BUG: Snake_case değil, boşluk yok atamada (PEP8 E225)


def FormatDate(dt,format_str="%Y-%m-%d"):  # BUG: PascalCase fonksiyon adı (PEP8 N802)
    """tarih formatla"""  # BUG: Yetersiz docstring
    if type(dt)==str:  # BUG: isinstance yerine type() (PEP8 E721)
        dt=datetime.strptime(dt,format_str)
    return dt.strftime(format_str)


def validate_email(email):
    # BUG: Yorumsuz regex — ne doğruluyor anlaşılmıyor
    pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    if re.match(pattern,email) == True:  # BUG: == True gereksiz (PEP8 E712)
        return True
    else:               # BUG: else if True zaten return etti
        return False


def read_json_file( file_path ):  # BUG: Parantez içinde boşluk (PEP8 E201/E202)
    with open(file_path,'r',encoding='utf-8') as f:
        data=json.load(f)
    return(data)  # BUG: return ifadesi parantez içinde (gereksiz)


def write_log(message,level="INFO",timestamp=True):
    if timestamp==True:   # BUG: == True gereksiz
        ts=datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        log_line=f"[{ts}] [{level}] {message}"
    else:
        log_line=f"[{level}] {message}"

    # BUG: print ile log — gerçek loglama kütüphanesi kullanılmalı
    print(log_line)

    # BUG: Dosyaya da yazıyor ama log dosyası hardcoded
    with open("/tmp/app.log","a") as f:
        f.write(log_line+"\n")


def calculate_age( birth_year ):
    currentYear = datetime.now().year  # BUG: camelCase (PEP8 N806)
    age = currentYear-birth_year
    if age<0:
        return None
    return age


# BUG: Kullanılmayan import (re yukarıda import edildi ama başka yerde kullanılıyor,
# ama os ve sys hiç kullanılmıyor)

def get_env_variable(key, default=None):
    """Ortam değişkeni al."""
    val = os.environ.get(key,default)
    return val  # BUG: Doğrudan return os.environ.get(key, default) yeterli
