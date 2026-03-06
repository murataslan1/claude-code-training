# api_client.py — Harici API İstemcisi
# UYARI: Bu dosya kasıtlı eksik belgeleme içerir (eğitim amaçlı)

import requests
import time
from typing import Optional, Dict, Any


BASE_URL = "https://api.example.com/v1"
DEFAULT_TIMEOUT = 30


class APIClient:
    # BUG: Class docstring yok

    def __init__(self, api_key: str, base_url: str = BASE_URL):
        # BUG: __init__ docstring yok
        self.api_key = api_key
        self.base_url = base_url
        self.session = requests.Session()
        self.session.headers.update({
            "Authorization": f"Bearer {api_key}",
            "Content-Type": "application/json"
        })

    def get(self, endpoint: str, params: Optional[Dict] = None):
        # BUG: Docstring yok — parametreler, dönüş tipi, exception'lar belirsiz
        url = f"{self.base_url}/{endpoint}"
        response = self.session.get(url, params=params, timeout=DEFAULT_TIMEOUT)
        response.raise_for_status()
        return response.json()

    def post(self, endpoint: str, data: Dict[str, Any]):
        # BUG: Docstring yok
        url = f"{self.base_url}/{endpoint}"
        response = self.session.post(url, json=data, timeout=DEFAULT_TIMEOUT)
        response.raise_for_status()
        return response.json()

    def with_retry(self, func, max_retries: int = 3):
        # BUG: Docstring yok. func'ın ne olduğu belirsiz
        # BUG: Tip anotasyonu eksik
        for attempt in range(max_retries):
            try:
                return func()
            except requests.HTTPError as e:
                if attempt == max_retries - 1:
                    raise
                time.sleep(2 ** attempt)

    def paginate(self, endpoint, page_size=100):
        # BUG: Docstring yok — bu bir generator mı? List mi döndürüyor?
        # BUG: page_size tip anotasyonu eksik
        page = 1
        while True:
            data = self.get(endpoint, params={"page": page, "size": page_size})
            if not data.get("items"):
                break
            yield from data["items"]
            page += 1


def create_client(api_key: str) -> APIClient:
    # BUG: Docstring yok — factory fonksiyonu, hangi durumlarda kullanılır?
    return APIClient(api_key)


def validate_response(response: Dict) -> bool:
    # BUG: Docstring yok — hangi alanların olması bekleniyor?
    # BUG: Tip dönüşü belgelenmemiş
    required_fields = ["status", "data", "timestamp"]
    return all(field in response for field in required_fields)
