"""Switchable sensitivity variants. Each variant changes exactly one assumption.

All switches are off in the base case. Except for mit_durchlaessen (which data
are loaded), every switch acts in the map step only (src/mapping.py): it changes
which group or class a bridge belongs to, never the factor functions themselves.
The factor values stay in mappings/faktoren.csv and mappings/klassengrenzen.csv.
"""

from dataclasses import dataclass, fields


@dataclass(frozen=True)
class Variante:
    """One calculation variant; the name is used in the result file names."""

    name: str
    # A19: NBI condition from the superstructure rating 059 only, instead of the
    # lowest rating of all components.
    zustand_nur_ueberbau: bool = False
    # A25: steel gets 3.67 from the source document instead of 5.67 from the KUBA code.
    stahl_quelldokument: bool = False
    # A26: NBI bridge types with all 14 types of Tab. 3.27 (Taricska) instead of
    # the KUBA groups. ASTRA has no such types and is not affected.
    k8_taricska: bool = False
    # A31: ASTRA bridges with several "Überquert" entries take the first entry in
    # sheet order as in the KUBA code, instead of the water crossing.
    k6_kuba_reihenfolge: bool = False
    # A32: NBI Tee Beams (Plattenbalken) get no K_3, only real beams do.
    teebeam_ohne_k3: bool = False
    # A21: ASTRA also uses only the year built for K_1, as the NBI must. Shows how
    # much the simplification for the NBI changes K_1 where the norm year is known.
    k1_nur_baujahr: bool = False
    # A39: NBI K_1 class limits shifted by this many years (-5: all Swiss limits
    # 5 years earlier, +5: later). Pure sensitivity, no US source (A21).
    k1_verschiebung_nbi: int = 0
    # A37: beams without information on continuity (NBI 043A wood, iron, other)
    # count as simple beams below this span in metres and as continuous beams
    # from it (rule of Proske & Sarokhan 2026). None: always simple beam (A28).
    einfeld_bis_spannweite_m: float | None = None
    # A38: unknown bridge types get this K_8 group instead of "Unbekannt" (0.4).
    unbekannter_typ_als: str | None = None
    # A12, A36: culverts included; their bridge type counts as unknown (0.4).
    mit_durchlaessen: bool = False
    # A42: no penalty for missing values. For the inputs named here, an unknown
    # value gets the most frequent known value of the same data set instead of the
    # worst value: "k6" crossing (A05), "k9" material (A08), "zustand" condition
    # class for H1 (A03, A20). Empty: worst value as in KUBA.
    fehlend_haeufigste_klasse: tuple[str, ...] = ()
    # A44: NBI steel stringer bridges (043A = 3/4, 043B = 02) count as composite
    # (Verbund, K_9 = 1) instead of steel (5.67, A33). Upper bound: in reality only
    # a part of them acts as composite girders.
    stahltraeger_als_verbund: bool = False


def changed_switches(variante: Variante) -> dict:
    """Switches that differ from the base case, e.g. {"stahl_quelldokument": True}."""
    return {f.name: getattr(variante, f.name) for f in fields(variante)
            if f.name != "name" and getattr(variante, f.name) != f.default}


BASISFALL = Variante("basisfall")

# One variant per assumption (Phase 7); only one switch differs from the base case.
VARIANTEN = [
    BASISFALL,
    Variante("zustand_nur_ueberbau", zustand_nur_ueberbau=True),
    Variante("stahl_367", stahl_quelldokument=True),
    Variante("k8_taricska", k8_taricska=True),
    Variante("teebeam_ohne_k3", teebeam_ohne_k3=True),
    Variante("k6_kuba_reihenfolge", k6_kuba_reihenfolge=True),
    Variante("k1_nur_baujahr", k1_nur_baujahr=True),
    Variante("k1_grenzen_minus5", k1_verschiebung_nbi=-5),
    Variante("k1_grenzen_plus5", k1_verschiebung_nbi=5),
    Variante("einfeld_bis_22m", einfeld_bis_spannweite_m=22.0),
    Variante("unbekannt_als_balken", unbekannter_typ_als="Balken"),
    Variante("unbekannt_als_plattenbalken", unbekannter_typ_als="Plattenbalken"),
    Variante("unbekannt_als_platte", unbekannter_typ_als="Platte"),
    Variante("mit_durchlaessen", mit_durchlaessen=True),
    Variante("ohne_strafwerte", fehlend_haeufigste_klasse=("k6", "k9", "zustand")),
]

# Decomposition of the variant without penalties (A42): one input at a time, to
# show which missing value matters most. Only key figures, no figures or ranks.
ZERLEGUNG_OHNE_STRAFWERTE = [
    Variante("ohne_strafwerte_nur_k6", fehlend_haeufigste_klasse=("k6",)),
    Variante("ohne_strafwerte_nur_k9", fehlend_haeufigste_klasse=("k9",)),
    Variante("ohne_strafwerte_nur_zustand", fehlend_haeufigste_klasse=("zustand",)),
]

# Additional calculation for the discussion (A44): an upper bound for the composite
# question (A33). Kept apart from VARIANTEN and KOMBINATIONEN, so that the sensitivity
# figures and combinations stay as in chapter 6; only key figures are computed.
ZUSATZRECHNUNGEN = [
    Variante("stahltraeger_als_verbund", stahltraeger_als_verbund=True),
]

# Combinations of several switches (A40). Unfavourable for the main finding: every
# assumption is set to the variant that lowers the ratio median NBI / median ASTRA
# (K_1 limits earlier, Taricska types, ASTRA K_1 from year built, steel 3.67,
# superstructure rating only). The second one leaves out the one-sided Taricska
# variant, which changes the NBI types only (A26).
KOMBINATIONEN = [
    Variante("kombiniert_unguenstig", k1_verschiebung_nbi=-5, k8_taricska=True,
             k1_nur_baujahr=True, stahl_quelldokument=True, zustand_nur_ueberbau=True),
    Variante("kombiniert_unguenstig_ohne_taricska", k1_verschiebung_nbi=-5,
             k1_nur_baujahr=True, stahl_quelldokument=True, zustand_nur_ueberbau=True),
]
