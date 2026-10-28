"""Clean step for ASTRA: keep the columns we need, give them plain names and set data types.

As for the NBI, values are only converted to their proper type here. Interpreting
them (for example condition class 9/91 or year built -1 as "unknown") happens later
in the factor step next to the KUBA defaults (A02-A08).

The function text for K_6 is not in the bridge sheet. It is taken from the building
sheet as in KUBA (KUBA.py, __load_bridge), except that a water crossing counts
when a bridge has several entries (A31).
"""

import pandas as pd

NBSP = "\xa0"

# Original column (with non-breaking spaces, see reference/kuba/Labels.py) -> plain name.
TEXT_COLUMNS = {
    "Infrastrukturobjekt\xa0Id": "objekt_id",           # unique key of the structure
    "\xa0Nummer": "nummer",                             # bridge number, links to the building sheet
    "Name": "name",
    "Typ\xa0Text": "typ_text",
    "Bauart\xa0Text": "bauart_text",
    "Belastungsnorm\xa0Text": "belastungsnorm_text",    # norm year for K_1 (A02)
}

# Codes from KUBA, stored as categories (text labels, e.g. "1112" or "\" for "Andere Bauart").
CODE_COLUMNS = {
    "Typ\xa0Hierarchie-Code": "typ_code",               # bridge type -> K_8, K_3
    "Bauart\xa0Code": "bauart_code",                    # material -> K_9
}

# Whole numbers. Nullable integers keep "missing" separate from real values.
INTEGER_COLUMNS = {
    "Baujahr": "baujahr",                               # age (H2) and K_1 (A01, A02); -1 = unknown (A03)
    "Zustands- Klasse": "zustandsklasse",           # condition class 1-5, 9/91 = unknown (A03) -> H1
}

# Lengths in metres and Swiss coordinates (LV95) in metres.
DECIMAL_COLUMNS = {
    "Grösste Spannweite \xa0[m]\xa0)": "groesste_spannweite_m",   # K_7, first choice (A06)
    "Spannweite [m]": "spannweite_m",                            # K_7, second choice (A06)
    "Länge\xa0[m]": "laenge_m",                                  # K_7, third choice (A06)
    "Landeskoordinaten\xa0E\xa0[m]": "koord_e_m",                # missing -> KUBA skips the bridge (A11)
    "Landeskoordinaten\xa0N\xa0[m]": "koord_n_m",
}

# Added from the building sheet (K_6, A05).
FUNCTION_COLUMNS = ["funktion", "funktionen_alle"]

KEEP_COLUMNS = (
    list(TEXT_COLUMNS.values()) + list(CODE_COLUMNS.values())
    + list(INTEGER_COLUMNS.values()) + list(DECIMAL_COLUMNS.values())
    + FUNCTION_COLUMNS
)

# In the building sheet.
BUILDING_NUMBER = "Nummer"
BUILDING_FUNCTION = "Funktion"
CROSSING_PREFIX = "Überquert"
# Functions that get the water factor 8.7 in KUBA (BridgeRisks.getOverpassFactor()).
WATER_FUNCTIONS = ["Überquert Fluss", "Überquert Gewässer", "Überquert Kanal"]


def _to_text(values: pd.Series) -> pd.Series:
    """Replace non-breaking spaces by normal spaces, remove padding; empty becomes missing."""
    cleaned = values.str.replace(NBSP, " ").str.strip()
    return cleaned.mask(cleaned == "").astype("string")


def _to_code(values: pd.Series) -> pd.Series:
    """Codes as categories; the labels keep the default text type for Parquet."""
    return _to_text(values).astype(object).astype("category")


def _to_number(values: pd.Series) -> pd.Series:
    """Convert text to numbers; text that is no number becomes missing."""
    return pd.to_numeric(_to_text(values), errors="coerce")


def set_types(bridges: pd.DataFrame) -> pd.DataFrame:
    """Select the needed bridge columns, rename them and give them their data type."""
    typed = pd.DataFrame(index=bridges.index)
    for original, name in TEXT_COLUMNS.items():
        typed[name] = _to_text(bridges[original])
    for original, name in CODE_COLUMNS.items():
        typed[name] = _to_code(bridges[original])
    for original, name in INTEGER_COLUMNS.items():
        typed[name] = _to_number(bridges[original]).astype("Int16")
    for original, name in DECIMAL_COLUMNS.items():
        typed[name] = _to_number(bridges[original]).astype("float64")
    return typed


def crossing_functions(buildings: pd.DataFrame) -> pd.DataFrame:
    """One row per bridge number with its "Überquert ..." function (K_6).

    funktion:        the governing function. If one of the entries crosses water
                     (river, water body, canal), that one counts, because floods
                     dominate bridge collapses (A31, same rule as for NBI, A29).
                     Otherwise the first entry in sheet order, as in KUBA
                     (building[...].iat[0]).
    funktionen_alle: all different "Überquert" texts of the number in sheet order,
                     separated by "; ". 35 bridges have more than one, e.g. road and water.
    """
    numbers = _to_text(buildings[BUILDING_NUMBER])
    functions = _to_text(buildings[BUILDING_FUNCTION])
    crossing = pd.DataFrame({"nummer": numbers, "funktion": functions})
    crossing = crossing[crossing["funktion"].str.startswith(CROSSING_PREFIX, na=False)]
    all_texts = crossing.groupby("nummer", sort=False)["funktion"].agg(
        lambda texts: "; ".join(texts.unique()))
    # Water entries first; a stable sort keeps the sheet order within each group.
    crosses_water = crossing["funktion"].isin(WATER_FUNCTIONS)
    governing = (crossing.assign(water=~crosses_water)
                 .sort_values("water", kind="stable")
                 .groupby("nummer", sort=False)["funktion"].first())
    return pd.DataFrame({
        "funktion": governing.reindex(all_texts.index),
        "funktionen_alle": all_texts,
    }).reset_index()


def clean_astra(bridges: pd.DataFrame, buildings: pd.DataFrame) -> pd.DataFrame:
    """All ASTRA bridges with selected, renamed and typed columns plus the K_6 function.

    All 4 336 bridges are kept, also the 8 without coordinates (A11).
    """
    typed = set_types(bridges)
    functions = crossing_functions(buildings)
    merged = typed.merge(functions, on="nummer", how="left", validate="one_to_one")
    for column in FUNCTION_COLUMNS:
        merged[column] = merged[column].astype("string")
    return merged[KEEP_COLUMNS]
