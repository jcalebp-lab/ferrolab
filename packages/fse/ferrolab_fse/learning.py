"""Herramientas de aprendizaje (D-43): regla de la palanca, Ms/Mf y ejercicios con diagramas TTT.

Usan EXACTAMENTE las mismas constantes y modelos que el motor (sin cifras nuevas):
- Diagrama Fe–Fe3C: eutectoide 0,76 % C a 727 °C, ferrita 0,022 % C, cementita 6,70 % C (Callister; data.py).
  Línea A3 de los aceros: Grange (1961), la misma que usa la cinética de Li.
- Ms: Andrews (1965), forma lineal. Avance de la martensita: Koistinen y Marburger (1959), α = 0,011 °C⁻¹, de donde
  M50 = Ms − ln 2/α, M90 = Ms − ln 10/α y Mf (99 %) = Ms − ln 100/α.
- Ejercicios TTT: diagrama del modelo de Li et al. (1998) con la composición nominal y G ASTM 7 (supuesto declarado),
  y su integración isotérmica para conocer el resultado de cada práctica.
"""

from __future__ import annotations

import copy
import hashlib
import math
from functools import lru_cache
from typing import Any

from .metallurgy import kinetics as kin
from .metallurgy.data import C_CEMENTITE, C_EUTECTOID, C_FERRITE_MAX, KM_ALPHA
from .metallurgy.practice import compositions

T_EUTECTOID_C = 727.0
TTT_GRAIN = 7.0
ANDREWS = (("C", -423.0), ("Mn", -30.4), ("Ni", -17.7), ("Cr", -12.1), ("Mo", -7.5), ("Si", -7.5), ("Co", 10.0))


class _Rng:
    """Generador determinista (SHA-256 en modo contador): el motor no usa `random` (GATE-C7)."""

    def __init__(self, key: str) -> None:
        self._key, self._n = key.encode(), 0

    def _u(self) -> float:
        self._n += 1
        h = hashlib.sha256(self._key + self._n.to_bytes(8, "big")).digest()
        return int.from_bytes(h[:8], "big") / 2**64

    def shuffle(self, xs: list) -> None:
        for i in range(len(xs) - 1, 0, -1):
            j = int(self._u() * (i + 1))
            xs[i], xs[j] = xs[j], xs[i]

    def choice(self, xs: list):
        return xs[int(self._u() * len(xs))]


def _r(v: float, nd: int = 3) -> float:
    return round(v, nd)


# ------------------------------------------------------------------------------------ regla de la palanca
def lever_rule(carbon: float, temperature_c: float | None = None, mn: float = 0.0) -> dict[str, Any]:
    """Fracciones (en masa) por la regla de la palanca en un acero al carbono.

    Sin temperatura, o con T < 727 °C: justo por debajo del eutectoide (ferrita + cementita; constituyentes
    proeutectoide + perlita). Entre A1 y A3 (solo aceros hipoeutectoides): ferrita + austenita, con el C de la
    austenita sobre la línea A3 de Grange.
    """
    if not 0.0 <= carbon <= 2.0:
        raise ValueError("carbon_out_of_range")
    a3 = kin.ae3_li({"C": carbon, "Mn": mn})
    steps: list[dict[str, Any]] = []
    out: dict[str, Any] = {"carbon": carbon, "temperature_c": temperature_c, "eutectoid_c": C_EUTECTOID,
                           "ferrite_c": C_FERRITE_MAX, "cementite_c": C_CEMENTITE, "eutectoid_t_c": T_EUTECTOID_C,
                           "a3_c": _r(a3, 1), "steps": steps}
    if temperature_c is not None and temperature_c >= T_EUTECTOID_C:
        if carbon >= C_EUTECTOID:
            # γ o γ + Fe3C según la línea Acm, que el motor no tiene con fuente: no se calcula (no se inventa).
            out.update(region="above_eutectoid_hyper", phases={}, constituents=None)
            steps.append({"key": "no_acm"})
            return out
        if temperature_c >= a3:
            out.update(region="austenite", phases={"austenite": 1.0}, constituents=None)
            steps.append({"key": "above_a3", "a3_c": _r(a3, 1)})
            return out
        cg = max(min(kin.ae3_carbon_at({"C": carbon, "Mn": mn}, temperature_c), C_EUTECTOID), carbon)
        w_g = (carbon - C_FERRITE_MAX) / (cg - C_FERRITE_MAX)
        out.update(region="ferrite_austenite", austenite_carbon=_r(cg),
                   phases={"ferrite": _r(1 - w_g, 4), "austenite": _r(w_g, 4)}, constituents=None)
        steps.append({"key": "tie_line", "c0": carbon, "ca": C_FERRITE_MAX, "cb": _r(cg), "phase": "austenite",
                      "value": _r(w_g, 4)})
        return out
    # Justo por debajo del eutectoide (y a temperatura ambiente, en equilibrio)
    w_cem = (carbon - C_FERRITE_MAX) / (C_CEMENTITE - C_FERRITE_MAX)
    phases = {"ferrite": _r(1 - max(w_cem, 0), 4), "cementite": _r(max(w_cem, 0), 4)}
    steps.append({"key": "phases", "c0": carbon, "ca": C_FERRITE_MAX, "cb": C_CEMENTITE, "phase": "cementite",
                  "value": _r(max(w_cem, 0), 4)})
    if carbon <= C_FERRITE_MAX:
        cons = {"ferrite": 1.0}
        region = "ferrite"
    elif carbon <= C_EUTECTOID:
        w_p = (carbon - C_FERRITE_MAX) / (C_EUTECTOID - C_FERRITE_MAX)
        cons = {"proeutectoid_ferrite": _r(1 - w_p, 4), "pearlite": _r(w_p, 4)}
        region = "hypoeutectoid"
        steps.append({"key": "constituents", "c0": carbon, "ca": C_FERRITE_MAX, "cb": C_EUTECTOID, "phase": "pearlite",
                      "value": _r(w_p, 4)})
    else:
        w_p = (C_CEMENTITE - carbon) / (C_CEMENTITE - C_EUTECTOID)
        cons = {"pearlite": _r(w_p, 4), "proeutectoid_cementite": _r(1 - w_p, 4)}
        region = "hypereutectoid"
        steps.append({"key": "constituents_hyper", "c0": carbon, "ca": C_EUTECTOID, "cb": C_CEMENTITE,
                      "phase": "pearlite", "value": _r(w_p, 4)})
    out.update(region=region, phases=phases, constituents=cons)
    return out


