"""Plot step: figures of the base case and the sensitivity analysis (Phase 7).

Run from the project root after the variants and their key figures exist:
    .venv\\Scripts\\python -m src.berechnung --alle-varianten
    .venv\\Scripts\\python -m src.sensitivitaet
    .venv\\Scripts\\python -m src.plot_sensitivitaet

Writes PNG and SVG to results/sensitivitaet/abbildungen/:
    histogramm_basisfall          share of bridges per decade class of P_c,
                                  NBI and ASTRA (as Fig. 2 in Proske & Sarokhan 2026)
    histogramme_varianten         the same for every variant (as Fig. 6)
    median_normiert               median per variant relative to the base case and
                                  median NBI relative to ASTRA (as Tab. 2)
    median_tornado_nbi            the NBI medians relative to the base case as a
                                  tornado plot, one row per assumption (as Fig. 1)
    verhaeltnis_tornado           median NBI / median ASTRA per variant around the base
                                  case value as a tornado plot with 95 % intervals and
                                  the combinations (summary of Tab. 2)
    histogramme_differenz         change of the share per decade class compared with the
                                  base case, only variants with a visible change
    rangliste_stabilitaet         for each bridge: best rank over all variants and the
                                  spread of its ranks (as Fig. 5); NBI as hexbin
    rangliste_stabilitaet.csv     the numbers behind the rank figure, per data set

The PNG files are also copied to typst/bilder/sensitivitaet/ for the report.

Only aggregated figures: histograms, dot plot and hexbin. The 4 336 ASTRA bridges
are shown as single points, the 476 122 NBI bridges only as hexbin (CLAUDE.md).
"""

import shutil

import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from matplotlib import font_manager
from matplotlib.colors import LinearSegmentedColormap, LogNorm

from src.berechnung import RESULTS_DIR
from src.regression_astra import PROJECT_ROOT
from src.sensitivitaet import BESCHREIBUNG, OUTPUT_DIR
from src.varianten import BASISFALL, KOMBINATIONEN, VARIANTEN

FIGURE_DIR = OUTPUT_DIR / "abbildungen"
# Typst only reads files inside typst/, so the report gets its own copy of the figures.
REPORT_FIGURES_DIR = PROJECT_ROOT / "typst" / "bilder" / "sensitivitaet"

# Same font as the report (typst/fonts). Lucida Sans has no Unicode minus sign.
for font_file in (PROJECT_ROOT / "typst" / "fonts").glob("*.TTF"):
    font_manager.fontManager.addfont(str(font_file))
plt.rcParams.update({"font.family": "Lucida Sans", "font.size": 9, "axes.unicode_minus": False,
                     # subscripts (K$_8$) and powers of ten in the same font
                     "mathtext.fontset": "custom", "mathtext.rm": "Lucida Sans",
                     "mathtext.it": "Lucida Sans", "mathtext.default": "regular"})

# Same colours as the data review (src/datensichtung.py): categorical slots 1 and 2
# of the dataviz reference palette, checked for colour-blind separation.
NBI, ASTRA = "NBI", "ASTRA"
COLORS = {NBI: "#2a78d6", ASTRA: "#eb6834"}
INK, INK_MUTED, GRID = "#2b2b29", "#6b6a63", "#e4e3de"
# Sequential blue ramp (light -> dark) of the same palette for the hexbin counts.
BLUE_RAMP = LinearSegmentedColormap.from_list(
    "blau", ["#cde2fb", "#86b6ef", "#3987e5", "#1c5cab", "#0d366b"])

# Decade classes of P_c shown in every histogram (10^-9 to 10^-1).
CLASSES = list(range(-9, -1))
CLASS_LABELS = [f"10$^{{{c}}}$" for c in CLASSES]

