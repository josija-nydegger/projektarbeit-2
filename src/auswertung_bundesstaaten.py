"""Base case per US state: key figures of P_c and a choropleth map.

Run from the project root after the base case is computed:
    .venv\\Scripts\\python -m src.berechnung
    .venv\\Scripts\\python -m src.auswertung_bundesstaaten

Input:
    results/pc/nbi_basisfall.parquet, results/pc/astra_basisfall.parquet
    data/raw/us_states/cb_2024_us_state_20m.zip  state outlines of the US Census Bureau
        (cartographic boundary file 2024, 1:20 million, public domain), from
        https://www2.census.gov/geo/tiger/GENZ2024/shp/cb_2024_us_state_20m.zip

Writes to results/auswertung_bundesstaaten/:
    bundesstaaten.csv            key figures of P_c per state (NBI field STATE_CODE_001,
                                 FIPS code): number of bridges, median, mean, geometric
                                 mean, share with P_c >= 1e-3, median age, shares built
                                 before 1973 (K_1), continuous beams (K_3) and steel
                                 (K_9), ratio of the median to the ASTRA median, colour class of the map and calculation year
    abbildungen/karte_bundesstaaten  choropleth of the median ratio (PNG and SVG); the SVG
                                 is copied to typst/bilder/auswertung/ for the report

Only the state code is needed, no coordinates of the bridges. The map shows the ratio
of the state median to the ASTRA median, so the comparison stays relative (the absolute
values are overestimated, see CLAUDE.md); the absolute median is in the CSV and on the
colour scale. Guam (66) and the Virgin Islands (78) are in the CSV but not in the map
file of the Census Bureau and have only 39 and 13 bridges.

kennwerte.json: number of states per colour class, lowest and highest states and the
rank correlation of the state medians with the explaining columns (descriptive only).
"""

import json

import geopandas as gpd
import numpy as np
import pandas as pd
from matplotlib.patches import Patch

from src.berechnung import RESULTS_DIR
from src.faktorvergleich import geometric_mean
from src.plot_style import INK, INK_MUTED, plt, save_figure
from src.regression_astra import PROJECT_ROOT
from src.sensitivitaet import HIGH_PC
from src.varianten import BASISFALL

OUTPUT_DIR = PROJECT_ROOT / "results" / "auswertung_bundesstaaten"
FIGURE_DIR = OUTPUT_DIR / "abbildungen"
REPORT_FIGURES_DIR = PROJECT_ROOT / "typst" / "bilder" / "auswertung"
STATES_FILE = PROJECT_ROOT / "data" / "raw" / "us_states" / "cb_2024_us_state_20m.zip"

# Colour classes of the ratio median(state) / median(ASTRA). Diverging scale: blue
# below ASTRA, warm grey "about the same as ASTRA" (0.8 to 1.25, i.e. within a factor
# of 1.25 either way), red above ASTRA. Classes are closed on the left, so a ratio of
# exactly 2 falls into "2 bis 4".
CLASS_EDGES = [0, 0.5, 0.8, 1.25, 2, 4, 8, np.inf]
CLASS_LABELS = ["< 0.5", "0.5 bis 0.8", "0.8 bis 1.25", "1.25 bis 2", "2 bis 4", "4 bis 8", "≥ 8"]
# Blue steps from the sequential ramp of the report palette (plot_style), a warm grey
# as neutral midpoint and four red steps that get darker with the ratio.
CLASS_COLORS = ["#1b64be", "#84b9f3", "#dcdad3", "#f6b9ae", "#ec7a6a", "#d23b35", "#8e1b1f"]
NO_DATA_COLOR = "#ffffff"

# Equal-area projections: contiguous states (Albers USA), Alaska, Hawaii, Puerto Rico.
CRS_MAIN = "EPSG:5070"
INSETS = {
    "02": ("Alaska", "EPSG:3338"),
    "15": ("Hawaii", "ESRI:102007"),
    "72": ("Puerto Rico", "EPSG:32161"),
}
# Columns compared with the median of each state (rank correlation over the states).
EXPLAINING = ["median_alter", "anteil_vor_1973", "anteil_durchlauftraeger", "anteil_stahl"]
# Territories of the NBI that the Census map file does not contain.
TERRITORIES_NOT_IN_MAP = {"66": "Guam", "78": "Virgin Islands"}
# States too small for a label inside their outline (named in the text instead).
NO_LABEL = {"09", "10", "11", "24", "25", "33", "34", "44", "50", "72"}


