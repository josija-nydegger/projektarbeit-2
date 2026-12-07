"""Sensitivity analysis: key figures of every variant compared with the base case.

Run from the project root after the variants are computed:
    .venv\\Scripts\\python -m src.berechnung --alle-varianten
    .venv\\Scripts\\python -m src.sensitivitaet

Writes to results/sensitivitaet/:
    kennwerte.csv     one row per variant and data set: bridges, bridges with a
                      different P_c, median and mean P_c, median relative to the
                      base case, share of bridges with P_c >= 1e-3, and the ratios
                      NBI / ASTRA of the median and of that share, each with a
                      95 % bootstrap confidence interval; also the number of
                      different P_c values and P_c at the 49th and 51st percentile,
                      which show how far apart the values around the median lie
    histogramm.csv    share of bridges per decade class of P_c (for the plots)
    uebersicht.md     table of all variants
    <variante>.md     one file per variant: what changed compared with the base case

Absolute values may be published (no confidentiality condition, see CLAUDE.md);
the normalised medians are given in addition, because the absolute values are
considered too high by the authors of the method.

Confidence intervals: both data sets are resampled with replacement (bootstrap).
Because P_c takes only a few thousand different values, a resample is drawn as
counts per value from a multinomial distribution, which is the same as drawing
bridges but much faster. The interval is the 2.5 % and 97.5 % percentile of the
ratios over all resamples. It shows the statistical uncertainty of the ratio for
the given data, not the uncertainty of the method or of the assumptions.
"""

import json

import numpy as np
import pandas as pd

from src.berechnung import RESULTS_DIR
from src.regression_astra import PROJECT_ROOT
from src.varianten import (BASISFALL, KOMBINATIONEN, VARIANTEN, ZERLEGUNG_OHNE_STRAFWERTE,
                           ZUSATZRECHNUNGEN,
                           Variante, changed_switches)

OUTPUT_DIR = PROJECT_ROOT / "results" / "sensitivitaet"
DATA_SETS = {"astra": "ASTRA", "nbi": "NBI"}
ALL_VARIANTS = VARIANTEN + ZERLEGUNG_OHNE_STRAFWERTE + ZUSATZRECHNUNGEN + KOMBINATIONEN

# High collapse probabilities: the two highest decade classes, where the data sets
# differ most (as in Proske & Sarokhan 2026, Fig. 2).
HIGH_PC = 1e-3
BOOTSTRAP_RUNS = 2000
BOOTSTRAP_SEED = 2026
CONFIDENCE = 0.95

