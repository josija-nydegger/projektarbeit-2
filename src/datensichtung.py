"""Data review: NBI (without culverts) next to ASTRA, as tables and histograms.

Run from the project root:  .venv\\Scripts\\python -m src.datensichtung

Compares year built, material, bridge type, span, condition, what the bridge
crosses (K_6) and the structural system (K_3). Materials and
bridge types are shown as KUBA groups (base case mapping in mappings/), so that
both datasets use the same categories. Because the NBI has about 100 times more
bridges than ASTRA, all distributions are relative frequencies in percent.

Writes to results/datensichtung/:
- kennwerte.csv           count, missing, quartiles for year built and span
- fehlende_werte.csv      missing or unknown values per input, with the KUBA rule applied later
- verteilung_*.csv        number and share per class and dataset (table view of each figure)
- brueckentyp_nbi_codes.csv  NBI type codes with their KUBA group
- *.png, *.svg            one chart per feature (form chosen per feature, see main())

The SVG figures are also copied to typst/bilder/datensichtung/ for the report.
"""

from pathlib import Path

import numpy as np
import pandas as pd

from src.nbi_load import PROJECT_ROOT
from src.plot_style import COLORS, GRID, INK, INK_MUTED, SHARE_LABEL, plt, save_figure
from src.prepare_astra import ASTRA_FILE
from src.prepare_nbi import BASE_CASE_FILE

MAPPINGS = PROJECT_ROOT / "mappings"
OUTPUT_DIR = PROJECT_ROOT / "results" / "datensichtung"
# Typst only reads files inside typst/, so the report gets its own copy of the figures.
REPORT_FIGURES_DIR = PROJECT_ROOT / "typst" / "bilder" / "datensichtung"

NBI = "NBI"
ASTRA = "ASTRA"
DATASETS = [NBI, ASTRA]

NBI_COLUMNS = [
    "YEAR_BUILT_027", "STRUCTURE_KIND_043A", "STRUCTURE_TYPE_043B",
    "MAX_SPAN_LEN_MT_048", "STRUCTURE_LEN_MT_049", "LOWEST_RATING",
    "SERVICE_UND_042B", "MAIN_UNIT_SPANS_045",
]

# Labels for values that KUBA later replaces by a default (A03, A07, A08).
NO_DATA = "keine Angabe"
UNKNOWN_CONDITION = "unbekannt"

# K_6: missing crossing gets the worst value 8.7 (A05).
MISSING_CROSSING = "Fehlend"

# K_3 applies only to beams (A04, A28, A32); labels with the factor value.
BEAM_GROUPS = ["Balken", "Plattenbalken"]
CONTINUOUS = "Durchlaufträger (0.014)"
SIMPLE = "Einfeld-/Gerberträger (1)"
NO_BEAM = "kein Balken (1)"
SYSTEM_CLASSES = [CONTINUOUS, SIMPLE, NO_BEAM]

# K_7 class limits in metres (Quelldokument Tab. 3.26).
SPAN_LIMITS = [0, 6, 12, 18, np.inf]
SPAN_CLASSES = ["< 6 m", "6–12 m", "12–18 m", "≥ 18 m"]

# Chart font and colours: src/plot_style.py (same for all report figures).


# ----------------------------------------------------------------------------
# Load and map
# ----------------------------------------------------------------------------

def load_data() -> tuple[pd.DataFrame, pd.DataFrame]:
    """NBI base case (without culverts, A12) and all ASTRA bridges."""
    return pd.read_parquet(BASE_CASE_FILE, columns=NBI_COLUMNS), pd.read_parquet(ASTRA_FILE)


def read_mapping(name: str, code_column: str, group_column: str) -> pd.Series:
    """Mapping table as a Series code -> group (codes as text, leading zeros kept)."""
    table = pd.read_csv(MAPPINGS / name, dtype=str).dropna(subset=[group_column])
    return table.set_index(code_column)[group_column]


def group_order(factor: str) -> list[str]:
    """Groups of one factor in the order of mappings/faktoren.csv."""
    factors = pd.read_csv(MAPPINGS / "faktoren.csv")
    return factors.loc[factors["faktor"] == factor, "gruppe"].tolist()


