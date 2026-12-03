"""Configuración por variables de entorno (nunca valores secretos en el código)."""

from __future__ import annotations

from functools import lru_cache
from pathlib import Path
from typing import Annotated, Literal

from pydantic import Field, SecretStr, field_validator
from pydantic_settings import BaseSettings, NoDecode, SettingsConfigDict

REPO_ROOT = Path(__file__).resolve().parents[4]


class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_file=".env", env_file_encoding="utf-8", extra="ignore")

    ferrolab_env: Literal["development", "test", "staging", "production"] = "development"
    # Sin DATABASE_URL la API sirve el snapshot del archivo seed (modo degradado, sin admin).
    database_url: SecretStr | None = None
    snapshot_file: Path = REPO_ROOT / "database" / "seeds" / "catalog_seed.json"
    allowed_origins: Annotated[list[str], NoDecode] = Field(default_factory=lambda: ["http://localhost:8080", "http://127.0.0.1:8080"])

    # Autenticación de administración (Supabase Auth): JWKS (claves asimétricas) o
    # secreto HS256 heredado. Ambos solo en el servidor.
    supabase_url: str | None = None
    supabase_anon_key: str | None = None  # clave pública/publishable: se puede enviar al panel
    supabase_jwt_issuer: str | None = None
    supabase_jwt_audience: str = "authenticated"
    supabase_jwt_secret: SecretStr | None = None
    supabase_jwks_url: str | None = None
    admin_dev_login: bool = False  # solo development: habilita tokens de desarrollo
    require_distinct_reviewer: bool = False

    # Límites de abuso (en memoria; un solo proceso).
    rate_limit_per_minute: int = 60
    simulation_rate_limit_per_minute: int = 30
    tutor_rate_limit_per_minute: int = 6
    admin_auth_failures_per_15min: int = 10  # intentos fallidos de acceso al panel por cliente
    # Entradas que añaden los proxies de confianza a X-Forwarded-For. La IP del cliente es la que está en esa
    # posición contando desde la derecha; las de la izquierda las puede inventar el cliente. En Render se midió
    # (03-12-2026, D-48) que la cadena añade 3: la IP real del cliente y dos saltos internos. 0 = sin proxy.
    trusted_proxy_hops: int = 3
    max_body_bytes: int = 32_768

    # Tutor IA: apagado por defecto (doc 11 §7).
    ai_enabled: bool = False
    ai_provider: Literal["none", "anthropic"] = "none"
    ai_api_key: SecretStr | None = None
    ai_model: str = "claude-opus-5-5"
    ai_daily_request_budget: int = 0
    ai_timeout_s: float = 20.0

    # Servir la app web compilada desde el mismo servidor (misma dirección que la API).
    serve_web_app: bool = False
    web_app_dir: Path = REPO_ROOT / "apps" / "flutter_client" / "build" / "web"

    log_level: str = "INFO"
    expose_docs: bool = True

    @field_validator("allowed_origins", mode="before")
    @classmethod
    def _split(cls, v):
        if isinstance(v, str):
            return [o.strip() for o in v.split(",") if o.strip()]
        return v

    @property
    def is_production(self) -> bool:
        return self.ferrolab_env == "production"

    @property
    def is_public(self) -> bool:
        """staging = piloto público en internet; production = versión oficial revisada."""
        return self.ferrolab_env in ("staging", "production")

    @property
    def dev_login_allowed(self) -> bool:
        # Los tokens de desarrollo NUNCA se aceptan en un servidor público.
        return self.admin_dev_login and not self.is_public


@lru_cache
def get_settings() -> Settings:
    return Settings()
