"""Comparison of the factors between NBI and ASTRA in the base case.

Run from the project root after the base case is computed:
    .venv\\Scripts\\python -m src.berechnung
    .venv\\Scripts\\python -m src.faktorvergleich

Writes to results/faktorvergleich/:
    kennwerte_pc.csv   P_c per data set: median, mean, geometric mean, share of
                       bridges with P_c >= 1e-3, and the ratio NBI / ASTRA of each
    faktoren.csv       each factor per data set: median, mean, geometric mean, and
                       the ratio NBI / ASTRA of the geometric means
    anteile.csv        share of bridges per factor value, per data set
    kontext.csv        age and condition class, which explain P_f * K_4
    unsicherheit_pc.csv  spread and uncertainty of P_c per data set: standard
                       deviation, standard error and 95 % interval of the mean
                       (normal approximation and bootstrap), standard error and
                       95 % interval of the median (bootstrap), and a row with the
                       ratio NBI / ASTRA of the means and its bootstrap interval

Why the geometric mean: most factors take only a few values, so their medians are
often equal in both data sets and say little. P_c is a product of factors, so the
geometric mean of P_c is exactly the product of the geometric means of the factors.
The ratios NBI / ASTRA of the factors therefore multiply to the ratio of P_c and
show how much each factor contributes to the difference.
K_3 counts as 1 where it is not defined (not a beam, A04), as in the product.
"""

import numpy as np
import pandas as pd

from src.berechnung import RESULTS_DIR
from src.regression_astra import PROJECT_ROOT
from src.sensitivitaet import (BOOTSTRAP_SEED, CONFIDENCE, HIGH_PC, _resampled_counts,
                               median_from_counts)
from src.varianten import BASISFALL

OUTPUT_DIR = PROJECT_ROOT / "results" / "faktorvergleich"
DATA_SETS = {"nbi": "NBI", "astra": "ASTRA"}

# Factors of the product P_c (P_f * K_4 combines condition H1 and age H2).
PRODUCT_FACTORS = ["pf_k4", "k1", "k3", "k6", "k7", "k8", "k9", "k11", "k13"]
# H1 and H2 are parts of P_f * K_4; shown for explanation, not part of the product.
PARTS = ["h1", "h2"]
COLUMNS = PRODUCT_FACTORS + PARTS + ["pc", "alter", "zustandsklasse"]


def load_base_case() -> dict[str, pd.DataFrame]:
    """Base case results with an undefined K_3 counted as 1 (A04)."""
    results = {}
    for key, label in DATA_SETS.items():
        table = pd.read_parquet(RESULTS_DIR / f"{key}_{BASISFALL.name}.parquet", columns=COLUMNS)
        table["k3"] = table["k3"].fillna(1)
        results[label] = table
    return results


def geometric_mean(values: pd.Series) -> float:
    return float(np.exp(np.log(values).mean()))


def factor_table(results: dict[str, pd.DataFrame]) -> pd.DataFrame:
    """Median, mean and geometric mean of each factor and of P_c, per data set."""
    rows = []
    for column in PRODUCT_FACTORS + PARTS + ["pc"]:
        row = {"faktor": column, "im_produkt": column in PRODUCT_FACTORS or column == "pc"}
        for label, table in results.items():
            row[f"median_{label}"] = table[column].median()
            row[f"mittel_{label}"] = table[column].mean()
            row[f"geo_mittel_{label}"] = geometric_mean(table[column])
        row["geo_mittel_nbi_zu_astra"] = row["geo_mittel_NBI"] / row["geo_mittel_ASTRA"]
        rows.append(row)
    return pd.DataFrame(rows)


def pc_figures(results: dict[str, pd.DataFrame]) -> pd.DataFrame:
    """Key figures of P_c per data set and their ratio NBI / ASTRA."""
    figures = {
        label: {
            "median": table["pc"].median(),
            "mittel": table["pc"].mean(),
            "geo_mittel": geometric_mean(table["pc"]),
            "anteil_ab_1e-3": (table["pc"] >= HIGH_PC).mean(),
            "bruecken": len(table),
        }
        for label, table in results.items()
    }
    table = pd.DataFrame(figures).rename_axis("kennwert").reset_index()
    table["nbi_zu_astra"] = table["NBI"] / table["ASTRA"]
    return table


