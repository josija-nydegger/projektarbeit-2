"""Regression check: the new pipeline against the KUBA reference for ASTRA.

The reference (results/kuba_referenz/astra_kuba_referenz.parquet) was calculated
with a copy of the KUBA code (only change: A31). It is compared bridge by bridge
over objekt_id. Column pc of the reference is P_c without K_13 (A10).

One difference is known and expected (A35): the 17 bridges without norm year
and year built get K_1 = 0.5 in KUBA, but 9 in the new pipeline (A02). Their P_c
is therefore 18 times higher. Every other difference is a real deviation.
"""

from pathlib import Path

import numpy as np
import pandas as pd

from src.mapping import norm_year

PROJECT_ROOT = Path(__file__).resolve().parents[1]
REFERENCE_FILE = PROJECT_ROOT / "results" / "kuba_referenz" / "astra_kuba_referenz.parquet"

# Columns compared bridge by bridge (same names in the reference and the new result).
COMPARED = ["alter", "spannweite_k7_m", "k1", "k3", "pf_k4", "k6", "k7", "k8", "k9", "k11", "pc"]
RELATIVE_TOLERANCE = 1e-12

# A35: K_1 in KUBA and in the new pipeline when norm year and year built are missing.
A35_K1_KUBA = 0.5
A35_K1_NEW = 9.0


def load_reference() -> pd.DataFrame:
    return pd.read_parquet(REFERENCE_FILE)


def a35_bridges(astra: pd.DataFrame) -> pd.Index:
    """objekt_id of the bridges without norm year and without year built (A35).

    A year built of -1 is not part of it: KUBA gives these bridges K_1 = 9 as well.
    """
    no_norm_year = norm_year(astra["belastungsnorm_text"]).isna()
    no_year_built = astra["baujahr"].isna()
    return pd.Index(astra.loc[no_norm_year & no_year_built, "objekt_id"])


def _equal(reference: pd.Series, new: pd.Series) -> np.ndarray:
    """Equal within the tolerance; two missing values count as equal (K_3 not defined)."""
    ref = reference.astype("float64").to_numpy()
    neu = new.astype("float64").to_numpy()
    return np.isclose(ref, neu, rtol=RELATIVE_TOLERANCE, atol=0, equal_nan=True)


def vergleich_mit_referenz(new: pd.DataFrame, reference: pd.DataFrame,
                           astra: pd.DataFrame) -> pd.DataFrame:
    """Every difference between the reference and the new result, one row per bridge and value.

    Column "bekannt" names the assumption that explains the difference (A35),
    or is empty for an unexplained deviation.
    """
    missing_new = set(reference["objekt_id"]) - set(new["objekt_id"])
    missing_reference = set(new["objekt_id"]) - set(reference["objekt_id"])
    if missing_new or missing_reference:
        raise ValueError(f"objekt_id only in the reference: {len(missing_new)}, "
                         f"only in the new result: {len(missing_reference)}")

    both = reference[["objekt_id", "nummer", "name"] + COMPARED].merge(
        new[["objekt_id"] + COMPARED], on="objekt_id", suffixes=("_ref", "_neu"),
        validate="one_to_one")
    in_a35 = both["objekt_id"].isin(a35_bridges(astra))

    rows = []
    for column in COMPARED:
        reference_values = both[f"{column}_ref"]
        new_values = both[f"{column}_neu"]
        differs = ~_equal(reference_values, new_values)
        rows.append(pd.DataFrame({
            "objekt_id": both.loc[differs, "objekt_id"],
            "nummer": both.loc[differs, "nummer"],
            "name": both.loc[differs, "name"],
            "groesse": column,
            "referenz": reference_values[differs].astype("float64"),
            "neu": new_values[differs].astype("float64"),
            "a35": in_a35[differs],
        }))
    deviations = pd.concat(rows, ignore_index=True)
    deviations["verhaeltnis_neu_ref"] = deviations["neu"] / deviations["referenz"]

    # A35 explains exactly K_1 0.5 -> 9 and P_c times 18, nothing else.
    a35_k1 = ((deviations["groesse"] == "k1")
              & np.isclose(deviations["referenz"], A35_K1_KUBA)
              & np.isclose(deviations["neu"], A35_K1_NEW))
    a35_pc = ((deviations["groesse"] == "pc")
              & np.isclose(deviations["verhaeltnis_neu_ref"], A35_K1_NEW / A35_K1_KUBA,
                           rtol=RELATIVE_TOLERANCE))
    explained = deviations["a35"] & (a35_k1 | a35_pc)
    deviations["bekannt"] = np.where(explained, "A35", "")
    return deviations.drop(columns="a35").sort_values(["bekannt", "groesse", "nummer"],
                                                      ignore_index=True)


def unexplained(deviations: pd.DataFrame) -> pd.DataFrame:
    """Deviations that no assumption explains."""
    return deviations[deviations["bekannt"] == ""]
