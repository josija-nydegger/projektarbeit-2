"""Checks for the factor functions, the map step and the variant switches.

Class limits are checked at both sides of each limit against BridgeRisks.py.
The NBI counts are the ones documented in annahmen.md.
"""

import numpy as np
import pandas as pd
import pytest

from src import factors
from src.berechnung import load_nbi
from src.compute_pc import compute_pc
from src.mapping import first_valid_span, map_nbi, norm_year
from src.varianten import BASISFALL, VARIANTEN, Variante, changed_switches

NAN = float("nan")


def series(*values):
    return pd.Series(values, dtype="float64")


def test_k1_class_limits():
    # BridgeRisks.getHumanErrorFactor(): "<" limits 1967, 1973, 1979, 1985, 2003.
    years = series(1966, 1967, 1972, 1973, 1978, 1979, 1984, 1985, 2002, 2003, -1)
    expected = [9, 6, 6, 4, 4, 2, 2, 1, 1, 0.5, 9]
    assert factors.k1(series(*[NAN] * len(years)), years).tolist() == expected


def test_k1_norm_year_first_then_year_built_then_worst():
    # A02: norm year, else year built, else 9 (KUBA code gives 0.5 here: A35).
    result = factors.k1(series(2005, NAN, NAN), series(1950, 1990, NAN))
    assert result.tolist() == [0.5, 1, 9]


def test_norm_year_from_text():
    texts = pd.Series(["1970, A: Hauptstrassen", "1913/15, X", "Unbekannte Belastungsnorm",
                       "Nur unter Berücksichtigung des Lastfalls des Art. 9.2", None],
                      dtype="string")
    assert norm_year(texts).tolist()[:2] == [1970, 1913]
    assert norm_year(texts).iloc[2:].isna().all()


def test_h1_classes():
    result = factors.h1(series(1, 2, 3, 4, 5, NAN))
    assert result.tolist() == [1e-6, 1e-6, 3e-6, 1e-5, 3e-5, 3e-5]


def test_h2_limits_and_unknown_age():
    # BridgeRisks.__getConditionFactorH2(): "<=" limits.
    ages = series(0, 1, 2, 3, 90, 91, NAN)
    assert factors.h2(ages).tolist() == [1.128e-6, 1.128e-6, 2.112e-6, 5.067e-6,
                                         9.095e-5, 1.019e-4, 1.019e-4]
    # A03: a year built in the future has no age -> worst value.
    assert factors.alter(series(2030, 2000), 2026).isna().tolist() == [True, False]


def test_k7_limits_and_default_span():
    spans = factors.spannweite_k7(series(5.99, 6, 11.99, 12, 17.99, 18, NAN))
    assert spans.iloc[-1] == 25   # A06
    expected = [0.7 + 5 * h for h in [0.0023, 0.0047, 0.0047, 0.0291, 0.0291, 0.0238, 0.0238]]
    np.testing.assert_allclose(factors.k7(spans), expected, rtol=1e-15)


def test_first_valid_span_skips_zero():
    # A30: a span of 0 counts as missing.
    largest = series(0, NAN, 12, NAN)
    length = series(30, 40, 50, NAN)
    assert first_valid_span(largest, length).tolist()[:3] == [30, 40, 12]
    assert np.isnan(first_valid_span(largest, length).iloc[3])


def test_group_defaults():
    missing = pd.Series([None], dtype="string")
    assert factors.k6(missing).iloc[0] == 8.7    # A05
    assert factors.k8(missing).iloc[0] == 0.4    # A07
    assert factors.k9(missing).iloc[0] == 6.67   # A08
    assert np.isnan(factors.k3(missing).iloc[0])  # A04: not defined, counts as 1


def test_pc_product_with_undefined_k3():
    mapped = pd.DataFrame({
        "normjahr": [NAN], "baujahr": [2000.0], "zustandsklasse": [2.0],
        "tragsystem": pd.Series([None], dtype="string"),
        "k6_gruppe": pd.Series(["Verkehr"], dtype="string"),
        "k8_gruppe": pd.Series(["Platte"], dtype="string"),
        "k9_gruppe": pd.Series(["Beton"], dtype="string"),
        "spannweite_m": [20.0],
    })
    result = compute_pc(mapped, rechenjahr=2026)
    # Age 26 -> H2 3.148e-5; class 2 -> H1 1e-6; K_1 = 1 (1985-2002); K_7 = 0.7 + 5 * 0.0238.
    expected = (0.7 * 1e-6 + 0.3 * 3.148e-5) * 1 * 5 * (0.7 + 5 * 0.0238) * 0.5 * 1
    assert result["pc"].iloc[0] == pytest.approx(expected, rel=1e-12)
    assert result["rechenjahr"].iloc[0] == 2026


