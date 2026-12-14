"""Figures for the presentation (16.12.2026): slide versions of the report figures.

Run from the project root after the report results exist:
    .venv/bin/python -m src.plot_praesentation

The figures only read the tables in results/ (no new computation), so every number
on the slides is the same as in the report. Compared with the report figures they
use a larger font (readable from the back of the room), fewer categories and the
size of the area they fill on the slide, so they are inserted at 1:1 scale.

Writes PNG (for PowerPoint) and SVG to results/praesentation/:
    baujahr               share of bridges per decade of construction
    baustoff, tragsystem  share of bridges per material and per structural system
    zustand               share of bridges per condition class
    histogramm_basisfall  share of bridges per decade class of P_c (two steps: plain,
                          and with the classes from 10^-3 highlighted)
    faktorbeitrag         ratio NBI / ASTRA of the geometric mean of each factor
    baustoff_median       median P_c per material, NBI next to ASTRA
    robustheit            ratio NBI / ASTRA of the share from 10^-3 and of the median
                          for every variant of the sensitivity analysis
    plausibilisierung     calculated mean P_c next to observed US collapses (Taricska)
    beispiel_bruecken.csv the two example bridges of the method slide (all factors)
"""

import numpy as np
import pandas as pd
from matplotlib.ticker import NullLocator

from src.nbi_load import PROJECT_ROOT
from src.plot_style import ASTRA, COLORS, GRID, INK, INK_MUTED, NBI, plt, save_figure
from src.varianten import BASISFALL, KOMBINATIONEN, VARIANTEN

RESULTS = PROJECT_ROOT / "results"
OUTPUT_DIR = RESULTS / "praesentation"

# Slide font size: the BFH guide asks for at least 20 pt on slides; chart labels
# are slightly smaller but still readable at 1:1 scale.
plt.rcParams.update({"font.size": 16, "axes.titlesize": 16, "legend.fontsize": 16})

# Width of the content area of the BFH template in inches (layout "Text/Bild").
FULL_WIDTH = 12.3
HALF_WIDTH = 6.0

LABEL_NBI = "USA (NBI)"
LABEL_ASTRA = "Schweiz (ASTRA)"


def sci(value: float, digits: int = 1) -> str:
    """Number in the form 8.5·10^-5 (mathtext, same font as the axes)."""
    exponent = int(np.floor(np.log10(value)))
    mantissa = value / 10 ** exponent
    return f"{mantissa:.{digits}f}$\\cdot$10$^{{{exponent}}}$"


def clean_axes(ax: plt.Axes, grid_axis: str = "y") -> None:
    """Light grid, no frame, muted ticks (as src/plot_style.style, larger font)."""
    ax.grid(axis=grid_axis, color=GRID, linewidth=1, zorder=0)
    for side in ["top", "right", "left", "bottom"]:
        ax.spines[side].set_visible(False)
    ax.spines["bottom" if grid_axis == "y" else "left"].set_visible(True)
    ax.spines["bottom" if grid_axis == "y" else "left"].set_color(INK_MUTED)
    ax.tick_params(colors=INK, length=0)


def save(fig: plt.Figure, name: str) -> None:
    """PNG and SVG in results/praesentation/ (not copied into the report)."""
    save_figure(fig, OUTPUT_DIR / name)


def read_distribution(name: str) -> pd.DataFrame:
    """Distribution table of the data review (share in percent per class)."""
    return pd.read_csv(RESULTS / "datensichtung" / f"verteilung_{name}.csv")


