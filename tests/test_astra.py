"""Checks for the ASTRA load and clean step: all bridges, no values lost, K_6 function as in KUBA."""

import pandas as pd
import pytest

from src.astra_clean import (
    CODE_COLUMNS,
    DECIMAL_COLUMNS,
    INTEGER_COLUMNS,
    KEEP_COLUMNS,
    TEXT_COLUMNS,
    clean_astra,
)
from src.astra_load import RAW_FILE, SHEET_BRIDGES, SHEET_BUILDINGS, load_astra_raw
from src.prepare_astra import ASTRA_FILE
from src.prepare_nbi import save_parquet

# Control values counted independently in notebooks/astra_rohdaten_sichtung.py.
EXPECTED_BRIDGES = 4_336
EXPECTED_WITHOUT_COORDINATES = 8      # A11
EXPECTED_WITH_FUNCTION = 897          # 21 %, the other 79 % get K_6 = 8.7 (A05)
EXPECTED_SEVERAL_FUNCTIONS = 35       # A31


@pytest.fixture(scope="module")
def raw():
    return load_astra_raw()


@pytest.fixture(scope="module")
def astra(raw):
    return clean_astra(*raw)


def test_all_bridges_kept(astra):
    assert len(astra) == EXPECTED_BRIDGES
    assert astra["objekt_id"].is_unique
    assert astra["nummer"].is_unique
    assert list(astra.columns) == KEEP_COLUMNS


def test_column_types(astra):
    for name in TEXT_COLUMNS.values():
        assert astra[name].dtype == "string"
    for name in CODE_COLUMNS.values():
        assert astra[name].dtype == "category"
    for name in INTEGER_COLUMNS.values():
        assert astra[name].dtype == "Int16"
    for name in DECIMAL_COLUMNS.values():
        assert astra[name].dtype == "float64"


def test_no_value_lost(raw, astra):
    """A value is missing after typing only where the Excel cell was empty."""
    bridges, _ = raw
    columns = {**TEXT_COLUMNS, **CODE_COLUMNS, **INTEGER_COLUMNS, **DECIMAL_COLUMNS}
    for original, name in columns.items():
        assert (bridges[original].isna() == astra[name].isna()).all(), name


def test_numbers_unchanged(raw, astra):
    """Numbers are read exactly; compared with pandas' own number reading of the sheet."""
    numeric = pd.read_excel(RAW_FILE, sheet_name=SHEET_BRIDGES)
    for original, name in {**INTEGER_COLUMNS, **DECIMAL_COLUMNS}.items():
        expected = numeric[original].astype("float64")
        pd.testing.assert_series_equal(
            astra[name].astype("float64"), expected, check_names=False
        )


def test_no_non_breaking_spaces_left(astra):
    for name in list(TEXT_COLUMNS.values()) + ["funktion", "funktionen_alle"]:
        assert not astra[name].str.contains("\xa0", na=False).any(), name


def test_missing_coordinates(astra):
    assert astra["koord_e_m"].isna().sum() == EXPECTED_WITHOUT_COORDINATES
    assert (astra["koord_e_m"].isna() == astra["koord_n_m"].isna()).all()


def test_function_as_in_kuba(astra):
    """Same function text as KUBA: first 'Überquert' row of the number in sheet order.

    Rebuilt here the way KUBA reads the sheets (no dtype, original texts).
    """
    bridges = pd.read_excel(RAW_FILE, sheet_name=SHEET_BRIDGES)
    buildings = pd.read_excel(RAW_FILE, sheet_name=SHEET_BUILDINGS)
    crossing = buildings[buildings["Funktion"].str.startswith("Überquert", na=False)]
    first = crossing.drop_duplicates("Nummer").set_index("Nummer")["Funktion"]
    expected = bridges["\xa0Nummer"].map(first).str.replace("\xa0", " ")
    assert expected.notna().sum() == EXPECTED_WITH_FUNCTION
    pd.testing.assert_series_equal(
        astra["funktion"], expected.astype("string"), check_names=False
    )


def test_several_functions(astra):
    several = astra["funktionen_alle"].str.contains(";", na=False)
    assert several.sum() == EXPECTED_SEVERAL_FUNCTIONS
    # The first function is always part of the list of all functions.
    with_function = astra["funktion"].notna()
    starts = [
        alle.startswith(first)
        for first, alle in zip(astra.loc[with_function, "funktion"],
                               astra.loc[with_function, "funktionen_alle"])
    ]
    assert all(starts)


def test_round_trip_keeps_values_and_types(astra, tmp_path):
    path = tmp_path / "astra.parquet"
    save_parquet(astra, path)
    pd.testing.assert_frame_equal(pd.read_parquet(path), astra)


def test_saved_file_matches_current_code(astra):
    if not ASTRA_FILE.exists():
        pytest.skip("astra.parquet not created yet, run: python -m src.prepare_astra")
    pd.testing.assert_frame_equal(pd.read_parquet(ASTRA_FILE), astra)
