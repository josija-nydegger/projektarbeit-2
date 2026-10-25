"""Clean step for the NBI: keep the bridges and columns we need and set data types.

Values are only converted to their proper type here. Interpreting them (for
example a year built of 0 as "unknown") happens later in the factor step, so
that all such rules sit in one place next to the KUBA defaults (A02-A08).
"""

import pandas as pd

# Record type 1 is the bridge itself; other record types describe routes under
# the bridge and would count the same bridge more than once.
RECORD_TYPE_BRIDGE = "1"

# A12: culverts are excluded in the base case.
CULVERT_TYPE = "19"

# Identifiers and coordinates stay text. Coordinates are stored as
# degrees-minutes-seconds digits and are converted in a later step.
TEXT_COLUMNS = [
    "STRUCTURE_NUMBER_008",
    "OTHR_STATE_STRUC_NO_099",   # only kept to document the repair (A15)
    "LAT_016",
    "LONG_017",
]

# Codes from the FHWA Coding Guide. Stored as categories, i.e. as text labels.
CODE_COLUMNS = [
    "STATE_CODE_001",            # state, incl. territories (A13)
    "RECORD_TYPE_005A",
    "OWNER_022",                 # owner, for possible subsets later
    "DESIGN_LOAD_031",           # design load class, discussed for K_1 (A21)
    "SERVICE_UND_042B",          # what the bridge crosses -> K_6
    "STRUCTURE_KIND_043A",       # material and continuity -> K_9, K_3
    "STRUCTURE_TYPE_043B",       # bridge type -> K_8, 19 = culvert (A12)
    "DECK_COND_058",             # condition ratings 0-9 or N
    "SUPERSTRUCTURE_COND_059",   # sensitivity variant "superstructure only" (A19)
    "SUBSTRUCTURE_COND_060",
    "CULVERT_COND_062",
    "LOWEST_RATING",             # governing condition rating (A19) -> H1
    "BRIDGE_LEN_IND_112",        # meets the NBI minimum length of 20 ft
]

# Whole numbers. Nullable integers keep "missing" separate from 0.
INTEGER_COLUMNS = [
    "YEAR_BUILT_027",            # age (H2) and K_1 (A16, A21)
    "YEAR_RECONSTRUCTED_106",    # not used for the age (A16), kept for documentation
    "DEGREES_SKEW_034",          # only for a later variant with K_13 (A10)
    "MAIN_UNIT_SPANS_045",       # number of spans -> K_3
]

# Lengths in metres.
DECIMAL_COLUMNS = [
    "MAX_SPAN_LEN_MT_048",       # K_7, first choice (A06)
    "STRUCTURE_LEN_MT_049",      # K_7, fallback (A06)
]

KEEP_COLUMNS = TEXT_COLUMNS + CODE_COLUMNS + INTEGER_COLUMNS + DECIMAL_COLUMNS


def keep_bridges(raw: pd.DataFrame) -> pd.DataFrame:
    """Keep only record type 1 lines, one per bridge."""
    return raw[raw["RECORD_TYPE_005A"] == RECORD_TYPE_BRIDGE]


def select_columns(bridges: pd.DataFrame) -> pd.DataFrame:
    """Keep only the columns needed for the factors, checks and variants."""
    return bridges[KEEP_COLUMNS].copy()


def _to_text(values: pd.Series) -> pd.Series:
    """Remove padding spaces; an empty field becomes missing."""
    stripped = values.str.strip()
    return stripped.mask(stripped == "").astype("string")


def _to_code(values: pd.Series) -> pd.Series:
    """Codes as upper-case categories (one rating is written as lower-case 'n').

    The category labels keep the default text type, so that the column comes
    back from Parquet unchanged.
    """
    stripped = values.str.strip().str.upper()
    return stripped.mask(stripped == "").astype("category")


def _to_number(values: pd.Series) -> pd.Series:
    """Convert text to numbers; text that is no number becomes missing."""
    return pd.to_numeric(_to_text(values), errors="coerce")


def set_types(bridges: pd.DataFrame) -> pd.DataFrame:
    """Give every kept column its proper data type."""
    typed = pd.DataFrame(index=bridges.index)
    for column in TEXT_COLUMNS:
        typed[column] = _to_text(bridges[column])
    for column in CODE_COLUMNS:
        typed[column] = _to_code(bridges[column])
    for column in INTEGER_COLUMNS:
        typed[column] = _to_number(bridges[column]).astype("Int16")
    for column in DECIMAL_COLUMNS:
        typed[column] = _to_number(bridges[column]).astype("float64")
    return typed[KEEP_COLUMNS].reset_index(drop=True)


def clean_nbi(raw: pd.DataFrame) -> pd.DataFrame:
    """All bridges (record type 1) with selected and typed columns, culverts included."""
    return set_types(select_columns(keep_bridges(raw)))


def exclude_culverts(bridges: pd.DataFrame) -> pd.DataFrame:
    """Base case without culverts (A12)."""
    is_culvert = bridges["STRUCTURE_TYPE_043B"] == CULVERT_TYPE
    return bridges[~is_culvert].reset_index(drop=True)