def grouped_bars(ax: plt.Axes, labels: list[str], nbi: np.ndarray, astra: np.ndarray,
                 value_labels: bool = True) -> None:
    """Vertical bars NBI | ASTRA per class, with the share in percent above each bar."""
    x = np.arange(len(labels))
    width = 0.4
    for offset, values, data_set, label in [(-width / 2, nbi, NBI, LABEL_NBI),
                                            (width / 2, astra, ASTRA, LABEL_ASTRA)]:
        bars = ax.bar(x + offset, values, width, color=COLORS[data_set], label=label, zorder=3)
        if value_labels:
            for bar, value in zip(bars, values):
                if value >= 1:
                    ax.text(bar.get_x() + bar.get_width() / 2, value + 0.8, f"{value:.0f}",
                            ha="center", va="bottom", fontsize=13, color=INK)
    ax.set_xticks(x, labels)


def plot_year_built() -> None:
    """Share of bridges per decade of construction."""
    table = read_distribution("baujahr")
    table = table[table["baujahr_klasse"] != "keine Angabe"]
    labels = [c.replace("er", "") if c.endswith("er") else c for c in table["baujahr_klasse"]]
    labels = ["<1900" if c == "vor 1900" else c for c in labels]
    fig, ax = plt.subplots(figsize=(FULL_WIDTH, 4.6))
    grouped_bars(ax, labels, table["anteil_prozent_NBI"].to_numpy(),
                 table["anteil_prozent_ASTRA"].to_numpy(), value_labels=False)
    ax.set_ylabel("Anteil der Brücken [%]", color=INK)
    ax.set_xlabel("Baujahrzehnt", color=INK)
    ax.legend(frameon=False, loc="upper left")
    clean_axes(ax)
    fig.tight_layout()
    save(fig, "baujahr")


def horizontal_bars(table: pd.DataFrame, category: str, labels: dict[str, str], name: str) -> None:
    """Horizontal bars NBI | ASTRA per category, share in percent at the end of each bar."""
    table = table.set_index(category).loc[list(labels)]
    y = np.arange(len(table))[::-1]
    height = 0.38
    fig, ax = plt.subplots(figsize=(HALF_WIDTH, 0.75 * len(table) + 1.2))
    for offset, data_set, label in [(height / 2, NBI, LABEL_NBI), (-height / 2, ASTRA, LABEL_ASTRA)]:
        values = table[f"anteil_prozent_{data_set}"].to_numpy()
        ax.barh(y + offset, values, height, color=COLORS[data_set], label=label, zorder=3)
        for position, value in zip(y + offset, values):
            ax.text(value + 1, position, f"{value:.0f} %" if value >= 0.5 else "0 %",
                    va="center", fontsize=13, color=INK)
    ax.set_yticks(y, list(labels.values()))
    ax.set_xlim(0, 100)
    ax.set_xticks([0, 25, 50, 75, 100])
    ax.set_xlabel("Anteil der Brücken [%]", color=INK)
    ax.legend(frameon=False, loc="lower center", bbox_to_anchor=(0.4, 1.0), ncol=2, fontsize=14)
    clean_axes(ax, grid_axis="x")
    fig.tight_layout()
    save(fig, name)


def plot_material() -> None:
    """Share of bridges per material (KUBA groups, K_9)."""
    horizontal_bars(read_distribution("baustoff"), "baustoff",
                    {"Beton": "Beton", "Stahl": "Stahl", "Holz/Mauerwerk": "Holz/Mauerwerk",
                     "keine Angabe": "keine Angabe"}, "baustoff")


def plot_system() -> None:
    """Share of bridges per structural system (K_3, only beams)."""
    horizontal_bars(read_distribution("tragsystem"), "tragsystem",
                    {"Durchlaufträger (0.014)": "Durchlaufträger",
                     "Einfeld-/Gerberträger (1)": "Einfeldträger",
                     "kein Balken (1)": "kein Balken"}, "tragsystem")


def plot_condition() -> None:
    """Share of bridges per condition class (NBI ratings converted, A18)."""
    table = read_distribution("zustand")
    labels = ["1", "2", "3", "4", "5", "unbekannt"]
    fig, ax = plt.subplots(figsize=(FULL_WIDTH, 4.4))
    grouped_bars(ax, labels, table["anteil_prozent_NBI"].to_numpy(),
                 table["anteil_prozent_ASTRA"].to_numpy())
    ax.set_ylabel("Anteil der Brücken [%]", color=INK)
    ax.set_xlabel("Zustandsklasse (ASTRA, 1 = beste Klasse)", color=INK)
    ax.set_ylim(0, 85)
    ax.legend(frameon=False, loc="upper right")
    clean_axes(ax)
    fig.tight_layout()
    save(fig, "zustand")


