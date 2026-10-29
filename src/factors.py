"""Factor step: one small function per factor, each from a column to a column.

The content follows BridgeRisks.py (KUBA): class limits, values and the
defaults for missing inputs (A02-A08). The values are read from
mappings/faktoren.csv (group -> value) and mappings/klassengrenzen.csv
(class limits), so that variants can swap them without changing the code.

Only a factor that is not defined stays missing: K_3 for anything that is not
a beam (A04). It counts as 1 in the product (src/compute_pc.py).
"""

from functools import lru_cache

import numpy as np
import pandas as pd

from src.mapping import MAPPINGS_DIR

# Defaults for unknown groups (worst value, in faktoren.csv as their own group).
MISSING_K6_GROUP = "Fehlend"      # A05: 8.7
MISSING_K8_GROUP = "Unbekannt"    # A07: 0.4
MISSING_K9_GROUP = "Sonstiges"    # A08: 6.67
DEFAULT_SPAN_M = 25.0             # A06

# Weights of condition (H1) and age (H2) in P_f * K_4 (BridgeRisks.getConditionFactor()).
WEIGHT_H1 = 0.7
WEIGHT_H2 = 0.3
# K_7 = 0.7 + 5 * H3 (BridgeRisks.getStaticCalculationFactor()).
K7_BASE = 0.7
K7_SLOPE = 5


@lru_cache(maxsize=None)
def group_values(factor: str) -> dict[str, float]:
    """Factor value per group, e.g. group_values("K_9")["Stahl"] = 5.67."""
    table = pd.read_csv(MAPPINGS_DIR / "faktoren.csv")
    rows = table[table["faktor"] == factor]
    return dict(zip(rows["gruppe"], rows["wert"].astype(float)))


@lru_cache(maxsize=None)
def class_limits(factor: str) -> pd.DataFrame:
    """Rows of klassengrenzen.csv for one factor, in file order."""
    table = pd.read_csv(MAPPINGS_DIR / "klassengrenzen.csv")
    return table[table["faktor"] == factor].reset_index(drop=True)


def classify(values: pd.Series, factor: str) -> pd.Series:
    """Value of the first class whose upper limit the input stays below.

    The comparison is "<" or "<=" exactly as in BridgeRisks.py. Inputs above the
    last limit get the "sonst" value, missing inputs the "fehlend" value.
    """
    table = class_limits(factor)
    limited = table[table["vergleich"].isin(["<", "<="])]
    comparison = limited["vergleich"].unique()
    assert len(comparison) == 1, f"{factor}: mixed comparisons in klassengrenzen.csv"
    upper = limited["obergrenze"].astype(float).to_numpy()
    class_values = np.append(
        limited["wert"].astype(float).to_numpy(),
        table.loc[table["vergleich"] == "sonst", "wert"].astype(float).iloc[0])
    missing_value = table.loc[table["vergleich"] == "fehlend", "wert"].astype(float).iloc[0]

    numbers = values.astype("float64").to_numpy()
    # "<": first limit greater than the value; "<=": first limit not below it.
    side = "right" if comparison[0] == "<" else "left"
    position = np.searchsorted(upper, np.nan_to_num(numbers), side=side)
    result = np.where(np.isnan(numbers), missing_value, class_values[position])
    return pd.Series(result, index=values.index, dtype="float64")


def k1(normjahr: pd.Series, baujahr: pd.Series) -> pd.Series:
    """K_1 human errors from the norm generation; without norm year the year built (A02, A21)."""
    return classify(normjahr.fillna(baujahr), "K_1")


def alter(baujahr: pd.Series, rechenjahr: int) -> pd.Series:
    """Age in the calculation year (A01); a year built in the future counts as unknown (A03)."""
    age = rechenjahr - baujahr.astype("float64")
    return age.mask(age < 0)


def h1(zustandsklasse: pd.Series) -> pd.Series:
    """H1 from the condition class (Tab. 3.23); unknown -> worst value (A03)."""
    return classify(zustandsklasse, "H1")


def h2(age: pd.Series) -> pd.Series:
    """H2 from the age (Tab. 3.24, A17); unknown -> worst value (A03)."""
    return classify(age, "H2")


def pf_k4(h1_values: pd.Series, h2_values: pd.Series) -> pd.Series:
    """P_f * K_4 = 0.7 * H1 + 0.3 * H2 (condition and age)."""
    return WEIGHT_H1 * h1_values + WEIGHT_H2 * h2_values


def _from_groups(groups: pd.Series, factor: str, missing_group: str | None) -> pd.Series:
    """Factor value of each group; missing groups get the default group if one is given."""
    if missing_group is not None:
        groups = groups.fillna(missing_group)
    values = groups.astype("string").map(group_values(factor)).astype("float64")
    if missing_group is not None:
        unknown = groups[values.isna()].unique()
        assert len(unknown) == 0, f"{factor}: groups without value in faktoren.csv: {unknown}"
    return values


def k3(tragsystem: pd.Series) -> pd.Series:
    """K_3 static determinacy (Tab. 3.22); not defined (missing) if not a beam (A04)."""
    return _from_groups(tragsystem, "K_3", None)


def k6(k6_gruppe: pd.Series) -> pd.Series:
    """K_6 crossing (Tab. 3.25); unknown -> 8.7 (A05)."""
    return _from_groups(k6_gruppe, "K_6", MISSING_K6_GROUP)


def spannweite_k7(spannweite_m: pd.Series) -> pd.Series:
    """Span used for K_7; unknown -> 25 m (A06)."""
    return spannweite_m.fillna(DEFAULT_SPAN_M)


def k7(spannweite_m: pd.Series) -> pd.Series:
    """K_7 static calculation = 0.7 + 5 * H3 (Tab. 3.26)."""
    return K7_BASE + K7_SLOPE * classify(spannweite_m, "H3")


def k8(k8_gruppe: pd.Series) -> pd.Series:
    """K_8 bridge type (Tab. 3.27); unknown -> 0.4 (A07)."""
    return _from_groups(k8_gruppe, "K_8", MISSING_K8_GROUP)


def k9(k9_gruppe: pd.Series) -> pd.Series:
    """K_9 material (Tab. 3.28); unknown -> 6.67 (A08)."""
    return _from_groups(k9_gruppe, "K_9", MISSING_K9_GROUP)


def k11(index: pd.Index) -> pd.Series:
    """K_11 robustness = 1, already contained in K_1 (A09)."""
    return pd.Series(1.0, index=index)


def k13(index: pd.Index) -> pd.Series:
    """K_13 earthquake = 1 in the base case (A10); place for a later variant."""
    return pd.Series(1.0, index=index)
