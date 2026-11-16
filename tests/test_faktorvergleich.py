"""Checks for the factor comparison NBI / ASTRA (needs results/pc/ of the base case)."""

import numpy as np

from src.faktorvergleich import (PRODUCT_FACTORS, factor_table, load_base_case, pc_figures,
                                 pc_uncertainty)


def test_factor_ratios_multiply_to_pc_ratio():
    # P_c is a product, so the ratios of the geometric means must multiply exactly.
    factors = factor_table(load_base_case()).set_index("faktor")
    product = factors.loc[PRODUCT_FACTORS, "geo_mittel_nbi_zu_astra"].prod()
    np.testing.assert_allclose(product, factors.loc["pc", "geo_mittel_nbi_zu_astra"], rtol=1e-9)


def test_pc_figures_match_base_case():
    results = load_base_case()
    figures = pc_figures(results).set_index("kennwert")
    assert figures.loc["bruecken", "NBI"] == 476_122
    assert figures.loc["bruecken", "ASTRA"] == 4_336
    assert figures.loc["median", "NBI"] == results["NBI"]["pc"].median()


def test_pc_uncertainty_is_consistent():
    results = load_base_case()
    table = pc_uncertainty(results).set_index("datensatz")
    for label, data in results.items():
        row = table.loc[label]
        # standard error of the mean = s / sqrt(n)
        np.testing.assert_allclose(row["standardfehler_mittel"],
                                   data["pc"].std() / np.sqrt(len(data)), rtol=1e-12)
        # the estimates lie inside their own bootstrap intervals
        assert row["mittel_vb_bootstrap_von"] <= row["mittel"] <= row["mittel_vb_bootstrap_bis"]
        assert row["median_vb_bootstrap_von"] <= row["median"] <= row["median_vb_bootstrap_bis"]
    ratio = table.loc["NBI / ASTRA"]
    assert ratio["mittel_vb_bootstrap_von"] <= ratio["mittel"] <= ratio["mittel_vb_bootstrap_bis"]
