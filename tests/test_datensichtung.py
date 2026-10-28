"""Checks for the data review: every bridge counted once, classes complete, rules as in KUBA."""

import numpy as np
import pandas as pd
import pytest

from src.datensichtung import (
    ASTRA,
    NBI,
    NO_DATA,
    SPAN_CLASSES,
    UNKNOWN_CONDITION,
    add_classes,
    build_features,
    distribution,
    load_data,
)

EXPECTED = {NBI: 476_122, ASTRA: 4_336}


@pytest.fixture(scope="module")
def data():
    nbi, astra = load_data()
    return nbi, astra, add_classes(build_features(nbi, astra))


def test_every_bridge_once(data):
    _, _, features = data
    assert features["datensatz"].value_counts().to_dict() == EXPECTED


@pytest.mark.parametrize("column", ["baujahr_klasse", "baustoff", "brueckentyp", "spannweite_klasse",
                                    "zustandsklasse", "ueberfuehrung", "tragsystem"])
def test_distribution_complete(data, column):
    """Every bridge falls into exactly one class; shares add up to 100 %."""
    _, _, features = data
    order = features[column].unique().tolist()
    table = distribution(features, column, order)
    for dataset, total in EXPECTED.items():
        assert table[f"anzahl_{dataset}"].sum() == total
        assert table[f"anteil_prozent_{dataset}"].sum() == pytest.approx(100, abs=0.05)


def test_nbi_condition_classes(data):
    """NBI ratings 0, 1, 2 -> class 5 (A18, A20); N -> unknown."""
    nbi, _, features = data
    nbi_classes = features.loc[features["datensatz"] == NBI, "zustandsklasse"]
    assert (nbi_classes == "5").sum() == nbi["LOWEST_RATING"].isin(["0", "1", "2"]).sum()
    assert (nbi_classes == UNKNOWN_CONDITION).sum() == (nbi["LOWEST_RATING"] == "N").sum()


def test_astra_span_fallback_as_kuba(data):
    """Largest span, then span, then length (A06), written out bridge by bridge on a sample."""
    _, astra, features = data
    spans = features.loc[features["datensatz"] == ASTRA, "spannweite_m"].reset_index(drop=True)
    for i in range(0, len(astra), 7):
        expected = np.nan
        for column in ["groesste_spannweite_m", "spannweite_m", "laenge_m"]:
            if pd.notna(astra.loc[i, column]):
                expected = astra.loc[i, column]
                break
        assert (pd.isna(expected) and pd.isna(spans[i])) or spans[i] == expected


def test_nbi_span_never_zero(data):
    """A span of 0 is replaced by the structure length (A30)."""
    _, _, features = data
    nbi_spans = features.loc[features["datensatz"] == NBI, "spannweite_m"]
    assert (nbi_spans > 0).all()
    assert set(features["spannweite_klasse"]) <= set(SPAN_CLASSES) | {NO_DATA}


def test_k3_only_for_beams(data):
    """K_3 classes: continuous only for beams and T-beams, one span counts as simple (A28, A32)."""
    nbi, _, features = data
    part = features[features["datensatz"] == NBI].reset_index(drop=True)
    beam = part["brueckentyp"].isin(["Balken", "Plattenbalken"])
    assert (part.loc[~beam, "tragsystem"] == "kein Balken (1)").all()
    continuous = (nbi["STRUCTURE_KIND_043A"].isin(["2", "4", "6"])
                  & ~(nbi["MAIN_UNIT_SPANS_045"] == 1).fillna(False)).reset_index(drop=True)
    assert ((part["tragsystem"] == "Durchlaufträger (0.014)") == (beam & continuous)).all()


def test_nbi_crossing_missing_is_worst(data):
    """Missing 042B is 'Fehlend' (8.7, A05); waterway codes 5-9 are water (A29)."""
    nbi, _, features = data
    part = features[features["datensatz"] == NBI].reset_index(drop=True)
    code = nbi["SERVICE_UND_042B"].astype("string").reset_index(drop=True)
    assert (part.loc[code.isna(), "ueberfuehrung"] == "Fehlend").all()
    assert (part.loc[code.isin(["5", "6", "7", "8", "9"]).fillna(False), "ueberfuehrung"] == "Wasser").all()