def test_variant_names_unique_and_one_switch_each():
    names = [variante.name for variante in VARIANTEN]
    assert len(names) == len(set(names))
    for variante in VARIANTEN:
        assert len(changed_switches(variante)) == (0 if variante == BASISFALL else 1)
    # every variant except the base case has a description for its Markdown file
    from src.sensitivitaet import BESCHREIBUNG
    from src.varianten import KOMBINATIONEN, ZERLEGUNG_OHNE_STRAFWERTE, ZUSATZRECHNUNGEN
    combination_names = [variante.name for variante in KOMBINATIONEN]
    decomposition_names = [variante.name for variante in ZERLEGUNG_OHNE_STRAFWERTE]
    additional_names = [variante.name for variante in ZUSATZRECHNUNGEN]
    assert set(BESCHREIBUNG) == (set(names) | set(combination_names) | set(decomposition_names)
                                 | set(additional_names)) - {BASISFALL.name}
    assert not set(additional_names) & (set(names) | set(combination_names))
    assert not set(decomposition_names) & (set(names) | set(combination_names))
    # A40: combinations change several assumptions and do not reuse a variant name.
    assert not set(combination_names) & set(names)
    for variante in KOMBINATIONEN:
        assert len(changed_switches(variante)) >= 2


@pytest.fixture(scope="module")
def nbi():
    return load_nbi()


@pytest.fixture(scope="module")
def nbi_base(nbi):
    return compute_pc(map_nbi(nbi, BASISFALL))


def test_nbi_all_factors_defined(nbi_base):
    assert len(nbi_base) == 476_122   # A12: without culverts
    assert nbi_base[["k1", "pf_k4", "k6", "k7", "k8", "k9", "pc"]].notna().all().all()
    assert nbi_base["normjahr"].isna().all()   # A21


def test_nbi_k3_counts(nbi_base):
    # A28: 89 917 bridges with K_3 = 0.014; A32: 8 109 of them are Tee Beams.
    continuous = nbi_base["k3"] == 0.014
    assert continuous.sum() == 89_917
    assert (continuous & (nbi_base["k8_gruppe"] == "Plattenbalken")).sum() == 8_109
    # K_3 is only defined for beams (A04).
    assert nbi_base.loc[nbi_base["k3"].notna(), "k8_gruppe"].isin(["Balken", "Plattenbalken"]).all()


def test_nbi_variants_change_only_their_factor(nbi, nbi_base):
    changed = {
        "stahl_quelldokument": "k9",
        "k8_taricska": "k8",
        "teebeam_ohne_k3": "k3",
    }
    for switch, column in changed.items():
        result = compute_pc(map_nbi(nbi, Variante(switch, **{switch: True})))
        others = [c for c in ["k1", "k3", "pf_k4", "k6", "k7", "k8", "k9"] if c != column]
        pd.testing.assert_frame_equal(result[others], nbi_base[others])
        assert not result[column].equals(nbi_base[column])


def test_nbi_variant_values(nbi, nbi_base):
    steel = compute_pc(map_nbi(nbi, Variante("s", stahl_quelldokument=True)))
    assert set(steel.loc[nbi_base["k9"] == 5.67, "k9"]) == {3.67}   # A25
    taricska = compute_pc(map_nbi(nbi, Variante("t", k8_taricska=True)))
    assert (taricska["k8_gruppe"] == "Kastenbalken").sum() == 70_645   # A26
    tee = compute_pc(map_nbi(nbi, Variante("tb", teebeam_ohne_k3=True)))
    assert tee.loc[tee["k8_gruppe"] == "Plattenbalken", "k3"].isna().all()   # A32
    assert (tee["k3"] == 0.014).sum() == 89_917 - 8_109


