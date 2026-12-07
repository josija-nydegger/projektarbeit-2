"""Map step: bring ASTRA and NBI to one common table of factor inputs.

This is the only step that differs between the two data sets. Afterwards both
go through the same factor functions (src/factors.py), so that both are
calculated with the same factor set.

Common columns (one row per bridge):
    normjahr        year of the load norm (K_1), only ASTRA, else missing (A02, A21)
    baujahr         year built; -1 counts as unknown (A03, A16)
    zustandsklasse  ASTRA condition class 1-5; unknown, 9 and 91 are missing (A03)
    tragsystem      Einfeldträger / Gerberträger / Durchlaufträger, only for beams (A04, A28)
    k6_gruppe       group of the crossing (K_6), missing if unknown (A05)
    k8_gruppe       group of the bridge type (K_8), missing if unknown (A07)
    k9_gruppe       group of the material (K_9), missing if unknown (A08)
    spannweite_m    governing span before the 25 m default (A06, A30)

Missing values stay missing here. The KUBA defaults are applied in the factor step
(except in the variant without penalties, A42).
"""

from pathlib import Path

import pandas as pd

from src.varianten import BASISFALL, Variante

MAPPINGS_DIR = Path(__file__).resolve().parents[1] / "mappings"

COMMON_COLUMNS = [
    "normjahr", "baujahr", "zustandsklasse", "tragsystem",
    "k6_gruppe", "k8_gruppe", "k9_gruppe", "spannweite_m",
]

# K_8 groups that are beams, so K_3 applies (A04, A28, A32).
BEAM_GROUPS = ["Balken", "Plattenbalken"]
TEE_BEAM_GROUP = "Plattenbalken"
CONTINUOUS = "Durchlaufträger"
SIMPLE = "Einfeldträger"
UNKNOWN_TYPE_GROUP = "Unbekannt"   # K_8 group of types without KUBA equivalent (A07)

# A25: group with the steel value from the source document (3.67).
STEEL_GROUP = "Stahl"
STEEL_GROUP_SOURCE_DOCUMENT = "Stahl (Quelldokument)"
# A44: K_9 group for composite girders and NBI code for stringer/multi-beam bridges.
COMPOSITE_GROUP = "Verbund"
NBI_STRINGER_TYPE = "02"
NBI_STEEL_CODES = ["3", "4"]

# ASTRA condition classes 9 and 91 mean "not assessed" (A03).
ASTRA_UNKNOWN_CONDITION = [9, 91]
UNKNOWN_YEAR = -1  # ASTRA year built "-1" (A03)


def read_mapping(name: str, code_column: str, group_column: str) -> dict[str, str]:
    """Mapping table as {code: group}. Codes are read as text to keep leading zeros."""
    table = pd.read_csv(MAPPINGS_DIR / name, dtype=str).dropna(subset=[group_column])
    return dict(zip(table[code_column], table[group_column]))


def _map_codes(codes: pd.Series, mapping: dict[str, str]) -> pd.Series:
    """Look up each code in the mapping; unknown or missing codes become missing."""
    return codes.astype("string").map(mapping).astype("string")


def first_valid_span(*candidates: pd.Series) -> pd.Series:
    """First span that is known and not 0, in the given order (A06, A30)."""
    span = pd.Series(float("nan"), index=candidates[0].index)
    for candidate in reversed(candidates):
        valid = candidate.astype("float64").where(candidate != 0)
        span = valid.fillna(span)
    return span


def _steel_variant(groups: pd.Series, variante: Variante) -> pd.Series:
    """A25: in the variant, steel points to the value 3.67."""
    if variante.stahl_quelldokument:
        return groups.replace(STEEL_GROUP, STEEL_GROUP_SOURCE_DOCUMENT)
    return groups


def _unknown_type_variant(groups: pd.Series, variante: Variante) -> pd.Series:
    """A38: in the variant, unknown bridge types get the chosen K_8 group instead of 0.4."""
    if variante.unbekannter_typ_als is None:
        return groups
    unknown = groups.isna() | (groups == UNKNOWN_TYPE_GROUP)
    return groups.mask(unknown, variante.unbekannter_typ_als)


