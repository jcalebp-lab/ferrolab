from __future__ import annotations

import logging

from fastapi import Depends, Query, Request

from ..core.errors import ApiError
from ..core.security import AdminPrincipal, bearer, verify_token
from ..services.state import AppState

log = logging.getLogger("ferrolab.api")


def get_state(request: Request) -> AppState:
    return request.app.state.ferrolab


_proxy_logged = 0


def client_key(request: Request) -> str:
    """IP del cliente para los límites de uso. Nunca la primera entrada de X-Forwarded-For: la escribe el propio
    cliente y bastaría con cambiarla para saltarse los límites. Se toma la que añadió el proxy de confianza."""
    global _proxy_logged
    hops = get_state(request).settings.trusted_proxy_hops
    xff = [h.strip() for v in request.headers.getlist("x-forwarded-for") for h in v.split(",") if h.strip()]
    if _proxy_logged < 8 and xff:
        _proxy_logged += 1  # pocas veces por proceso y sin IPs (privacidad): para comprobar la cadena de proxies
        cf = request.headers.get("cf-connecting-ip")
        pos = [len(xff) - i for i, h in enumerate(xff) if h == cf]
        log.info("proxy headers: xff_entries=%d trusted_hops=%d cf_pos_from_right=%s true_client_eq_cf=%s "
                 "conn_eq_cf=%s", len(xff), hops, pos, request.headers.get("true-client-ip") == cf,
                 bool(request.client) and request.client.host == cf)
    if hops > 0 and len(xff) >= hops:
        return xff[-hops]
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
        claims = verify_token(bearer(request), st.settings)
        if st.repo is None:
            raise ApiError(503, "dependency_unavailable", "La administración requiere base de datos")
        m = st.repo.membership(str(claims["sub"]))
        if m is None or m["status"] != "active":
            raise ApiError(403, "forbidden", "Tu cuenta no tiene permisos de administración")
    except ApiError as e:
        # Solo cuentan los intentos que parecen de alguien sin permiso: token ausente o falso, o cuenta sin rol.
        # Una sesión caducada es lo normal tras ~1 h y no debe bloquear al administrador legítimo.
        if e.status in (401, 403) and e.details.get("reason") != "expired":
            st.limiter.check("admin_fail", client, 10**9, ADMIN_FAIL_WINDOW_S)  # solo registra el fallo
        raise
    return AdminPrincipal(user_id=str(m["user_id"]), email=m.get("email"), role=m["role"])