def plot_histogram() -> None:
    """Share of bridges per decade class of P_c in the base case, in two steps.

    Step 1 shows only the bars, step 2 adds the highlighted classes from 10^-3 with
    the share of each data set (key message of the results slide).
    """
    histogram = pd.read_csv(RESULTS / "sensitivitaet" / "histogramm.csv")
    figures = pd.read_csv(RESULTS / "sensitivitaet" / "kennwerte.csv")
    classes = list(range(-9, -1))
    shares = {}
    for data_set in [NBI, ASTRA]:
        rows = histogram[(histogram["variante"] == BASISFALL.name) & (histogram["datensatz"] == data_set)]
        shares[data_set] = 100 * rows.set_index("klasse_log10_von")["anteil"].reindex(classes, fill_value=0)
    high = (figures[figures["variante"] == BASISFALL.name].set_index("datensatz")["anteil_ab_1e-3"] * 100)
    labels = [f"10$^{{{c}}}$" for c in classes]
    for step in [1, 2]:
        fig, ax = plt.subplots(figsize=(FULL_WIDTH, 4.7))
        if step == 2:
            start = classes.index(-3) - 0.5
            ax.axvspan(start, len(classes) - 0.5, color="#fac300", alpha=0.22, zorder=1, linewidth=0)
            ax.text(start + 0.1, 41, f"ab 10$^{{-3}}$ pro Jahr:\n{LABEL_NBI}  {high[NBI]:.1f} %\n"
                    f"{LABEL_ASTRA}  {high[ASTRA]:.1f} %", va="top", fontsize=16, color=INK)
        grouped_bars(ax, labels, shares[NBI].to_numpy(), shares[ASTRA].to_numpy())
        ax.set_ylim(0, 42)
        ax.set_ylabel("Anteil der Brücken [%]", color=INK)
        ax.set_xlabel("Einsturzwahrscheinlichkeit P$_c$ pro Jahr (Klasse ab)", color=INK)
        ax.legend(frameon=False, loc="upper left")
        clean_axes(ax)
        fig.tight_layout()
        save(fig, f"histogramm_basisfall_{step}")


def plot_factor_contribution() -> None:
    """Ratio NBI / ASTRA of the geometric mean of each factor (report table faktorbeitrag).

    The product of all ratios equals the ratio of the geometric means of P_c, so the
    bars show which factor makes the US bridges higher (> 1) or lower (< 1).
    """
    factors = pd.read_csv(RESULTS / "faktorvergleich" / "faktoren.csv").set_index("faktor")
    ratio = factors["geo_mittel_nbi_zu_astra"]
    rows = [("k3", "Tragsystem (K$_3$)"), ("k9", "Baustoff (K$_9$)"), ("k8", "Brückentyp (K$_8$)"),
            ("k7", "Spannweite (K$_7$)"), ("k6", "Überführung (K$_6$)"),
            ("pf_k4", "Zustand und Alter"), ("k1", "menschliche Fehler (K$_1$)")]
    fig, ax = plt.subplots(figsize=(FULL_WIDTH, 4.6))
    y = np.arange(len(rows))[::-1]
    for position, (factor, _) in zip(y, rows):
        value = ratio[factor]
        color = COLORS[NBI] if value >= 1 else COLORS[ASTRA]
        ax.barh(position, value - 1, left=1, height=0.6, color=color, zorder=3)
        ax.text(value * (1.03 if value >= 1 else 1 / 1.03), position, f"{value:.2f}",
                ha="left" if value >= 1 else "right", va="center", fontsize=15, color=INK)
    ax.axvline(1, color=INK, linewidth=1.2, zorder=4)
    ax.set_xscale("log")
    ticks = [0.67, 0.8, 1, 1.25, 1.5, 2]
    ax.set_xticks(ticks, [f"{t:g}" for t in ticks])
    ax.xaxis.set_minor_locator(NullLocator())
    ax.set_xlim(0.62, 2.3)
    ax.set_yticks(y, [label for _, label in rows])
    ax.set_xlabel(f"Faktor USA / Schweiz (geometrisches Mittel), zusammen "
                  f"{ratio['pc']:.2f}", color=INK)
    ax.text(0.98, 1.0, "USA ungünstiger", transform=ax.transAxes, ha="right", va="bottom",
            color=COLORS[NBI], fontsize=15)
    ax.text(0.02, 1.0, "Schweiz ungünstiger", transform=ax.transAxes, ha="left", va="bottom",
            color=COLORS[ASTRA], fontsize=15)
    clean_axes(ax, grid_axis="x")
    ax.spines["left"].set_visible(False)
    fig.tight_layout()
    save(fig, "faktorbeitrag")


