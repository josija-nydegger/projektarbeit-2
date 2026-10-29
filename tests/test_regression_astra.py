"""Regression test: the new pipeline gives the same factors and P_c for ASTRA as KUBA.

The reference is results/kuba_referenz/astra_kuba_referenz.parquet (pc without K_13).
Bridges are matched over objekt_id. Every deviation is listed bridge by bridge;
only A35 (17 bridges, K_1 = 0.5 in KUBA instead of 9) is an expected difference.
"""

from datetime import datetime

import numpy as np
import pytest

from src.berechnung import load_astra
from src.compute_pc import compute_pc
from src.mapping import map_astra
from src.regression_astra import (
    COMPARED, a35_bridges, load_reference, unexplained, vergleich_mit_referenz)
from src.varianten import BASISFALL

EXPECTED_BRIDGES = 4_336
EXPECTED_A35 = 17                  # A35
EXPECTED_WITHOUT_COORDINATES = 8   # A11


@pytest.fixture(scope="module")
def reference():
    return load_reference()


@pytest.fixture(scope="module")
def astra():
    return load_astra()


@pytest.fixture(scope="module")
def new(astra):
    # Current year as in KUBA (A01); test_calculation_year checks it matches the reference.
    return compute_pc(map_astra(astra, BASISFALL))


@pytest.fixture(scope="module")
def deviations(new, reference, astra):
    return vergleich_mit_referenz(new, reference, astra)


def test_calculation_year(reference):
    # A01: the age, and with it H2 and P_c, depends on the year of the calculation.
    years = reference["rechenjahr"].unique()
    assert len(years) == 1
    assert datetime.now().year == years[0], (
        f"Reference was calculated in {years[0]}, now it is {datetime.now().year}. "
        "Run the KUBA reference again (kuba/run_kuba_referenz.py) in the same year (A01).")


def test_same_bridges(new, reference):
    assert len(reference) == len(new) == EXPECTED_BRIDGES
    assert reference["objekt_id"].is_unique and new["objekt_id"].is_unique
    assert set(reference["objekt_id"]) == set(new["objekt_id"])


def test_bridges_without_coordinates_are_compared(new, reference):
    # A11: they stay in the comparison and have a valid P_c on both sides.
    without = reference.loc[reference["ohne_koordinaten"], "objekt_id"]
    assert len(without) == EXPECTED_WITHOUT_COORDINATES
    assert reference["berechnet"].all()
    new_pc = new.set_index("objekt_id").loc[without, "pc"]
    assert new_pc.notna().all() and (new_pc > 0).all()


def test_no_unexplained_deviation(deviations):
    # Show every deviation bridge by bridge instead of only a count.
    open_rows = unexplained(deviations)
    assert open_rows.empty, (
        f"{len(open_rows)} deviations at {open_rows['objekt_id'].nunique()} bridges:\n"
        + open_rows.to_string(index=False))


def test_a35_exactly_these_bridges(deviations, astra, new, reference):
    a35 = a35_bridges(astra)
    assert len(a35) == EXPECTED_A35
    known = deviations[deviations["bekannt"] == "A35"]
    # Exactly K_1 and P_c differ, at exactly these 17 bridges.
    assert set(known.loc[known["groesse"] == "k1", "objekt_id"]) == set(a35)
    assert set(known.loc[known["groesse"] == "pc", "objekt_id"]) == set(a35)
    assert set(known["groesse"]) == {"k1", "pc"}

    ref = reference.set_index("objekt_id").loc[a35]
    neu = new.set_index("objekt_id").loc[a35]
    assert (ref["k1"] == 0.5).all()
    assert (neu["k1"] == 9).all()
    np.testing.assert_allclose(neu["pc"], 18 * ref["pc"], rtol=1e-12)
    # All other factors are the same for these bridges.
    for column in [c for c in COMPARED if c not in ("k1", "pc")]:
        np.testing.assert_allclose(neu[column], ref[column], rtol=1e-12, equal_nan=True)


def test_pc_equal_outside_a35(new, reference, astra):
    a35 = a35_bridges(astra)
    ref = reference.set_index("objekt_id").drop(index=a35)
    neu = new.set_index("objekt_id").loc[ref.index]
    np.testing.assert_allclose(neu["pc"], ref["pc"], rtol=1e-12)
