"""Export step: compute P_c for ASTRA and NBI in one run and save the results.

Run from the project root:
    .venv\\Scripts\\python -m src.berechnung                  (base case only)
    .venv\\Scripts\\python -m src.berechnung --alle-varianten (base case and all variants)

Writes per variant results/pc/astra_<variante>.parquet and nbi_<variante>.parquet
(all factors and P_c per bridge) and results/pc/meta_<variante>.json with the
calculation year (A01). For the base case the comparison with the KUBA reference
goes to results/regression/astra_abweichungen.csv (one row per bridge and value).
"""

import argparse
import json
from datetime import datetime

import pandas as pd

from src.compute_pc import compute_pc
from src.mapping import map_astra, map_nbi
from src.prepare_astra import ASTRA_FILE
from src.prepare_nbi import PROCESSED_DIR
from src.regression_astra import (
    PROJECT_ROOT, load_reference, unexplained, vergleich_mit_referenz)
from src.varianten import (BASISFALL, KOMBINATIONEN, VARIANTEN, ZERLEGUNG_OHNE_STRAFWERTE,
                           ZUSATZRECHNUNGEN,
                           Variante, changed_switches)

NBI_FILE = PROCESSED_DIR / "nbi_2024.parquet"   # base case without culverts (A12)
NBI_FILE_WITH_CULVERTS = PROCESSED_DIR / "nbi_2024_alle.parquet"   # variant with culverts
RESULTS_DIR = PROJECT_ROOT / "results" / "pc"
REGRESSION_DIR = PROJECT_ROOT / "results" / "regression"

ASTRA_COLUMNS = [
    "objekt_id", "nummer", "name", "belastungsnorm_text", "baujahr", "zustandsklasse",
    "typ_code", "bauart_code", "funktion", "funktionen_alle",
    "groesste_spannweite_m", "spannweite_m", "laenge_m",
]
NBI_COLUMNS = [
    "STATE_CODE_001", "STRUCTURE_NUMBER_008", "YEAR_BUILT_027", "LOWEST_RATING",
    "SUPERSTRUCTURE_COND_059",
    "STRUCTURE_KIND_043A", "STRUCTURE_TYPE_043B", "MAIN_UNIT_SPANS_045",
    "SERVICE_UND_042B", "MAX_SPAN_LEN_MT_048", "STRUCTURE_LEN_MT_049",
]


def load_astra() -> pd.DataFrame:
    return pd.read_parquet(ASTRA_FILE, columns=ASTRA_COLUMNS)


def load_nbi(with_culverts: bool = False) -> pd.DataFrame:
    """NBI bridges without culverts (base case, A12) or with them (variant)."""
    return pd.read_parquet(NBI_FILE_WITH_CULVERTS if with_culverts else NBI_FILE,
                           columns=NBI_COLUMNS)


def compute_variant(astra: pd.DataFrame, nbi: pd.DataFrame, variante: Variante,
                    rechenjahr: int) -> tuple[pd.DataFrame, pd.DataFrame]:
    """ASTRA and NBI result for one variant, both with the same calculation year.

    nbi must match the variant: with culverts only for mit_durchlaessen.
    """
    astra_pc = compute_pc(map_astra(astra, variante), rechenjahr)
    nbi_pc = compute_pc(map_nbi(nbi, variante), rechenjahr)
    return astra_pc, nbi_pc


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--alle-varianten", action="store_true",
                        help="also compute all variants, the decomposition of A42 and the "
                             "combinations from src/varianten.py")
    args = parser.parse_args()

    rechenjahr = datetime.now().year   # A01
    astra, nbi = load_astra(), load_nbi()
    nbi_with_culverts = None
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    all_variants = VARIANTEN + ZERLEGUNG_OHNE_STRAFWERTE + ZUSATZRECHNUNGEN + KOMBINATIONEN
    for variante in (all_variants if args.alle_varianten else [BASISFALL]):
        nbi_data = nbi
        if variante.mit_durchlaessen:
            if nbi_with_culverts is None:
                nbi_with_culverts = load_nbi(with_culverts=True)
            nbi_data = nbi_with_culverts
        astra_pc, nbi_pc = compute_variant(astra, nbi_data, variante, rechenjahr)
        astra_pc.to_parquet(RESULTS_DIR / f"astra_{variante.name}.parquet", index=False)
        nbi_pc.to_parquet(RESULTS_DIR / f"nbi_{variante.name}.parquet", index=False)
        meta = {
            "variante": variante.name,
            "geaenderte_schalter": changed_switches(variante),
            "rechenjahr": rechenjahr,
            "erstellt": datetime.now().isoformat(timespec="seconds"),
            "bruecken_astra": len(astra_pc),
            "bruecken_nbi": len(nbi_pc),
            "median_pc_astra": astra_pc["pc"].median(),
            "median_pc_nbi": nbi_pc["pc"].median(),
        }
        (RESULTS_DIR / f"meta_{variante.name}.json").write_text(
            json.dumps(meta, indent=2, ensure_ascii=False), encoding="utf-8")
        print(f"{variante.name}: ASTRA {len(astra_pc):,} bridges, median P_c "
              f"{meta['median_pc_astra']:.3e}; NBI {len(nbi_pc):,} bridges, median P_c "
              f"{meta['median_pc_nbi']:.3e}")

        if variante == BASISFALL:
            reference = load_reference()
            if reference["rechenjahr"].iloc[0] != rechenjahr:
                print(f"WARNING: reference was calculated in {reference['rechenjahr'].iloc[0]}, "
                      f"now {rechenjahr}; ages and P_c are not comparable (A01)")
            deviations = vergleich_mit_referenz(astra_pc, reference, astra)
            REGRESSION_DIR.mkdir(parents=True, exist_ok=True)
            deviations.to_csv(REGRESSION_DIR / "astra_abweichungen.csv", index=False)
            open_rows = unexplained(deviations)
            print(f"Regression ASTRA vs. KUBA: {len(deviations)} differences, "
                  f"{len(deviations) - len(open_rows)} explained (A35), "
                  f"{len(open_rows)} unexplained "
                  f"({open_rows['objekt_id'].nunique()} bridges)")


if __name__ == "__main__":
    main()
