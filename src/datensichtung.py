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
- *.png                   one bar chart per feature

The figures are also copied to typst/bilder/datensichtung/ for the report.
"""

import shutil
from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # write files only, no window
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd

from src.nbi_load import PROJECT_ROOT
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

# Chart colours: categorical slots 1 and 2 of the dataviz reference palette,
# checked for colour-blind separation and contrast on white.
COLORS = {NBI: "#2a78d6", ASTRA: "#eb6834"}
INK = "#2b2b29"
INK_MUTED = "#6b6a63"
GRID = "#e4e3de"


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

def bar_chart(table: pd.DataFrame, title: str, xlabel: str, path: Path, rotate: bool = False) -> None:
    """Grouped bars NBI vs ASTRA, share in percent; legend shows the number of bridges."""
    classes = table.index.tolist()
    x = np.arange(len(classes))
    width = 0.38
    fig, ax = plt.subplots(figsize=(7.5, 3.8), dpi=300)
    for offset, dataset in zip([-width / 2, width / 2], DATASETS):
        total = table[f"anzahl_{dataset}"].sum()
        ax.bar(x + offset, table[f"anteil_prozent_{dataset}"], width=width * 0.92,
               color=COLORS[dataset], label=f"{dataset} (n = {total:,})".replace(",", " "),
               zorder=3)
    ax.set_xticks(x, classes, rotation=35 if rotate else 0, ha="right" if rotate else "center")
    ax.set_ylabel("Anteil der Brücken [%]", color=INK)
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
    fig.savefig(path)
    plt.close(fig)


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
    ax.set_xlabel("Spannweite für K₇ [m] (logarithmisch; Werte über 1 000 m im letzten Balken)", color=INK)
    ax.set_ylabel("Anteil der Brücken [%]", color=INK)
    ax.set_title("Spannweite", loc="left", color=INK, fontsize=11)
    ax.grid(axis="y", color=GRID, linewidth=0.8, zorder=0)
    for side in ["top", "right", "left"]:
        ax.spines[side].set_visible(False)
    ax.spines["bottom"].set_color(INK_MUTED)
    ax.tick_params(colors=INK_MUTED)
    ax.legend(frameon=False, loc="upper right")
    fig.tight_layout()
    fig.savefig(path)
    plt.close(fig)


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
                     "Baustoff (KUBA-Gruppen, K₉)", "Baustoff", False),
        "brueckentyp": (distribution(features, "brueckentyp",
                                     [g for g in group_order("K_8") if g in set(features["brueckentyp"])] + [NO_DATA]),
                        "Brückentyp (KUBA-Gruppen, K₈, Basisfall)", "Brückentyp", True),
        "spannweite_klassen": (distribution(features, "spannweite_klasse", SPAN_CLASSES + [NO_DATA]),
                               "Spannweite in den Klassen von K₇", "Spannweite", False),
        "zustand": (distribution(features, "zustandsklasse", ["1", "2", "3", "4", "5", UNKNOWN_CONDITION]),
                    "Zustandsklasse (NBI umgerechnet, A18)", "Zustandsklasse", False),
        "ueberfuehrung": (distribution(features, "ueberfuehrung", group_order("K_6")),
                          "Überführung (K₆)", "Was die Brücke überquert", True),
        "tragsystem": (distribution(features, "tragsystem", SYSTEM_CLASSES),
                       "Tragsystem (K₃, nur für Balken)", "Tragsystem", False),
    }
    for name, (table, title, xlabel, rotate) in tables.items():
        # Drop classes that are empty in both datasets (e.g. "keine Angabe" for NBI materials).
        table = table[table.filter(like="anzahl").sum(axis=1) > 0]
        table.to_csv(OUTPUT_DIR / f"verteilung_{name}.csv")
        bar_chart(table, title, xlabel, OUTPUT_DIR / f"{name}.png", rotate)
    span_histogram(features, OUTPUT_DIR / "spannweite.png")

    key_figures(features).to_csv(OUTPUT_DIR / "kennwerte.csv", index=False)
    missing_values(nbi, astra, features).to_csv(OUTPUT_DIR / "fehlende_werte.csv", index=False)
    nbi_type_codes(nbi).to_csv(OUTPUT_DIR / "brueckentyp_nbi_codes.csv", index=False)

    REPORT_FIGURES_DIR.mkdir(parents=True, exist_ok=True)
    for figure in OUTPUT_DIR.glob("*.png"):
        shutil.copy2(figure, REPORT_FIGURES_DIR / figure.name)

    print(f"NBI bridges: {len(nbi):,}, ASTRA bridges: {len(astra):,}")
    print(f"Written to {OUTPUT_DIR.relative_to(PROJECT_ROOT)}:")
    for path in sorted(OUTPUT_DIR.iterdir()):
        print(f"  {path.name}")


if __name__ == "__main__":
    main()
