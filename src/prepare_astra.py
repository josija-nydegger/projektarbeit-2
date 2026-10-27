"""Read the ASTRA Excel file once and save the cleaned bridges as Parquet.

Run from the project root:  .venv\\Scripts\\python -m src.prepare_astra

Writes data/processed/astra.parquet (all 4 336 bridges, one row per bridge).
"""

import time

import pandas as pd

from src.astra_clean import clean_astra
from src.astra_load import PROJECT_ROOT, RAW_FILE, load_astra_raw
from src.prepare_nbi import PROCESSED_DIR, save_parquet

ASTRA_FILE = PROCESSED_DIR / "astra.parquet"


def main() -> None:
    start = time.perf_counter()
    bridges_raw, buildings_raw = load_astra_raw()
    load_seconds = time.perf_counter() - start
    print(f"Read {RAW_FILE.name}: {len(bridges_raw):,} bridges, "
          f"{len(buildings_raw):,} buildings in {load_seconds:.1f} s")

    bridges = clean_astra(bridges_raw, buildings_raw)
    print(f"Bridges with 'Überquert' function (K_6): {bridges['funktion'].notna().sum():,}")
    print(f"Bridges without coordinates (A11):        {bridges['koord_e_m'].isna().sum():,}")

    save_parquet(bridges, ASTRA_FILE)
    start = time.perf_counter()
    pd.read_parquet(ASTRA_FILE)
    read_seconds = time.perf_counter() - start
    print(f"Saved {ASTRA_FILE.relative_to(PROJECT_ROOT)}: "
          f"{ASTRA_FILE.stat().st_size / 1e6:.2f} MB, reads in {read_seconds:.2f} s")
    print(f"Excel file: {RAW_FILE.stat().st_size / 1e6:.1f} MB")


if __name__ == "__main__":
    main()