def map_codes(codes: pd.Series, mapping: pd.Series) -> pd.Series:
    """Map codes to groups; a missing code becomes NO_DATA."""
    return codes.astype("string").map(mapping).fillna(NO_DATA)


def nbi_span(nbi: pd.DataFrame) -> pd.DataFrame:
    """Span used for K_7: largest span 048, if 0 then structure length 049 (A06, A30)."""
    largest = nbi["MAX_SPAN_LEN_MT_048"]
    use_largest = largest > 0
    return pd.DataFrame({
        "spannweite_m": largest.where(use_largest, nbi["STRUCTURE_LEN_MT_049"]),
        "quelle": np.where(use_largest, "grösste Spannweite", "Länge"),
    })


def astra_span(astra: pd.DataFrame) -> pd.DataFrame:
    """Span used for K_7 as in KUBA: largest span, span, length; else missing (KUBA: 25 m, A06)."""
    span = (astra["groesste_spannweite_m"]
            .fillna(astra["spannweite_m"])
            .fillna(astra["laenge_m"]))
    source = np.select(
        [astra["groesste_spannweite_m"].notna(), astra["spannweite_m"].notna(), astra["laenge_m"].notna()],
        ["grösste Spannweite", "Spannweite", "Länge"],
        default="keine Angabe (25 m)",
    )
    return pd.DataFrame({"spannweite_m": span, "quelle": source})


def nbi_condition(nbi: pd.DataFrame) -> pd.Series:
    """NBI lowest rating converted to ASTRA condition classes (A18-A20); N or empty is unknown."""
    table = pd.read_csv(MAPPINGS / "zustand_nbi_astra.csv", dtype=str)
    mapping = table.set_index("nbi_rating")["astra_zustandsklasse"]
    return nbi["LOWEST_RATING"].astype("string").map(mapping).fillna(UNKNOWN_CONDITION)


def astra_condition(astra: pd.DataFrame) -> pd.Series:
    """ASTRA condition class 1-5; 9, 91 and empty are unknown (A03)."""
    known = astra["zustandsklasse"].between(1, 5)
    return astra["zustandsklasse"].astype("string").where(known, UNKNOWN_CONDITION)


def nbi_system(nbi: pd.DataFrame, bridge_type: pd.Series) -> pd.Series:
    """K_3 class for NBI: continuous codes 2, 4, 6 for beams, but one span counts as simple (A28)."""
    system = map_codes(nbi["STRUCTURE_KIND_043A"],
                       read_mapping("statik_nbi.csv", "nbi_043a", "tragsystem"))
    continuous = (system == "Durchlaufträger") & ~(nbi["MAIN_UNIT_SPANS_045"] == 1).fillna(False)
    label = pd.Series(np.where(continuous, CONTINUOUS, SIMPLE), index=nbi.index)
    return label.where(bridge_type.isin(BEAM_GROUPS), NO_BEAM)


def astra_system(astra: pd.DataFrame) -> pd.Series:
    """K_3 class for ASTRA from the KUBA type code (A04)."""
    system = map_codes(astra["typ_code"],
                       read_mapping("statik_astra.csv", "kuba_typ_code", "tragsystem"))
    return pd.Series(np.select([system == "Durchlaufträger", system.isin(["Einfeldträger", "Gerberträger"])],
                               [CONTINUOUS, SIMPLE], NO_BEAM), index=astra.index)