# German description of each variant for the Markdown files.
# annahme: assumption IDs in annahmen.md; geaendert: what the variant changes;
# basisfall: the rule of the base case; betroffen: which data sets can change.
BESCHREIBUNG = {
    "zustand_nur_ueberbau": {
        "annahme": "A19",
        "geaendert": "NBI-Zustand nur aus der Überbaunote `SUPERSTRUCTURE_COND_059`. Die Umrechnung der Noten in ASTRA-Zustandsklassen bleibt gleich (A18, A20); Note N gilt weiterhin als unbekannt (ungünstigster Wert, A03).",
        "basisfall": "Massgebend ist `LOWEST_RATING`, die tiefste Note aus Fahrbahn (`058`), Überbau (`059`), Unterbau (`060`) und Durchlass (`062`).",
        "betroffen": "nur NBI; ASTRA hat eine Zustandsklasse pro Brücke.",
    },
    "stahl_367": {
        "annahme": "A25",
        "geaendert": "K_9 für Stahl = 3.67 gemäss Quelldokument (Tab. 3.28).",
        "basisfall": "K_9 für Stahl = 5.67 wie im KUBA-Code. Das Quelldokument senkt den Wert auf 3.67, weil alte Stahlfachwerke in der Schweiz selten sind; diese Begründung trifft auf die USA nicht zu.",
        "betroffen": "ASTRA (Stahlkonstruktion) und NBI (`043A` = 3, 4, 9).",
    },
    "k8_taricska": {
        "annahme": "A26",
        "geaendert": "NBI-Brückentypen mit allen 14 Typen aus Tab. 3.27 des Quelldokuments (Taricska, Abb. 3-12), Spalte `k8_gruppe_variante` in `mappings/brueckentyp_nbi.csv`, z. B. Kastenbalken 0.04, Fachwerk 2.2 bzw. 3.6. K_3 folgt weiterhin den Gruppen des Basisfalls (A28).",
        "basisfall": "Nur die KUBA-Gruppen (Platte, Plattenbalken, Balken, Bogen, Rahmen, Andere, Hängebrücke, Unbekannt).",
        "betroffen": "nur NBI; die KUBA-Typen von ASTRA haben keine Entsprechung in den zusätzlichen Typen.",
    },
    "teebeam_ohne_k3": {
        "annahme": "A32",
        "geaendert": "Tee Beams (`043B` = 04, Gruppe Plattenbalken) erhalten kein K_3 (nicht definiert, zählt als 1).",
        "basisfall": "Tee Beams tragen statisch wie Balken und erhalten K_3: Einfeldträger 1, Durchlaufträger 0.014.",
        "betroffen": "nur NBI.",
    },
    "k6_kuba_reihenfolge": {
        "annahme": "A31",
        "geaendert": "ASTRA-Brücken mit mehreren „Überquert“-Einträgen erhalten den ersten Eintrag in der Reihenfolge des Tabellenblatts, wie im KUBA-Code.",
        "basisfall": "Ist einer der Einträge ein Gewässer (Fluss, Gewässer, Kanal), ist dieses massgebend (K_6 = 8.7), weil Hochwasser die Einstürze dominiert.",
        "betroffen": "nur ASTRA; im NBI gibt es pro Brücke einen Code `042B`.",
    },
    "k1_nur_baujahr": {
        "annahme": "A21",
        "geaendert": "ASTRA: K_1 nur aus dem Baujahr, das Normjahr wird nicht verwendet. Damit gilt für beide Datensätze dieselbe Regel.",
        "basisfall": "ASTRA: Jahr der Belastungsnorm, ersatzweise Baujahr (A02). NBI: immer Baujahr, weil kein Normjahr erfasst ist.",
        "betroffen": "nur ASTRA.",
    },
    "k1_grenzen_minus5": {
        "annahme": "A39",
        "geaendert": "NBI: alle Klassengrenzen von K_1 fünf Jahre früher (1962, 1968, 1974, 1980, 1998). Reine Sensitivität; eine Quelle für amerikanische Normgenerationen liegt nicht vor.",
        "basisfall": "Schweizer Normgenerationen 1967, 1973, 1979, 1985, 2003 mit dem Baujahr (A21).",
        "betroffen": "nur NBI.",
    },
    "k1_grenzen_plus5": {
        "annahme": "A39",
        "geaendert": "NBI: alle Klassengrenzen von K_1 fünf Jahre später (1972, 1978, 1984, 1990, 2008). Reine Sensitivität; eine Quelle für amerikanische Normgenerationen liegt nicht vor.",
        "basisfall": "Schweizer Normgenerationen 1967, 1973, 1979, 1985, 2003 mit dem Baujahr (A21).",
        "betroffen": "nur NBI.",
    },
    "einfeld_bis_22m": {
        "annahme": "A37",
        "geaendert": "NBI-Balken ohne Angabe zur Durchlaufwirkung (`043A` = 7 Holz, 8 Mauerwerk, 9 Eisen/Aluminium, 0 Andere): Spannweite unter 22 m → Einfeldträger (K_3 = 1), ab 22 m → Durchlaufträger (K_3 = 0.014). Ohne Spannweite bleibt es beim Einfeldträger. Regel aus Proske & Sarokhan (2026), dort im Basisfall; die Variante mit 30 m wird nicht gerechnet (Entscheid Student).",
        "basisfall": "Ohne Angabe zur Durchlaufwirkung gilt immer Einfeldträger (ungünstigster Wert, A28).",
        "betroffen": "nur NBI; bei ASTRA ist das Tragsystem jedes Balkens im Typ-Code erfasst.",
    },
    "unbekannt_als_balken": {
        "annahme": "A38",
        "geaendert": "Unbekannte Brückentypen (K_8-Gruppe Unbekannt oder ohne Angabe; im NBI `043B` = 18, 20 oder leer) gelten als Balken (K_8 = 1); damit gilt auch K_3 nach `043A` (A28). Nach Proske & Sarokhan (2026), Variante 2.",
        "basisfall": "Unbekannter Brückentyp → K_8 = 0.4 (A07), kein K_3.",
        "betroffen": "nur NBI; ASTRA hat keine Brücke mit unbekanntem Typ.",
    },
    "unbekannt_als_plattenbalken": {
        "annahme": "A38",
        "geaendert": "Unbekannte Brückentypen (K_8-Gruppe Unbekannt oder ohne Angabe; im NBI `043B` = 18, 20 oder leer) gelten als Plattenbalken (K_8 = 0.5); damit gilt auch K_3 nach `043A` (A28, A32). Nach Proske & Sarokhan (2026), Variante 3.",
        "basisfall": "Unbekannter Brückentyp → K_8 = 0.4 (A07), kein K_3.",
        "betroffen": "nur NBI; ASTRA hat keine Brücke mit unbekanntem Typ.",
    },
    "unbekannt_als_platte": {
        "annahme": "A38",
        "geaendert": "Unbekannte Brückentypen (K_8-Gruppe Unbekannt oder ohne Angabe; im NBI `043B` = 18, 20 oder leer) gelten als Platte (K_8 = 0.5), ohne K_3. Nach Proske & Sarokhan (2026), Variante 4.",
        "basisfall": "Unbekannter Brückentyp → K_8 = 0.4 (A07), kein K_3.",
        "betroffen": "nur NBI; ASTRA hat keine Brücke mit unbekanntem Typ.",
    },
    "mit_durchlaessen": {
        "annahme": "A12, A36",
        "geaendert": "NBI mit den Durchlässen (`043B` = 19, `data/processed/nbi_2024_alle.parquet`). Ihr Brückentyp gilt als unbekannt (K_8 = 0.4, A36); K_3 gilt nicht (kein Balken); alle übrigen Faktoren wie bei den anderen Brücken.",
        "basisfall": "Durchlässe sind ausgeschlossen (A12), weil ASTRA keinen Typ „Durchlass“ kennt.",
        "betroffen": "nur NBI; die Variante hat mehr Brücken, deshalb wird die Anzahl geänderter Brücken nicht angegeben.",
    },
    "ohne_strafwerte": {
        "annahme": "A42",
        "geaendert": "Keine Strafwerte für fehlende Angaben: Unbekannte Überführung (K_6), unbekannter Baustoff (K_9) und unbekannte Zustandsklasse (H1; ASTRA leer, 9, 91; NBI Note N oder leer) erhalten die häufigste bekannte Klasse desselben Datensatzes. ASTRA: Verkehr (K_6 = 5), Beton (K_9 = 1), Zustandsklasse 2; NBI: Gewässer (K_6 = 8.7, also unverändert), Zustandsklasse 2. Fehlendes Baujahr (H2, K_1), fehlende Spannweite (25 m, A06) und unbekannter Brückentyp (A38) bleiben wie im Basisfall; „Andere Bauart“ bzw. `043A` = 0 gilt als bekannte Angabe und bleibt bei 6.67.",
        "basisfall": "Fehlende Angaben erhalten wie in KUBA den ungünstigsten Wert: K_6 = 8.7 (A05), K_9 = 6.67 (A08), H1 = 3e-5 (A03, A20).",
        "betroffen": "vor allem ASTRA (3 439 Brücken ohne „Überquert“, 459 ohne Baustoff, 201 ohne gültige Zustandsklasse); im NBI nur die 572 Brücken ohne Zustandsnote.",
    },
    "ohne_strafwerte_nur_k6": {
        "annahme": "A42 (Zerlegung)",
        "geaendert": "Wie `ohne_strafwerte`, aber nur für die Überführung: unbekannte Überführung erhält die häufigste bekannte Klasse (ASTRA Verkehr, K_6 = 5; NBI Gewässer, unverändert). Baustoff und Zustand wie im Basisfall.",
        "basisfall": "Unbekannte Überführung → K_6 = 8.7 (A05).",
        "betroffen": "nur ASTRA (3 439 Brücken ohne „Überquert“).",
    },
    "ohne_strafwerte_nur_k9": {
        "annahme": "A42 (Zerlegung)",
        "geaendert": "Wie `ohne_strafwerte`, aber nur für den Baustoff: unbekannter Baustoff erhält die häufigste bekannte Klasse (Beton, K_9 = 1). Überführung und Zustand wie im Basisfall.",
        "basisfall": "Unbekannter Baustoff → K_9 = 6.67 (A08).",
        "betroffen": "nur ASTRA (459 Brücken ohne Baustoff); im NBI fehlt der Baustoff nie.",
    },
    "ohne_strafwerte_nur_zustand": {
        "annahme": "A42 (Zerlegung)",
        "geaendert": "Wie `ohne_strafwerte`, aber nur für den Zustand: unbekannte Zustandsklasse erhält die häufigste bekannte Klasse (Zustandsklasse 2, H1 = 1e-6). Überführung und Baustoff wie im Basisfall.",
        "basisfall": "Unbekannte Zustandsklasse → H1 = 3e-5 (A03, A20).",
        "betroffen": "ASTRA (201 Brücken ohne gültige Zustandsklasse) und NBI (572 Brücken ohne Zustandsnote).",
    },
    "stahltraeger_als_verbund": {
        "annahme": "A44 (Zusatzrechnung zu A33)",
        "geaendert": "NBI-Stahlbrücken mit Trägern (`043A` = 3/4, `043B` = 02) gelten als Verbund (K_9 = 1) statt als Stahl (5.67). Obere Grenze, weil nur ein Teil davon tatsächlich als Verbundträger wirkt; nicht Teil der Kombinationen.",
        "basisfall": "Stahlträgerbrücken werden als Stahl gerechnet (K_9 = 5.67, A25, A33).",
        "betroffen": "nur NBI (Stahlträgerbrücken); ASTRA unverändert.",
    },
    "kombiniert_unguenstig": {
        "annahme": "A40 (A19, A21, A25, A26, A39)",
        "geaendert": "Kombination aller Varianten, die das Verhältnis Median NBI / Median ASTRA einzeln senken: NBI-Zustand nur Überbau, K_1-Grenzen für das NBI 5 Jahre früher, NBI-Brückentypen nach Taricska, ASTRA-K_1 nur aus dem Baujahr, Stahl 3.67. Ungünstigster Fall für die Aussage, dass die amerikanischen Brücken höher liegen.",
        "basisfall": "Alle Annahmen wie im Basisfall.",
        "betroffen": "NBI und ASTRA.",
    },
    "kombiniert_unguenstig_ohne_taricska": {
        "annahme": "A40 (A19, A21, A25, A39)",
        "geaendert": "Wie `kombiniert_unguenstig`, aber ohne die Brückentypen nach Taricska, weil diese Variante nur die NBI-Typen ändert und damit den gleichen Faktorsatz für beide Datensätze verletzt (A26).",
        "basisfall": "Alle Annahmen wie im Basisfall.",
        "betroffen": "NBI und ASTRA.",
    },
}