def plot_material_median() -> None:
    """Median P_c per material, NBI next to ASTRA, with the number of bridges."""
    groups = pd.read_csv(RESULTS / "auswertung_gruppen" / "gruppen_baustoff.csv").set_index("gruppe")
    order = ["Beton", "Stahl", "Holz/Mauerwerk"]
    figures = pd.read_csv(RESULTS / "faktorvergleich" / "kennwerte_pc.csv").set_index("kennwert")
    fig, ax = plt.subplots(figsize=(FULL_WIDTH, 4.7))
    x = np.arange(len(order) + 1)
    width = 0.38
    for offset, data_set, label in [(-width / 2, NBI, LABEL_NBI), (width / 2, ASTRA, LABEL_ASTRA)]:
        values = [groups.loc[g, f"median_{data_set}"] for g in order] + [figures.loc["median", data_set]]
        counts = [groups.loc[g, f"bruecken_{data_set}"] for g in order] + [figures.loc["bruecken", data_set]]
        ax.bar(x + offset, values, width, color=COLORS[data_set], label=label, zorder=3)
        for position, value, count in zip(x + offset, values, counts):
            ax.text(position, value * 1.15, f"{sci(value)}\nn = {count:,.0f}".replace(",", " "),
                    ha="center", va="bottom", fontsize=12, color=INK)
    ax.set_yscale("log")
    ax.set_ylim(1e-5, 3e-1)
    ax.yaxis.set_minor_locator(NullLocator())
    ax.set_yticks([1e-5, 1e-4, 1e-3, 1e-2], ["10$^{-5}$", "10$^{-4}$", "10$^{-3}$", "10$^{-2}$"])
    ax.set_xticks(x, order + ["alle Brücken"])
    ax.axvline(len(order) - 0.5, color=GRID, linewidth=1.5)
    ax.set_ylabel("Median P$_c$ pro Jahr", color=INK)
    ax.legend(frameon=False, loc="upper right", ncol=2)
    clean_axes(ax)
    fig.tight_layout()
    save(fig, "baustoff_median")