def build_features(nbi: pd.DataFrame, astra: pd.DataFrame) -> pd.DataFrame:
    """One row per bridge of both datasets with the reviewed features."""
    nbi_part = pd.DataFrame({
        "datensatz": NBI,
        "baujahr": nbi["YEAR_BUILT_027"],
        "baustoff": map_codes(nbi["STRUCTURE_KIND_043A"],
                              read_mapping("baustoff_nbi.csv", "nbi_043a", "k9_gruppe")),
        "brueckentyp": map_codes(nbi["STRUCTURE_TYPE_043B"],
                                 read_mapping("brueckentyp_nbi.csv", "nbi_043b", "k8_gruppe")),
        "zustandsklasse": nbi_condition(nbi),
        "ueberfuehrung": map_codes(nbi["SERVICE_UND_042B"],
                                   read_mapping("ueberfuehrung_nbi.csv", "nbi_042b", "k6_gruppe")
                                   ).replace(NO_DATA, MISSING_CROSSING),
    }).join(nbi_span(nbi))
    nbi_part["tragsystem"] = nbi_system(nbi, nbi_part["brueckentyp"])
    astra_part = pd.DataFrame({
        "datensatz": ASTRA,
        "baujahr": astra["baujahr"],
        "baustoff": map_codes(astra["bauart_code"],
                              read_mapping("baustoff_astra.csv", "kuba_bauart_code", "k9_gruppe")),
        "brueckentyp": map_codes(astra["typ_code"],
                                 read_mapping("brueckentyp_astra.csv", "kuba_typ_code", "k8_gruppe")),
        "zustandsklasse": astra_condition(astra),
        # Governing function, water first if a bridge has several entries (A31).
        "ueberfuehrung": map_codes(astra["funktion"],
                                   read_mapping("ueberfuehrung_astra.csv", "kuba_funktion", "k6_gruppe")
                                   ).replace(NO_DATA, MISSING_CROSSING),
        "tragsystem": astra_system(astra),
    }).join(astra_span(astra))
    # NBI "Unbekannt" type (A27) and a missing type both end up as KUBA default 0.4 (A07).
    features = pd.concat([nbi_part, astra_part], ignore_index=True)
    features["baujahr"] = features["baujahr"].astype("Int16")
    return features


def add_classes(features: pd.DataFrame) -> pd.DataFrame:
    """Add class columns for year built (decades) and span (K_7 classes)."""
    year = features["baujahr"].astype("float64")
    decade = (np.floor(year / 10) * 10)
    decade_label = decade.astype("Int64").astype("string") + "er"
    decade_label = decade_label.mask(year < 1900, "vor 1900")
    decade_label = decade_label.mask(year <= 0, NO_DATA)  # ASTRA -1 = unknown (A03)
    features["baujahr_klasse"] = decade_label.fillna(NO_DATA)
    span_class = pd.cut(features["spannweite_m"], SPAN_LIMITS, labels=SPAN_CLASSES, right=False)
    features["spannweite_klasse"] = span_class.astype("string").fillna(NO_DATA)
    return features


# ----------------------------------------------------------------------------
# Tables
# ----------------------------------------------------------------------------

def distribution(features: pd.DataFrame, column: str, order: list[str]) -> pd.DataFrame:
    """Number and share (percent) per class and dataset, classes in the given order."""
    counts = (features.groupby(["datensatz", column]).size()
              .unstack("datensatz", fill_value=0)
              .reindex(index=order, columns=DATASETS, fill_value=0))
    shares = counts / counts.sum() * 100
    table = pd.concat({"anzahl": counts, "anteil_prozent": shares.round(2)}, axis=1)
    table.columns = [f"{measure}_{dataset}" for measure, dataset in table.columns]
    table.index.name = column
    return table


def key_figures(features: pd.DataFrame) -> pd.DataFrame:
    """Count, missing values and quartiles for year built and span."""
    rows = []
    for dataset, part in features.groupby("datensatz", sort=False):
        for column, valid in [("baujahr", part["baujahr"] > 0),
                              ("spannweite_m", part["spannweite_m"].notna())]:
            values = part.loc[valid.fillna(False), column].astype("float64")
            rows.append({
                "datensatz": dataset, "merkmal": column, "bruecken": len(part),
                "mit_wert": len(values), "ohne_wert": len(part) - len(values),
                "min": values.min(), "q25": values.quantile(0.25), "median": values.median(),
                "q75": values.quantile(0.75), "max": values.max(),
            })
    return pd.DataFrame(rows)