def test_nbi_composite_variant(nbi, nbi_base):
    # A44: only K_9 of the 140 450 steel stringer bridges changes (5.67 -> 1, A33).
    result = compute_pc(map_nbi(nbi, Variante("v", stahltraeger_als_verbund=True)))
    others = ["k1", "k3", "pf_k4", "k6", "k7", "k8"]
    pd.testing.assert_frame_equal(result[others], nbi_base[others])
    changed = result["k9"] != nbi_base["k9"]
    assert changed.sum() == 140_450
    assert set(nbi_base.loc[changed, "k9"]) == {5.67}
    assert set(result.loc[changed, "k9"]) == {1}


def test_astra_k6_variant_changes_24_bridges():
    # A31: with KUBA sheet order, 24 bridges lose the water crossing: 22 get
    # traffic (5), 2 nature or lines (1).
    from src.berechnung import load_astra
    from src.mapping import map_astra
    astra = load_astra()
    base = compute_pc(map_astra(astra, BASISFALL))
    kuba_order = compute_pc(map_astra(astra, Variante("k6", k6_kuba_reihenfolge=True)))
    changed = base["k6"] != kuba_order["k6"]
    assert changed.sum() == 24
    assert (base.loc[changed, "k6"] == 8.7).all()
    assert kuba_order.loc[changed, "k6"].value_counts().to_dict() == {5.0: 22, 1.0: 2}


def test_k1_variant_only_changes_astra_k1(nbi, nbi_base):
    # A21 variant: NBI has no norm year anyway, so nothing changes there.
    from src.berechnung import load_astra
    from src.mapping import map_astra
    variant = Variante("k1", k1_nur_baujahr=True)
    pd.testing.assert_frame_equal(compute_pc(map_nbi(nbi, variant)), nbi_base)
    astra = load_astra()
    base = compute_pc(map_astra(astra, BASISFALL))
    only_year = compute_pc(map_astra(astra, variant))
    assert only_year["normjahr"].isna().all()
    others = ["k3", "pf_k4", "k6", "k7", "k8", "k9"]
    pd.testing.assert_frame_equal(only_year[others], base[others])


FACTORS = ["k1", "k3", "pf_k4", "k6", "k7", "k8", "k9"]


def _changed_factors(result: pd.DataFrame, base: pd.DataFrame) -> set[str]:
    """Factors that differ from the base case for at least one bridge."""
    return {c for c in FACTORS
            if not np.allclose(result[c], base[c], rtol=1e-12, atol=0, equal_nan=True)}


def test_nbi_condition_variant_superstructure_only(nbi, nbi_base):
    # A19 variant: only H1 and with it P_f * K_4 change.
    result = compute_pc(map_nbi(nbi, Variante("z", zustand_nur_ueberbau=True)))
    assert _changed_factors(result, nbi_base) == {"pf_k4"}
    from src.mapping import nbi_condition_class
    expected = nbi_condition_class(nbi["SUPERSTRUCTURE_COND_059"])
    pd.testing.assert_series_equal(result["zustandsklasse"], expected, check_names=False)


def test_nbi_k1_shift_direction(nbi, nbi_base):
    # A39: limits 5 years earlier -> later classes reached sooner -> K_1 never higher.
    earlier = compute_pc(map_nbi(nbi, Variante("m", k1_verschiebung_nbi=-5)))
    later = compute_pc(map_nbi(nbi, Variante("p", k1_verschiebung_nbi=5)))
    assert _changed_factors(earlier, nbi_base) == {"k1"}
    assert _changed_factors(later, nbi_base) == {"k1"}
    assert (earlier["k1"] <= nbi_base["k1"]).all() and (later["k1"] >= nbi_base["k1"]).all()
    # Example: built 1964 -> base 9 (< 1967), limits earlier: 1964 >= 1962 -> 6.
    built_1964 = nbi_base["baujahr"] == 1964
    assert set(earlier.loc[built_1964, "k1"]) == {6}
    # The age (H2) still uses the real year built.
    pd.testing.assert_series_equal(earlier["alter"], nbi_base["alter"])


