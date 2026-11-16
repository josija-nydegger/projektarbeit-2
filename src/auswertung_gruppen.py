"""Base case by group (material, bridge type, static system) and the bimodality of P_c.

Run from the project root after the base case is computed:
    .venv\\Scripts\\python -m src.berechnung
    .venv\\Scripts\\python -m src.auswertung_gruppen

Writes to results/auswertung_gruppen/:
    gruppen_baustoff.csv       key figures of P_c per material group (K_9), per data set
    gruppen_brueckentyp.csv    the same per bridge type group (K_8)
    gruppen_tragsystem.csv     the same per static system (K_3: continuous beam or not)
    gruppen_gipfel.csv         the same per peak group (K_3 and K_1 combined)
    gipfel_zusammensetzung.csv shares of unfavourable factor values per peak group
    bimodalitaet.csv           share of the variance of log10(P_c) explained by each
                               factor (eta squared), per data set
    histogramm_fein.csv        share of bridges per quarter decade of P_c, split into
                               the three peak groups (see PEAK_GROUPS)
    abbildungen/histogramm_gipfel  figure of histogramm_fein.csv (PNG and SVG); the PNG is
                               copied to typst/bilder/auswertung/ for the report

Group key figures: number and share of bridges, median, mean and geometric mean of
P_c, share with P_c >= 1e-3, and the ratio NBI / ASTRA of the medians within the
same group. Bridges without a group (e.g. ASTRA material unknown, A08) form their
own group "ohne Angabe", because they received the default factor.

Bimodality: the histogram of log10(P_c) has two or more peaks. A factor that takes
very different values causes such peaks if it splits the bridges into groups with
clearly different P_c. Eta squared measures this: the share of the variance of
log10(P_c) that lies between the groups of one factor (1 - variance within / total
variance). The two factors with the largest jumps are K_3 (0.014 or 1, almost two
decades) and K_1 (0.5 to 9, about one decade); the peak groups combine them.
"""

import shutil
import sys

import numpy as np
import pandas as pd

from src.berechnung import RESULTS_DIR
from src.faktorvergleich import DATA_SETS, geometric_mean
from src.plot_sensitivitaet import COLORS, INK_MUTED, plt, style
from src.regression_astra import PROJECT_ROOT
from src.sensitivitaet import HIGH_PC
from src.varianten import BASISFALL

OUTPUT_DIR = PROJECT_ROOT / "results" / "auswertung_gruppen"
FIGURE_DIR = OUTPUT_DIR / "abbildungen"
REPORT_FIGURES_DIR = PROJECT_ROOT / "typst" / "bilder" / "auswertung"

COLUMNS = ["pc", "k1", "k3", "k6", "k8", "k9", "k9_gruppe", "k8_gruppe"]
# Peak groups, from low to high P_c. K_1 >= 6 means standard or construction year
# before 1973 (or unknown, A02), see mappings/klassengrenzen.csv.
PEAK_GROUPS = [
    "Durchlaufträger (K_3 = 0.014)",
    "übrige, K_1 ≤ 4 (ab 1973)",
    "übrige, K_1 ≥ 6 (vor 1973)",
]
NO_GROUP = "ohne Angabe"
# Factors with few values, checked as cause of the two peaks.
DISCRETE_FACTORS = ["k1", "k3", "k6", "k8", "k9"]
# Quarter decades from 10^-8 to 10^-1 for the fine histogram.
FINE_BINS = np.arange(-8, -0.99, 0.25)


def load_base_case() -> dict[str, pd.DataFrame]:
    """Base case per data set with the static system as a readable group.

    K_3 is only defined for beams (A04); undefined counts as 1 as in the product.
    """
    results = {}
    for key, label in DATA_SETS.items():
        table = pd.read_parquet(RESULTS_DIR / f"{key}_{BASISFALL.name}.parquet", columns=COLUMNS)
        table["k3"] = table["k3"].fillna(1)
        table["tragsystem_k3"] = np.where(table["k3"] < 1, "Durchlaufträger (0.014)",
                                          "Einfeldträger oder kein Balken (1)")
        table["gipfelgruppe"] = np.select(
            [table["k3"] < 1, table["k1"] <= 4], PEAK_GROUPS[:2], PEAK_GROUPS[2])
        results[label] = table
    return results


def group_figures(results: dict[str, pd.DataFrame], column: str) -> pd.DataFrame:
    """Key figures of P_c per group of one column, per data set, with the ratio of medians."""
    parts = []
    for label, table in results.items():
        groups = table[column].astype("string").fillna(NO_GROUP)
        figures = table.groupby(groups, observed=True)["pc"].agg(
            bruecken="size",
            median="median",
            mittel="mean",
            geo_mittel=geometric_mean,
            anteil_ab_1e_3=lambda pc: (pc >= HIGH_PC).mean(),
        )
        figures["anteil_bruecken"] = figures["bruecken"] / len(table)
        parts.append(figures.add_suffix(f"_{label}"))
    table = pd.concat(parts, axis=1)
    table.index.name = "gruppe"
    table["median_nbi_zu_astra"] = table["median_NBI"] / table["median_ASTRA"]
    return table.reset_index()


def eta_squared(log_pc: pd.Series, groups: pd.Series) -> float:
    """Share of the variance of log_pc that lies between the groups."""
    within = log_pc.groupby(groups).transform("mean")
    return 1 - ((log_pc - within) ** 2).sum() / ((log_pc - log_pc.mean()) ** 2).sum()


