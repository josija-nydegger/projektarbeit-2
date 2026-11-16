"""Plausibility check: computed collapse probabilities against observed US collapses.

Run from the project root after the base case is computed:
    .venv\\Scripts\\python -m src.berechnung
    .venv\\Scripts\\python -m src.plausibilisierung

Observed collapses come from Taricska (2014), stored with page numbers in
mappings/einstuerze_beobachtet.csv: 341 full or partial collapses in the USA from
2000 to 2012 (13 years), and the share of collapsed bridges per material.

Writes results/plausibilisierung/vergleich.csv with one row per group:
    beobachtet_pro_jahr    observed collapses per bridge and year
    berechnet_mittel       mean computed P_c of the NBI base case (= expected
                           collapses per bridge and year)
    berechnet_median       median computed P_c
    faktor_mittel          berechnet_mittel / beobachtet_pro_jahr
and the expected and observed number of collapses per year for all bridges.

The mean, not the median, is compared: the expected number of collapses is the sum
of all P_c, i.e. number of bridges x mean P_c. The check is rough: under-reporting
(not all states report) makes the observed rate too low, partial collapses and
collapses during construction make it too high, and the collapse period
(2000-2012) differs from the NBI year (2024).
"""

import pandas as pd

from src.berechnung import RESULTS_DIR
from src.regression_astra import PROJECT_ROOT
from src.varianten import BASISFALL

OUTPUT_DIR = PROJECT_ROOT / "results" / "plausibilisierung"
OBSERVED_FILE = PROJECT_ROOT / "mappings" / "einstuerze_beobachtet.csv"

# Taricska's materials -> material groups of the factor K_9 (mappings/faktoren.csv).
# Stone and wood are combined because K_9 has one group for timber and masonry.
MATERIAL_GROUPS = {"Beton": "Beton", "Stahl": "Stahl", "Mauerwerk": "Holz/Mauerwerk",
                   "Holz": "Holz/Mauerwerk"}


def observed_rates(observed: pd.DataFrame) -> pd.DataFrame:
    """Observed collapses per bridge and year per material group (Taricska, S. 38)."""
    materials = observed[observed["gruppe"].isin(MATERIAL_GROUPS)].copy()
    materials["k9_gruppe"] = materials["gruppe"].map(MATERIAL_GROUPS)
    # number of collapsed bridges = share x existing bridges, so groups can be summed
    materials["einstuerze"] = materials["einstuerze_anteil_prozent"] / 100 * materials["bruecken_bestand"]
    grouped = materials.groupby("k9_gruppe").agg(
        einstuerze=("einstuerze", "sum"), bruecken_bestand=("bruecken_bestand", "sum"),
        jahre=("jahre", "first"))
    grouped["beobachtet_pro_jahr"] = grouped["einstuerze"] / grouped["bruecken_bestand"] / grouped["jahre"]
    return grouped


def comparison(pc: pd.DataFrame, observed: pd.DataFrame) -> pd.DataFrame:
    """Observed and computed collapse rates per material group and for all bridges."""
    rates = observed_rates(observed)
    computed = pc.groupby("k9_gruppe")["pc"].agg(berechnet_mittel="mean", berechnet_median="median",
                                                 bruecken_nbi="size")
    table = rates.join(computed, how="left")

    # All bridges: 341 collapses in 13 years, related to the bridges of the NBI base
    # case (2024, without culverts) and, as a second value, to the bridges that
    # Taricska counted for the four materials.
    total = observed.set_index("gruppe").loc["Alle"]
    per_year = total["einstuerze_anzahl"] / total["jahre"]
    for name, bridges in [("Alle (Bestand NBI 2024)", len(pc)),
                          ("Alle (Bestand Taricska)", rates["bruecken_bestand"].sum())]:
        table.loc[name] = {
            "einstuerze": total["einstuerze_anzahl"], "bruecken_bestand": bridges,
            "jahre": total["jahre"], "beobachtet_pro_jahr": per_year / bridges,
            "berechnet_mittel": pc["pc"].mean(), "berechnet_median": pc["pc"].median(),
            "bruecken_nbi": len(pc),
        }
    table["faktor_mittel"] = table["berechnet_mittel"] / table["beobachtet_pro_jahr"]
    table["faktor_median"] = table["berechnet_median"] / table["beobachtet_pro_jahr"]
    table["einstuerze_pro_jahr_beobachtet"] = per_year
    table["einstuerze_pro_jahr_berechnet"] = pc["pc"].sum()
    table.loc[rates.index, ["einstuerze_pro_jahr_beobachtet", "einstuerze_pro_jahr_berechnet"]] = None
    table.index.name = "gruppe"
    return table.reset_index()


def main() -> None:
    pc = pd.read_parquet(RESULTS_DIR / f"nbi_{BASISFALL.name}.parquet", columns=["pc", "k9_gruppe"])
    observed = pd.read_csv(OBSERVED_FILE)
    table = comparison(pc, observed)
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    table.to_csv(OUTPUT_DIR / "vergleich.csv", index=False)
    pd.set_option("display.width", 200)
    print(table.to_string(index=False, float_format=lambda v: f"{v:.3g}"))
    print(f"Written to {OUTPUT_DIR.relative_to(PROJECT_ROOT)}")


if __name__ == "__main__":
    main()
