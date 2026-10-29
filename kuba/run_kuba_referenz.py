"""Run the (patched) KUBA code for the ASTRA bridges and save every factor and P_c.

This is the reference result for the regression test of the new pipeline.
KUBA itself computes everything: its bridge loop in KUBA.__load_bridge() runs
unchanged (apart from the A31 patch, see kuba/a31_gewaesser_massgebend.patch).
This script only replaces what KUBA needs for display (maps, widgets, tables,
plots, progress bar) by empty stand-ins, so no map or widget packages are needed.
The stand-in for the bridge table records the values KUBA passes for each bridge.

- Support structures are not calculated (A34).
- P_c is saved twice: as computed by KUBA (with K_13) and without K_13 (A10).
- The calculation year (A01) is saved with the results.

Preparation (once):
    python kuba/setup_kuba_referenz.py
    kuba_referenz/.venv/Scripts/python -m pip install -r kuba/requirements-kuba.txt
Run from the project root with the separate KUBA environment:
    kuba_referenz/.venv/Scripts/python kuba/run_kuba_referenz.py

Writes results/kuba_referenz/astra_kuba_referenz.parquet and _meta.json.
"""

import json
import math
import os
import sys
import types
from datetime import datetime
from importlib.metadata import version
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parent.parent
KUBA_DIR = ROOT / "kuba_referenz"
RESULTS_DIR = ROOT / "results" / "kuba_referenz"
RESULT_FILE = RESULTS_DIR / "astra_kuba_referenz.parquet"
META_FILE = RESULTS_DIR / "astra_kuba_referenz_meta.json"


# ---------------------------------------------------------------------------
# Empty stand-ins for display modules
# ---------------------------------------------------------------------------

class Dummy:
    """Accepts any constructor arguments and any method call, does nothing.

    Keyword arguments are kept as attributes, because KUBA reads e.g. the
    'value' of its bridge slider to know how many bridges to load.
    """

    def __init__(self, *args, **kwargs):
        self.__dict__.update(kwargs)

    def __getattr__(self, name):
        return lambda *args, **kwargs: None

    def __enter__(self):
        return self

    def __exit__(self, *args):
        return False


class RecordingBridgesTable(Dummy):
    """Stand-in for InteractiveBridgesTable that keeps every entry KUBA adds."""

    # argument order of InteractiveBridgesTable.add_entry() as called in KUBA.py
    FIELDS = [
        "name", "normjahr_text", "baujahr_text", "k1", "typ_text", "k3",
        "zustandsklasse", "alter_text", "pf_k4", "funktion", "spannweite_k7_m",
        "k6", "k7", "k8", "bauart_text", "k9", "k11", "erdbebenzone", "k13",
        "erhaltung_datum", "pc_kuba_mit_k13", "laenge_kosten_m", "breite_kosten_m",
        "ersatzkosten", "opferkosten", "achse", "dtv", "fahrzeugverlustkosten",
        "ausfallkosten", "schadenskosten", "risiko",
    ]
    # damage costs and traffic data are not part of this work and are not saved
    NOT_SAVED = {
        "laenge_kosten_m", "breite_kosten_m", "ersatzkosten", "opferkosten",
        "achse", "dtv", "fahrzeugverlustkosten", "ausfallkosten",
        "schadenskosten", "risiko", "erhaltung_datum", "alter_text",
    }

    def __init__(self, *args, **kwargs):
        super().__init__()
        self.rows = []
        self.data_frame = None

    def add_entry(self, *args):
        row = dict(zip(self.FIELDS, args))
        row = {key: value for key, value in row.items() if key not in self.NOT_SAVED}
        row["zeile"] = CURRENT_ROW["i"]
        self.rows.append(row)


class RecordingBridgePlots(Dummy):
    """Stand-in for BridgePlots; keeps the numeric age KUBA passes to the plots."""

    def __init__(self, *args, **kwargs):
        super().__init__()
        self.age = {}

    def fillData(self, i, conditionClass, probability_of_collapse, age, *args):
        self.age[i] = age


# row index of the bridge KUBA is currently processing
CURRENT_ROW = {"i": None}


