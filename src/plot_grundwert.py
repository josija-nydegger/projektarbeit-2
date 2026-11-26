"""Plot step: base value P_f * K_4 = 0.7 * H1 + 0.3 * H2 over age, one line per condition class.

Figure for chapter 2.4 of the report (condition and ageing model of KUBA, A17).
It only uses the class limits in mappings/klassengrenzen.csv (Tab. 3.23 and 3.24 of
the source document) through the same functions as the calculation core, so the
figure always shows exactly what the pipeline computes. No bridge data is needed.

Run from the project root:
    .venv\\Scripts\\python -m src.plot_grundwert

Writes PNG and SVG to results/grundlagen/ and copies the PNG to typst/bilder/grundlagen/.
"""

import shutil

import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from matplotlib.ticker import FuncFormatter

from src.factors import h1, h2, pf_k4
from src.plot_sensitivitaet import BLUE_RAMP, INK, style
from src.regression_astra import PROJECT_ROOT

OUTPUT_DIR = PROJECT_ROOT / "results" / "grundlagen"
REPORT_FIGURES_DIR = PROJECT_ROOT / "typst" / "bilder" / "grundlagen"

# The report font Lucida Sans has no minus sign, so the powers of ten on the
# y axis (10^-6) would show an empty box. Formulas in this figure therefore use
# DejaVu Sans, which has the minus sign; normal text stays in Lucida Sans.
plt.rcParams.update({"mathtext.fontset": "dejavusans", "mathtext.default": "rm"})

# Ages 0 to 120 years in whole years, as KUBA uses whole years (source document S. 44).
AGES = pd.Series(np.arange(0, 121), dtype="float64")
# Condition classes 1 and 2 have the same H1 (Tab. 3.23), so they share one line.
CLASSES = {"1 und 2": 1, "3": 3, "4": 4, "5": 5}


def main() -> None:
    h2_values = h2(AGES)
    # Light to dark: the worse the condition class, the darker the line.
    colors = BLUE_RAMP(np.linspace(0.3, 1.0, len(CLASSES)))

    fig, ax = plt.subplots(figsize=(6.3, 3.4))
    for (label, zk), color in zip(CLASSES.items(), colors):
        h1_values = h1(pd.Series(zk, index=AGES.index, dtype="float64"))
        base = pf_k4(h1_values, h2_values)
        # A value applies "up to" the age in the table, so each step ends at its limit.
        ax.plot(AGES, base, drawstyle="steps-pre", color=color, linewidth=1.8,
                label=label, zorder=3)

    ax.set_yscale("log")
    # Own labels for the powers of ten: the default ones are set in the text font,
    # which has no minus sign.
    ax.yaxis.set_major_formatter(FuncFormatter(lambda v, _: f"$10^{{{round(np.log10(v))}}}$"))
    ax.set_xlim(0, 120)
    ax.set_xlabel("Alter in Jahren", color=INK)
    ax.set_ylabel("Grundwert P$_f$K$_4$ pro Jahr", color=INK)
    style(ax, grid_axis="both")
    ax.legend(frameon=False, fontsize=8, loc="lower right", title="Zustandsklasse (H1)",
              title_fontsize=8)
    fig.tight_layout()

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    REPORT_FIGURES_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(OUTPUT_DIR / "grundwert_alter_zustand.png", dpi=200)
    fig.savefig(OUTPUT_DIR / "grundwert_alter_zustand.svg")
    plt.close(fig)
    shutil.copy(OUTPUT_DIR / "grundwert_alter_zustand.png", REPORT_FIGURES_DIR)

    # Key values for the text (min and max of the base value).
    best = pf_k4(pd.Series([1e-6]), pd.Series([h2_values.min()]))[0]
    worst = pf_k4(pd.Series([3e-5]), pd.Series([h2_values.max()]))[0]
    print(f"P_f*K_4 min {best:.3e}, max {worst:.3e}, ratio {worst / best:.1f}")


if __name__ == "__main__":
    main()