def missing_values(nbi: pd.DataFrame, astra: pd.DataFrame, features: pd.DataFrame) -> pd.DataFrame:
    """Missing, unknown or implausible inputs per dataset and how KUBA treats them later."""
    is_nbi = features["datensatz"] == NBI
    nbi_f, astra_f = features[is_nbi], features[~is_nbi]
    rows = [
        (NBI, "Baujahr", "leer", nbi["YEAR_BUILT_027"].isna().sum(), "H2 und K_1 ungünstigster Wert (A02, A03)"),
        (NBI, "Baujahr", "vor 1800", (nbi["YEAR_BUILT_027"] < 1800).sum(), "nur Hinweis, wird gerechnet"),
        (NBI, "Zustand", "LOWEST_RATING N oder leer", (nbi_f["zustandsklasse"] == UNKNOWN_CONDITION).sum(), "H1 ungünstigster Wert (A20)"),
        (NBI, "Baustoff", "043A = 0 (Other)", (nbi["STRUCTURE_KIND_043A"] == "0").sum(), "Sonstiges 6.67 (A08)"),
        (NBI, "Brückentyp", "043B leer, 18 oder 20", (nbi_f["brueckentyp"].isin(["Unbekannt", NO_DATA])).sum(), "Unbekannt 0.4 (A07, A27)"),
        (NBI, "Spannweite", "048 = 0, Länge 049 verwendet", (nbi["MAX_SPAN_LEN_MT_048"] == 0).sum(), "A30"),
        (NBI, "Spannweite", "048 > 1 300 m", (nbi["MAX_SPAN_LEN_MT_048"] > 1300).sum(), "nur Hinweis; längste US-Spannweite rund 1 300 m, Klasse ≥ 18 m unverändert"),
        (NBI, "Spannweite", "048 grösser als Länge 049", (nbi["MAX_SPAN_LEN_MT_048"] > nbi["STRUCTURE_LEN_MT_049"]).sum(), "nur Hinweis"),
        (ASTRA, "Baujahr", "leer", astra["baujahr"].isna().sum(), "H2 und K_1 ungünstigster Wert (A02, A03)"),
        (ASTRA, "Baujahr", "-1", (astra["baujahr"] == -1).sum(), "H2 und K_1 ungünstigster Wert (A03)"),
        (ASTRA, "Zustand", "leer", astra["zustandsklasse"].isna().sum(), "H1 ungünstigster Wert (A03)"),
        (ASTRA, "Zustand", "Klasse 9 oder 91", astra["zustandsklasse"].isin([9, 91]).sum(), "H1 ungünstigster Wert (A03)"),
        (ASTRA, "Baustoff", "leer", astra["bauart_code"].isna().sum(), "Sonstiges 6.67 (A08)"),
        (ASTRA, "Baustoff", "Andere Bauart (\\)", (astra["bauart_code"] == "\\").sum(), "Sonstiges 6.67 (A08)"),
        (ASTRA, "Belastungsnorm", "leer", astra["belastungsnorm_text"].isna().sum(), "K_1 aus Baujahr (A02)"),
        (ASTRA, "Spannweite", "grösste Spannweite leer", astra["groesste_spannweite_m"].isna().sum(), "Fallback Spannweite, Länge (A06)"),
        (ASTRA, "Spannweite", "alle drei Angaben leer", astra_f["spannweite_m"].isna().sum(), "25 m (A06)"),
        (ASTRA, "Überführung", "keine Funktion „Überquert“", astra["funktion"].isna().sum(), "K_6 = 8.7 (A05)"),
        (ASTRA, "Koordinaten", "leer", astra["koord_e_m"].isna().sum(), "KUBA überspringt die Brücke (A11)"),
    ]
    table = pd.DataFrame(rows, columns=["datensatz", "merkmal", "fall", "anzahl", "behandlung"])
    totals = {NBI: len(nbi), ASTRA: len(astra)}
    table["anteil_prozent"] = (table["anzahl"] / table["datensatz"].map(totals) * 100).round(2)
    return table