# Short German labels of the variants for the figures.
LABELS = {
    "basisfall": "Basisfall",
    "zustand_nur_ueberbau": "Zustand nur Überbau (A19)",
    "stahl_367": "Stahl 3.67 (A25)",
    "k8_taricska": "K$_8$ nach Taricska (A26)",
    "teebeam_ohne_k3": "Tee Beam ohne K$_3$ (A32)",
    "k6_kuba_reihenfolge": "K$_6$ KUBA-Reihenfolge (A31)",
    "k1_nur_baujahr": "K$_1$ ASTRA nur Baujahr (A21)",
    "k1_grenzen_minus5": "K$_1$-Grenzen -5 Jahre (A39)",
    "k1_grenzen_plus5": "K$_1$-Grenzen +5 Jahre (A39)",
    "einfeld_bis_22m": "Einfeldträger bis 22 m (A37)",
    "unbekannt_als_balken": "Unbekannt als Balken (A38)",
    "unbekannt_als_plattenbalken": "Unbekannt als Plattenbalken (A38)",
    "unbekannt_als_platte": "Unbekannt als Platte (A38)",
    "mit_durchlaessen": "mit Durchlässen (A12, A36)",
    "ohne_strafwerte": "ohne Strafwerte (A42)",
    # Decomposition of A42: only in the key figures, not in the figures.
    "ohne_strafwerte_nur_k6": "ohne Strafwert K$_6$ (A42)",
    "ohne_strafwerte_nur_k9": "ohne Strafwert K$_9$ (A42)",
    "ohne_strafwerte_nur_zustand": "ohne Strafwert Zustand (A42)",
    "kombiniert_unguenstig": "Kombination ungünstig (A40)",
    "kombiniert_unguenstig_ohne_taricska": "Kombination ohne Taricska (A40)",
}


def style(ax: plt.Axes, grid_axis: str = "y") -> None:
    """Recessive grid and axes, no frame."""
    ax.grid(axis=grid_axis, color=GRID, linewidth=0.8, zorder=0)
    for side in ["top", "right", "left"]:
        ax.spines[side].set_visible(False)
    ax.spines["bottom"].set_color(INK_MUTED)
    ax.tick_params(colors=INK_MUTED, length=0)


def save(fig: plt.Figure, name: str) -> None:
    FIGURE_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(FIGURE_DIR / f"{name}.png", dpi=200)
    fig.savefig(FIGURE_DIR / f"{name}.svg")
    plt.close(fig)


def class_shares(histogram: pd.DataFrame, variant: str, data_set: str) -> np.ndarray:
    """Share of bridges in percent for each class in CLASSES (0 for empty classes)."""
    rows = histogram[(histogram["variante"] == variant) & (histogram["datensatz"] == data_set)]
    shares = rows.set_index("klasse_log10_von")["anteil"].reindex(CLASSES, fill_value=0)
    return 100 * shares.to_numpy()


def draw_histogram(ax: plt.Axes, histogram: pd.DataFrame, variant: str,
                   figures: pd.DataFrame, legend: bool) -> None:
    """Paired bars NBI and ASTRA per decade class; x is the lower class limit."""
    x = np.arange(len(CLASSES))
    width = 0.4
    for offset, data_set in [(-width / 2, NBI), (width / 2, ASTRA)]:
        bridges = figures.loc[(figures["variante"] == variant)
                              & (figures["datensatz"] == data_set), "bruecken"].iloc[0]
        ax.bar(x + offset, class_shares(histogram, variant, data_set), width=width * 0.92,
               color=COLORS[data_set], zorder=3,
               label=f"{data_set} (n = {bridges:,})".replace(",", " "))
    ax.set_xticks(x, CLASS_LABELS)
    ax.set_ylim(0, 45)
    style(ax)
    if legend:
        ax.legend(frameon=False, loc="upper left", labelcolor=INK)


def plot_base_histogram(histogram: pd.DataFrame, figures: pd.DataFrame) -> None:
    fig, ax = plt.subplots(figsize=(6.3, 3.2))
    draw_histogram(ax, histogram, BASISFALL.name, figures, legend=True)
    ax.set_xlabel("Einsturzwahrscheinlichkeit P$_c$ pro Jahr, Klasse ab (Zehnerpotenz)", color=INK)
    ax.set_ylabel("Anteil der Brücken [%]", color=INK)
    fig.tight_layout()
    save(fig, "histogramm_basisfall")