def test_nbi_span_rule_22m(nbi, nbi_base):
    # A37: only beams without information on continuity, from 22 m continuous.
    result = compute_pc(map_nbi(nbi, Variante("e", einfeld_bis_spannweite_m=22.0)))
    assert _changed_factors(result, nbi_base) == {"k3"}
    changed = result["k3"].fillna(1) != nbi_base["k3"].fillna(1)
    assert changed.sum() == 115
    assert (result.loc[changed, "k3"] == 0.014).all()
    assert (result.loc[changed, "spannweite_m"] >= 22).all()
    assert nbi.loc[changed, "STRUCTURE_KIND_043A"].astype(str).isin(["7", "8", "9", "0"]).all()


@pytest.mark.parametrize("group, k8_value", [("Balken", 1.0), ("Plattenbalken", 0.5), ("Platte", 0.5)])
def test_nbi_unknown_type_variants(nbi, nbi_base, group, k8_value):
    # A38: the 64 bridges with unknown type (043B 18, 20 or empty) get the chosen group.
    result = compute_pc(map_nbi(nbi, Variante("u", unbekannter_typ_als=group)))
    unknown = nbi_base["k8"] == 0.4
    assert unknown.sum() == 64
    assert (result.loc[unknown, "k8"] == k8_value).all()
    assert _changed_factors(result, nbi_base) <= {"k8", "k3"}
    pd.testing.assert_frame_equal(result.loc[~unknown, FACTORS], nbi_base.loc[~unknown, FACTORS])
    if group == "Platte":
        assert result.loc[unknown, "k3"].isna().all()


def test_nbi_with_culverts():
    # A12, A36: all record type 1 bridges; culverts get K_8 = 0.4 and no K_3.
    nbi_all = load_nbi(with_culverts=True)
    result = compute_pc(map_nbi(nbi_all, Variante("d", mit_durchlaessen=True)))
    assert len(result) == 623_904
    culvert = nbi_all["STRUCTURE_TYPE_043B"] == "19"
    assert culvert.sum() == 147_782
    assert (result.loc[culvert, "k8"] == 0.4).all()
    assert result.loc[culvert, "k3"].isna().all()
    assert result["pc"].notna().all()


def test_variant_without_penalties(nbi, nbi_base):
    # A42: missing crossing, material and condition get the most frequent known
    # class of the same data set instead of the worst value; nothing else changes.
    from src.berechnung import load_astra
    from src.mapping import map_astra
    variant = Variante("ohne_strafwerte", fehlend_haeufigste_klasse=("k6", "k9", "zustand"))
    astra = load_astra()
    base = compute_pc(map_astra(astra, BASISFALL))
    result = compute_pc(map_astra(astra, variant))
    assert _changed_factors(result, base) == {"k6", "k9", "pf_k4"}
    # ASTRA: unknown crossing -> traffic (5), unknown material -> concrete (1),
    # unknown condition -> class 2 (H1 = 1e-6).
    assert set(result.loc[base["k6_gruppe"].isna(), "k6"]) == {5.0}
    assert set(result.loc[base["k9_gruppe"].isna(), "k9"]) == {1.0}
    assert set(result.loc[base["zustandsklasse"].isna(), "h1"]) == {1e-6}
    assert result[["k6_gruppe", "k9_gruppe", "zustandsklasse"]].notna().all().all()
    # NBI: only the condition changes; the most frequent crossing is water, so the
    # 26 bridges without 042B keep 8.7.
    nbi_result = compute_pc(map_nbi(nbi, variant))
    assert _changed_factors(nbi_result, nbi_base) == {"pf_k4"}
    assert set(nbi_result.loc[nbi_base["zustandsklasse"].isna(), "h1"]) == {1e-6}
    assert (nbi_result["h1"] != nbi_base["h1"]).sum() == 572


def test_decomposition_without_penalties_changes_one_input_each():
    # A42 decomposition: each part replaces only one missing input.
    from src.berechnung import load_astra
    from src.mapping import map_astra
    from src.varianten import ZERLEGUNG_OHNE_STRAFWERTE
    astra = load_astra()
    base = compute_pc(map_astra(astra, BASISFALL))
    expected = {"ohne_strafwerte_nur_k6": {"k6"}, "ohne_strafwerte_nur_k9": {"k9"},
                "ohne_strafwerte_nur_zustand": {"pf_k4"}}
    for variante in ZERLEGUNG_OHNE_STRAFWERTE:
        assert len(changed_switches(variante)) == 1
        result = compute_pc(map_astra(astra, variante))
        assert _changed_factors(result, base) == expected[variante.name]