# ------------------------------------------------------------------------------------ Ms y Mf
def ms_mf(composition: dict[str, float], quench_c: float | None = None) -> dict[str, Any]:
    """Ms (Andrews 1965) término a término y temperaturas de 50, 90 y 99 % de martensita (Koistinen–Marburger)."""
    for el, v in composition.items():
        if not 0.0 <= v <= 10.0:
            raise ValueError(f"{el}_out_of_range")
    terms = [{"element": el, "wt_pct": composition.get(el, 0.0), "coef": k, "contribution": _r(k * composition.get(el, 0.0), 1)}
             for el, k in ANDREWS if composition.get(el, 0.0)]
    ms = 539.0 + sum(t["contribution"] for t in terms)
    out: dict[str, Any] = {
        "ms_c": _r(ms, 1), "base_c": 539.0, "terms": terms, "alpha": KM_ALPHA,
        "m50_c": _r(ms - math.log(2) / KM_ALPHA, 1), "m90_c": _r(ms - math.log(10) / KM_ALPHA, 1),
        "mf_c": _r(ms - math.log(100) / KM_ALPHA, 1),
        "mf_below_room": ms - math.log(100) / KM_ALPHA < 20.0,
    }
    if quench_c is not None:
        f = 0.0 if quench_c >= ms else 1 - math.exp(-KM_ALPHA * (ms - quench_c))
        out.update(quench_c=quench_c, martensite_fraction=_r(f, 4), retained_austenite=_r(1 - f, 4))
    return out


def material_composition(material_id: str) -> dict[str, float] | None:
    comps = compositions(material_id)
    return None if comps is None else {k: _r(v, 3) for k, v in comps["nominal"].items()}


# ------------------------------------------------------------------------------------ ejercicios TTT
def _hold_then_quench(c: dict[str, float], t_c: float, hold_s: float) -> dict[str, float]:
    """Austenita a T constante durante `hold_s` y temple instantáneo a 20 °C (modelo de Li + Koistinen–Marburger)."""
    st = kin.integrate([(0.0, t_c), (hold_s, t_c), (hold_s + 1e-3, 20.0)], c, TTT_GRAIN)
    return kin.final_microstructure(st)


def _classify(fr: dict[str, float]) -> str:
    present = [k for k in ("proeutectoid_ferrite", "pearlite", "bainite", "martensite") if fr.get(k, 0) >= 0.05]
    return "+".join(present) if present else "martensite"


def _curve_time(diagram: dict, name: str, t_c: float) -> float | None:
    pts = next((c["points"] for c in diagram["curves"] if c["name"] == name), [])
    best = min(pts, key=lambda p: abs(p[1] - t_c), default=None)
    return None if best is None or abs(best[1] - t_c) > 4.5 else best[0]


