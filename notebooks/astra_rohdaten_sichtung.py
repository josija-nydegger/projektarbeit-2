"""First look at the ASTRA bridge data used by KUBA: size, types, fill rates.

Exploration only. Reads the same Excel sheets as reference/kuba/KUBA.py and
counts what is needed for the collapse probability factors.

Run from the project root:  .venv\\Scripts\\python notebooks/astra_rohdaten_sichtung.py
"""

from pathlib import Path

import pandas as pd

EXCEL_FILE = (
    Path(__file__).resolve().parents[1]
    / "reference" / "kuba" / "data" / "Bauwerksdaten aus KUBA.xlsx"
)

# Sheet with one row per bridge (main input of KUBA).
SHEET_BRIDGES = "Alle Brücken mit Zusatzinfos"
# Sheet with the function of a structure ("Überquert ..."), used for K_6.
SHEET_BUILDINGS = "Alle Bauwerke mit Zusatzinfo"

# Column names contain non-breaking spaces (\xa0), see reference/kuba/Labels.py.
NUMBER = "\xa0Nummer"
TYPE_CODE = "Typ\xa0Hierarchie-Code"
TYPE_TEXT = "Typ\xa0Text"
INVENTORY_TYPE = "Inventarobjekttyp"
MATERIAL_CODE = "Bauart\xa0Code"
MATERIAL_TEXT = "Bauart\xa0Text"
CONDITION_CLASS = "Zustands- Klasse"
YEAR_BUILT = "Baujahr"
NORM_TEXT = "Belastungsnorm\xa0Text"
LARGEST_SPAN = "Grösste Spannweite \xa0[m]\xa0)"
SPAN = "Spannweite [m]"
LENGTH = "Länge\xa0[m]"
EAST = "Landeskoordinaten\xa0E\xa0[m]"
BUILDINGS_NUMBER = "Nummer"
FUNCTION = "Funktion"


def print_counts(title: str, counts: pd.Series) -> None:
    """Print a frequency table with a heading."""
    print(f"\n{title}")
    print(counts.to_string())


def main() -> None:
    bridges = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_BRIDGES)
    buildings = pd.read_excel(EXCEL_FILE, sheet_name=SHEET_BUILDINGS)
    total = len(bridges)

    print(f"Bridges in sheet '{SHEET_BRIDGES}': {total}")
    print(f"Unique bridge numbers:              {bridges[NUMBER].nunique()}")

    # Which structure types are in the data? Shows whether culverts are included.
    print_counts(
        "Bridge type (K_8, K_3)",
        bridges.groupby([TYPE_CODE, TYPE_TEXT]).size().sort_values(ascending=False),
    )
    print_counts(
        "Inventory object type",
        bridges[INVENTORY_TYPE].value_counts(dropna=False),
    )
    print_counts(
        "Material (K_9)",
        bridges.groupby([MATERIAL_CODE, MATERIAL_TEXT], dropna=False)
        .size()
        .sort_values(ascending=False),
    )
    print_counts(
        "Condition class (H1)",
        bridges[CONDITION_CLASS].value_counts(dropna=False).sort_index(),
    )

    year = bridges[YEAR_BUILT]
    print("\nYear built (H2, fallback for K_1)")
    print(f"min {year.min():.0f}, median {year.median():.0f}, max {year.max():.0f}")

    # KUBA takes the first available of: largest span, span, length (A06).
    span = bridges[LARGEST_SPAN].fillna(bridges[SPAN]).fillna(bridges[LENGTH])

    # K_6 needs a function text starting with "Überquert" in the other sheet.
    crossing = buildings[buildings[FUNCTION].str.startswith("Überquert", na=False)]
    has_crossing = bridges[NUMBER].isin(crossing[BUILDINGS_NUMBER])
    in_buildings = bridges[NUMBER].isin(buildings[BUILDINGS_NUMBER])

    missing = pd.Series(
        {
            "coordinates (bridge skipped by KUBA, A11)": bridges[EAST].isna().sum(),
            "year built": year.isna().sum(),
            "load norm text (K_1 then uses year built)": bridges[NORM_TEXT].isna().sum(),
            "condition class": bridges[CONDITION_CLASS].isna().sum(),
            "material": bridges[MATERIAL_CODE].isna().sum(),
            "largest span": bridges[LARGEST_SPAN].isna().sum(),
            "span after fallback (KUBA then assumes 25 m)": span.isna().sum(),
            "not found in buildings sheet": (~in_buildings).sum(),
            "no 'Überquert' function (K_6 default 8.7, A05)": (~has_crossing).sum(),
        }
    )
    table = pd.DataFrame({"missing": missing, "percent": (missing / total * 100).round(1)})
    print_counts("Missing values per input", table)

    print_counts(
        "Function of the bridges that have one (K_6)",
        crossing[crossing[BUILDINGS_NUMBER].isin(bridges[NUMBER])]
        .drop_duplicates(BUILDINGS_NUMBER)[FUNCTION]
        .str.replace("\xa0", " ")
        .value_counts(),
    )


if __name__ == "__main__":
    main()