def plot_robustness() -> None:
    """Ratio NBI / ASTRA in every variant: share from 10^-3 and median.

    One dot per variant of the sensitivity analysis (14 single variants, two
    combinations as open circles). The share stays above 1 in all of them, the
    median ratio moves around 1 (report chapter 6).
    """
    figures = pd.read_csv(RESULTS / "sensitivitaet" / "kennwerte.csv")
    per_variant = figures.groupby("variante").first()
    single = [v.name for v in VARIANTEN if v.name != BASISFALL.name]
    combined = [v.name for v in KOMBINATIONEN]
    rows = [("anteil_nbi_zu_astra", "Anteil ab 10$^{-3}$"), ("median_nbi_zu_astra", "Median")]
    fig, ax = plt.subplots(figsize=(FULL_WIDTH, 3.6))
    ax.axvspan(0.5, 1, color=COLORS[ASTRA], alpha=0.08, zorder=0, linewidth=0)
    ax.axvspan(1, 7, color=COLORS[NBI], alpha=0.08, zorder=0, linewidth=0)
    for y, (column, _) in zip([1, 0], rows):
        values = per_variant[column]
        ax.scatter(values[single], np.full(len(single), y), s=110, color=INK_MUTED,
                   alpha=0.75, zorder=3, edgecolor="white", linewidth=0.8)
        ax.scatter(values[combined], np.full(len(combined), y), s=110, facecolor="white",
                   edgecolor=INK, linewidth=1.8, zorder=3)
        base = values[BASISFALL.name]
        ax.scatter([base], [y], s=260, marker="D", color="#fac300", edgecolor=INK, zorder=4)
        low, high = values[single + combined].min(), values[single + combined].max()
        ax.text(high * 1.08, y, f"{low:.2f} bis {high:.2f}", va="center", fontsize=15, color=INK)
    ax.axvline(1, color=INK, linewidth=1.2, zorder=2)
    ax.set_xscale("log")
    ticks = [0.5, 0.75, 1, 1.5, 2, 3, 5]
    ax.set_xticks(ticks, [f"{t:g}" for t in ticks])
    ax.xaxis.set_minor_locator(NullLocator())
    ax.set_xlim(0.5, 9)
    ax.set_ylim(-0.6, 1.9)
    ax.set_yticks([1, 0], [label for _, label in rows])
    ax.set_xlabel("Verhältnis USA / Schweiz", color=INK)
    ax.text(0.98, 0.97, "USA höher", transform=ax.transAxes, ha="right", va="top",
            color=COLORS[NBI], fontsize=15)
    ax.text(0.02, 0.97, "Schweiz höher", transform=ax.transAxes, ha="left", va="top",
            color=COLORS[ASTRA], fontsize=15)
    clean_axes(ax, grid_axis="x")
    ax.spines["left"].set_visible(False)
    # Legend of the three marker kinds.
    handles = [plt.Line2D([], [], marker="D", linestyle="", markersize=12, color="#fac300",
                          markeredgecolor=INK, label="Basisfall"),
               plt.Line2D([], [], marker="o", linestyle="", markersize=10, color=INK_MUTED,
                          label=f"{len(single)} Einzelvarianten"),
               plt.Line2D([], [], marker="o", linestyle="", markersize=10, markerfacecolor="white",
                          markeredgecolor=INK, markeredgewidth=1.8, label="2 ungünstige Kombinationen")]
    ax.legend(handles=handles, frameon=False, loc="upper center", bbox_to_anchor=(0.5, -0.32),
              ncol=3, fontsize=14)
    fig.tight_layout()
    save(fig, "robustheit")