def load_pc() -> tuple[pd.DataFrame, float, int]:
    """NBI base case (state code and P_c), the ASTRA median and the calculation year."""
    nbi = pd.read_parquet(RESULTS_DIR / f"nbi_{BASISFALL.name}.parquet",
                          columns=["STATE_CODE_001", "pc", "rechenjahr", "alter", "k1", "k3",
                                   "k9_gruppe"])
    astra = pd.read_parquet(RESULTS_DIR / f"astra_{BASISFALL.name}.parquet", columns=["pc"])
    years = nbi["rechenjahr"].unique()
    if len(years) != 1:
        raise ValueError(f"Base case mixes calculation years: {years}")
    return nbi, float(astra["pc"].median()), int(years[0])


def state_figures(nbi: pd.DataFrame, astra_median: float, rechenjahr: int) -> pd.DataFrame:
    """Key figures of P_c per state, ratio of the median to ASTRA and colour class."""
    table = nbi.groupby("STATE_CODE_001")["pc"].agg(
        bruecken="size",
        median="median",
        mittel="mean",
        geo_mittel=geometric_mean,
        anteil_ab_1e_3=lambda pc: (pc >= HIGH_PC).mean(),
    )
    table["anteil_bruecken"] = table["bruecken"] / len(nbi)
    # Possible explanations of the differences between states: the factors with the
    # largest jumps (K_1 before/from 1973, K_3 continuous beam, K_9 steel) and the age.
    explain = nbi.assign(
        vor_1973=nbi["k1"] >= 6,  # K_1 >= 6: before 1973 or unknown (A02, A21)
        durchlauftraeger=nbi["k3"] < 1,  # K_3 = 0.014
        stahl=nbi["k9_gruppe"] == "Stahl",
    ).groupby("STATE_CODE_001").agg(
        median_alter=("alter", "median"),
        anteil_vor_1973=("vor_1973", "mean"),
        anteil_durchlauftraeger=("durchlauftraeger", "mean"),
        anteil_stahl=("stahl", "mean"),
    )
    table = table.join(explain)
    table["median_zu_astra"] = table["median"] / astra_median
    table["klasse"] = pd.cut(table["median_zu_astra"], CLASS_EDGES, right=False,
                             labels=CLASS_LABELS)
    table["rechenjahr"] = rechenjahr
    table.index.name = "state_code"
    return table.reset_index()


def load_states() -> gpd.GeoDataFrame:
    """State outlines of the Census Bureau with FIPS code, abbreviation and name."""
    states = gpd.read_file(STATES_FILE)
    return states[["STATEFP", "STUSPS", "NAME", "geometry"]]


def draw_states(ax: plt.Axes, states: gpd.GeoDataFrame, labels: bool) -> None:
    """Fill each state with the colour of its class and write its abbreviation."""
    colors = states["klasse"].map(dict(zip(CLASS_LABELS, CLASS_COLORS)))
    states.plot(ax=ax, color=colors.astype(object).fillna(NO_DATA_COLOR).tolist(),
                edgecolor="white", linewidth=0.5)
    if labels:
        dark = {CLASS_LABELS[0], CLASS_LABELS[-1], CLASS_LABELS[-2]}
        for _, row in states[~states["STATEFP"].isin(NO_LABEL)].iterrows():
            point = row.geometry.representative_point()
            ax.annotate(row["STUSPS"], (point.x, point.y), ha="center", va="center",
                        fontsize=5.5, color="white" if row["klasse"] in dark else INK)
    ax.set_axis_off()


