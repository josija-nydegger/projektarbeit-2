"""Switchable sensitivity variants. Each switch changes exactly one assumption.

All switches are off in the base case. Every switch acts in the map step only
(src/mapping.py): it changes which group a bridge belongs to, never the factor
functions themselves. The factor values stay in mappings/faktoren.csv.
"""

from dataclasses import dataclass


@dataclass(frozen=True)
class Variante:
    """One calculation variant; the name is used in the result file names."""

    name: str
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


BASISFALL = Variante("basisfall")

# One variant per assumption (Phase 7); only one switch differs from the base case.
VARIANTEN = [
    BASISFALL,
    Variante("stahl_367", stahl_quelldokument=True),
    Variante("k8_taricska", k8_taricska=True),
    Variante("k6_kuba_reihenfolge", k6_kuba_reihenfolge=True),
    Variante("teebeam_ohne_k3", teebeam_ohne_k3=True),
    Variante("k1_nur_baujahr", k1_nur_baujahr=True),
]
