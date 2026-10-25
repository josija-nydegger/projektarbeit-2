"""Read the raw NBI file once and save the cleaned bridges as Parquet.

Run from the project root:  .venv\\Scripts\\python -m src.prepare_nbi

Writes two files to data/processed/:
- nbi_2024_alle.parquet  all bridges (record type 1), culverts included,
                         for the sensitivity variant "culverts in" (A12)
- nbi_2024.parquet       base case without culverts (A12)
"""

import time
from pathlib import Path

import pandas as pd

from src.nbi_clean import clean_nbi, exclude_culverts
from src.nbi_load import PROJECT_ROOT, RAW_FILE, load_nbi_raw

PROCESSED_DIR = PROJECT_ROOT / "data" / "processed"
ALL_BRIDGES_FILE = PROCESSED_DIR / "nbi_2024_alle.parquet"
BASE_CASE_FILE = PROCESSED_DIR / "nbi_2024.parquet"


def save_parquet(bridges: pd.DataFrame, path: Path) -> None:
    """Save a table as Parquet; data types (categories, nullable integers) are kept."""
    path.parent.mkdir(parents=True, exist_ok=True)
    bridges.to_parquet(path, index=False)


def main() -> None:
    start = time.perf_counter()
    raw, repaired = load_nbi_raw()
    load_seconds = time.perf_counter() - start
    print(f"Read {RAW_FILE.name}: {len(raw):,} lines in {load_seconds:.0f} s, "
          f"{len(repaired)} line repaired (A15)")

    all_bridges = clean_nbi(raw)
    base_case = exclude_culverts(all_bridges)
    print(f"Bridges (record type 1): {len(all_bridges):,}")
    print(f"Without culverts (A12):  {len(base_case):,}")

    for bridges, path in [(all_bridges, ALL_BRIDGES_FILE), (base_case, BASE_CASE_FILE)]:
        save_parquet(bridges, path)
        start = time.perf_counter()
        pd.read_parquet(path)
        read_seconds = time.perf_counter() - start
        print(f"Saved {path.relative_to(PROJECT_ROOT)}: "
              f"{path.stat().st_size / 1e6:.1f} MB, reads in {read_seconds:.2f} s")

    print(f"Raw text file: {RAW_FILE.stat().st_size / 1e6:.0f} MB")


if __name__ == "__main__":
    main()
