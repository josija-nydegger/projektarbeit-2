"""Checks for the mapping tables: every NBI code is covered and every group has a factor value."""

from pathlib import Path

import pandas as pd
import pytest

MAPPINGS = Path(__file__).resolve().parents[1] / "mappings"
NBI_PARQUET = Path(__file__).resolve().parents[1] / "data" / "processed" / "nbi_2024.parquet"

# mapping file, NBI column, code column in the file, group columns, factor
TABLES = [
    ("baustoff_nbi.csv", "STRUCTURE_KIND_043A", "nbi_043a", ["k9_gruppe"], "K_9"),
    ("statik_nbi.csv", "STRUCTURE_KIND_043A", "nbi_043a", ["tragsystem"], "K_3"),
    ("ueberfuehrung_nbi.csv", "SERVICE_UND_042B", "nbi_042b", ["k6_gruppe"], "K_6"),
    ("brueckentyp_nbi.csv", "STRUCTURE_TYPE_043B", "nbi_043b", ["k8_gruppe", "k8_gruppe_variante"], "K_8"),
]


def read_mapping(name: str) -> pd.DataFrame:
    # Codes as text, so that leading zeros ("01") are kept.
    return pd.read_csv(MAPPINGS / name, dtype=str)


@pytest.fixture(scope="module")
def nbi():
    columns = ["STRUCTURE_KIND_043A", "SERVICE_UND_042B", "STRUCTURE_TYPE_043B"]
    return pd.read_parquet(NBI_PARQUET, columns=columns)


@pytest.fixture(scope="module")
def factors():
    return pd.read_csv(MAPPINGS / "faktoren.csv", dtype={"wert": float})


@pytest.mark.parametrize("name, nbi_column, code_column, group_columns, factor", TABLES)
def test_codes_unique_and_justified(name, nbi_column, code_column, group_columns, factor):
    table = read_mapping(name)
    assert table[code_column].is_unique
    assert table["begruendung"].notna().all()


@pytest.mark.parametrize("name, nbi_column, code_column, group_columns, factor", TABLES)
def test_every_nbi_code_is_mapped(nbi, name, nbi_column, code_column, group_columns, factor):
    table = read_mapping(name)
    codes_in_data = set(nbi[nbi_column].dropna().astype(str))
    mapped = table.dropna(subset=group_columns)
    assert codes_in_data <= set(mapped[code_column])


@pytest.mark.parametrize("name, nbi_column, code_column, group_columns, factor", TABLES)
def test_every_group_has_a_factor(factors, name, nbi_column, code_column, group_columns, factor):
    table = read_mapping(name)
    known_groups = set(factors.loc[factors["faktor"] == factor, "gruppe"])
    for column in group_columns:
        assert set(table[column].dropna()) <= known_groups


ASTRA_PARQUET = NBI_PARQUET.with_name("astra.parquet")

# ASTRA uses the same factor table; the KUBA codes are mapped to the same groups.
ASTRA_TABLES = [
    ("baustoff_astra.csv", "bauart_code", "kuba_bauart_code", "k9_gruppe", "K_9"),
    ("brueckentyp_astra.csv", "typ_code", "kuba_typ_code", "k8_gruppe", "K_8"),
    ("ueberfuehrung_astra.csv", "funktion", "kuba_funktion", "k6_gruppe", "K_6"),
]


@pytest.mark.parametrize("name, astra_column, code_column, group_column, factor", ASTRA_TABLES)
def test_astra_codes_mapped_to_known_groups(factors, name, astra_column, code_column, group_column, factor):
    table = read_mapping(name)
    assert table[code_column].is_unique
    astra = pd.read_parquet(ASTRA_PARQUET, columns=[astra_column])
    assert set(astra[astra_column].dropna().astype(str)) <= set(table[code_column])
    known_groups = set(factors.loc[factors["faktor"] == factor, "gruppe"])
    assert set(table[group_column]) <= known_groups


def test_factor_groups_unique(factors):
    assert not factors.duplicated(subset=["faktor", "gruppe"]).any()
    assert factors["wert"].notna().all()
