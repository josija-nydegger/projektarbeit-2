"""Design variants for the data review figures (exploration only, see notebooks/plot_designvarianten.md).

Reads the tables written by src/datensichtung.py and draws the same data in seven
other forms (A-G). The figures in results/datensichtung/ and typst/bilder/ stay unchanged.

Run from the project root (after python -m src.datensichtung):
    .venv\\Scripts\\python notebooks/plot_designvarianten.py
"""

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from matplotlib import font_manager

ROOT = Path(__file__).resolve().parents[1]
CSV = ROOT / "results" / "datensichtung"
OUT = ROOT / "results" / "designvarianten"
OUT.mkdir(parents=True, exist_ok=True)

# Same font as the report (typst/fonts).
for f in (ROOT / "typst" / "fonts").glob("*.TTF"):
    font_manager.fontManager.addfont(str(f))
# Lucida Sans has no Unicode minus sign, so use the hyphen-minus.
plt.rcParams.update({"font.family": "Lucida Sans", "font.size": 9, "axes.unicode_minus": False})

NBI, ASTRA = "#2a78d6", "#eb6834"
INK, MUTED, GRID = "#2b2b29", "#6b6a63", "#e4e3de"


def style(ax, grid_axis="x"):
    ax.grid(axis=grid_axis, color=GRID, linewidth=0.8, zorder=0)
    for s in ["top", "right", "left", "bottom"]:
        ax.spines[s].set_visible(False)
    ax.tick_params(colors=MUTED, length=0)


def load(name):
    t = pd.read_csv(CSV / f"verteilung_{name}.csv", index_col=0)
    return t


def save(fig, name):
    fig.tight_layout()
    fig.savefig(OUT / f"{name}.png", dpi=200)
    fig.savefig(OUT / f"{name}.svg")
    plt.close(fig)


# A: horizontal grouped bars with direct labels (Baustoff)
t = load("baustoff")[::-1]
y = np.arange(len(t))
fig, ax = plt.subplots(figsize=(6.3, 3.0))
h = 0.38
for off, col, ds in [(h / 2, NBI, "NBI"), (-h / 2, ASTRA, "ASTRA")]:
    v = t[f"anteil_prozent_{ds}"]
    ax.barh(y + off, v, height=h * 0.9, color=col, label=ds, zorder=3)
    for yi, vi in zip(y + off, v):
        if vi > 0:
            ax.text(vi + 1, yi, f"{vi:.1f} %".replace(".", ","), va="center", fontsize=7.5, color=MUTED)
ax.set_yticks(y, t.index, color=INK)
ax.set_xlabel("Anteil der Brücken [%]", color=INK)
ax.set_xlim(0, 100)
style(ax)
ax.legend(frameon=False, loc="lower right")
save(fig, "A_balken_horizontal_baustoff")

# B: dot / dumbbell plot (Brückentyp)
t = load("brueckentyp")
t = t.drop(index=[i for i in ["Unbekannt", "keine Angabe"] if i in t.index])[::-1]
y = np.arange(len(t))
fig, ax = plt.subplots(figsize=(6.3, 2.8))
a, b = t["anteil_prozent_NBI"], t["anteil_prozent_ASTRA"]
ax.hlines(y, np.minimum(a, b), np.maximum(a, b), color=GRID, linewidth=3, zorder=2)
ax.scatter(a, y, s=55, color=NBI, label="NBI", zorder=3, edgecolor="white", linewidth=1.5)
ax.scatter(b, y, s=55, color=ASTRA, label="ASTRA", zorder=3, edgecolor="white", linewidth=1.5)
ax.set_yticks(y, t.index, color=INK)
ax.set_xlabel("Anteil der Brücken [%]", color=INK)
style(ax)
ax.legend(frameon=False, loc="lower right", ncol=2)
save(fig, "B_punktdiagramm_brueckentyp")

# C: back-to-back bars (Baujahr), NBI left, ASTRA right
t = load("baujahr").drop(index="keine Angabe")[::-1]
y = np.arange(len(t))
fig, ax = plt.subplots(figsize=(6.3, 4.0))
ax.barh(y, -t["anteil_prozent_NBI"], color=NBI, height=0.8, zorder=3)
ax.barh(y, t["anteil_prozent_ASTRA"], color=ASTRA, height=0.8, zorder=3)
ax.set_yticks(y, t.index, color=INK)
ticks = np.arange(-40, 41, 10)
ax.set_xticks(ticks, [f"{abs(v)}" for v in ticks])
ax.set_xlim(-40, 40)
ax.axvline(0, color=MUTED, linewidth=0.8)
ax.set_xlabel("Anteil der Brücken [%]", color=INK)
ax.text(-39, len(t) - 0.4, "NBI", color=NBI, fontweight="bold", va="top")
ax.text(39, len(t) - 0.4, "ASTRA", color=ASTRA, fontweight="bold", va="top", ha="right")
style(ax)
save(fig, "C_spiegelbalken_baujahr")