def nbi_type_codes(nbi: pd.DataFrame) -> pd.DataFrame:
    """NBI type codes 043B with label, number of bridges and KUBA group (base case and variant)."""
    table = pd.read_csv(MAPPINGS / "brueckentyp_nbi.csv", dtype=str)
    counts = nbi["STRUCTURE_TYPE_043B"].astype("string").value_counts()
    table["anzahl"] = table["nbi_043b"].map(counts).fillna(0).astype(int)
    table["anteil_prozent"] = (table["anzahl"] / len(nbi) * 100).round(2)
    return table[["nbi_043b", "bezeichnung_nbi", "anzahl", "anteil_prozent", "k8_gruppe", "k8_gruppe_variante"]]


# ----------------------------------------------------------------------------
# Figures
# ----------------------------------------------------------------------------

def bar_chart(table: pd.DataFrame, title: str, xlabel: str, path: Path, rotate: bool = False,
              value_labels: bool = False) -> None:
    """Grouped bars NBI vs ASTRA, share in percent; legend shows the number of bridges.

    With value_labels, the share is written above every bar (e.g. bridge type).
    """
    classes = table.index.tolist()
    x = np.arange(len(classes))
    width = 0.38
    fig, ax = plt.subplots(figsize=(7.5, 3.8), dpi=300)
    for offset, dataset in zip([-width / 2, width / 2], DATASETS):
        total = table[f"anzahl_{dataset}"].sum()
        shares = table[f"anteil_prozent_{dataset}"]
        ax.bar(x + offset, shares, width=width * 0.92,
               color=COLORS[dataset], label=f"{dataset} (n = {total:,})".replace(",", " "),
               zorder=3)
        if value_labels:
            for xi, share in zip(x + offset, shares):
                if share > 0:
                    # A small gap above the bar, so the number never touches it.
                    ax.annotate(percent_text(share, unit=False), (xi, share), xytext=(0, 2),
                                textcoords="offset points", ha="center", va="bottom",
                                fontsize=7, color=INK_MUTED)
    ax.set_xticks(x, classes, rotation=35 if rotate else 0, ha="right" if rotate else "center")
    ax.set_ylabel(SHARE_LABEL, color=INK)
    ax.set_xlabel(xlabel, color=INK)
    ax.set_title(title, loc="left", color=INK, fontsize=11)
    ax.grid(axis="y", color=GRID, linewidth=0.8, zorder=0)
    for side in ["top", "right", "left"]:
        ax.spines[side].set_visible(False)
    ax.spines["bottom"].set_color(INK_MUTED)
    ax.tick_params(colors=INK_MUTED, length=0)
    # Headroom above the highest bar, so the legend never covers a bar.
    ax.set_ylim(0, ax.get_ylim()[1] * 1.25)
    ax.legend(frameon=False, loc="upper right")
    fig.tight_layout()
    save_figure(fig, path.with_suffix(""), REPORT_FIGURES_DIR)


def percent_text(share: float, unit: bool = True) -> str:
    """Share as text with one decimal (decimal point as in the report); tiny shares as < 0.1."""
    text = "< 0.1" if 0 < share < 0.05 else f"{share:.1f}"
    return f"{text} %" if unit else text


def dataset_label(table: pd.DataFrame, dataset: str) -> str:
    """Legend text with the number of bridges, e.g. 'NBI (n = 476 122)'."""
    return f"{dataset} (n = {table[f'anzahl_{dataset}'].sum():,})".replace(",", "\u2009")