def plot_plausibility() -> None:
    """Calculated mean P_c of the NBI next to the observed US collapse rate.

    Observed rates from Taricska (2014), mappings/einstuerze_beobachtet.csv; the line
    "alle" has two reference stocks (Taricska and NBI 2024): the bar shows the observed
    rate for the Taricska stock, the label the factor for both stocks.
    """
    table = pd.read_csv(RESULTS / "plausibilisierung" / "vergleich.csv").set_index("gruppe")
    groups = ["Beton", "Stahl", "Holz/Mauerwerk"]
    all_rows = ["Alle (Bestand Taricska)", "Alle (Bestand NBI 2024)"]
    calculated = [table.loc[g, "berechnet_mittel"] for g in groups] + [table.loc[all_rows[0], "berechnet_mittel"]]
    observed = [table.loc[g, "beobachtet_pro_jahr"] for g in groups] + [table.loc[all_rows[0], "beobachtet_pro_jahr"]]
    factor_labels = [f"{table.loc[g, 'faktor_mittel']:.0f}×" for g in groups]
    factor_labels.append(f"{table.loc[all_rows[0], 'faktor_mittel']:.0f}–"
                         f"{table.loc[all_rows[1], 'faktor_mittel']:.0f}×")
    fig, ax = plt.subplots(figsize=(FULL_WIDTH, 4.7))
    x = np.arange(len(calculated))
    width = 0.38
    ax.bar(x - width / 2, calculated, width, color=COLORS[NBI], label="berechnet (Mittelwert)", zorder=3)
    ax.bar(x + width / 2, observed, width, color=INK_MUTED, label="beobachtet 2000–2012 (Taricska)",
           zorder=3)
    for position, top, label in zip(x, calculated, factor_labels):
        ax.text(position, top * 1.6, label, ha="center", va="bottom", fontsize=18,
                color=INK)
    ax.set_yscale("log")
    ax.set_ylim(1e-5, 1e-1)
    ax.yaxis.set_minor_locator(NullLocator())
    ax.set_yticks([1e-5, 1e-4, 1e-3, 1e-2], ["10$^{-5}$", "10$^{-4}$", "10$^{-3}$", "10$^{-2}$"])
    ax.set_xticks(x, groups + ["alle Brücken"])
    ax.set_ylabel("Einstürze pro Brücke und Jahr", color=INK)
    ax.legend(frameon=False, loc="upper left")
    clean_axes(ax)
    fig.tight_layout()
    save(fig, "plausibilisierung")


def export_example_bridges() -> None:
    """Two real bridges for the worked example of the method.

    ASTRA: concrete continuous beam over a road, built 1994 (design code 1989),
    condition class 2. NBI: steel simple-span beam over water, built 1958,
    condition class 3. Selected by these features (first match, sorted by id), so
    the example is reproducible; the factors are those of the base case.
    """
    columns = ["baujahr", "normjahr", "zustandsklasse", "tragsystem", "k6_gruppe", "k8_gruppe",
               "k9_gruppe", "spannweite_m", "h1", "h2", "pf_k4", "k1", "k3", "k6", "k7", "k8",
               "k9", "pc"]
    astra = pd.read_parquet(RESULTS / "pc" / "astra_basisfall.parquet")
    nbi = pd.read_parquet(RESULTS / "pc" / "nbi_basisfall.parquet")
    astra = astra[(astra["k9_gruppe"] == "Beton") & (astra["tragsystem"] == "Durchlaufträger")
                  & (astra["k6_gruppe"] == "Verkehr") & (astra["zustandsklasse"] == 2)
                  & (astra["baujahr"] == 1994) & (astra["normjahr"] == 1989)]
    nbi = nbi[(nbi["k9_gruppe"] == "Stahl") & (nbi["tragsystem"] == "Einfeldträger")
              & (nbi["k6_gruppe"] == "Wasser") & (nbi["zustandsklasse"] == 3)
              & (nbi["baujahr"] == 1958) & nbi["spannweite_m"].between(20, 30)]
    example = pd.concat([
        astra.sort_values("objekt_id").head(1)[columns].assign(datensatz=ASTRA),
        nbi.sort_values("zeile").head(1)[columns].assign(datensatz=NBI)])
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    example.to_csv(OUTPUT_DIR / "beispiel_bruecken.csv", index=False)