# D: 100 % stacked bars with an ordinal ramp (Zustand)
t = load("zustand")
classes = ["1", "2", "3", "4", "5", "unbekannt"]
t.index = t.index.astype(str)
t = t.reindex(classes)
ramp = ["#9ec5f4", "#5598e7", "#2a78d6", "#1c5cab", "#0d366b", "#c9c8c1"]
fig, ax = plt.subplots(figsize=(6.3, 1.9))
for row, ds in enumerate(["ASTRA", "NBI"]):
    left = 0
    for c, col in zip(classes, ramp):
        v = t.loc[c, f"anteil_prozent_{ds}"]
        ax.barh(row, v, left=left, color=col, height=0.6, edgecolor="white", linewidth=1.5, zorder=3)
        if v >= 4:
            txt = "white" if col in ramp[2:5] else INK
            ax.text(left + v / 2, row, f"{v:.0f} %", ha="center", va="center", fontsize=7.5, color=txt)
        left += v
ax.set_yticks([0, 1], ["ASTRA", "NBI"], color=INK)
ax.set_xlim(0, 100)
ax.set_xlabel("Anteil der Brücken [%]", color=INK)
handles = [plt.Rectangle((0, 0), 1, 1, color=c) for c in ramp]
ax.legend(handles, ["Klasse " + c if c != "unbekannt" else c for c in classes],
          frameon=False, ncol=6, loc="upper center", bbox_to_anchor=(0.5, 1.45), fontsize=7.5)
style(ax)
save(fig, "D_gestapelt_zustand")

# E: cumulative share (Baujahr) with the K_1 limit 1967
t = load("baujahr").drop(index="keine Angabe")
labels = t.index.tolist()
x = np.arange(len(labels))
fig, ax = plt.subplots(figsize=(6.3, 3.0))
for ds, col in [("NBI", NBI), ("ASTRA", ASTRA)]:
    share = t[f"anzahl_{ds}"] / t[f"anzahl_{ds}"].sum() * 100
    cum = share.cumsum()
    ax.plot(x, cum, color=col, linewidth=2, marker="o", markersize=4, label=ds, zorder=3)
ax.set_xticks(x, labels, rotation=35, ha="right")
ax.set_ylabel("Anteil gebaut bis Ende Jahrzehnt [%]", color=INK)
ax.set_ylim(0, 100)
style(ax, "y")
ax.legend(frameon=False, loc="upper left")
save(fig, "E_summenkurve_baujahr")

# F: difference in percentage points (Brückentyp)
t = load("brueckentyp")
t = t.drop(index=[i for i in ["Unbekannt", "keine Angabe", "Hängebrücke"] if i in t.index])
d = (t["anteil_prozent_NBI"] - t["anteil_prozent_ASTRA"]).sort_values()
fig, ax = plt.subplots(figsize=(6.3, 2.6))
cols = [NBI if v > 0 else ASTRA for v in d]
ax.barh(np.arange(len(d)), d, color=cols, height=0.6, zorder=3)
for i, v in enumerate(d):
    ax.text(v + (1 if v > 0 else -1), i, f"{v:+.0f}", va="center", ha="left" if v > 0 else "right",
            fontsize=7.5, color=MUTED)
ax.set_yticks(np.arange(len(d)), d.index, color=INK)
ax.axvline(0, color=MUTED, linewidth=0.8)
ax.set_xlim(-45, 45)
ax.set_xlabel("Unterschied NBI - ASTRA [Prozentpunkte]  (blau: häufiger im NBI, orange: häufiger bei ASTRA)", color=INK, fontsize=8)
style(ax)
save(fig, "F_differenz_brueckentyp")

# G: small multiples overview (4 panels)
fig, axes = plt.subplots(2, 2, figsize=(6.3, 5.2))
for ax, (name, title) in zip(axes.flat, [("baustoff", "Baustoff"), ("brueckentyp", "Brückentyp"),
                                         ("zustand", "Zustandsklasse"), ("spannweite_klassen", "Spannweite")]):
    t = load(name)
    t = t[(t["anteil_prozent_NBI"] + t["anteil_prozent_ASTRA"]) >= 1][::-1]
    y = np.arange(len(t))
    ax.barh(y + 0.2, t["anteil_prozent_NBI"], height=0.38, color=NBI, zorder=3)
    ax.barh(y - 0.2, t["anteil_prozent_ASTRA"], height=0.38, color=ASTRA, zorder=3)
    ax.set_yticks(y, t.index.astype(str), fontsize=7.5, color=INK)
    ax.set_title(title, loc="left", fontsize=9, color=INK)
    ax.set_xlim(0, 100)
    style(ax)
fig.legend([plt.Rectangle((0, 0), 1, 1, color=NBI), plt.Rectangle((0, 0), 1, 1, color=ASTRA)],
           ["NBI", "ASTRA"], frameon=False, ncol=2, loc="lower center")
fig.supxlabel("Anteil der Brücken [%]", fontsize=8.5, color=INK, y=0.05)
fig.tight_layout(rect=(0, 0.06, 1, 1))
fig.savefig(OUT / "G_uebersicht_kleine_vielfache.png", dpi=200)
plt.close(fig)
print("ok")