def mirror_chart(table: pd.DataFrame, title: str, path: Path) -> None:
    """Back-to-back bars (like an age pyramid): NBI to the left, ASTRA to the right.

    Used for the year built: shows at a glance that most ASTRA bridges were built
    between 1960 and 1989, while the NBI spreads over the whole century.
    """
    rows = table.index.tolist()[::-1]  # first class at the top
    y = np.arange(len(rows))
    nbi = table[f"anteil_prozent_{NBI}"].reindex(rows)
    astra = table[f"anteil_prozent_{ASTRA}"].reindex(rows)
    limit = np.ceil(max(nbi.max(), astra.max()) / 10) * 10
    fig, ax = plt.subplots(figsize=(7.5, 4.6), dpi=300)
    ax.barh(y, -nbi, color=COLORS[NBI], height=0.75, zorder=3)
    ax.barh(y, astra, color=COLORS[ASTRA], height=0.75, zorder=3)
    ax.axvline(0, color=INK_MUTED, linewidth=0.8, zorder=4)
    ax.set_yticks(y, rows)
    ticks = np.arange(-limit, limit + 1, 10)
    ax.set_xticks(ticks, [f"{abs(t):.0f}" for t in ticks])
    ax.set_xlim(-limit, limit)
    ax.set_ylim(-0.6, len(rows) + 0.4)
    ax.text(-limit, len(rows) - 0.1, dataset_label(table, NBI), color=COLORS[NBI], va="bottom", ha="left")
    ax.text(limit, len(rows) - 0.1, dataset_label(table, ASTRA), color=COLORS[ASTRA], va="bottom", ha="right")
    ax.set_xlabel(SHARE_LABEL, color=INK)
    ax.set_title(title, loc="left", color=INK, fontsize=11, pad=12)
    ax.grid(axis="x", color=GRID, linewidth=0.8, zorder=0)
    for side in ["top", "right", "left", "bottom"]:
        ax.spines[side].set_visible(False)
    ax.tick_params(colors=INK_MUTED, length=0)
    fig.tight_layout()
    save_figure(fig, path.with_suffix(""), REPORT_FIGURES_DIR)


def horizontal_bar_chart(table: pd.DataFrame, title: str, path: Path) -> None:
    """Horizontal grouped bars with the share written next to each bar (e.g. material)."""
    rows = table.index.tolist()[::-1]  # first class at the top
    y = np.arange(len(rows))
    height = 0.38
    fig, ax = plt.subplots(figsize=(7.5, 3.8), dpi=300)
    for offset, dataset in zip([height / 2, -height / 2], DATASETS):
        shares = table[f"anteil_prozent_{dataset}"].reindex(rows)
        ax.barh(y + offset, shares, height=height * 0.9, color=COLORS[dataset],
                label=dataset_label(table, dataset), zorder=3)
        for yi, share in zip(y + offset, shares):
            if share > 0:
                ax.text(share + 1, yi, percent_text(share), va="center", fontsize=7.5, color=INK_MUTED)
    ax.set_yticks(y, rows)
    ax.set_xlim(0, 100)
    ax.set_xlabel(SHARE_LABEL, color=INK)
    ax.set_title(title, loc="left", color=INK, fontsize=11)
    ax.grid(axis="x", color=GRID, linewidth=0.8, zorder=0)
    for side in ["top", "right", "left", "bottom"]:
        ax.spines[side].set_visible(False)
    ax.tick_params(colors=INK_MUTED, length=0)
    ax.legend(frameon=False, loc="lower right")
    fig.tight_layout()
    save_figure(fig, path.with_suffix(""), REPORT_FIGURES_DIR)


# Condition classes from good (light) to poor (dark), unknown in grey.
CONDITION_COLORS = ["#9ec5f4", "#5598e7", "#2a78d6", "#1c5cab", "#0d366b", "#c9c8c1"]


def spread_positions(positions: list[float], gap: float, upper: float) -> list[float]:
    """Move label positions apart so that neighbours are at least `gap` apart, within 0..upper."""
    spread: list[float] = []
    for position in positions:
        spread.append(max(position, spread[-1] + gap) if spread else position)
    overflow = spread[-1] - upper if spread else 0
    if overflow > 0:  # shift the whole group back to the left
        spread = [p - overflow for p in spread]
    return spread