def _most_frequent_variant(values: pd.Series, variante: Variante, merkmal: str) -> pd.Series:
    """A42: if the variant names this input, missing values get its most frequent known value.

    Without the variant they stay missing and get the worst value in the factor
    step (A03, A05, A08). The rule is the same for ASTRA and NBI; only the most
    frequent value is taken from each data set itself.
    """
    if merkmal not in variante.fehlend_haeufigste_klasse:
        return values
    return values.fillna(values.value_counts().idxmax())


def norm_year(norm_text: pd.Series) -> pd.Series:
    """Norm year from the KUBA text, as BridgeRisks.getNormYear().

    The year is the part before the first comma, e.g. "1970, A: ..." -> 1970.
    "1913/15" counts as 1913. A text without comma ("Unbekannte Belastungsnorm",
    "Nur unter Berücksichtigung ...") has no year.
    """
    before_comma = norm_text.str.extract(r"^([^,]*),", expand=False)
    year = before_comma.str.split("/").str[0].str.strip()
    return pd.to_numeric(year, errors="coerce").astype("float64")


def map_astra(astra: pd.DataFrame, variante: Variante = BASISFALL) -> pd.DataFrame:
    """Factor inputs for the ASTRA bridges (data/processed/astra.parquet)."""
    mapped = astra[["objekt_id", "nummer", "name"]].copy()
    mapped["normjahr"] = norm_year(astra["belastungsnorm_text"])
    if variante.k1_nur_baujahr:
        # A21 variant: ignore the norm year, as for the NBI.
        mapped["normjahr"] = float("nan")
    year = astra["baujahr"].astype("float64")
    mapped["baujahr"] = year.mask(year == UNKNOWN_YEAR)
    condition = astra["zustandsklasse"].astype("float64")
    mapped["zustandsklasse"] = _most_frequent_variant(
        condition.mask(condition.isin(ASTRA_UNKNOWN_CONDITION)), variante, "zustand")

    # K_3: the static system is part of the KUBA type code (only beams, A04).
    mapped["tragsystem"] = _map_codes(
        astra["typ_code"], read_mapping("statik_astra.csv", "kuba_typ_code", "tragsystem"))

    # K_6: governing "Überquert" function, water first (A31); variant: first entry.
    function = astra["funktion"]
    if variante.k6_kuba_reihenfolge:
        function = astra["funktionen_alle"].str.split("; ").str[0]
    mapped["k6_gruppe"] = _most_frequent_variant(_map_codes(
        function, read_mapping("ueberfuehrung_astra.csv", "kuba_funktion", "k6_gruppe")),
        variante, "k6")

    k8_groups = _map_codes(
        astra["typ_code"], read_mapping("brueckentyp_astra.csv", "kuba_typ_code", "k8_gruppe"))
    mapped["k8_gruppe"] = _unknown_type_variant(k8_groups, variante)
    material = _map_codes(
        astra["bauart_code"], read_mapping("baustoff_astra.csv", "kuba_bauart_code", "k9_gruppe"))
    mapped["k9_gruppe"] = _most_frequent_variant(
        _steel_variant(material, variante), variante, "k9")

    mapped["spannweite_m"] = first_valid_span(
        astra["groesste_spannweite_m"], astra["spannweite_m"], astra["laenge_m"])
    return mapped


def nbi_condition_class(rating: pd.Series) -> pd.Series:
    """ASTRA condition class from the NBI rating (A18, A20); "N" and empty are missing."""
    table = pd.read_csv(MAPPINGS_DIR / "zustand_nbi_astra.csv", dtype=str)
    mapping = dict(zip(table["nbi_rating"], table["astra_zustandsklasse"].astype(float)))
    return rating.astype("string").map(mapping).astype("float64")


