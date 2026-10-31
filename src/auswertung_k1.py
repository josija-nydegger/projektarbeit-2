"""Evaluation for the discussion of K_1 (A21): what changes if only the year built is used?

Run from the project root after src.berechnung --alle-varianten:
    .venv\\Scripts\\python -m src.auswertung_k1

Writes to results/k1_vereinfachung/:
    astra_k1_normjahr_vs_baujahr.csv  ASTRA bridges per K_1 with norm year (base case)
                                      and K_1 with year built only (variant k1_nur_baujahr)
    nbi_k1_designlast.csv             NBI bridges per K_1 class and design load (Item 31)
    kennwerte.json                    counts and medians quoted in the report
"""

import json

import pandas as pd

from src.berechnung import NBI_FILE, RESULTS_DIR
from src.regression_astra import PROJECT_ROOT

OUTPUT_DIR = PROJECT_ROOT / "results" / "k1_vereinfachung"


def main() -> None:
    columns = ["objekt_id", "normjahr", "baujahr", "k1", "pc"]
    base = pd.read_parquet(RESULTS_DIR / "astra_basisfall.parquet", columns=columns)
    only_year = pd.read_parquet(RESULTS_DIR / "astra_k1_nur_baujahr.parquet", columns=columns)
    both = base.merge(only_year, on="objekt_id", suffixes=("_normjahr", "_baujahr"),
                      validate="one_to_one")
    with_norm = both[both["normjahr_normjahr"].notna()]

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    pd.crosstab(with_norm["k1_normjahr"], with_norm["k1_baujahr"],
                rownames=["k1_mit_normjahr"], colnames=["k1_nur_baujahr"]).to_csv(
        OUTPUT_DIR / "astra_k1_normjahr_vs_baujahr.csv")

    ratio = with_norm["k1_baujahr"] / with_norm["k1_normjahr"]
    kennwerte = {
        "astra_bruecken": len(both),
        "astra_mit_normjahr": len(with_norm),
        "astra_k1_gleich": int((ratio == 1).sum()),
        "astra_k1_hoeher_nur_baujahr": int((ratio > 1).sum()),
        "astra_k1_tiefer_nur_baujahr": int((ratio < 1).sum()),
        "astra_median_pc_basisfall": both["pc_normjahr"].median(),
        "astra_median_pc_nur_baujahr": both["pc_baujahr"].median(),
        "astra_median_verhaeltnis_k1_bei_aenderung": ratio[ratio != 1].median(),
        # Positive: the bridge was built after the year of its load norm.
        "astra_median_baujahr_minus_normjahr": (
            with_norm["baujahr_normjahr"] - with_norm["normjahr_normjahr"]).median(),
        "astra_baujahr_vor_normjahr": int(
            (with_norm["baujahr_normjahr"] < with_norm["normjahr_normjahr"]).sum()),
        "astra_k1_9_anteil": float((both["k1_normjahr"] == 9).mean()),
    }

    nbi_result = pd.read_parquet(RESULTS_DIR / "nbi_basisfall.parquet", columns=["k1"])
    design_load = pd.read_parquet(NBI_FILE, columns=["DESIGN_LOAD_031"])["DESIGN_LOAD_031"]
    table = pd.crosstab(nbi_result["k1"], design_load.astype("string").fillna("leer"),
                        rownames=["k1"], colnames=["DESIGN_LOAD_031"])
    table.to_csv(OUTPUT_DIR / "nbi_k1_designlast.csv")
    kennwerte["nbi_k1_9_anteil"] = float((nbi_result["k1"] == 9).mean())

    (OUTPUT_DIR / "kennwerte.json").write_text(
        json.dumps(kennwerte, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(kennwerte, indent=2, ensure_ascii=False))
    print(pd.read_csv(OUTPUT_DIR / "astra_k1_normjahr_vs_baujahr.csv").to_string(index=False))
    print(table.to_string())


if __name__ == "__main__":
    main()
