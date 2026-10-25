"""Load step for the NBI: read the raw text file exactly as it is, all values as text.

No filtering and no interpretation happens here; that is the job of nbi_clean.py.
"""

from pathlib import Path

import pandas as pd

PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_FILE = PROJECT_ROOT / "data" / "raw" / "2024AllRecordsDelimitedAllStates.txt"

# The file is comma separated and wraps text fields in single quotes.
SEPARATOR = ","
QUOTE_CHAR = "'"
# Valid UTF-8; 41 lines contain special characters in free-text location fields.
ENCODING = "utf-8"

# A15: in one line the free-text field OTHR_STATE_STRUC_NO_099 contains an
# unquoted comma ("1sDPG,2sDIB"), so the line splits into one field too many.
SPLIT_FIELD = "OTHR_STATE_STRUC_NO_099"


def _read_header(path: Path) -> list[str]:
    """Return the column names from the first line of the file."""
    with open(path, encoding=ENCODING) as file:
        return file.readline().strip().split(SEPARATOR)


def _make_line_repair(header: list[str], repaired: list[list[str]]):
    """Build the function pandas calls for every line with a wrong field count.

    Only the known defect (exactly one field too many) is repaired, by joining
    the split field again (A15). Any other defect stops the import, so that new
    problems in a future NBI file cannot slip through unnoticed.
    """
    position = header.index(SPLIT_FIELD)

    def repair(fields: list[str]) -> list[str]:
        if len(fields) != len(header) + 1:
            raise ValueError(
                f"Unexpected line with {len(fields)} fields "
                f"(expected {len(header)}): {fields[:3]}"
            )
        joined = fields[position] + SEPARATOR + fields[position + 1]
        fixed = fields[:position] + [joined] + fields[position + 2:]
        repaired.append(fixed)
        return fixed

    return repair


def load_nbi_raw(path: Path = RAW_FILE) -> tuple[pd.DataFrame, list[list[str]]]:
    """Read the whole NBI file as text and repair the known broken line (A15).

    Returns the table (all 123 columns as text, empty fields as "") and the
    list of repaired lines, so that the repair can be checked afterwards.
    """
    header = _read_header(path)
    repaired: list[list[str]] = []
    raw = pd.read_csv(
        path,
        sep=SEPARATOR,
        quotechar=QUOTE_CHAR,
        dtype=str,                 # keep leading zeros, e.g. state code "01"
        keep_default_na=False,     # keep empty fields as "" instead of NaN
        encoding=ENCODING,
        engine="python",           # only this engine can repair lines on the fly
        on_bad_lines=_make_line_repair(header, repaired),
    )
    return raw, repaired