def map_nbi(nbi: pd.DataFrame, variante: Variante = BASISFALL) -> pd.DataFrame:
    """Factor inputs for the NBI bridges (data/processed/nbi_2024.parquet).

    Bridges are identified by their row (zeile), because state plus structure
    number is not unique (A24).
    """
    mapped = pd.DataFrame({
        "zeile": range(len(nbi)),
        "STATE_CODE_001": nbi["STATE_CODE_001"].astype("string"),
        "STRUCTURE_NUMBER_008": nbi["STRUCTURE_NUMBER_008"],
    }, index=nbi.index)
    # A21: the NBI has no norm year, K_1 always uses the year built.
    mapped["normjahr"] = float("nan")
    mapped["baujahr"] = nbi["YEAR_BUILT_027"].astype("float64")
    if variante.k1_verschiebung_nbi:
        # A39 variant: shifting all class limits by -5 years gives the same
        # classes as a year built 5 years later. The shifted year stands in for
        # the norm year, so the age (H2) still uses the real year built.
        mapped["normjahr"] = mapped["baujahr"] - variante.k1_verschiebung_nbi
    # A19: lowest rating of deck, superstructure, substructure and culvert;
    # variant: superstructure rating 059 only.
    rating = nbi["SUPERSTRUCTURE_COND_059"] if variante.zustand_nur_ueberbau else nbi["LOWEST_RATING"]
    mapped["zustandsklasse"] = _most_frequent_variant(
        nbi_condition_class(rating), variante, "zustand")

    # K_8 in the base case; K_3 always follows the base case groups (A28).
    k8_base = _unknown_type_variant(_map_codes(
        nbi["STRUCTURE_TYPE_043B"], read_mapping("brueckentyp_nbi.csv", "nbi_043b", "k8_gruppe")),
        variante)

    # K_3: continuity from 043A (A28). A continuous beam with only one span is
    # recorded as simple beam (worst value). Only beams get K_3 (A04, A32).
    system = _map_codes(
        nbi["STRUCTURE_KIND_043A"], read_mapping("statik_nbi.csv", "nbi_043a", "tragsystem"))
    one_span = nbi["MAIN_UNIT_SPANS_045"] == 1
    system = system.mask((system == CONTINUOUS) & one_span.fillna(False), SIMPLE)
    if variante.einfeld_bis_spannweite_m is not None:
        # A37 variant: without information on continuity, the span decides.
        # Without a span the beam stays a simple beam (worst value).
        no_information = _map_codes(
            nbi["STRUCTURE_KIND_043A"],
            read_mapping("statik_nbi.csv", "nbi_043a", "angabe_durchlauf")) == "nein"
        span = first_valid_span(nbi["MAX_SPAN_LEN_MT_048"], nbi["STRUCTURE_LEN_MT_049"])
        long_span = span >= variante.einfeld_bis_spannweite_m
        system = system.mask(no_information.fillna(False) & long_span, CONTINUOUS)
    beam_groups = BEAM_GROUPS
    if variante.teebeam_ohne_k3:
        beam_groups = [group for group in BEAM_GROUPS if group != TEE_BEAM_GROUP]
    mapped["tragsystem"] = system.where(k8_base.isin(beam_groups))

    mapped["k6_gruppe"] = _most_frequent_variant(_map_codes(
        nbi["SERVICE_UND_042B"], read_mapping("ueberfuehrung_nbi.csv", "nbi_042b", "k6_gruppe")),
        variante, "k6")

    if variante.k8_taricska:
        mapped["k8_gruppe"] = _unknown_type_variant(_map_codes(
            nbi["STRUCTURE_TYPE_043B"],
            read_mapping("brueckentyp_nbi.csv", "nbi_043b", "k8_gruppe_variante")), variante)
    else:
        mapped["k8_gruppe"] = k8_base

    material = _map_codes(
        nbi["STRUCTURE_KIND_043A"], read_mapping("baustoff_nbi.csv", "nbi_043a", "k9_gruppe"))
    if variante.stahltraeger_als_verbund:
        # A44: steel stringer bridges count as composite girders (upper bound for A33).
        # Only steel (043A = 3/4), not aluminium or iron (043A = 9, A22).
        steel = nbi["STRUCTURE_KIND_043A"].astype("string").isin(NBI_STEEL_CODES)
        stringer = nbi["STRUCTURE_TYPE_043B"].astype("string") == NBI_STRINGER_TYPE
        material = material.mask((steel & stringer).fillna(False), COMPOSITE_GROUP)
    mapped["k9_gruppe"] = _most_frequent_variant(
        _steel_variant(material, variante), variante, "k9")

    # K_7: largest span 048, then total length 049 (A30); 0 counts as missing.
    mapped["spannweite_m"] = first_valid_span(
        nbi["MAX_SPAN_LEN_MT_048"], nbi["STRUCTURE_LEN_MT_049"])
    return mapped
