from __future__ import annotations

from fastapi import Depends, Query, Request

from ..core.errors import ApiError
from ..core.security import AdminPrincipal, bearer, verify_token
from ..services.state import AppState


def get_state(request: Request) -> AppState:
    return request.app.state.ferrolab


def client_key(request: Request) -> str:
    # Sin X-Forwarded-For por defecto (falsificable). Detrás de un proxy, configúrelo en el servidor ASGI.
    return request.client.host if request.client else "unknown"


def rate_limit(bucket: str, attr: str):
    def dep(request: Request, st: AppState = Depends(get_state)) -> None:
        limit = getattr(st.settings, attr)
        wait = st.limiter.check(bucket, client_key(request), limit)
        if wait is not None:
            raise ApiError(429, "rate_limited", "Demasiadas solicitudes; espera un momento",
                           {"retry_after_s": round(wait)}, headers={"Retry-After": str(round(wait))})
    return dep


def locale_q(locale: str = Query("es", pattern="^(es|en)$")) -> str:
    return locale


ADMIN_FAIL_WINDOW_S = 15 * 60


def admin(request: Request, st: AppState = Depends(get_state)) -> AdminPrincipal:
    """Autoriza el panel. Tras demasiados intentos fallidos desde el mismo cliente, responde 429 un rato (además del
    límite propio de Supabase Auth en el inicio de sesión)."""
    client, limit = client_key(request), st.settings.admin_auth_failures_per_15min
    wait = st.limiter.wait("admin_fail", client, limit, ADMIN_FAIL_WINDOW_S)
    if wait is not None:
        raise ApiError(429, "rate_limited", "Demasiados intentos fallidos; espera antes de volver a intentarlo",
                       {"retry_after_s": round(wait)}, headers={"Retry-After": str(round(wait))})
    try:
        token = bearer(request)
        if st.repo is None:
            raise ApiError(503, "dependency_unavailable", "La administración requiere base de datos")
        claims = verify_token(token, st.settings)
        m = st.repo.membership(str(claims["sub"]))
        if m is None or m["status"] != "active":
            raise ApiError(403, "forbidden", "Tu cuenta no tiene permisos de administración")
    except ApiError as e:
        if e.status in (401, 403):
            st.limiter.check("admin_fail", client, 10**9, ADMIN_FAIL_WINDOW_S)  # solo registra el fallo
        raise
    return AdminPrincipal(user_id=str(m["user_id"]), email=m.get("email"), role=m["role"])