def stacked_chart(table: pd.DataFrame, title: str, path: Path) -> None:
    """100 % stacked bars per dataset (condition classes), every share written as text.

    Shares of at least 6 % stand inside their segment. Smaller shares are written
    outside with a short line: above the NBI bar and below the ASTRA bar, spread
    apart so that neighbouring small shares do not overlap.
    """
    classes = table.index.tolist()
    labels = [f"Klasse {c}" if c != UNKNOWN_CONDITION else c for c in classes]
    colors = CONDITION_COLORS[:len(classes) - 1] + CONDITION_COLORS[-1:] \
        if classes[-1] == UNKNOWN_CONDITION else CONDITION_COLORS[:len(classes)]
    rows = {NBI: 1, ASTRA: 0}  # NBI on top
    bar_height = 0.5
    fig, ax = plt.subplots(figsize=(7.5, 3.0), dpi=300)
    for dataset, row in rows.items():
        shares = table[f"anteil_prozent_{dataset}"]
        left = 0.0
        small = []  # (segment centre, share) of shares written outside
        for color, share in zip(colors, shares):
            ax.barh(row, share, left=left, color=color, height=bar_height,
                    edgecolor="white", linewidth=1.2, zorder=3)
            centre = left + share / 2
            if share >= 6:
                text_color = "white" if color in CONDITION_COLORS[2:5] else INK
                ax.text(centre, row, percent_text(share), ha="center", va="center",
                        fontsize=7.5, color=text_color, zorder=4)
            elif share > 0:
                small.append((centre, share))
            left += share
        if small:
            above = dataset == NBI
            edge = row + bar_height / 2 if above else row - bar_height / 2
            text_y = row + 0.55 if above else row - 0.55
            positions = spread_positions([c for c, _ in small], gap=7, upper=97)
            for (centre, share), text_x in zip(small, positions):
                ax.plot([centre, text_x], [edge, text_y - (0.08 if above else -0.08)],
                        color=INK_MUTED, linewidth=0.6, zorder=2)
                ax.text(text_x, text_y, percent_text(share), ha="center",
                        va="bottom" if above else "top", fontsize=7.5, color=INK_MUTED)
    ax.set_yticks(list(rows.values()), [dataset_label(table, d) for d in rows])
    ax.set_ylim(-1.0, 2.0)
    ax.set_xlim(0, 100)
    ax.set_xlabel(SHARE_LABEL, color=INK)
    ax.set_title(title, loc="left", color=INK, fontsize=11, pad=24)
    handles = [plt.Rectangle((0, 0), 1, 1, color=c) for c in colors]
    ax.legend(handles, labels, frameon=False, ncol=len(labels), loc="lower left",
              bbox_to_anchor=(0, 1.0), fontsize=7.5, handlelength=1.2, columnspacing=1.2,
              borderaxespad=0.2)
    ax.grid(axis="x", color=GRID, linewidth=0.8, zorder=0)
    for side in ["top", "right", "left", "bottom"]:
        ax.spines[side].set_visible(False)
    ax.tick_params(colors=INK_MUTED, length=0)
    fig.tight_layout()
    save_figure(fig, path.with_suffix(""), REPORT_FIGURES_DIR)


def span_histogram(features: pd.DataFrame, path: Path) -> None:
    """Span on a logarithmic axis (step outlines, so both datasets stay visible) with K_7 limits."""
    bins = np.logspace(0, 3, 46)  # 1 m to 1 000 m
    fig, ax = plt.subplots(figsize=(7.5, 3.8), dpi=300)
    for dataset in DATASETS:
        values = features.loc[features["datensatz"] == dataset, "spannweite_m"].dropna()
        weights = np.full(len(values), 100 / len(values))
        ax.hist(values.clip(upper=999), bins=bins, weights=weights, histtype="step",
                linewidth=2, color=COLORS[dataset],
                label=f"{dataset} (n = {len(values):,})".replace(",", " "), zorder=3)
    # Headroom above the highest bar, so the K_7 limit labels do not touch the data.
    top = ax.get_ylim()[1] * 1.15
    ax.set_ylim(0, top)
    for limit in SPAN_LIMITS[1:-1]:
        ax.axvline(limit, color=INK_MUTED, linewidth=0.8, linestyle="--", zorder=2)
        ax.text(limit, top * 0.99, f" {limit} m", color=INK_MUTED, fontsize=8, va="top")
    ax.set_xscale("log")
    ax.set_xlabel("Spannweite für K$_7$ [m] (logarithmisch; Werte über 1 000 m im letzten Balken)", color=INK)
    ax.set_ylabel(SHARE_LABEL, color=INK)
    ax.set_title("Spannweite", loc="left", color=INK, fontsize=11)
    ax.grid(axis="y", color=GRID, linewidth=0.8, zorder=0)
    for side in ["top", "right", "left"]:
        ax.spines[side].set_visible(False)
    ax.spines["bottom"].set_color(INK_MUTED)
    ax.tick_params(colors=INK_MUTED)
    ax.legend(frameon=False, loc="upper right")
    fig.tight_layout()
    save_figure(fig, path.with_suffix(""), REPORT_FIGURES_DIR)


