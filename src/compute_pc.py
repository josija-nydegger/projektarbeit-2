"""Compute step: all factors and the collapse probability P_c per bridge.

P_c = (0.7 * H1 + 0.3 * H2) * K_1 * K_3 * K_6 * K_7 * K_8 * K_9 * K_11 * K_13

The same function is used for ASTRA and NBI, so that both use the same factor set.
"""

from datetime import datetime

import pandas as pd

from src import factors

FACTOR_COLUMNS = ["k1", "k3", "pf_k4", "k6", "k7", "k8", "k9", "k11", "k13"]


def compute_pc(mapped: pd.DataFrame, rechenjahr: int | None = None) -> pd.DataFrame:
    """Add the factors and P_c to the output of the map step (src/mapping.py).

    rechenjahr: year for the age; by default the current year as in KUBA (A01).
    """
    if rechenjahr is None:
        rechenjahr = datetime.now().year
    result = mapped.copy()
    result["alter"] = factors.alter(mapped["baujahr"], rechenjahr)
    result["h1"] = factors.h1(mapped["zustandsklasse"])
    result["h2"] = factors.h2(result["alter"])
    result["spannweite_k7_m"] = factors.spannweite_k7(mapped["spannweite_m"])

    result["k1"] = factors.k1(mapped["normjahr"], mapped["baujahr"])
    result["k3"] = factors.k3(mapped["tragsystem"])
    result["pf_k4"] = factors.pf_k4(result["h1"], result["h2"])
    result["k6"] = factors.k6(mapped["k6_gruppe"])
    result["k7"] = factors.k7(result["spannweite_k7_m"])
    result["k8"] = factors.k8(mapped["k8_gruppe"])
    result["k9"] = factors.k9(mapped["k9_gruppe"])
    result["k11"] = factors.k11(mapped.index)
    result["k13"] = factors.k13(mapped.index)

    # Only K_3 can be undefined (not a beam, A04); it then counts as 1.
    # All other factors already have their KUBA default.
    assert result[[c for c in FACTOR_COLUMNS if c != "k3"]].notna().all().all()
    result["pc"] = result[FACTOR_COLUMNS].fillna(1).prod(axis=1)
    result["rechenjahr"] = rechenjahr
    return result
