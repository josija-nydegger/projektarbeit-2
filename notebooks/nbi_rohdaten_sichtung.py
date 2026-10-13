"""First look at the raw NBI file: structure, record types, fill rates.

Exploration only. Reads the raw text file line by line with the standard
library, so it needs no pandas and very little memory.

Run from anywhere:  python notebooks/nbi_rohdaten_sichtung.py
"""

import csv
from collections import Counter
from pathlib import Path

RAW_FILE = (
    Path(__file__).resolve().parents[1]
    / "data" / "raw" / "2024AllRecordsDelimitedAllStates.txt"
)

# Fields needed for the collapse probability factors (see todo.md, phase 2).
FACTOR_FIELDS = [
    "YEAR_BUILT_027",           # age (H2), fallback for K_1
    "YEAR_RECONSTRUCTED_106",   # alternative to year built
    "DESIGN_LOAD_031",          # possible input for K_1
    "SERVICE_UND_042B",         # K_6: what the bridge crosses
    "STRUCTURE_KIND_043A",      # K_9 material, K_3 continuous or not
    "STRUCTURE_TYPE_043B",      # K_8 bridge type, 19 = culvert
    "MAIN_UNIT_SPANS_045",      # K_3: number of spans
    "MAX_SPAN_LEN_MT_048",      # K_7 span
    "STRUCTURE_LEN_MT_049",     # K_7 fallback
    "DECK_COND_058",            # condition ratings (H1)
    "SUPERSTRUCTURE_COND_059",
    "SUBSTRUCTURE_COND_060",
    "CULVERT_COND_062",
    "LOWEST_RATING",            # lowest of the condition ratings
]

# Values that count as "no information" in a numeric field.
EMPTY_VALUES = {"", "0", "0.0", "0000"}

# Fields with at most this many different values are printed in full.
MAX_CODES_TO_LIST = 30


def is_number(text: str) -> bool:
    """Return True for plain non-negative numbers such as '12' or '9.7'."""
    return text.replace(".", "", 1).isdigit()


def main() -> None:
    states = Counter()
    record_types = Counter()
    inspection_years = Counter()
    values = {field: Counter() for field in FACTOR_FIELDS}
    rows_total = 0
    rows_wrong_length = 0
    bridges = 0
    culverts = 0

    # The file is comma separated; text fields are wrapped in single quotes.
    with open(RAW_FILE, newline="", encoding="latin-1") as file:
        reader = csv.reader(file, quotechar="'")
        header = next(reader)
        column = {name: position for position, name in enumerate(header)}

        for row in reader:
            rows_total += 1
            if len(row) != len(header):
                # Broken line (e.g. a stray quote); counted, not analysed.
                rows_wrong_length += 1
                continue

            states[row[column["STATE_CODE_001"]]] += 1
            record_type = row[column["RECORD_TYPE_005A"]]
            record_types[record_type] += 1

            # Inspection date is stored as MMYY; the last two digits are the year.
            inspection_date = row[column["DATE_OF_INSPECT_090"]].strip()
            inspection_years[inspection_date[-2:]] += 1

            # Record type 1 = the bridge itself. Other types describe routes
            # under the bridge and would count the same bridge again.
            if record_type != "1":
                continue
            bridges += 1
            if row[column["STRUCTURE_TYPE_043B"]].strip() == "19":
                culverts += 1
            for field in FACTOR_FIELDS:
                values[field][row[column[field]].strip()] += 1

    print(f"Columns:                {len(header)}")
    print(f"Data rows:              {rows_total}")
    print(f"Rows with wrong length: {rows_wrong_length}")
    print(f"State codes ({len(states)}):       {sorted(states)}")
    print(f"Record types:           {record_types.most_common(5)} ...")
    print(f"Inspection years (YY):  {inspection_years.most_common(6)}")
    print(f"Record type 1:          {bridges}")
    print(f"  of which culverts:    {culverts}")

    print("\nFields for the factors (record type 1 only)")
    for field in FACTOR_FIELDS:
        counts = values[field]
        if len(counts) <= MAX_CODES_TO_LIST:
            # Coded field: show how often each code occurs.
            print(f"{field}: {sorted(counts.items())}")
        else:
            # Numeric field: show missing values and the range.
            numbers = [float(v) for v in counts if is_number(v)]
            empty = sum(n for value, n in counts.items() if value in EMPTY_VALUES)
            print(
                f"{field}: {len(counts)} different values, "
                f"{empty} empty or zero, "
                f"min {min(numbers)}, max {max(numbers)}"
            )


if __name__ == "__main__":
    main()
