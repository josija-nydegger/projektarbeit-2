"""Shared test data: the raw NBI file is read only once per test run (about 25 s)."""

import pytest

from src.nbi_clean import clean_nbi
from src.nbi_load import load_nbi_raw


@pytest.fixture(scope="session")
def nbi_raw():
    """Raw NBI table and the list of repaired lines."""
    return load_nbi_raw()


@pytest.fixture(scope="session")
def nbi_all(nbi_raw):
    """Cleaned NBI with all record type 1 bridges, culverts included."""
    raw, _ = nbi_raw
    return clean_nbi(raw)
