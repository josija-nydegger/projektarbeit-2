"""Evaluation for the discussion of K_3 (static indeterminacy, A28, A32).

Question: how often are NBI beam bridges with more than one span coded as
"continuous" (Item 43A = 2, 4, 6)? Only those get K_3 = 0.014. Multi-span
beams that are not coded as continuous count as simple spans (K_3 = 1).

Run from the project root after src.berechnung:
    .venv\\Scripts\\python -m src.auswertung_k3

Writes to results/k3_diskussion/:
    nbi_balken_durchlauf.csv  NBI beam and tee beam bridges (base case) per material
                              group, all and with more than one span, and how many
                              of them are coded continuous
    kennwerte.json            counts and shares quoted in the report
"""

import json

import pandas as pd

from src.berechnung import NBI_FILE, RESULTS_DIR
from src.regression_astra import PROJECT_ROOT

OUTPUT_DIR = PROJECT_ROOT / "results" / "k3_diskussion"

# Item 43A: first digit = material, even codes = "continuous" (Coding Guide, Item 43).
MATERIAL_GROUP = {"1": "Beton", "2": "Beton", "3": "Stahl", "4": "Stahl",
                  "5": "Spannbeton", "6": "Spannbeton"}
CONTINUOUS_CODES = {"2", "4", "6"}


def main() -> None:
    result = pd.read_parquet(RESULTS_DIR / "nbi_basisfall.parquet",
                             columns=["zeile", "k3", "k8_gruppe"])
    raw = pd.read_parquet(NBI_FILE, columns=["STRUCTURE_KIND_043A", "MAIN_UNIT_SPANS_045"])
    # "zeile" is the row position in the processed NBI file (A24).
    raw = raw.iloc[result["zeile"].to_numpy()].reset_index(drop=True)
    data = pd.concat([result.reset_index(drop=True), raw], axis=1)

    # K_3 only applies to beams and tee beams (A32).
    beams = data[data["k8_gruppe"].isin(["Balken", "Plattenbalken"])].copy()
    kind = beams["STRUCTURE_KIND_043A"].astype("string")
    beams["baustoff"] = kind.map(MATERIAL_GROUP).fillna("Holz, Mauerwerk, andere")
    beams["durchlaufend_codiert"] = kind.isin(CONTINUOUS_CODES)
    spans = pd.to_numeric(beams["MAIN_UNIT_SPANS_045"], errors="coerce")
    beams["mehrfeldrig"] = spans > 1

    # Consistency check: K_3 = 0.014 must coincide with the "continuous" coding,
    # except continuous beams with exactly one span, which count as simple spans (A28).
    # A missing or zero span count does not change the coding (as in src/mapping.py).
    expected = beams["durchlaufend_codiert"] & (spans != 1)
    if not ((beams["k3"] == 0.014) == expected).all():
        raise ValueError("K_3 does not match Item 43A and Item 45 as described in A28")

    table = beams.groupby("baustoff").agg(
        balken=("k3", "size"),
        balken_durchlaufend=("durchlaufend_codiert", "sum"),
        mehrfeldrig=("mehrfeldrig", "sum"),
    )
    table["mehrfeldrig_durchlaufend"] = (
        beams[beams["mehrfeldrig"]].groupby("baustoff")["k3"].apply(lambda k: int((k == 0.014).sum())))
    table = table.fillna(0).astype(int)
    table.loc["alle"] = table.sum()
    table["anteil_mehrfeldrig_durchlaufend"] = (
        table["mehrfeldrig_durchlaufend"] / table["mehrfeldrig"])

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    table.to_csv(OUTPUT_DIR / "nbi_balken_durchlauf.csv")

    multi = beams[beams["mehrfeldrig"]]
    kennwerte = {
        "nbi_balken_und_plattenbalken": len(beams),
        "nbi_mehrfeldrig": len(multi),
        "nbi_mehrfeldrig_durchlaufend": int((multi["k3"] == 0.014).sum()),
        "nbi_mehrfeldrig_anteil_durchlaufend": float((multi["k3"] == 0.014).mean()),
        "nbi_mehrfeldrig_als_einfeld": int((multi["k3"] == 1).sum()),
    }
    (OUTPUT_DIR / "kennwerte.json").write_text(
        json.dumps(kennwerte, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(kennwerte, indent=2, ensure_ascii=False))
    print(table.to_string())


if __name__ == "__main__":
    main()
