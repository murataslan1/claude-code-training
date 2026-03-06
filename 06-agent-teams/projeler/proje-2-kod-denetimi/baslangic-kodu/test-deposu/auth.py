# auth.py — Kimlik Doğrulama Modülü
# UYARI: Bu dosya kasıtlı güvenlik açıkları içerir (eğitim amaçlı)

import sqlite3
import hashlib

DB_PATH = "users.db"
SECRET_KEY = "mysecretkey123"  # BUG: Hardcoded secret


def authenticate_user(username, password):
    """Kullanıcıyı doğrular."""
    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()

    # BUG: SQL injection açığı — kullanıcı girdisi doğrudan sorguya ekleniyor
    query = f"SELECT * FROM users WHERE username = '{username}' AND password = '{password}'"
    cursor.execute(query)

    user = cursor.fetchone()
    conn.close()

    return user is not None


def hash_password(password):
    # BUG: MD5 kullanılıyor — kriptografik olarak güvensiz
    return hashlib.md5(password.encode()).hexdigest()


def create_session(user_id):
    """Oturum token'ı oluşturur."""
    import time
    # BUG: Tahmin edilebilir token — zaman damgası kullanılıyor
    token = hashlib.md5(f"{user_id}{time.time()}".encode()).hexdigest()
    return token


def reset_password(email):
    """Şifre sıfırlama maili gönderir."""
    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()

    # BUG: SQL injection — email parametresi sanitize edilmemiş
    cursor.execute(f"SELECT id FROM users WHERE email = '{email}'")
    user = cursor.fetchone()

    if user:
        new_password = "temp123"  # BUG: Statik geçici şifre
        cursor.execute(f"UPDATE users SET password = '{new_password}' WHERE email = '{email}'")
        conn.commit()

    conn.close()
    return True


def check_admin(user_id):
    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()
    cursor.execute(f"SELECT role FROM users WHERE id = {user_id}")
    result = cursor.fetchone()
    conn.close()
    # BUG: Hiçbir sonuç dönmezse None döner, bu None == 'admin' false döndürür
    # ama hata fırlatmaz — sessiz hata
    return result[0] == 'admin' if result else False
