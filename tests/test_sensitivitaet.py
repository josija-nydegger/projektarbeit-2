"""Checks for the bootstrap of the sensitivity analysis (src/sensitivitaet.py)."""

import numpy as np
import pandas as pd

from src.sensitivitaet import bootstrap_ratios, median_from_counts


def test_median_from_counts_equals_pandas():
    rng = np.random.default_rng(1)
    for n in (5, 6, 101, 1000):
        values = pd.Series(rng.choice([1e-6, 3e-5, 2e-4, 1e-3, 5e-3], size=n))
        distinct, counts = np.unique(values, return_counts=True)
        assert median_from_counts(distinct, counts[None, :])[0] == values.median()


def test_bootstrap_interval_contains_estimate_and_is_reproducible():
    rng = np.random.default_rng(2)
    nbi = pd.Series(rng.choice([1e-5, 1e-4, 2e-4, 2e-3], size=5000, p=[0.2, 0.4, 0.2, 0.2]))
    astra = pd.Series(rng.choice([1e-5, 1e-4, 2e-3], size=800, p=[0.3, 0.6, 0.1]))
    first = bootstrap_ratios(nbi, astra, seed=7)
    assert first == bootstrap_ratios(nbi, astra, seed=7)
    median_ratio = nbi.median() / astra.median()
    share_ratio = (nbi >= 1e-3).mean() / (astra >= 1e-3).mean()
    assert first["median_nbi_zu_astra_vb_von"] <= median_ratio <= first["median_nbi_zu_astra_vb_bis"]
    assert first["anteil_nbi_zu_astra_vb_von"] <= share_ratio <= first["anteil_nbi_zu_astra_vb_bis"]


def test_key_figures_around_median():
    # Number of different values and percentiles around the median (chapter 6).
    from src.sensitivitaet import OUTPUT_DIR
    figures = pd.read_csv(OUTPUT_DIR / "kennwerte.csv")
    for _, row in figures.iterrows():
        assert row["pc_perzentil_49"] <= row["median_pc"] <= row["pc_perzentil_51"]
        assert 1 <= row["verschiedene_pc"] <= row["bruecken"]