def install_stand_ins() -> None:
    """Register empty modules before KUBA is imported."""
    def module(name, **attributes):
        mod = types.ModuleType(name)
        mod.__dict__.update(attributes)
        sys.modules[name] = mod
        return mod

    widgets = module("ipywidgets", link=lambda *a, **k: None)
    for name in ["Output", "BoundedIntText", "IntSlider", "Label", "HBox",
                 "Layout", "Button"]:
        setattr(widgets, name, Dummy)
    module("IPython")
    module("IPython.display", display=lambda *a, **k: None, HTML=Dummy)
    module("babel")
    # only used to format the date of the last maintenance for display
    module("babel.dates", format_date=lambda date, *a, **k: str(date))

    class StandInMap(Dummy):
        create_earthquake_zones_choropleth = staticmethod(lambda *a, **k: None)
        create_precipitation_zones_choropleth = staticmethod(lambda *a, **k: None)
        create_bridge_popup = staticmethod(lambda *a, **k: None)
        create_support_structure_popup = staticmethod(lambda *a, **k: None)

    module("InteractiveMap", InteractiveMap=StandInMap)
    module("InteractiveBridgesTable", InteractiveBridgesTable=RecordingBridgesTable)
    module("InteractiveSupportStructuresTable",
           InteractiveSupportStructuresTable=Dummy)
    module("BridgePlots", BridgePlots=RecordingBridgePlots)
    module("SupportStructurePlots", SupportStructurePlots=Dummy)
    module("ProgressBar", ProgressBar=Dummy)


# ---------------------------------------------------------------------------
# Run KUBA
# ---------------------------------------------------------------------------

def run_kuba():
    """Run KUBA in its own folder (it uses relative paths like 'data/...')."""
    install_stand_ins()
    os.chdir(KUBA_DIR)
    sys.path.insert(0, str(KUBA_DIR))
    import KUBA as kuba_module
    import BridgeRisks as risks_module

    kuba_class = kuba_module.KUBA

    # K_13: KUBA caches the earthquake zone of each bridge in
    # data/earthquakezones.json, keyed by the coordinates as text. With newer
    # pyproj versions the last digits of the converted coordinates differ, so
    # the cache keys no longer match. KUBA therefore determines the zones anew
    # with its own code and writes them to a separate cache file in the copy.
    # K_13 is not part of P_c in this work (A10), it is only saved for reference.
    kuba_module.earthquake_zones_dict_file_name = "data/earthquakezones_neu.json"

    # A34: support structures are not calculated
    kuba_class.load_support_structures = lambda self: None

    # remember which row KUBA is working on, to link each result to its bridge
    original_load_bridge = kuba_class._KUBA__load_bridge

    def load_bridge_with_row(self, i):
        CURRENT_ROW["i"] = i
        return original_load_bridge(self, i)

    kuba_class._KUBA__load_bridge = load_bridge_with_row

    kuba = kuba_class(Dummy())
    return kuba, risks_module.CURRENT_YEAR, kuba_module.Labels


def pc_without_k13(row: pd.Series) -> float:
    """P_c without K_13 (A10), multiplied in the same order as in KUBA.py.

    A missing factor (None in KUBA) counts as 1, exactly as in KUBA.
    """
    pc = 1.0
    for factor in ["k1", "k3", "pf_k4", "k6", "k7", "k8", "k9", "k11"]:
        value = row[factor]
        pc *= 1 if value is None or (isinstance(value, float) and math.isnan(value)) else value
    return pc


