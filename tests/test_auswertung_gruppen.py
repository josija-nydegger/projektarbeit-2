"""Checks for the evaluation by group and the bimodality (needs results/pc/ of the base case)."""

import numpy as np
import pandas as pd
import pytest

from src.auswertung_gruppen import (PEAK_GROUPS, bimodality, eta_squared, fine_histogram,
                                    group_figures, load_base_case)


@pytest.fixture(scope="module")
def results():
    return load_base_case()


@pytest.mark.parametrize("column", ["k9_gruppe", "k8_gruppe", "tragsystem_k3", "gipfelgruppe"])
def test_groups_contain_every_bridge(results, column):
    # Bridges without a group are kept as "ohne Angabe", so no bridge is lost.
    table = group_figures(results, column)
    for label, data in results.items():
        assert table[f"bruecken_{label}"].sum() == len(data)
        np.testing.assert_allclose(table[f"anteil_bruecken_{label}"].sum(), 1)


def test_eta_squared_limits():
    values = pd.Series([1.0, 1.0, 3.0, 3.0])
    assert eta_squared(values, pd.Series(["a", "a", "b", "b"])) == pytest.approx(1)
    assert eta_squared(values, pd.Series(["a", "b", "a", "b"])) == pytest.approx(0)


def test_bimodality_values_between_0_and_1(results):
    table = bimodality(results)
    assert table["eta_quadrat"].between(0, 1).all()


def test_fine_histogram_covers_all_bridges(results):
    # Every P_c lies between 1e-8 and 1e-1, so the quarter decades hold all bridges.
    table = fine_histogram(results)
    for label in results:
        shares = table.loc[table["datensatz"] == label, PEAK_GROUPS].to_numpy().sum()
        np.testing.assert_allclose(shares, 1)
