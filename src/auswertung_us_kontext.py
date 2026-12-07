"""Evaluation for the discussion: NBI fields on scour and fracture critical details.

The NBI records two items that are close to factors of the method but are not
used in the calculation:
    Item 113 SCOUR_CRITICAL_113  vulnerability to scour (Coding Guide p. 75-76),
                                 codes 0-3 = "scour critical"
    Item 92A FRACTURE_092A       first digit Y = fracture critical details that need
                                 special inspection (Coding Guide p. 63)

Run from the project root after src.prepare_nbi and src.berechnung
(reads the raw file again, because both items are not kept in data/processed):
    .venv\\Scripts\\python -m src.auswertung_us_kontext

Writes to results/us_kontext/:
    kolk_113.csv           NBI water crossings (base case) per Item 113 code,
                           with count and median P_c
    fracture_092a.csv      NBI bridges (base case) per material group (K_9) and
                           fracture critical yes/no, with count and median P_c
    kennwerte.json         counts and shares quoted in the report
"""

import json

import pandas as pd

from src.berechnung import RESULTS_DIR
from src.nbi_clean import CULVERT_TYPE, keep_bridges
from src.nbi_load import load_nbi_raw
from src.regression_astra import PROJECT_ROOT

OUTPUT_DIR = PROJECT_ROOT / "results" / "us_kontext"
SCOUR_CRITICAL_CODES = ["0", "1", "2", "3"]   # Coding Guide p. 75-76
WATER_GROUP = "Wasser"                         # K_6 group of water crossings


def load_items() -> pd.DataFrame:
    """Items 92A and 113 for the bridges of the base case, in the row order of the results."""
    raw, _ = load_nbi_raw()
    columns = ["STATE_CODE_001", "STRUCTURE_NUMBER_008", "STRUCTURE_TYPE_043B",
               "FRACTURE_092A", "SCOUR_CRITICAL_113"]
    bridges = keep_bridges(raw)[columns].apply(lambda column: column.str.strip().str.upper())
    # Same filter as the base case (A12); the row order then matches the "zeile" column.
    return bridges[bridges["STRUCTURE_TYPE_043B"] != CULVERT_TYPE].reset_index(drop=True)


def main() -> None:
    result = pd.read_parquet(
        RESULTS_DIR / "nbi_basisfall.parquet",
        columns=["zeile", "STATE_CODE_001", "STRUCTURE_NUMBER_008", "k6_gruppe", "k9_gruppe", "pc"])
    items = load_items().iloc[result["zeile"].to_numpy()].reset_index(drop=True)
    result = result.reset_index(drop=True)
    same_bridge = (items["STRUCTURE_NUMBER_008"] == result["STRUCTURE_NUMBER_008"].str.upper())
    if not same_bridge.all():
        raise ValueError("Raw items and base case results are not in the same row order")
    data = pd.concat([result, items[["FRACTURE_092A", "SCOUR_CRITICAL_113"]]], axis=1)

    scour_code = data["SCOUR_CRITICAL_113"].str[:1].replace("", pd.NA).fillna("leer")
    fracture = data["FRACTURE_092A"].str[:1] == "Y"
    water = data["k6_gruppe"] == WATER_GROUP

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    scour_table = data[water].groupby(scour_code[water])["pc"].agg(["size", "median"])
    scour_table.to_csv(OUTPUT_DIR / "kolk_113.csv")
    fracture_table = data.groupby([data["k9_gruppe"], fracture.rename("fracture_critical")])[
        "pc"].agg(["size", "median"])
    fracture_table.to_csv(OUTPUT_DIR / "fracture_092a.csv")

    critical = water & scour_code.isin(SCOUR_CRITICAL_CODES)
    steel = data["k9_gruppe"] == "Stahl"
    kennwerte = {
        "nbi_bruecken": len(data),
        "nbi_gewaesser": int(water.sum()),
        "nbi_gewaesser_scour_critical": int(critical.sum()),
        "nbi_gewaesser_anteil_scour_critical": float(critical.sum() / water.sum()),
        "nbi_gewaesser_unbekannte_fundation_u": int((water & (scour_code == "U")).sum()),
        "median_pc_gewaesser_scour_critical": float(data.loc[critical, "pc"].median()),
        "median_pc_gewaesser_uebrige": float(data.loc[water & ~critical, "pc"].median()),
        "nbi_fracture_critical": int(fracture.sum()),
        "nbi_fracture_critical_anteil": float(fracture.mean()),
        "nbi_fracture_critical_davon_stahl": int((fracture & steel).sum()),
        "median_pc_stahl_fracture_critical": float(data.loc[steel & fracture, "pc"].median()),
        "median_pc_stahl_uebrige": float(data.loc[steel & ~fracture, "pc"].median()),
    }
    (OUTPUT_DIR / "kennwerte.json").write_text(
        json.dumps(kennwerte, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(kennwerte, indent=2, ensure_ascii=False))
    print(scour_table.to_string())
    print(fracture_table.to_string())


if __name__ == "__main__":
    main()
