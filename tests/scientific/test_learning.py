"""Herramientas de aprendizaje (D-43): comprobación contra cálculos a mano y contra el propio motor."""

from __future__ import annotations

import math

import pytest
from ferrolab_fse import learning as L
from ferrolab_fse.metallurgy import kinetics as kin
from ferrolab_fse.metallurgy.practice import compositions


def test_lever_hypoeutectoid_by_hand():
    r = L.lever_rule(0.45)
    # Callister: Wp = (C − 0,022)/(0,76 − 0,022); Wα total = (6,70 − C)/(6,70 − 0,022)
    assert r["region"] == "hypoeutectoid"
    assert r["constituents"]["pearlite"] == pytest.approx((0.45 - 0.022) / (0.76 - 0.022), abs=1e-4)
    assert r["constituents"]["pearlite"] == pytest.approx(0.580, abs=1e-3)
    assert r["phases"]["ferrite"] == pytest.approx((6.70 - 0.45) / (6.70 - 0.022), abs=1e-4)
    assert sum(r["phases"].values()) == pytest.approx(1.0, abs=1e-4)
    assert sum(r["constituents"].values()) == pytest.approx(1.0, abs=1e-4)


def test_lever_eutectoid_and_hypereutectoid():
    assert L.lever_rule(0.76)["constituents"]["pearlite"] == pytest.approx(1.0)
    r = L.lever_rule(1.0)
    assert r["region"] == "hypereutectoid"
    assert r["constituents"]["pearlite"] == pytest.approx((6.70 - 1.0) / (6.70 - 0.76), abs=1e-4)
    assert L.lever_rule(0.01)["constituents"] == {"ferrite": 1.0}


def test_lever_intercritical_uses_engine_a3_line():
    r = L.lever_rule(0.45, 750)
    cg = kin.ae3_carbon_at({"C": 0.45}, 750)
    assert r["region"] == "ferrite_austenite" and r["austenite_carbon"] == pytest.approx(cg, abs=1e-3)
    assert r["phases"]["austenite"] == pytest.approx((0.45 - 0.022) / (cg - 0.022), abs=1e-4)
    assert L.lever_rule(0.45, 800)["region"] == "austenite"


def test_lever_rejects_out_of_range():
    with pytest.raises(ValueError):
        L.lever_rule(3.0)


@pytest.mark.parametrize("material", ["aisi_1045", "aisi_8620"])
def test_ms_matches_engine(material):
    c = compositions(material)["nominal"]
    r = L.ms_mf(c)
    assert r["ms_c"] == pytest.approx(kin.ms_andrews(c), abs=0.3)
    assert r["ms_c"] - r["m50_c"] == pytest.approx(math.log(2) / 0.011, abs=0.2)
    assert r["ms_c"] - r["mf_c"] == pytest.approx(math.log(100) / 0.011, abs=0.2)


def test_ms_quench_fraction_km():
    r = L.ms_mf({"C": 0.45, "Mn": 0.75}, quench_c=20)
    assert r["martensite_fraction"] == pytest.approx(1 - math.exp(-0.011 * (r["ms_c"] - 20)), abs=1e-3)
    assert L.ms_mf({"C": 0.45}, quench_c=600)["martensite_fraction"] == 0.0


@pytest.mark.parametrize("material", ["aisi_1045", "aisi_8620"])
def test_ttt_exercises_deterministic_and_answer_from_model(material):
    a, b = L.ttt_exercises(material, 7), L.ttt_exercises(material, 7)
    assert a == b
    kinds = {e["kind"] for e in a["exercises"]}
    assert {"hold_quench", "ms", "nose"} <= kinds
    c = compositions(material)["nominal"]
    for e in a["exercises"]:
        assert 0 <= e["answer"] < len(e["options"]) and len(set(map(str, e["options"]))) == len(e["options"])
        if e["kind"] == "hold_quench":
            fr = L._hold_then_quench(c, e["temperature_c"], e["hold_s"])
            assert e["options"][e["answer"]] == L._classify(fr)
            assert sum(e["fractions"].values()) == pytest.approx(1.0, abs=0.02)
        if e["kind"] == "ms":
            assert e["options"][e["answer"]] == round(kin.ms_andrews(c))


def test_ttt_exercises_change_with_seed():
    a = [e for e in L.ttt_exercises("aisi_1045", 1)["exercises"] if e["kind"] == "hold_quench"]
    b = [e for e in L.ttt_exercises("aisi_1045", 2)["exercises"] if e["kind"] == "hold_quench"]
    assert [(e["temperature_c"], e["hold_s"]) for e in a] != [(e["temperature_c"], e["hold_s"]) for e in b]


def test_lever_hypereutectoid_above_a1_not_invented():
    r = L.lever_rule(1.0, 800)
    assert r["phases"] == {} and r["steps"][0]["key"] == "no_acm"
