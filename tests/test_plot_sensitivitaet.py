"""Checks for the rank stability (Fig. 5 analogue): needs results/pc/ from src.berechnung --alle-varianten."""

from src.plot_sensitivitaet import ASTRA, NBI, rank_spread


def test_rank_spread_is_consistent():
    for data_set, bridges in [(ASTRA, 4_336), (NBI, 476_122)]:
        spread = rank_spread(data_set)
        assert len(spread) == bridges
        # The best rank over all variants is never worse than the base case rank.
        assert (spread["hoechster_rang"] <= spread["rang_basisfall"]).all()
        assert (spread["spannweite_rang"] >= 0).all()
        assert spread["hoechster_rang"].between(1, bridges).all()