def build_results(kuba, year: int, labels) -> tuple[pd.DataFrame, dict]:
    """Combine KUBA's recorded values with the bridge inputs from the Excel sheet."""
    table = kuba.bridges_table
    recorded = pd.DataFrame(table.rows)
    recorded["alter"] = recorded["zeile"].map(kuba.bridge_plots.age)

    # input columns from the sheet 'Alle Brücken mit Zusatzinfos' (same names as astra.parquet)
    inputs = pd.DataFrame({
        "objekt_id": kuba.bridges["Infrastrukturobjekt\xa0Id"],
        "nummer": kuba.bridges[labels.NUMBER_LABEL],
        "belastungsnorm_text": kuba.bridges[labels.NORM_YEAR_LABEL],
        "baujahr": kuba.bridges[labels.YEAR_OF_CONSTRUCTION_LABEL],
        "typ_code": kuba.bridges[labels.TYPE_CODE_LABEL],
        "bauart_code": kuba.bridges[labels.MATERIAL_CODE_LABEL],
        "groesste_spannweite_m": kuba.bridges[labels.LARGEST_SPAN_LABEL],
        "spannweite_m": kuba.bridges[labels.SPAN_LABEL],
        "laenge_m": kuba.bridges[labels.LENGTH_LABEL],
        "koord_e_m": kuba.bridges[labels.X_LABEL],
        "koord_n_m": kuba.bridges[labels.Y_LABEL],
    })
    inputs["zeile"] = inputs.index
    result = inputs.merge(recorded, on="zeile", how="left", validate="one_to_one")
    result["berechnet"] = result["pc_kuba_mit_k13"].notna()

    computed = result["berechnet"]
    result["pc"] = result.loc[computed].apply(pc_without_k13, axis=1)
    result["rechenjahr"] = year

    # mixed text/number columns from Excel -> text, so Parquet can store them
    for column in ["objekt_id", "nummer", "name", "typ_text", "bauart_text",
                   "belastungsnorm_text", "bauart_code", "typ_code",
                   "funktion", "zustandsklasse", "erdbebenzone", "normjahr_text",
                   "baujahr_text"]:
        result[column] = result[column].map(
            lambda v: None if v is None or (isinstance(v, float) and math.isnan(v)) else str(v)
        ).astype("string")
    for column in ["k1", "k3", "pf_k4", "k6", "k7", "k8", "k9", "k11", "k13"]:
        result[column] = pd.to_numeric(result[column], errors="coerce")

    # A11: with shapely >= 2, a point with NaN coordinates is not "empty", so
    # KUBA computes these bridges instead of skipping them. Their P_c without
    # K_13 does not depend on the coordinates; their K_13 (zone "none") does.
    without_coordinates = result["koord_e_m"].isna() | result["koord_n_m"].isna()
    result["ohne_koordinaten"] = without_coordinates
    meta = {
        "rechenjahr": year,
        "erstellt": datetime.now().isoformat(timespec="seconds"),
        "bruecken_im_blatt": len(result),
        "bruecken_berechnet": int(computed.sum()),
        "bruecken_von_kuba_uebersprungen_ohne_koordinaten": int(kuba.bridgesWithoutCoordinates),
        "bruecken_mit_fehlenden_koordinaten_im_blatt": int(without_coordinates.sum()),
        "max_abweichung_pc_mal_k13_zu_pc_kuba": float(
            ((result.loc[computed, "pc"] * result.loc[computed, "k13"]
              - result.loc[computed, "pc_kuba_mit_k13"]).abs()
             / result.loc[computed, "pc_kuba_mit_k13"]).max()),
        "patch": "kuba/a31_gewaesser_massgebend.patch",
        "python": sys.version.split()[0],
        "pakete": {name: version(name) for name in
                   ["pandas", "numpy", "geopandas", "shapely", "pyproj", "pyogrio",
                    "openpyxl", "pyarrow"]},
    }
    return result, meta


def main() -> None:
    kuba, year, labels = run_kuba()
    result, meta = build_results(kuba, year, labels)

    # KUBA catches errors in its bridge loop and only prints them;
    # an incomplete run must not overwrite the reference
    processed = meta["bruecken_berechnet"] + meta["bruecken_von_kuba_uebersprungen_ohne_koordinaten"]
    if processed != meta["bruecken_im_blatt"]:
        sys.exit(f"KUBA stopped early: {processed} of {meta['bruecken_im_blatt']} "
                 "bridges processed, nothing saved.")

    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    result.to_parquet(RESULT_FILE, index=False)
    META_FILE.write_text(json.dumps(meta, indent=2, ensure_ascii=False), encoding="utf-8")

    print(json.dumps(meta, indent=2, ensure_ascii=False))
    print(f"Saved {RESULT_FILE.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