def plot_variant_histograms(histogram: pd.DataFrame, figures: pd.DataFrame) -> None:
    variants = [v.name for v in VARIANTEN if v != BASISFALL]
    columns = 3
    rows = int(np.ceil(len(variants) / columns))
    fig, axes = plt.subplots(rows, columns, figsize=(6.3, 1.75 * rows), sharex=True, sharey=True)
    for i, (ax, variant) in enumerate(zip(axes.flat, variants)):
        draw_histogram(ax, histogram, variant, figures, legend=False)
        ax.set_title(LABELS[variant], loc="left", fontsize=8, color=INK)
        ax.tick_params(axis="x", labelsize=6.5)
        ax.tick_params(axis="y", labelsize=7)
    for ax in list(axes.flat)[len(variants):]:
        ax.set_visible(False)
    # Every second class label, shown under the lowest visible panel of each column.
    for column in range(columns):
        lowest = axes[(len(variants) - 1 - column) // columns, column] if column < len(variants) else None
        for ax in axes[:, column]:
            ax.set_xticks(np.arange(len(CLASSES)),
                          [label if i % 2 == 1 else "" for i, label in enumerate(CLASS_LABELS)])
        if lowest is not None:
            lowest.xaxis.set_tick_params(labelbottom=True)
    handles = [plt.Rectangle((0, 0), 1, 1, color=COLORS[d]) for d in (NBI, ASTRA)]
    fig.legend(handles, [NBI, ASTRA], loc="lower right", bbox_to_anchor=(0.95, 0.06),
               frameon=False, labelcolor=INK)
    fig.supxlabel("Einsturzwahrscheinlichkeit P$_c$ pro Jahr, Klasse ab (Zehnerpotenz)",
                  fontsize=8, color=INK)
    fig.supylabel("Anteil der Brücken [%]", fontsize=8, color=INK)
    fig.tight_layout()
    save(fig, "histogramme_varianten")


def plot_normalised_medians(figures: pd.DataFrame) -> None:
    """Two panels with a shared variant axis: ratio to base case, ratio NBI / ASTRA."""
    order = [v.name for v in VARIANTEN]
    y = np.arange(len(order))[::-1]
    wide = figures.pivot(index="variante", columns="datensatz", values="median_zu_basisfall")
    ratio = figures.groupby("variante")["median_nbi_zu_astra"].first()
    fig, (left, right) = plt.subplots(1, 2, figsize=(6.3, 4.2), sharey=True,
                                      gridspec_kw={"width_ratios": [1, 1]})
    # NBI slightly above, ASTRA slightly below the row, so equal values stay visible.
    for data_set, shift in ((NBI, 0.15), (ASTRA, -0.15)):
        left.scatter(wide.loc[order, data_set], y + shift, s=28, color=COLORS[data_set],
                     zorder=3, label=data_set, edgecolor="white", linewidth=1)
    left.axvline(1, color=INK_MUTED, linewidth=0.8, zorder=2)
    left.set_xlabel("Median Variante / Median Basisfall", color=INK)
    left.legend(frameon=False, loc="upper right", labelcolor=INK)

    base_ratio = ratio[BASISFALL.name]
    right.scatter(ratio[order], y, s=28, color=INK, zorder=3)
    right.axvline(base_ratio, color=INK_MUTED, linewidth=0.8, zorder=2)
    right.text(base_ratio, len(order) - 0.4, f" Basisfall {base_ratio:.2f}",
               color=INK_MUTED, fontsize=7.5, va="bottom")
    for value, position in zip(ratio[order], y):
        right.text(value, position, f"  {value:.2f}", color=INK, fontsize=7, va="center")
    right.set_xlabel("Median NBI / Median ASTRA", color=INK)
    right.set_xlim(0.8, 4.2)

    left.set_yticks(y, [LABELS[name] for name in order])
    left.set_ylim(-0.7, len(order) - 0.1)
    for ax in (left, right):
        style(ax, grid_axis="x")
    fig.tight_layout()
    save(fig, "median_normiert")


def rank_spread(data_set: str) -> pd.DataFrame:
    """Best rank and spread of the ranks of each bridge over all variants.

    Rank 1 is the highest P_c. Bridges with equal P_c share their mean rank.
    The variant with culverts has other bridges and is left out.
    """
    key = data_set.lower()
    ranks = pd.DataFrame({
        variante.name: pd.read_parquet(RESULTS_DIR / f"{key}_{variante.name}.parquet",
                                       columns=["pc"])["pc"].rank(ascending=False, method="average")
        for variante in VARIANTEN if not variante.mit_durchlaessen
    })
    return pd.DataFrame({
        "datensatz": data_set,
        "rang_basisfall": ranks[BASISFALL.name],
        "hoechster_rang": ranks.min(axis=1),
        "spannweite_rang": ranks.max(axis=1) - ranks.min(axis=1),
    })


# Rows of the tornado plots: one per assumption, with the variants that belong to it.
TORNADO_ROWS = {
    "K$_1$-Grenzen -5 / +5 Jahre (A39)": ["k1_grenzen_minus5", "k1_grenzen_plus5"],
    "Brückentypen nach Taricska (A26)": ["k8_taricska"],
    "Tee Beam ohne K$_3$ (A32)": ["teebeam_ohne_k3"],
    "mit Durchlässen (A12, A36)": ["mit_durchlaessen"],
    "Stahl 3.67 statt 5.67 (A25)": ["stahl_367"],
    "Zustand nur Überbau (A19)": ["zustand_nur_ueberbau"],
    "Einfeldträger bis 22 m (A37)": ["einfeld_bis_22m"],
    "Unbekannte Typen (A38)": ["unbekannt_als_balken", "unbekannt_als_plattenbalken",
                               "unbekannt_als_platte"],
}
# Variants that only change ASTRA; they belong in the NBI / ASTRA tornado only.
# A42 also changes 572 NBI bridges (condition), but not the NBI median.
ASTRA_ONLY_ROWS = {
    "K$_1$ ASTRA nur Baujahr (A21)": ["k1_nur_baujahr"],
    "K$_6$ ASTRA KUBA-Reihenfolge (A31)": ["k6_kuba_reihenfolge"],
    "ohne Strafwerte für fehlende Angaben (A42)": ["ohne_strafwerte"],
}
# Variants without effect on the median (fewer than 120 bridges change); they are
# named in the text of the report instead of taking a row in the NBI / ASTRA tornado.
NEGLIGIBLE_ROWS = ["Einfeldträger bis 22 m (A37)", "Unbekannte Typen (A38)",
                   "K$_6$ ASTRA KUBA-Reihenfolge (A31)"]
COMBINATION_ROWS = {
    "Kombination ungünstig (A40)": ["kombiniert_unguenstig"],
    "Kombination ungünstig ohne Taricska (A40)": ["kombiniert_unguenstig_ohne_taricska"],
}


def draw_tornado(values: pd.Series, base: float, rows: dict[str, list[str]], color: str,
                 xlabel: str, ticks: list[float], name: str,
                 intervals: pd.DataFrame | None = None,
                 base_interval: tuple[float, float] | None = None,
                 combinations: dict[str, list[str]] | None = None) -> None:
    """Tornado plot as Fig. 1 in Proske & Sarokhan (2026).

    Each row is one assumption; a bar goes from the base case value to the value
    of a variant, to the left for a decrease and to the right for an increase.
    A row with two variants (e.g. -5 / +5 years) can have a bar on each side.
    The axis is logarithmic, so halving and doubling are equally long.
    Rows are sorted by their largest effect, the largest on top. Combinations of
    several assumptions follow below a thin line.
    intervals: confidence interval per variant (columns "von", "bis"), drawn as a
    whisker at the end of the bar; base_interval as a grey band around the base case.
    """
    ordered = sorted(rows.items(),
                     key=lambda item: max(abs(np.log(values[v] / base)) for v in item[1]))
    combination_items = list((combinations or {}).items())
    # Combinations at the bottom (y = 0, 1, ...), then a gap, then the single assumptions.
    positions = {label: y for y, (label, _) in enumerate(reversed(combination_items))}
    offset = len(combination_items) + (0.6 if combination_items else 0)
    positions |= {label: offset + y for y, (label, _) in enumerate(ordered)}
    all_rows = combination_items + ordered

    fig, ax = plt.subplots(figsize=(6.3, 0.36 * len(all_rows) + 1.0))
    if base_interval is not None:
        ax.axvspan(*base_interval, color=GRID, alpha=0.6, zorder=1, linewidth=0)
    for label, variants in all_rows:
        y = positions[label]
        for value in {values[variants].min(), values[variants].max()}:
            variant = values[variants].index[values[variants] == value][0]
            ax.barh(y, value - base, left=base, height=0.5, color=color, zorder=3)
            right = value >= base
            end = value
            if intervals is not None:
                low, high = intervals.loc[variant, ["von", "bis"]]
                ax.plot([low, high], [y, y], color=INK_MUTED, linewidth=1, zorder=4)
                ax.plot([low, low], [y - 0.12, y + 0.12], color=INK_MUTED, linewidth=1, zorder=4)
                ax.plot([high, high], [y - 0.12, y + 0.12], color=INK_MUTED, linewidth=1, zorder=4)
                end = high if right else low
            ax.text(end * (1.02 if right else 1 / 1.02), y, f"{value:.2f}",
                    ha="left" if right else "right", va="center", fontsize=7.5, color=INK)
    if combination_items:
        ax.axhline(len(combination_items) - 0.2, color=INK_MUTED, linewidth=0.6, zorder=2)
    ax.set_xscale("log")
    ax.set_xticks(ticks, [f"{t:g}" for t in ticks])
    ax.xaxis.set_minor_locator(matplotlib.ticker.NullLocator())
    ax.set_xlim(ticks[0], ticks[-1])
    ax.set_yticks([positions[label] for label, _ in all_rows], [label for label, _ in all_rows])
    ax.set_ylim(-0.6, max(positions.values()) + 0.6)
    ax.axvline(base, color=INK, linewidth=0.8, zorder=4)
    # Axis label and ticks on top, as in Fig. 1 of the paper.
    ax.xaxis.set_label_position("top")
    ax.xaxis.tick_top()
    ax.set_xlabel(xlabel, color=INK)
    # Direction of the change below the bars (Lucida Sans has no arrow glyphs).
    base_position = (np.log(base) - np.log(ticks[0])) / (np.log(ticks[-1]) - np.log(ticks[0]))
    for x, text in [(base_position / 2, "Verringerung"), ((1 + base_position) / 2, "Erhöhung")]:
        ax.text(x, -0.03, text, transform=ax.transAxes, ha="center", va="top",
                fontsize=8, color=INK_MUTED)
    ax.grid(axis="x", color=GRID, linewidth=0.8, zorder=0)
    for side in ["top", "right", "left", "bottom"]:
        ax.spines[side].set_visible(False)
    ax.tick_params(colors=INK_MUTED, length=0)
    fig.tight_layout()
    save(fig, name)


def plot_tornado_nbi(figures: pd.DataFrame) -> None:
    """NBI median of each variant relative to the NBI base case.

    The variants that only change ASTRA (A21 year built only, A31) are left out.
    """
    nbi = figures[figures["datensatz"] == NBI].set_index("variante")["median_zu_basisfall"]
    draw_tornado(nbi, 1.0, TORNADO_ROWS, COLORS[NBI],
                 "Median NBI Variante / Median NBI Basisfall (logarithmisch)",
                 [0.5, 0.67, 0.8, 1, 1.25, 1.5, 2], "median_tornado_nbi")


def plot_tornado_ratio(figures: pd.DataFrame) -> None:
    """Median NBI / median ASTRA of each variant around the base case value.

    Contains both data sets, so the variants that only change ASTRA are included.
    Whiskers: 95 % bootstrap interval of each variant; grey band: interval of the
    base case. Variants without effect are left out (named in the report text).
    Neutral ink colour, because the bar stands for the comparison of both data sets.
    """
    per_variant = figures.groupby("variante").first()
    ratio = per_variant["median_nbi_zu_astra"]
    intervals = per_variant[["median_nbi_zu_astra_vb_von", "median_nbi_zu_astra_vb_bis"]]
    intervals.columns = ["von", "bis"]
    rows = {label: variants for label, variants in (TORNADO_ROWS | ASTRA_ONLY_ROWS).items()
            if label not in NEGLIGIBLE_ROWS}
    base = ratio[BASISFALL.name]
    draw_tornado(ratio, base, rows, INK,
                 f"Median NBI / Median ASTRA (logarithmisch), Basisfall {base:.2f}",
                 [0.5, 0.75, 1, 1.5, 2, 3, 4], "verhaeltnis_tornado",
                 intervals=intervals,
                 base_interval=tuple(intervals.loc[BASISFALL.name, ["von", "bis"]]),
                 combinations=COMBINATION_ROWS)


def plot_difference_histograms(histogram: pd.DataFrame) -> None:
    """Change of the share per decade class compared with the base case, in percentage points.

    Only variants with a visible change (at least 0.5 percentage points in one
    class) and the combinations; the others look like the base case.
    """
    candidates = [v.name for v in VARIANTEN + KOMBINATIONEN if v != BASISFALL]
    differences = {
        name: {d: class_shares(histogram, name, d) - class_shares(histogram, BASISFALL.name, d)
               for d in (NBI, ASTRA)}
        for name in candidates
    }
    shown = [name for name in candidates
             if max(np.abs(differences[name][d]).max() for d in (NBI, ASTRA)) >= 0.5]
    columns = 3
    rows = int(np.ceil(len(shown) / columns))
    fig, axes = plt.subplots(rows, columns, figsize=(6.3, 1.35 * rows + 0.6),
                             sharex=True, sharey=True, squeeze=False)
    x = np.arange(len(CLASSES))
    width = 0.4
    for ax, name in zip(axes.flat, shown):
        for offset, data_set in [(-width / 2, NBI), (width / 2, ASTRA)]:
            ax.bar(x + offset, differences[name][data_set], width=width * 0.92,
                   color=COLORS[data_set], zorder=3)
        ax.axhline(0, color=INK_MUTED, linewidth=0.8, zorder=2)
        ax.set_title(LABELS[name], loc="left", fontsize=8, color=INK)
        ax.grid(axis="y", color=GRID, linewidth=0.8, zorder=0)
        for side in ["top", "right", "left", "bottom"]:
            ax.spines[side].set_visible(False)
        ax.tick_params(colors=INK_MUTED, length=0, labelsize=7)
    for ax in list(axes.flat)[len(shown):]:
        ax.set_visible(False)
    for column in range(columns):
        for ax in axes[:, column]:
            ax.set_xticks(x, [label if i % 2 == 1 else "" for i, label in enumerate(CLASS_LABELS)])
        lowest_row = (len(shown) - 1 - column) // columns
        if column < len(shown):
            axes[lowest_row, column].xaxis.set_tick_params(labelbottom=True)
    handles = [plt.Rectangle((0, 0), 1, 1, color=COLORS[d]) for d in (NBI, ASTRA)]
    fig.legend(handles, [NBI, ASTRA], loc="upper right", ncol=2, frameon=False, labelcolor=INK)
    fig.supxlabel("Einsturzwahrscheinlichkeit P$_c$ pro Jahr, Klasse ab (Zehnerpotenz)",
                  fontsize=8, color=INK)
    fig.supylabel("Änderung des Anteils gegenüber Basisfall [Prozentpunkte]", fontsize=8, color=INK)
    fig.tight_layout(rect=(0, 0, 1, 0.96))
    save(fig, "histogramme_differenz")


def plot_rank_stability() -> pd.DataFrame:
    astra, nbi = rank_spread(ASTRA), rank_spread(NBI)
    fig, (left, right) = plt.subplots(1, 2, figsize=(6.3, 3.0))
    left.scatter(astra["hoechster_rang"], astra["spannweite_rang"], s=4, color=COLORS[ASTRA],
                 alpha=0.6, linewidth=0, zorder=3)
    left.set_title(f"ASTRA ({len(astra):,} Brücken)".replace(",", " "),
                   loc="left", fontsize=9, color=INK)
    left.set_xlim(0, len(astra))
    hexes = right.hexbin(nbi["hoechster_rang"] / 1000, nbi["spannweite_rang"] / 1000,
                         gridsize=60, cmap=BLUE_RAMP, norm=LogNorm(), mincnt=1,
                         linewidths=0, zorder=3)
    right.set_title(f"NBI ({len(nbi):,} Brücken)".replace(",", " "),
                    loc="left", fontsize=9, color=INK)
    right.set_xlim(0, len(nbi) / 1000)
    colorbar = fig.colorbar(hexes, ax=right, pad=0.02)
    colorbar.set_label("Anzahl Brücken", color=INK)
    colorbar.outline.set_visible(False)
    colorbar.ax.tick_params(colors=INK_MUTED, length=0)
    left.set_xlabel("Höchster Rang über alle Varianten", color=INK)
    left.set_ylabel("Spannweite der Ränge", color=INK)
    right.set_xlabel("Höchster Rang über alle Varianten [Tausend]", color=INK)
    right.set_ylabel("Spannweite der Ränge [Tausend]", color=INK)
    for ax in (left, right):
        style(ax, grid_axis="both")
    fig.tight_layout()
    save(fig, "rangliste_stabilitaet")
    return pd.concat([astra, nbi], ignore_index=True)


def main() -> None:
    histogram = pd.read_csv(OUTPUT_DIR / "histogramm.csv")
    figures = pd.read_csv(OUTPUT_DIR / "kennwerte.csv")
    assert set(LABELS) == set(BESCHREIBUNG) | {BASISFALL.name}
    plot_base_histogram(histogram, figures)
    plot_variant_histograms(histogram, figures)
    plot_normalised_medians(figures)
    plot_tornado_nbi(figures)
    plot_tornado_ratio(figures)
    plot_difference_histograms(histogram)
    spreads = plot_rank_stability()

    # Rank stability in numbers: spread relative to the number of bridges, per
    # fifth of the base case ranking (1 = the 20 % with the highest P_c).
    spreads["bruecken"] = spreads.groupby("datensatz")["rang_basisfall"].transform("size")
    spreads["spannweite_relativ"] = spreads["spannweite_rang"] / spreads["bruecken"]
    spreads["fuenftel_basisfall"] = np.ceil(
        5 * spreads["rang_basisfall"] / spreads["bruecken"]).clip(1, 5).astype(int)
    summary = (spreads.groupby(["datensatz", "fuenftel_basisfall"])["spannweite_relativ"]
               .describe(percentiles=[0.5, 0.9])[["count", "mean", "50%", "90%", "max"]]
               .reset_index())
    summary.to_csv(OUTPUT_DIR / "rangliste_stabilitaet.csv", index=False)
    print(summary.to_string(index=False))
    REPORT_FIGURES_DIR.mkdir(parents=True, exist_ok=True)
    for figure in FIGURE_DIR.glob("*.png"):
        shutil.copy2(figure, REPORT_FIGURES_DIR / figure.name)
    print(f"Figures in {FIGURE_DIR.relative_to(PROJECT_ROOT)}, "
          f"copied to {REPORT_FIGURES_DIR.relative_to(PROJECT_ROOT)}")


if __name__ == "__main__":
    main()
