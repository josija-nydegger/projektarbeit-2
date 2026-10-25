"""Checks for the export: Parquet keeps every value and every data type."""

import pandas as pd
import pytest

from src.nbi_clean import exclude_culverts
from src.prepare_nbi import ALL_BRIDGES_FILE, BASE_CASE_FILE, save_parquet


def test_round_trip_keeps_values_and_types(nbi_all, tmp_path):
    path = tmp_path / "nbi.parquet"
    save_parquet(nbi_all, path)
    pd.testing.assert_frame_equal(pd.read_parquet(path), nbi_all)


@pytest.mark.parametrize(
    "path, with_culverts",
    [(ALL_BRIDGES_FILE, True), (BASE_CASE_FILE, False)],
)
def test_saved_files_match_current_code(nbi_all, path, with_culverts):
    """The files in data/processed must be up to date with the load and clean code."""
    if not path.exists():
        pytest.skip(f"{path.name} not created yet, run: python -m src.prepare_nbi")
    expected = nbi_all if with_culverts else exclude_culverts(nbi_all)
    pd.testing.assert_frame_equal(pd.read_parquet(path), expected)


def test_only_needed_columns_can_be_loaded():
    """Later steps load only the columns they need (CLAUDE.md)."""
    if not BASE_CASE_FILE.exists():
        pytest.skip("nbi_2024.parquet not created yet")
    subset = pd.read_parquet(BASE_CASE_FILE, columns=["YEAR_BUILT_027", "LOWEST_RATING"])
    assert list(subset.columns) == ["YEAR_BUILT_027", "LOWEST_RATING"]
    assert subset["YEAR_BUILT_027"].dtype == "Int16"
