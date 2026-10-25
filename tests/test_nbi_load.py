"""Checks for the load step: complete file, all text, broken line repaired (A15).

Run from the project root:  .venv\\Scripts\\python -m pytest tests
"""

import csv

from src.nbi_load import RAW_FILE

# Counted independently with notebooks/nbi_rohdaten_sichtung.py.
EXPECTED_ROWS = 739_897
EXPECTED_COLUMNS = 123

# The one broken line (A15): Pennsylvania, structure number 000000000021795.
BROKEN_LINE_START = "42,000000000021795,"


def test_all_rows_and_columns_are_read(nbi_raw):
    raw, _ = nbi_raw
    assert raw.shape == (EXPECTED_ROWS, EXPECTED_COLUMNS)


def test_everything_is_text_without_missing_values(nbi_raw):
    raw, _ = nbi_raw
    # Empty fields stay "" so that nothing is interpreted before the clean step.
    assert all(dtype == "str" for dtype in raw.dtypes)
    assert not raw.isna().any().any()


def test_leading_zeros_are_kept(nbi_raw):
    raw, _ = nbi_raw
    assert raw["STATE_CODE_001"].str.len().eq(2).all()
    assert (raw["STRUCTURE_NUMBER_008"] == "00000000000S702").any()


def test_exactly_one_line_is_repaired(nbi_raw):
    _, repaired = nbi_raw
    assert len(repaired) == 1
    assert len(repaired[0]) == EXPECTED_COLUMNS


def test_repaired_line_matches_raw_text(nbi_raw):
    """After the repair every field must equal the raw line with the split field joined."""
    raw, _ = nbi_raw
    with open(RAW_FILE, encoding="utf-8") as file:
        header = file.readline().strip().split(",")
        raw_line = next(line for line in file if line.startswith(BROKEN_LINE_START))
    fields = next(csv.reader([raw_line.rstrip("\n")], quotechar="'"))
    assert len(fields) == EXPECTED_COLUMNS + 1

    split = header.index("OTHR_STATE_STRUC_NO_099")
    expected = fields[:split] + [fields[split] + "," + fields[split + 1]] + fields[split + 2:]

    # The same bridge also has a record type 2 line (route under the bridge).
    row = raw[
        (raw["STATE_CODE_001"] == "42")
        & (raw["STRUCTURE_NUMBER_008"] == "000000000021795")
        & (raw["RECORD_TYPE_005A"] == "1")
    ]
    assert len(row) == 1
    assert row.iloc[0].tolist() == expected
    # Spot checks on fields after the split field, which would be shifted without the repair.
    assert row.iloc[0]["STRAHNET_HIGHWAY_100"] == "0"
    assert row.iloc[0]["LOWEST_RATING"] == "6"
    assert row.iloc[0]["DECK_AREA"] == "1282.83"