def pc_uncertainty(results: dict[str, pd.DataFrame]) -> pd.DataFrame:
    """Spread of P_c and uncertainty of its mean and median, per data set.

    Requested by the supervisor (mail 07.11.): the mean of ASTRA lies far above the
    median, so the spread and the standard errors belong in the report.
    The standard error of the mean follows from the standard deviation (s / sqrt(n)).
    The median has no such simple formula, so its standard error is the standard
    deviation of the bootstrap medians. P_c is very skewed, so the bootstrap interval
    of the mean is given in addition to the normal approximation (mean +- 1.96 SE).
    The bootstrap is the same as in src/sensitivitaet.py (same seed, NBI first), so the
    median intervals here give the same ratio interval as in kennwerte.csv.
    """
    rng = np.random.default_rng(BOOTSTRAP_SEED)
    tail = (1 - CONFIDENCE) / 2
    z = 1.959964  # 97.5 % quantile of the standard normal distribution
    rows, boot_means = [], {}
    for label, table in results.items():
        pc = table["pc"]
        n = len(pc)
        values, counts = _resampled_counts(pc, rng)
        means = counts @ values / n
        medians = median_from_counts(values, counts)
        boot_means[label] = means
        std = pc.std()  # sample standard deviation (n - 1)
        se_mean = std / np.sqrt(n)
        rows.append({
            "datensatz": label,
            "bruecken": n,
            "mittel": pc.mean(),
            "standardabweichung": std,
            "variationskoeffizient": std / pc.mean(),
            "standardfehler_mittel": se_mean,
            "mittel_vb_normal_von": pc.mean() - z * se_mean,
            "mittel_vb_normal_bis": pc.mean() + z * se_mean,
            "mittel_vb_bootstrap_von": np.quantile(means, tail),
            "mittel_vb_bootstrap_bis": np.quantile(means, 1 - tail),
            "median": pc.median(),
            "standardfehler_median": medians.std(ddof=1),
            "median_vb_bootstrap_von": np.quantile(medians, tail),
            "median_vb_bootstrap_bis": np.quantile(medians, 1 - tail),
        })
    ratio = boot_means["NBI"] / boot_means["ASTRA"]
    rows.append({
        "datensatz": "NBI / ASTRA",
        "mittel": rows[0]["mittel"] / rows[1]["mittel"],
        "mittel_vb_bootstrap_von": np.quantile(ratio, tail),
        "mittel_vb_bootstrap_bis": np.quantile(ratio, 1 - tail),
    })
    return pd.DataFrame(rows)


def value_shares(results: dict[str, pd.DataFrame]) -> pd.DataFrame:
    """Share of bridges per value of each factor with few values."""
    parts = []
    for column in ["k1", "k3", "k6", "k8", "k9", "zustandsklasse"]:
        shares = pd.DataFrame({
            label: table[column].value_counts(normalize=True, dropna=False)
            for label, table in results.items()
        }).fillna(0)
        shares.index.name = "wert"
        parts.append(shares.reset_index().assign(faktor=column))
    return pd.concat(parts, ignore_index=True)[["faktor", "wert", "NBI", "ASTRA"]]


def context(results: dict[str, pd.DataFrame]) -> pd.DataFrame:
    """Age and condition, which explain the factor P_f * K_4."""
    rows = []
    for label, table in results.items():
        rows.append({
            "datensatz": label,
            "alter_median": table["alter"].median(),
            "alter_mittel": table["alter"].mean(),
            "anteil_zustandsklasse_3_bis_5": table["zustandsklasse"].isin([3, 4, 5]).mean(),
            "anteil_zustand_unbekannt": table["zustandsklasse"].isna().mean(),
        })
    return pd.DataFrame(rows)


def main() -> None:
    results = load_base_case()
    factors = factor_table(results)
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    pc_figures(results).to_csv(OUTPUT_DIR / "kennwerte_pc.csv", index=False)
    factors.to_csv(OUTPUT_DIR / "faktoren.csv", index=False)
    value_shares(results).to_csv(OUTPUT_DIR / "anteile.csv", index=False)
    context(results).to_csv(OUTPUT_DIR / "kontext.csv", index=False)
    uncertainty = pc_uncertainty(results)
    uncertainty.to_csv(OUTPUT_DIR / "unsicherheit_pc.csv", index=False)

    product = factors.loc[factors["faktor"].isin(PRODUCT_FACTORS), "geo_mittel_nbi_zu_astra"].prod()
    pc_ratio = factors.loc[factors["faktor"] == "pc", "geo_mittel_nbi_zu_astra"].iloc[0]
    print(factors[["faktor", "median_NBI", "median_ASTRA", "geo_mittel_nbi_zu_astra"]]
          .round(4).to_string(index=False))
    print(f"Product of the factor ratios {product:.4f} = ratio of P_c {pc_ratio:.4f}")
    print(f"Written to {OUTPUT_DIR.relative_to(PROJECT_ROOT)}")


if __name__ == "__main__":
    main()