# ----------------------------------------------------------------------------
# Main
# ----------------------------------------------------------------------------

def main() -> None:
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    nbi, astra = load_data()
    features = add_classes(build_features(nbi, astra))

    decades = [f"{year}er" for year in range(1900, 2030, 10)]
    tables = {
        "baujahr": (distribution(features, "baujahr_klasse", ["vor 1900"] + decades + [NO_DATA]),
                    "Baujahr", "Jahrzehnt des Baujahrs", True),
        "baustoff": (distribution(features, "baustoff", group_order("K_9") + [NO_DATA]),
                     "Baustoff (Gruppen Referenzprogramm, K$_9$)", "Baustoff", False),
        "brueckentyp": (distribution(features, "brueckentyp",
                                     [g for g in group_order("K_8") if g in set(features["brueckentyp"])] + [NO_DATA]),
                        "Brückentyp (Gruppen Referenzprogramm, K$_8$, Basisfall)", "Brückentyp", True),
        "spannweite_klassen": (distribution(features, "spannweite_klasse", SPAN_CLASSES + [NO_DATA]),
                               "Spannweite in den Klassen von K$_7$", "Spannweite", False),
        "zustand": (distribution(features, "zustandsklasse", ["1", "2", "3", "4", "5", UNKNOWN_CONDITION]),
                    "Zustandsklasse (NBI umgerechnet, A18)", "Zustandsklasse", False),
        "ueberfuehrung": (distribution(features, "ueberfuehrung", group_order("K_6")),
                          "Überführung (K$_6$)", "Was die Brücke überquert", True),
        "tragsystem": (distribution(features, "tragsystem", SYSTEM_CLASSES),
                       "Tragsystem (K$_3$, nur für Balken)", "Tragsystem", False),
    }
    # Chart form per feature (decision of the student, 09.12.2026): year built as
    # back-to-back bars, material as horizontal bars with values, bridge type as
    # grouped bars with values, condition as stacked bars; the rest as grouped bars.
    for name, (table, title, xlabel, rotate) in tables.items():
        # Drop classes that are empty in both datasets (e.g. "keine Angabe" for NBI materials).
        table = table[table.filter(like="anzahl").sum(axis=1) > 0]
        table.to_csv(OUTPUT_DIR / f"verteilung_{name}.csv")
        path = OUTPUT_DIR / f"{name}.png"
        if name == "baujahr":
            mirror_chart(table, title, path)
        elif name == "baustoff":
            horizontal_bar_chart(table, title, path)
        elif name == "zustand":
            stacked_chart(table, title, path)
        else:
            bar_chart(table, title, xlabel, path, rotate, value_labels=(name == "brueckentyp"))
    span_histogram(features, OUTPUT_DIR / "spannweite.png")

    key_figures(features).to_csv(OUTPUT_DIR / "kennwerte.csv", index=False)
    missing_values(nbi, astra, features).to_csv(OUTPUT_DIR / "fehlende_werte.csv", index=False)
    nbi_type_codes(nbi).to_csv(OUTPUT_DIR / "brueckentyp_nbi_codes.csv", index=False)


    print(f"NBI bridges: {len(nbi):,}, ASTRA bridges: {len(astra):,}")
    print(f"Written to {OUTPUT_DIR.relative_to(PROJECT_ROOT)}:")
    for path in sorted(OUTPUT_DIR.iterdir()):
        print(f"  {path.name}")


if __name__ == "__main__":
    main()
