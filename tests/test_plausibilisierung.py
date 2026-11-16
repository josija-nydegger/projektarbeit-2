"""Checks for the plausibility check with observed US collapses (needs results/pc/)."""

import numpy as np
import pandas as pd

from src.plausibilisierung import OBSERVED_FILE, comparison, observed_rates
from src.berechnung import RESULTS_DIR


def test_observed_rate_of_concrete_matches_source():
    # Taricska (2014), S. 38: 0.030 % of the concrete bridges collapsed in 13 years.
    rates = observed_rates(pd.read_csv(OBSERVED_FILE))
    np.testing.assert_allclose(rates.loc["Beton", "beobachtet_pro_jahr"], 0.00030 / 13)


def test_factor_is_computed_over_observed():
    pc = pd.read_parquet(RESULTS_DIR / "nbi_basisfall.parquet", columns=["pc", "k9_gruppe"])
    table = comparison(pc, pd.read_csv(OBSERVED_FILE)).set_index("gruppe")
    row = table.loc["Alle (Bestand NBI 2024)"]
    np.testing.assert_allclose(row["beobachtet_pro_jahr"], 341 / 13 / len(pc))
    np.testing.assert_allclose(row["faktor_mittel"], pc["pc"].mean() / row["beobachtet_pro_jahr"])
    np.testing.assert_allclose(row["einstuerze_pro_jahr_berechnet"], pc["pc"].sum())