def decade_class(pc: pd.Series) -> pd.Series:
    """Lower limit of the decade class, e.g. 3.2e-5 -> -5 (class 1e-5 to 1e-4)."""
    return np.floor(np.log10(pc)).astype(int)


def _resampled_counts(pc: pd.Series, rng: np.random.Generator) -> tuple[np.ndarray, np.ndarray]:
    """Sorted distinct P_c values and BOOTSTRAP_RUNS resampled counts per value."""
    values, counts = np.unique(pc.to_numpy(), return_counts=True)
    resampled = rng.multinomial(len(pc), counts / len(pc), size=BOOTSTRAP_RUNS)
    return values, resampled


def median_from_counts(values: np.ndarray, counts: np.ndarray) -> np.ndarray:
    """Median of each resample (row of counts per sorted value), as pandas median()."""
    n = counts[0].sum()
    cumulative = counts.cumsum(axis=1)

    def value_at(position: int) -> np.ndarray:
        # value of the bridge at this position (counted from 1) in the sorted resample
        return values[(cumulative < position).sum(axis=1)]

    if n % 2:
        return value_at((n + 1) // 2)
    return (value_at(n // 2) + value_at(n // 2 + 1)) / 2


def bootstrap_ratios(pc_nbi: pd.Series, pc_astra: pd.Series, seed: int) -> dict[str, float]:
    """95 % bootstrap intervals of median NBI / median ASTRA and of the share ratio."""
    rng = np.random.default_rng(seed)
    medians, shares = {}, {}
    for key, pc in (("nbi", pc_nbi), ("astra", pc_astra)):
        values, counts = _resampled_counts(pc, rng)
        medians[key] = median_from_counts(values, counts)
        shares[key] = counts[:, values >= HIGH_PC].sum(axis=1) / len(pc)
    tail = (1 - CONFIDENCE) / 2
    median_ratio = medians["nbi"] / medians["astra"]
    share_ratio = shares["nbi"] / shares["astra"]
    return {
        "median_nbi_zu_astra_vb_von": np.quantile(median_ratio, tail),
        "median_nbi_zu_astra_vb_bis": np.quantile(median_ratio, 1 - tail),
        "anteil_nbi_zu_astra_vb_von": np.quantile(share_ratio, tail),
        "anteil_nbi_zu_astra_vb_bis": np.quantile(share_ratio, 1 - tail),
    }


def key_figures(variante: Variante, base: dict[str, pd.Series]) -> tuple[list[dict], dict]:
    """Key figures per data set for one variant, and its P_c per data set."""
    rows, pcs = [], {}
    for key, label in DATA_SETS.items():
        pc = pd.read_parquet(RESULTS_DIR / f"{key}_{variante.name}.parquet", columns=["pc"])["pc"]
        pcs[key] = pc
        same_bridges = len(pc) == len(base[key])
        changed = (~np.isclose(pc, base[key], rtol=1e-12, atol=0)).sum() if same_bridges else None
        rows.append({
            "variante": variante.name,
            "datensatz": label,
            "bruecken": len(pc),
            "bruecken_geaendert": changed,
            "median_pc": pc.median(),
            "mittel_pc": pc.mean(),
            "median_zu_basisfall": pc.median() / base[key].median(),
            "anteil_ab_1e-3": (pc >= HIGH_PC).mean(),
            # How far apart the values around the median lie: with few different
            # values and large gaps, a small shift of bridges makes the median jump.
            "verschiedene_pc": pc.nunique(),
            "pc_perzentil_49": pc.quantile(0.49),
            "pc_perzentil_51": pc.quantile(0.51),
        })
    ratios = {
        "median_nbi_zu_astra": pcs["nbi"].median() / pcs["astra"].median(),
        "anteil_nbi_zu_astra": (pcs["nbi"] >= HIGH_PC).mean() / (pcs["astra"] >= HIGH_PC).mean(),
    }
    # The same seed for every variant, so differences between variants do not come
    # from different random draws.
    ratios |= bootstrap_ratios(pcs["nbi"], pcs["astra"], BOOTSTRAP_SEED)
    for row in rows:
        row |= ratios
    return rows, pcs


def histogram(variante: Variante, pcs: dict[str, pd.Series]) -> pd.DataFrame:
    """Share of bridges per decade class of P_c, per data set."""
    parts = []
    for key, label in DATA_SETS.items():
        shares = decade_class(pcs[key]).value_counts(normalize=True).sort_index()
        parts.append(pd.DataFrame({
            "variante": variante.name, "datensatz": label,
            "klasse_log10_von": shares.index, "anteil": shares.to_numpy(),
        }))
    return pd.concat(parts, ignore_index=True)


def _number(value: float) -> str:
    """Number for the Markdown tables: scientific for P_c, plain for factors."""
    return f"{value:.3e}" if abs(value) < 0.01 else f"{value:.3f}"


def _ratio(rows: pd.DataFrame, column: str) -> str:
    return f"{rows[column].iloc[0]:.2f}"


def _interval(rows: pd.DataFrame, column: str) -> str:
    return f"{rows[f'{column}_vb_von'].iloc[0]:.2f}–{rows[f'{column}_vb_bis'].iloc[0]:.2f}"


def variant_markdown(variante: Variante, figures: pd.DataFrame, rechenjahr: int) -> str:
    text = BESCHREIBUNG[variante.name]
    base = figures[figures["variante"] == BASISFALL.name].set_index("datensatz")
    own = figures[figures["variante"] == variante.name].set_index("datensatz")
    lines = [
        f"# Variante `{variante.name}`",
        "",
        f"Annahme: {text['annahme']} (siehe `annahmen.md`).",
        f"Schalter in `src/varianten.py`: `{json.dumps(changed_switches(variante), ensure_ascii=False)}`.",
        "Alle anderen Annahmen wie im Basisfall.",
        "",
        "## Änderung gegenüber dem Basisfall",
        "",
        f"- **Variante:** {text['geaendert']}",
        f"- **Basisfall:** {text['basisfall']}",
        f"- **Betroffen:** {text['betroffen']}",
        "",
        f"## Ergebnis (Rechenjahr {rechenjahr})",
        "",
        "| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |",
        "|---|---|---|---|---|---|",
    ]
    for label in DATA_SETS.values():
        changed = own.loc[label, "bruecken_geaendert"]
        changed_text = "–" if pd.isna(changed) else f"{int(changed):,}".replace(",", " ")
        lines.append(
            f"| {label} | {int(own.loc[label, 'bruecken']):,} | {changed_text} | "
            f"{_number(base.loc[label, 'median_pc'])} | {_number(own.loc[label, 'median_pc'])} | "
            f"{own.loc[label, 'median_zu_basisfall']:.3f} |".replace(",", " "))
    lines += [
        "",
        "| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |",
        "|---|---|---|---|",
        f"| Median | {_ratio(base, 'median_nbi_zu_astra')} | {_ratio(own, 'median_nbi_zu_astra')} | "
        f"{_interval(own, 'median_nbi_zu_astra')} |",
        f"| Anteil P_c ≥ 10⁻³ (NBI {own.loc['NBI', 'anteil_ab_1e-3']:.1%}, ASTRA "
        f"{own.loc['ASTRA', 'anteil_ab_1e-3']:.1%}) | {_ratio(base, 'anteil_nbi_zu_astra')} | "
        f"{_ratio(own, 'anteil_nbi_zu_astra')} | {_interval(own, 'anteil_nbi_zu_astra')} |",
        "",
        "## Dateien",
        "",
        f"- Ergebnisse pro Brücke: `results/pc/astra_{variante.name}.parquet`, "
        f"`results/pc/nbi_{variante.name}.parquet` (alle Faktoren und P_c)",
        f"- Metadaten: `results/pc/meta_{variante.name}.json`",
        "- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, "
        "`results/sensitivitaet/histogramm.csv`",
        "- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`",
        "",
    ]
    return "\n".join(lines)


def overview_markdown(figures: pd.DataFrame, rechenjahr: int) -> str:
    wide = figures.pivot(index="variante", columns="datensatz",
                         values=["median_pc", "median_zu_basisfall", "bruecken_geaendert"])
    per_variant = figures.groupby("variante").first()
    lines = [
        "# Sensitivitätsanalyse: Übersicht",
        "",
        f"Rechenjahr {rechenjahr}. Jede Variante ändert genau eine Annahme gegenüber dem Basisfall, "
        "die Kombinationen mehrere (A40). Die Varianten `ohne_strafwerte_nur_*` zerlegen die "
        "Variante ohne Strafwerte nach der fehlenden Angabe (A42).",
        "VB: 95 %-Vertrauensbereich aus dem Bootstrap (nur statistische Unsicherheit der Daten).",
        "Absolute Werte gelten als überhöht und sind relativ zu interpretieren (CLAUDE.md); "
        "deshalb sind die Mediane zusätzlich auf den Basisfall bzw. auf ASTRA normiert.",
        "Einzelheiten pro Variante in den Dateien `<variante>.md`.",
        "",
        "| Variante | Annahme | Median NBI | NBI / Basisfall | NBI geändert | Median ASTRA | ASTRA / Basisfall | ASTRA geändert | Median NBI / ASTRA (VB) | Anteil ≥ 10⁻³ NBI / ASTRA (VB) |",
        "|---|---|---|---|---|---|---|---|---|---|",
    ]
    for variante in ALL_VARIANTS:
        name = variante.name
        assumption = BESCHREIBUNG[name]["annahme"] if name in BESCHREIBUNG else "–"
        changed = {}
        for label in DATA_SETS.values():
            value = wide.loc[name, ("bruecken_geaendert", label)]
            changed[label] = "–" if pd.isna(value) else f"{int(value):,}".replace(",", " ")
        link = name if variante == BASISFALL else f"[{name}]({name}.md)"
        lines.append(
            f"| {link} | {assumption} | {_number(wide.loc[name, ('median_pc', 'NBI')])} | "
            f"{wide.loc[name, ('median_zu_basisfall', 'NBI')]:.3f} | {changed['NBI']} | "
            f"{_number(wide.loc[name, ('median_pc', 'ASTRA')])} | "
            f"{wide.loc[name, ('median_zu_basisfall', 'ASTRA')]:.3f} | {changed['ASTRA']} | "
            f"{_ratio(per_variant.loc[[name]], 'median_nbi_zu_astra')} "
            f"({_interval(per_variant.loc[[name]], 'median_nbi_zu_astra')}) | "
            f"{_ratio(per_variant.loc[[name]], 'anteil_nbi_zu_astra')} "
            f"({_interval(per_variant.loc[[name]], 'anteil_nbi_zu_astra')}) |")
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    meta = json.loads((RESULTS_DIR / f"meta_{BASISFALL.name}.json").read_text(encoding="utf-8"))
    rechenjahr = meta["rechenjahr"]
    base = {key: pd.read_parquet(RESULTS_DIR / f"{key}_{BASISFALL.name}.parquet",
                                 columns=["pc"])["pc"] for key in DATA_SETS}
    rows, histograms = [], []
    for variante in ALL_VARIANTS:
        variant_meta = json.loads(
            (RESULTS_DIR / f"meta_{variante.name}.json").read_text(encoding="utf-8"))
        assert variant_meta["rechenjahr"] == rechenjahr, "variants from different years (A01)"
        variant_rows, pcs = key_figures(variante, base)
        rows += variant_rows
        histograms.append(histogram(variante, pcs))
    figures = pd.DataFrame(rows)
    figures["bruecken_geaendert"] = figures["bruecken_geaendert"].astype("Int64")

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    figures.to_csv(OUTPUT_DIR / "kennwerte.csv", index=False)
    pd.concat(histograms, ignore_index=True).to_csv(OUTPUT_DIR / "histogramm.csv", index=False)
    for variante in ALL_VARIANTS:
        if variante != BASISFALL:
            (OUTPUT_DIR / f"{variante.name}.md").write_text(
                variant_markdown(variante, figures, rechenjahr), encoding="utf-8")
    (OUTPUT_DIR / "uebersicht.md").write_text(
        overview_markdown(figures, rechenjahr), encoding="utf-8")
    # Short summary for the console (the Windows console cannot show all characters of the Markdown).
    columns = ["median_nbi_zu_astra", "median_nbi_zu_astra_vb_von", "median_nbi_zu_astra_vb_bis",
               "anteil_nbi_zu_astra", "anteil_nbi_zu_astra_vb_von", "anteil_nbi_zu_astra_vb_bis"]
    print(figures.groupby("variante", sort=False)[columns].first().round(2).to_string())
    print(f"Written to {OUTPUT_DIR.relative_to(PROJECT_ROOT)}")


if __name__ == "__main__":
    main()
