"""Checks for the clean step: right bridges, right columns, no values lost by typing."""

import pandas as pd

from src.nbi_clean import (
    CODE_COLUMNS,
    DECIMAL_COLUMNS,
    INTEGER_COLUMNS,
    KEEP_COLUMNS,
    TEXT_COLUMNS,
    exclude_culverts,
)

# Record type 1 lines: 623 903 counted without the broken line, plus the repaired line (A15).
EXPECTED_BRIDGES = 623_904
EXPECTED_CULVERTS = 147_782  # A12

# Every column that annahmen.md or meetings/2026-10-14.md refers to must survive.
COLUMNS_REFERRED_TO_IN_DOCS = [
    "STRUCTURE_NUMBER_008", "STATE_CODE_001", "RECORD_TYPE_005A", "OWNER_022",
    "YEAR_BUILT_027", "YEAR_RECONSTRUCTED_106", "DESIGN_LOAD_031", "DEGREES_SKEW_034",
    "SERVICE_UND_042B", "STRUCTURE_KIND_043A", "STRUCTURE_TYPE_043B",
    "MAIN_UNIT_SPANS_045", "MAX_SPAN_LEN_MT_048", "STRUCTURE_LEN_MT_049",
    "DECK_COND_058", "SUPERSTRUCTURE_COND_059", "SUBSTRUCTURE_COND_060",
    "CULVERT_COND_062", "LOWEST_RATING", "LAT_016", "LONG_017",
    "BRIDGE_LEN_IND_112", "OTHR_STATE_STRUC_NO_099",
]


def test_only_record_type_1(nbi_all):
    assert len(nbi_all) == EXPECTED_BRIDGES
    assert nbi_all["RECORD_TYPE_005A"].unique().tolist() == ["1"]


def test_all_documented_columns_are_kept(nbi_all):
    assert set(COLUMNS_REFERRED_TO_IN_DOCS) <= set(nbi_all.columns)
    assert list(nbi_all.columns) == KEEP_COLUMNS


def test_column_types(nbi_all):
    for column in TEXT_COLUMNS:
        assert nbi_all[column].dtype == "string", column
    for column in CODE_COLUMNS:
        assert isinstance(nbi_all[column].dtype, pd.CategoricalDtype), column
    for column in INTEGER_COLUMNS:
        assert nbi_all[column].dtype == "Int16", column
    for column in DECIMAL_COLUMNS:
        assert nbi_all[column].dtype == "float64", column


def test_typing_loses_no_values(nbi_raw, nbi_all):
    """A value may only be missing after typing if the raw field was empty."""
    raw, _ = nbi_raw
    raw_bridges = raw[raw["RECORD_TYPE_005A"] == "1"].reset_index(drop=True)
    for column in KEEP_COLUMNS:
        raw_empty = raw_bridges[column].str.strip() == ""
        assert (nbi_all[column].isna() == raw_empty).all(), column


def test_codes_keep_leading_zeros(nbi_all):
    assert "01" in nbi_all["STATE_CODE_001"].cat.categories
    assert "02" in nbi_all["STRUCTURE_TYPE_043B"].cat.categories


def test_territories_are_kept(nbi_all):
    # A13: Puerto Rico (72), Guam (66), Virgin Islands (78)
    states = set(nbi_all["STATE_CODE_001"].unique())
    assert len(states) == 54
    assert {"72", "66", "78"} <= states


def test_condition_codes_are_upper_case(nbi_all):
    for column in ["DECK_COND_058", "SUPERSTRUCTURE_COND_059", "SUBSTRUCTURE_COND_060",
                   "CULVERT_COND_062", "LOWEST_RATING"]:
        codes = set(nbi_all[column].dropna().unique())
        assert codes <= set("0123456789N"), (column, codes)


def test_repaired_bridge_is_included(nbi_all):
    row = nbi_all[
        (nbi_all["STATE_CODE_001"] == "42")
        & (nbi_all["STRUCTURE_NUMBER_008"] == "000000000021795")
    ]
    assert len(row) == 1
    assert row.iloc[0]["LOWEST_RATING"] == "6"


def test_two_known_pairs_share_a_bridge_number(nbi_all):
    """State plus structure number is not unique: two pairs of different bridges in MA and VA."""
    key = ["STATE_CODE_001", "STRUCTURE_NUMBER_008"]
    shared = nbi_all[nbi_all.duplicated(key, keep=False)]
    assert len(shared) == 4
    assert set(shared["STATE_CODE_001"]) == {"25", "51"}


def test_culverts_are_excluded(nbi_all):
    base = exclude_culverts(nbi_all)
    assert len(base) == EXPECTED_BRIDGES - EXPECTED_CULVERTS
    assert (base["STRUCTURE_TYPE_043B"] != "19").all()
    assert (nbi_all["STRUCTURE_TYPE_043B"] == "19").sum() == EXPECTED_CULVERTS