def plot_penalties() -> None:
    """Backup slide: missing data per feature and the effect of the penalty values.

    Left: share of bridges without a usable entry (only features with a penalty value,
    A03, A05, A08). Right: median ratio USA / Switzerland in the base case and in the
    variants without penalty values, with the 95 % confidence interval (report 6.x,
    tab:zerlegung-strafwerte). Missing entries concern almost only ASTRA, so dropping the
    penalty values lowers the Swiss values and raises the ratio.
    """
    missing = pd.read_csv(RESULTS / "datensichtung" / "fehlende_werte.csv")
    # Only the cases that receive a penalty value (not the notes such as "vor 1800").
    cases = {"Überführung": ["keine Funktion „Überquert“", "leer"],
             "Baustoff": ["leer"],
             "Zustand": ["leer", "Klasse 9 oder 91", "LOWEST_RATING N oder leer"]}
    shares = {data_set: [missing[(missing.datensatz == data_set) & (missing.merkmal == feature)
                                 & missing.fall.isin(kinds)].anteil_prozent.sum()
                         for feature, kinds in cases.items()]
              for data_set in [NBI, ASTRA]}

    figures = pd.read_csv(RESULTS / "sensitivitaet" / "kennwerte.csv")
    per_variant = figures[figures.datensatz == ASTRA].set_index("variante")
    variants = {"basisfall": "Basisfall",
                "ohne_strafwerte_nur_zustand": "ohne Strafwert Zustand",
                "ohne_strafwerte_nur_k9": "ohne Strafwert Baustoff",
                "ohne_strafwerte_nur_k6": "ohne Strafwert Überführung",
                "ohne_strafwerte": "ohne alle drei"}

    fig, (left, right) = plt.subplots(1, 2, figsize=(FULL_WIDTH, 4.3),
                                      gridspec_kw={"width_ratios": [1, 1.25]})
    y = np.arange(len(cases))[::-1]
    height = 0.38
    for offset, data_set, label in [(height / 2, NBI, LABEL_NBI), (-height / 2, ASTRA, LABEL_ASTRA)]:
        values = np.array(shares[data_set])
        left.barh(y + offset, values, height, color=COLORS[data_set], label=label, zorder=3)
        for position, value in zip(y + offset, values):
            left.text(value + 1.5, position, f"{value:.1f} %", va="center", fontsize=13, color=INK)
    left.set_yticks(y, list(cases))
    left.set_xlim(0, 100)
    left.set_xticks([0, 25, 50, 75, 100])
    left.set_xlabel("Brücken ohne Angabe [%]", color=INK)
    left.set_title("Fehlende Angaben", color=INK, loc="left", pad=34)
    left.legend(frameon=False, loc="lower center", bbox_to_anchor=(0.4, 1.0), ncol=2, fontsize=14)
    clean_axes(left, grid_axis="x")

    y = np.arange(len(variants))[::-1]
    table = per_variant.loc[list(variants)]
    ratio = table.median_nbi_zu_astra.to_numpy()
    error = [ratio - table.median_nbi_zu_astra_vb_von.to_numpy(),
             table.median_nbi_zu_astra_vb_bis.to_numpy() - ratio]
    colors = ["#fac300"] + [INK_MUTED] * (len(variants) - 1)
    right.barh(y, ratio, 0.55, color=colors, zorder=3)
    right.errorbar(ratio, y, xerr=error, fmt="none", ecolor=INK, elinewidth=1.2, capsize=4, zorder=4)
    for position, value, high in zip(y, ratio, table.median_nbi_zu_astra_vb_bis):
        right.text(high + 0.08, position, f"{value:.2f}", va="center", fontsize=13, color=INK)
    right.axvline(1, color=INK, linewidth=1.2, zorder=2)
    right.set_yticks(y, list(variants.values()))
    right.set_xlim(0, 4.6)
    right.set_xlabel("Median USA / Schweiz", color=INK)
    right.set_title("Wirkung der Strafwerte (Strich: 95 %-Vertrauensbereich)", color=INK, loc="right", pad=34)
    clean_axes(right, grid_axis="x")
    fig.tight_layout(w_pad=2.5)
    save(fig, "strafwerte")


def main() -> None:
    plot_year_built()
    plot_material()
    plot_system()
    plot_condition()
    plot_histogram()
    plot_factor_contribution()
    plot_material_median()
    plot_robustness()
    plot_plausibility()
    plot_penalties()
    export_example_bridges()
    print(f"Abbildungen in {OUTPUT_DIR}")


if __name__ == "__main__":
    main()