def plot_map(figures: pd.DataFrame, astra_median: float) -> None:
    """Choropleth of the median ratio with Alaska, Hawaii and Puerto Rico as insets."""
    states = load_states().merge(figures, left_on="STATEFP", right_on="state_code", how="left")
    fig = plt.figure(figsize=(16 / 2.54, 11 / 2.54))
    main = fig.add_axes([0.0, 0.2, 1.0, 0.8])
    contiguous = states[~states["STATEFP"].isin(INSETS)].to_crs(CRS_MAIN)
    draw_states(main, contiguous, labels=True)

    # DC is too small to see; a coloured dot in the Atlantic, linked to it, shows its class.
    dc = contiguous[contiguous["STATEFP"] == "11"].iloc[0]
    dc_point = dc.geometry.representative_point()
    dot = (dc_point.x + 420_000, dc_point.y - 180_000)
    main.annotate("", xy=(dc_point.x, dc_point.y), xytext=dot,
                  arrowprops={"arrowstyle": "-", "color": INK_MUTED, "linewidth": 0.6})
    main.scatter(*dot, s=40, color=dict(zip(CLASS_LABELS, CLASS_COLORS))[dc["klasse"]],
                 edgecolor="white", linewidth=0.8, zorder=5)
    main.annotate("DC", dot, xytext=(6, 0), textcoords="offset points", va="center",
                  fontsize=5.5, color=INK)

    # Insets below the main map, each in its own projection and scale.
    positions = {"02": [0.0, 0.17, 0.2, 0.22], "15": [0.2, 0.17, 0.14, 0.12],
                 "72": [0.36, 0.17, 0.09, 0.08]}
    for code, (name, crs) in INSETS.items():
        ax = fig.add_axes(positions[code])
        part = states[states["STATEFP"] == code].to_crs(crs)
        if code == "02":
            # Aleutian islands west of the date line would stretch the inset.
            part = part.explode(index_parts=False)
            part = part[part.geometry.centroid.x > -1.4e6]
        draw_states(ax, part, labels=False)
        ax.set_title(name, fontsize=6.5, color=INK_MUTED, pad=1)

    # Legend: ratio to ASTRA and the absolute median (P_c per year) of each class edge.
    handles = [Patch(facecolor=c, edgecolor="none") for c in CLASS_COLORS]
    labels = [f"{label}" for label in CLASS_LABELS]
    legend = fig.legend(handles, labels, loc="lower right", bbox_to_anchor=(0.99, 0.02),
                        ncol=4, frameon=False, fontsize=7, handlelength=1.4,
                        columnspacing=1.2, title_fontsize=7,
                        title="Median P$_c$ des Bundesstaats im Verhältnis zum Median ASTRA "
                              f"({astra_median * 1e5:.1f} $\\cdot$ 10$^{{-5}}$ pro Jahr)")
    legend.get_title().set_color(INK)
    for text in legend.get_texts():
        text.set_color(INK)
    save_figure(fig, FIGURE_DIR / "karte_bundesstaaten", REPORT_FIGURES_DIR)


def main() -> None:
    nbi, astra_median, rechenjahr = load_pc()
    figures = state_figures(nbi, astra_median, rechenjahr)
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    figures.to_csv(OUTPUT_DIR / "bundesstaaten.csv", index=False)

    # Key figures for the text of the report.
    names = load_states().set_index("STATEFP")["NAME"].to_dict()
    names.update(TERRITORIES_NOT_IN_MAP)
    by_ratio = figures.set_index("state_code")["median_zu_astra"]
    summary = {
        "rechenjahr": rechenjahr,
        "median_astra": astra_median,
        "staaten_und_gebiete": len(figures),
        "anzahl_pro_klasse": figures["klasse"].value_counts().reindex(CLASS_LABELS).to_dict(),
        "anzahl_unter_astra": int((by_ratio < 1).sum()),
        "anteil_bruecken_unter_astra": float(
            figures.loc[figures["median_zu_astra"] < 1, "anteil_bruecken"].sum()),
        "tiefste": {names.get(c, c): round(v, 2) for c, v in by_ratio.nsmallest(5).items()},
        "hoechste": {names.get(c, c): round(v, 2) for c, v in by_ratio.nlargest(5).items()},
        # Spearman rank correlation over the states (each state counts once), descriptive only.
        # (Pearson correlation of the ranks, so scipy is not needed).
        "rangkorrelation_mit_median": figures[EXPLAINING].rank().corrwith(
            figures["median"].rank()).round(2).to_dict(),
    }
    (OUTPUT_DIR / "kennwerte.json").write_text(json.dumps(summary, indent=2, ensure_ascii=False),
                                               encoding="utf-8")
    plot_map(figures, astra_median)

    print(json.dumps(summary, indent=2, ensure_ascii=False))
    print(f"Written to {OUTPUT_DIR.relative_to(PROJECT_ROOT)}")


if __name__ == "__main__":
    main()