def ttt_exercises(material_id: str, seed: int = 1, n: int = 6) -> dict[str, Any]:
    """Ejercicios deterministas (misma semilla → mismos ejercicios) con su respuesta calculada por el modelo."""
    return copy.deepcopy(_ttt_exercises(material_id, seed, n))


@lru_cache(maxsize=64)
def _ttt_exercises(material_id: str, seed: int, n: int) -> dict[str, Any]:
    comps = compositions(material_id)
    if comps is None:
        raise ValueError("no_kinetic_model")
    c = comps["nominal"]
    tm = kin.li_temps(c)
    diagram = kin.ttt_diagram(c, TTT_GRAIN)
    diagram["astm_grain_size"] = TTT_GRAIN
    rnd = _Rng(f"{material_id}:{seed}")
    ex: list[dict[str, Any]] = []
    ps = next((cv["points"] for cv in diagram["curves"] if cv["name"] == "Ps"), [])
    nose_p = min(ps, key=lambda p: p[0]) if ps else None

    # 1) ¿Qué se obtiene tras mantener a T un tiempo t y templar? (3 ejercicios con temperaturas distintas)
    temps = [t for t in (680.0, 640.0, 600.0, 560.0, 520.0, 480.0, 440.0, 400.0, 360.0) if tm.ms + 15 < t < tm.ae1 - 5]
    rnd.shuffle(temps)
    choices = ["before", "between", "after"]
    rnd.shuffle(choices)
    for t_c in temps:
        if len(ex) == 3:
            break
        times = {n: v for n in ("Fs", "Ps", "Pf", "Bs", "Bf") if (v := _curve_time(diagram, n, t_c)) is not None}
        starts = [times[n] for n in ("Fs", "Ps", "Bs") if n in times]
        if not starts:
            continue
        start = min(starts)
        end = min((times[n] for n in ("Pf", "Bf") if n in times), default=start * 30)
        choice = choices[len(ex)]
        hold = {"before": start * 0.3, "between": math.sqrt(start * end), "after": end * 2.5}[choice]
        hold = float(f"{hold:.2g}")
        fr = _hold_then_quench(c, t_c, hold)
        correct = _classify(fr)
        pool = sorted({"martensite", "pearlite+martensite", "pearlite", "bainite+martensite", "bainite",
                       "proeutectoid_ferrite+pearlite", "proeutectoid_ferrite+martensite"} - {correct})
        rnd.shuffle(pool)
        opts = [correct, *pool[:3]]
        rnd.shuffle(opts)
        ex.append({"kind": "hold_quench", "temperature_c": t_c, "hold_s": hold, "options": opts,
                   "answer": opts.index(correct), "fractions": {k: _r(v, 3) for k, v in fr.items() if v >= 0.005},
                   "curve_times": {k: _r(v, 3) for k, v in times.items()}, "ms_c": round(tm.ms)})

    # 2) Leer el inicio de la transformación a una temperatura
    if ps:
        near = [p[1] for p in ps if nose_p and abs(p[1] - nose_p[1]) <= 100 and p[1] != nose_p[1]]
        t_c = rnd.choice(near or [ps[0][1]])
        start = _curve_time(diagram, "Ps", t_c)
        if start:
            vals = [start, start * 10, start / 10, start * 100]
            opts = [float(f"{v:.2g}") for v in vals]
            rnd.shuffle(opts)
            ex.append({"kind": "read_start", "temperature_c": t_c, "reaction": "pearlite", "options": opts,
                       "answer": opts.index(float(f"{start:.2g}")), "start_s": start})

    # 3) Nariz de la curva (tiempo de inicio mínimo)
    if nose_p:
        cands = sorted({nose_p[1], nose_p[1] + 80, nose_p[1] - 120, round(tm.ms)}, reverse=True)
        opts = [float(v) for v in cands]
        rnd.shuffle(opts)
        ex.append({"kind": "nose", "reaction": "pearlite", "options": opts, "answer": opts.index(float(nose_p[1])),
                   "nose_c": nose_p[1], "nose_s": nose_p[0]})

    # 4) Ms: por debajo de qué temperatura empieza la martensita
    ms = round(tm.ms)
    opts = [float(v) for v in sorted({ms, round(tm.bs), round(tm.ae1), ms - 150}, reverse=True)]
    rnd.shuffle(opts)
    ex.append({"kind": "ms", "options": opts, "answer": opts.index(float(ms)), "ms_c": ms,
               "bs_c": round(tm.bs), "ae1_c": round(tm.ae1)})
    return {"material_id": material_id, "seed": seed, "composition": {k: _r(v, 3) for k, v in c.items()},
            "grain": TTT_GRAIN, "diagram": diagram, "exercises": ex[:n]}
