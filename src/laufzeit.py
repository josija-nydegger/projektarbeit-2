"""Measure the run time of the pipeline, step by step, for the report.

Run from the project root:  .venv\\Scripts\\python -m src.laufzeit

Writes results/laufzeit/laufzeit.csv (one row per step and data set) and
results/laufzeit/laufzeit_meta.json (computer, Python and package versions).

The repeated steps (load Parquet, map, factors, write) run several times and the
median is reported, because single measurements vary with the load of the computer.
Reading the raw files is done only once per data set (it takes about half a minute).
Result files are written to a temporary folder, so results/pc/ stays unchanged.
"""

import json
import os
import platform
import statistics
import tempfile
import time
from datetime import datetime
from pathlib import Path

import numpy as np
import pandas as pd

from src.astra_clean import clean_astra
from src.astra_load import load_astra_raw
from src.berechnung import load_astra, load_nbi
from src.compute_pc import compute_pc
from src.mapping import map_astra, map_nbi
from src.nbi_clean import clean_nbi, exclude_culverts
from src.nbi_load import load_nbi_raw
from src.regression_astra import PROJECT_ROOT, load_reference, vergleich_mit_referenz
from src.varianten import BASISFALL, VARIANTEN

OUTPUT_DIR = PROJECT_ROOT / "results" / "laufzeit"
REPETITIONS = 5


def measure(function, repetitions: int) -> tuple[list[float], object]:
    """Run time in seconds of each repetition, and the result of the last one."""
    seconds = []
    for _ in range(repetitions):
        start = time.perf_counter()
        result = function()
        seconds.append(time.perf_counter() - start)
    return seconds, result


def row(step: str, data_set: str, bridges: int, seconds: list[float],
        einmalig: bool = False) -> dict:
    return {
        "schritt": step,
        "datensatz": data_set,
        "bruecken": bridges,
        "wiederholungen": len(seconds),
        "median_s": statistics.median(seconds),
        "min_s": min(seconds),
        "max_s": max(seconds),
        "einmalig": einmalig,
    }


def main() -> None:
    rows = []

    # One-time preparation: raw files -> cleaned table (src/prepare_*.py).
    seconds, (raw, _) = measure(load_nbi_raw, 1)
    nbi_clean_seconds, nbi_all = measure(lambda: clean_nbi(raw), 1)
    rows.append(row("Rohdaten einlesen (txt)", "NBI", len(raw), seconds, True))
    rows.append(row("Bereinigen", "NBI", len(exclude_culverts(nbi_all)), nbi_clean_seconds, True))
    del raw, nbi_all
    seconds, astra_raw = measure(load_astra_raw, 1)
    rows.append(row("Rohdaten einlesen (Excel)", "ASTRA", len(astra_raw[0]), seconds, True))
    seconds, _ = measure(lambda: clean_astra(*astra_raw), 1)
    rows.append(row("Bereinigen", "ASTRA", len(astra_raw[0]), seconds, True))

    # Pipeline on the Parquet files (src/berechnung.py).
    seconds, astra = measure(load_astra, REPETITIONS)
    rows.append(row("Parquet laden", "ASTRA", len(astra), seconds))
    seconds, nbi = measure(load_nbi, REPETITIONS)
    rows.append(row("Parquet laden", "NBI", len(nbi), seconds))

    with tempfile.TemporaryDirectory() as folder:
        for data_set, bridges, map_step in [("ASTRA", astra, map_astra), ("NBI", nbi, map_nbi)]:
            for variante in [v for v in VARIANTEN if not v.mit_durchlaessen]:
                label = f"{data_set} ({variante.name})"
                seconds, mapped = measure(lambda: map_step(bridges, variante), REPETITIONS)
                rows.append(row("map", label, len(bridges), seconds))
                seconds, result = measure(lambda: compute_pc(mapped), REPETITIONS)
                rows.append(row("factors + compute_pc", label, len(bridges), seconds))
                target = Path(folder) / f"{data_set}_{variante.name}.parquet"
                seconds, _ = measure(lambda: result.to_parquet(target, index=False), REPETITIONS)
                rows.append(row("Parquet schreiben", label, len(bridges), seconds))

        reference = load_reference()
        astra_base = compute_pc(map_astra(astra, BASISFALL))
        seconds, _ = measure(
            lambda: vergleich_mit_referenz(astra_base, reference, astra), REPETITIONS)
        rows.append(row("Vergleich mit KUBA-Referenz", "ASTRA", len(astra), seconds))

        # The whole run as in "python -m src.berechnung --alle-varianten", without raw files.
        def whole_run():
            astra_run, nbi_run = load_astra(), load_nbi()
            for variante in [v for v in VARIANTEN if not v.mit_durchlaessen]:
                for name, data, map_step in [("a", astra_run, map_astra), ("n", nbi_run, map_nbi)]:
                    compute_pc(map_step(data, variante)).to_parquet(
                        Path(folder) / f"{name}.parquet", index=False)
            vergleich_mit_referenz(compute_pc(map_astra(astra_run)), load_reference(), astra_run)
        seconds, _ = measure(whole_run, REPETITIONS)
        rows.append(row("Gesamtlauf alle Varianten (ohne Rohdaten)", "ASTRA + NBI",
                        len(astra) + len(nbi), seconds))

    table = pd.DataFrame(rows)
    table["mikrosekunden_pro_bruecke"] = np.round(1e6 * table["median_s"] / table["bruecken"], 3)
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    table.to_csv(OUTPUT_DIR / "laufzeit.csv", index=False)
    meta = {
        "erstellt": datetime.now().isoformat(timespec="seconds"),
        "prozessor": platform.processor(),
        "logische_kerne": os.cpu_count(),
        "betriebssystem": platform.platform(),
        "python": platform.python_version(),
        "pandas": pd.__version__,
        "numpy": np.__version__,
        "wiederholungen": REPETITIONS,
        "hinweis": "Median der Wiederholungen; Rohdaten nur einmal eingelesen; K_13 = 1 (A10), "
                   "keine Erdbebenzonen bestimmt; ohne Variante mit Durchlässen.",
    }
    (OUTPUT_DIR / "laufzeit_meta.json").write_text(
        json.dumps(meta, indent=2, ensure_ascii=False), encoding="utf-8")
    with pd.option_context("display.width", 200, "display.max_columns", 20):
        print(table.drop(columns=["wiederholungen", "einmalig"]).to_string(index=False))


if __name__ == "__main__":
    main()
