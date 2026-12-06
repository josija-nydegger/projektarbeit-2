"""Common look of all report figures: font, colours and saving as SVG.

Every plot script imports this module first, so all figures use the report font
Lucida Sans (from typst/fonts) and the same colours.

Figures are saved as PNG (quick look) and SVG. The report includes the SVG, which
stays sharp in the PDF. Text in the SVG is stored as outlines, so Typst does not
need the font to show it.
"""

import shutil
from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # write files only, no window

import matplotlib.pyplot as plt
from matplotlib import font_manager
from matplotlib.colors import LinearSegmentedColormap

from src.nbi_load import PROJECT_ROOT

# Same font as the report. Lucida Sans has no Unicode minus sign, so axes use the
# hyphen; subscripts (K$_8$) and powers of ten are set in the same font.
for font_file in (PROJECT_ROOT / "typst" / "fonts").glob("*.TTF"):
    font_manager.fontManager.addfont(str(font_file))
plt.rcParams.update({
    "font.family": "Lucida Sans", "font.size": 9, "axes.unicode_minus": False,
    "mathtext.fontset": "custom", "mathtext.rm": "Lucida Sans",
    "mathtext.it": "Lucida Sans", "mathtext.default": "regular",
    # No date and fixed ids in the SVG, so an unchanged figure gives an unchanged file.
    "svg.hashsalt": "bericht",
})

# Categorical slots 1 and 2 of the dataviz reference palette, checked for
# colour-blind separation and contrast on white.
NBI, ASTRA = "NBI", "ASTRA"
COLORS = {NBI: "#2a78d6", ASTRA: "#eb6834"}
INK, INK_MUTED, GRID = "#2b2b29", "#6b6a63", "#e4e3de"
# Sequential blue ramp (light -> dark) of the same palette, e.g. for hexbin counts.
BLUE_RAMP = LinearSegmentedColormap.from_list(
    "blau", ["#cde2fb", "#86b6ef", "#3987e5", "#1c5cab", "#0d366b"])

# Same unit notation on every axis.
SHARE_LABEL = "Anteil der Brücken [%]"


def style(ax: plt.Axes, grid_axis: str = "y") -> None:
    """Recessive grid and axes, no frame."""
    ax.grid(axis=grid_axis, color=GRID, linewidth=0.8, zorder=0)
    for side in ["top", "right", "left"]:
        ax.spines[side].set_visible(False)
    ax.spines["bottom"].set_color(INK_MUTED)
    ax.tick_params(colors=INK_MUTED, length=0)


def save_figure(fig: plt.Figure, path: Path, report_dir: Path | None = None, **kwargs) -> None:
    """Save as PNG and SVG (path without suffix) and copy the SVG into the report folder."""
    path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(path.with_suffix(".png"), dpi=200, **kwargs)
    fig.savefig(path.with_suffix(".svg"), metadata={"Date": None}, **kwargs)
    plt.close(fig)
    if report_dir is not None:
        report_dir.mkdir(parents=True, exist_ok=True)
        shutil.copy2(path.with_suffix(".svg"), report_dir / f"{path.stem}.svg")
