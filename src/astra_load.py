"""Load step for ASTRA: read the two Excel sheets that KUBA uses, all values as text.

No filtering and no interpretation happens here; that is the job of astra_clean.py.
The Excel file is a copy of reference/kuba/data/Bauwerksdaten aus KUBA.xlsx.
"""

from pathlib import Path

import pandas as pd

PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_FILE = PROJECT_ROOT / "data" / "raw" / "Bauwerksdaten aus KUBA.xlsx"

# One row per bridge: main input of KUBA (KUBA.py, dfBridges).
SHEET_BRIDGES = "Alle Brücken mit Zusatzinfos"
# All structures with their function, e.g. "Überquert Gewässer" -> K_6 (KUBA.py, dfBuildings).
SHEET_BUILDINGS = "Alle Bauwerke mit Zusatzinfo"


def load_astra_raw(path: Path = RAW_FILE) -> tuple[pd.DataFrame, pd.DataFrame]:
    """Read the bridge sheet and the building sheet as text.

    Returns (bridges, buildings). Empty cells are missing values; column names
    keep their non-breaking spaces (\\xa0) exactly as in the Excel file.
    """
    sheets = pd.read_excel(path, sheet_name=[SHEET_BRIDGES, SHEET_BUILDINGS], dtype=str)
    return sheets[SHEET_BRIDGES], sheets[SHEET_BUILDINGS]