def bimodality(results: dict[str, pd.DataFrame]) -> pd.DataFrame:
    """Eta squared of each discrete factor, per data set."""
    rows = []
    for label, table in results.items():
        log_pc = np.log10(table["pc"])
        for factor in DISCRETE_FACTORS + ["gipfelgruppe"]:
            rows.append({"datensatz": label, "faktor": factor,
                         "eta_quadrat": eta_squared(log_pc, table[factor])})
    return pd.DataFrame(rows)


def fine_histogram(results: dict[str, pd.DataFrame]) -> pd.DataFrame:
    """Share of all bridges per quarter decade, split into the peak groups."""
    parts = []
    for label, table in results.items():
        classes = pd.cut(np.log10(table["pc"]), FINE_BINS, right=False)
        shares = pd.crosstab(classes, table["gipfelgruppe"], dropna=False) / len(table)
        shares = shares.reindex(index=classes.cat.categories, columns=PEAK_GROUPS, fill_value=0)
        parts.append(pd.DataFrame({
            "datensatz": label,
            "klasse_log10_von": FINE_BINS[:-1],
            **{group: shares[group].to_numpy() for group in shares.columns},
        }))
    return pd.concat(parts, ignore_index=True)


def peak_group_composition(results: dict[str, pd.DataFrame]) -> pd.DataFrame:
    """Shares of unfavourable factor values within each peak group, per data set.

    Explains why the groups differ between NBI and ASTRA, e.g. why old bridges
    are worse in the NBI: K_1 = 9 means before 1967, K_9 > 1 steel, timber, masonry,
    other or unknown material, K_8 = 0.5 slab, T-beam or frame.
    """
    rows = []
    for label, table in results.items():
        for group, part in table.groupby("gipfelgruppe"):
            rows.append({
                "datensatz": label, "gruppe": group, "bruecken": len(part),
                "anteil_k1_9": (part["k1"] == 9).mean(),
                "anteil_k9_ueber_1": (part["k9"] > 1).mean(),
                "anteil_stahl": (part["k9_gruppe"] == "Stahl").mean(),
                "anteil_k8_0_5": (part["k8"] == 0.5).mean(),
            })
    return pd.DataFrame(rows)


def plot_fine_histogram(histogram: pd.DataFrame) -> None:
    """Stacked quarter-decade histogram per data set, one shade per peak group."""
    fig, axes = plt.subplots(1, 2, figsize=(16 / 2.54, 7 / 2.54), sharey=True)
    shades = [0.3, 0.6, 1.0]  # light to full colour of the data set
    for ax, label in zip(axes, DATA_SETS.values()):
        rows = histogram[histogram["datensatz"] == label]
        x = rows["klasse_log10_von"].to_numpy() + 0.125
        bottom = np.zeros(len(rows))
        for group, alpha in zip(PEAK_GROUPS, shades):
            heights = 100 * rows[group].to_numpy()
            ax.bar(x, heights, width=0.23, bottom=bottom, color=COLORS[label], alpha=alpha,
                   zorder=3, label=group.replace("K_3", "K$_3$").replace("K_1", "K$_1$"))
            bottom += heights
        ax.set_xticks(range(-8, 0))
        ax.set_xticklabels([f"10$^{{{c}}}$" for c in range(-8, 0)])
        ax.set_xlim(-7.5, -1)
        ax.set_title(label, color=INK_MUTED, fontsize=9)
        ax.set_xlabel("Einsturzwahrscheinlichkeit pro Jahr", color=INK_MUTED)
        style(ax)
        ax.legend(frameon=False, fontsize=7, loc="upper left", bbox_to_anchor=(0, -0.28), ncol=1)
    axes[0].set_ylabel("Anteil der Brücken in %", color=INK_MUTED)
    fig.tight_layout()
    FIGURE_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(FIGURE_DIR / "histogramm_gipfel.png", dpi=200, bbox_inches="tight")
    fig.savefig(FIGURE_DIR / "histogramm_gipfel.svg", bbox_inches="tight")
    plt.close(fig)
    REPORT_FIGURES_DIR.mkdir(parents=True, exist_ok=True)
    shutil.copy(FIGURE_DIR / "histogramm_gipfel.png", REPORT_FIGURES_DIR / "histogramm_gipfel.png")


def main() -> None:
    results = load_base_case()
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    outputs = {
        "gruppen_baustoff": group_figures(results, "k9_gruppe"),
        "gruppen_brueckentyp": group_figures(results, "k8_gruppe"),
        "gruppen_tragsystem": group_figures(results, "tragsystem_k3"),
        "gruppen_gipfel": group_figures(results, "gipfelgruppe"),
        "gipfel_zusammensetzung": peak_group_composition(results),
        "bimodalitaet": bimodality(results),
        "histogramm_fein": fine_histogram(results),
    }
    for name, table in outputs.items():
        table.to_csv(OUTPUT_DIR / f"{name}.csv", index=False)
    plot_fine_histogram(outputs["histogramm_fein"])

    # group names contain ≤ and ≥, which the Windows console cannot print by default
    sys.stdout.reconfigure(encoding="utf-8")
    pd.set_option("display.width", 200)
    for name in ["gruppen_gipfel", "bimodalitaet"]:
        print(name)
        print(outputs[name].round(6).to_string(index=False))
    print(f"Written to {OUTPUT_DIR.relative_to(PROJECT_ROOT)}")


if __name__ == "__main__":
    main()
