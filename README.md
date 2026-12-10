# Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken

BSc-Projektarbeit Bauingenieurwesen, Berner Fachhochschule, Herbstsemester 2026.
Betreuer: Prof. Dr. Dirk Proske.

Die Arbeit berechnet die jährliche Einsturzwahrscheinlichkeit $P_c$ aller Strassenbrücken des
amerikanischen National Bridge Inventory (NBI 2024) und der Brücken des ASTRA (Datenbank KUBA)
mit der Methode der Korrekturfaktoren nach Proske et al. (2020) und Proske & Sarokhan (2026):

```
P_c = (0.7 · H1(Zustandsklasse) + 0.3 · H2(Alter)) · K_1 · K_3 · K_6 · K_7 · K_8 · K_9 · K_11 · K_13
```

Beide Datensätze laufen mit demselben Faktorsatz durch dieselbe Pipeline.
Die Ergebnisse sind als relativer Vergleich zu verstehen; die absoluten Werte gelten als überhöht.

**Bericht (PDF):** [Nydegger_2026_Einsturzwahrscheinlichkeit_NBI_ASTRA.pdf](abgabe/Nydegger_2026_Einsturzwahrscheinlichkeit_NBI_ASTRA.pdf)

## Ordner

| Ordner | Inhalt |
|---|---|
| `src/` | Python-Pipeline und Auswertungsskripte (als Modul aus dem Projektordner starten) |
| `tests/` | automatische Prüfungen mit `pytest`, darunter der Regressionstest gegen das Referenzprogramm |
| `mappings/` | Zuordnungstabellen NBI/ASTRA → Gruppen, Faktorwerte und Klassengrenzen (CSV) |
| `kuba/` | Steuerskripte und Patch für die Referenzrechnung mit dem Referenzprogramm |
| `abgabe/` | abgegebener Bericht als PDF |
| `typst/` | Bericht (`main.typ`, Kapitel in `kapitel/`, Formatierung in `vorlage/bfh.typ`) |
| `notebooks/` | Sichtung und Exploration, keine Kernlogik |
| `annahmen.md` | alle Annahmen mit Kennung (A01, A02, …) |
| `ki-log.md` | Protokoll des KI-Einsatzes |
| `data/`, `reference/`, `results/` (Dateien) | nicht im Repository (Rohdaten, Unterlagen des Betreuers, berechnete Ergebnisse) |

## Voraussetzungen

- Python 3.13
- Typst (für den Bericht)
- Rohdaten, nicht im Repository:
  - `data/raw/2024AllRecordsDelimitedAllStates.txt` (NBI 2024, alle Staaten, FHWA)
  - `data/raw/Bauwerksdaten aus KUBA.xlsx` (Kopie aus `reference/kuba/data/`, vom Betreuer)
- Für die Referenzrechnung zusätzlich der Originalcode in `reference/kuba/` (vom Betreuer, nur lesen)

Umgebung einrichten:

```bash
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
```

Unter Windows lautet der Pfad `.venv\Scripts\python`.

## Reproduktion

Alle Befehle im Projektordner ausführen.
Das Alter wird wie im Referenzprogramm mit dem aktuellen Jahr berechnet (A01).
Alle Rechnungen und der Regressionstest müssen deshalb im selben Kalenderjahr laufen; das Rechenjahr wird mit den Ergebnissen gespeichert.

1. Rohdaten einmalig aufbereiten (schreibt `data/processed/*.parquet`):

   ```bash
   .venv/bin/python -m src.prepare_nbi
   .venv/bin/python -m src.prepare_astra
   ```

2. Referenzrechnung mit dem Referenzprogramm (separate Umgebung; die Berechnung in Schritt 3 vergleicht den Basisfall damit):

   ```bash
   python kuba/setup_kuba_referenz.py
   ```

   Das Skript legt die Kopie `kuba_referenz/` an und wendet den Patch `kuba/a31_gewaesser_massgebend.patch` an.
   Danach `kuba/run_kuba_referenz.py` mit dem Python aus `kuba_referenz/.venv` ausführen
   (Pakete in `kuba/requirements-kuba.txt`); es schreibt `results/kuba_referenz/`.
   Einzelheiten stehen im Bericht, Anhang «Code und Reproduktion».

3. Basisfall und alle Varianten rechnen (schreibt `results/pc/` und `results/regression/`):

   ```bash
   .venv/bin/python -m src.berechnung --alle-varianten
   ```

4. Auswertungen und Abbildungen (schreiben nach `results/`; die Berichtsabbildungen liegen in `typst/bilder/`):

   ```bash
   .venv/bin/python -m src.datensichtung
   .venv/bin/python -m src.sensitivitaet
   .venv/bin/python -m src.plot_sensitivitaet
   .venv/bin/python -m src.faktorvergleich
   .venv/bin/python -m src.auswertung_gruppen
   .venv/bin/python -m src.auswertung_bundesstaaten
   .venv/bin/python -m src.plausibilisierung
   .venv/bin/python -m src.auswertung_k1
   .venv/bin/python -m src.auswertung_k3
   .venv/bin/python -m src.auswertung_us_kontext
   .venv/bin/python -m src.plot_grundwert
   ```

   `src.auswertung_bundesstaaten` braucht die Umrisse der US-Bundesstaaten des US Census Bureau (gemeinfrei, rund 190 KB) in `data/raw/us_states/`:

   ```bash
   mkdir -p data/raw/us_states && curl -L -o data/raw/us_states/cb_2024_us_state_20m.zip https://www2.census.gov/geo/tiger/GENZ2024/shp/cb_2024_us_state_20m.zip
   ```

5. Prüfen, unter anderem mit dem Regressionstest gegen das Referenzergebnis (`tests/test_regression_astra.py`):

   ```bash
   .venv/bin/python -m pytest tests
   ```

## Bericht kompilieren

```bash
typst compile --font-path typst/fonts typst/main.typ
```

Ohne `--font-path` fehlt die Schrift Lucida Sans, und Typst weicht ohne Meldung auf eine andere Schrift aus.
Quellen werden in Zotero geführt und als `typst/bibliography.bib` exportiert.
