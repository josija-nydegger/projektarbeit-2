# To-do: Einsturzwahrscheinlichkeit NBI vs. ASTRA

> Fokus: **nur Einsturzwahrscheinlichkeit P_c**, kein finanzielles Risiko (keine Schadenskosten, keine Verkehrsdaten).

## Phase 0 – Klären und Einrichten

- [x] Fehlende Module beim Dozenten holen: `BridgeRisks.py`, `Labels.py`, `ProgressBar.py`
- [x] ASTRA-Rohdaten holen (`Bauwerksdaten aus KUBA.xlsx`, liegt in `reference/kuba/data/`)
- [ ] NBI-Rohdaten beschaffen und in `data/raw/` ablegen
- [ ] Mit Betreuer klären:
  - [ ] Welcher Faktorsatz gilt für den Vergleich (gleich für NBI und ASTRA)?
  - [ ] Erdbebenfaktor K_13: für USA nachbauen (USGS) oder für beide auf 1 setzen? (A10)
  - [ ] Welche Alterungsmodelle sollen gerechnet werden? (KUBA enthält nur eine H2-Tabelle)
  - [ ] K_11 Robustheit: in KUBA fix 1, für NBI ebenfalls? (A09)
  - [ ] Festes Bezugsjahr für das Alter (A01)
  - [ ] Welches NBI-Jahr, alle Bundesstaaten oder Auswahl?
  - [ ] Vergleich mit deutschen Brücken (laut Themeneingabe) Teil der Arbeit?
  - [ ] Gibt es bereits ein NBI-Skript?
- [x] Git-Repo aufsetzen
- [ ] Python-Environment aufsetzen (`pandas`, `pyarrow`, `numpy`, `geopandas`, `openpyxl`, `matplotlib`, optional `duckdb`/`polars`)
- [x] Ordnerstruktur anlegen (`data/raw`, `data/processed`, `src`, `notebooks`, `results`, `typst`)
- [x] `annahmen.md` starten (jede Annahme mit ID)
- [ ] `ki-log.md` laufend führen

## Phase 1 – Bestehenden Code verstehen, Referenz sichern

- [ ] `KUBA.py` mit ASTRA-Daten lauffähig machen (mit festem Bezugsjahr statt `datetime.now()`, A01)
- [ ] Faktortabelle erstellen: pro Faktor Eingangsspalte, Funktion, Klassengrenzen, Default bei fehlenden Daten (Defaults bereits in `annahmen.md` A02–A08)
- [ ] Referenzergebnisse speichern (pro Brücke alle Faktoren + P_c) → Regressionstest
- [ ] Anzahl übersprungener Brücken ohne Koordinaten festhalten (A11)
- [ ] Nicht benötigte Teile markieren: Stützbauwerke (`SupportStructure*`), Schadenskosten (`*DamageParameters`), Verkehrsdaten, Niederschlagszonen, Karten/Widgets (`Interactive*`, `*Plots`, `ProgressBar`)

## Phase 2 – NBI einlesen und in Parquet umwandeln

- [ ] txt-Struktur prüfen: Trennzeichen, Quote-Zeichen (oft `'`), Encoding
- [ ] Alles zuerst als String einlesen (`dtype=str`, führende Nullen erhalten)
- [ ] Nur benötigte Spalten behalten (Feldnamen im FHWA Coding Guide bzw. SNBI prüfen):
  - `STRUCTURE_NUMBER_008`, `STATE_CODE_001`, `RECORD_TYPE_005A`, `OWNER_022`
  - `YEAR_BUILT_027`, `YEAR_RECONSTRUCTED_106`, `DESIGN_LOAD_031`, `SKEW_034`
  - `SERVICE_UND_042B`, `STRUCTURE_KIND_043A`, `STRUCTURE_TYPE_043B`
  - `MAIN_UNIT_SPANS_045`, `MAX_SPAN_LEN_MT_048`, `STRUCTURE_LEN_MT_049`
  - `DECK_COND_058`, `SUPERSTRUCTURE_COND_059`, `SUBSTRUCTURE_COND_060`, `CULVERT_COND_062`
  - `LAT_016`, `LONG_017`
- [ ] Datentypen setzen (Zahlen mit `pd.to_numeric(errors="coerce")`, Codes als `category`)
- [ ] Als Parquet speichern (einmalig)
- [ ] Dateigrösse, Zeilenanzahl, Ladezeit txt vs. Parquet dokumentieren

## Phase 3 – Datensichtung und Bereinigung

- [ ] Nur `RECORD_TYPE_005A == "1"` behalten (Duplikate vermeiden)
- [ ] Entscheid Durchlässe (`43B == 19`): im ASTRA-Datensatz enthalten? → ausschliessen oder separat
- [ ] Koordinaten umrechnen (GradMinutenSekunden → Dezimalgrad, Länge negativ)
- [ ] Deskriptive Statistik: Baujahr, Baustoff, Typ, Spannweite, Zustandsnoten
- [ ] Fehlende und unplausible Werte zählen (Tabelle pro Feld)
- [ ] NBI- und ASTRA-Verteilungen gegenüberstellen (analog Tab. 1 im Paper)

## Phase 4 – Mapping NBI → KUBA-Kategorien

> Mapping als externe Tabelle (CSV/YAML), nicht hart codiert.

- [ ] Baustoff (K_9) aus `43A`, inkl. Annahme für Holz und Aluminium
- [ ] Statische Bestimmtheit (K_3) aus `43A` („continuous") + `045`; in KUBA nur für Balken (Einfeld/Gerber = 1, Durchlauf = 0.014), sonst 1 (A04)
- [ ] Brückentyp (K_8) aus `43B`
- [ ] Überführung/Nutzung (K_6) aus `42B`, Kombinationen → im Zweifel Gewässer (wie KUBA-Default 8.7, A05)
- [ ] Spannweite (K_7): Fallback `048` → `049` → 25 m (analog KUBA, A06)
- [ ] Zustand (P_f·K_4): NBI 0–9 → ASTRA 1–5 (H1-Grenzen < 3, < 4, < 5); welche Bauteilnote zählt?
- [ ] Alter (H2): Baujahr `027` oder Umbaujahr `106`?
- [ ] Menschliche Fehler (K_1): Normjahr aus Baujahr ableiten, evtl. `DESIGN_LOAD_031`
- [ ] Erdbeben (K_13): gemäss Entscheid Phase 0 (`SKEW_034` vorhanden; KUBA nutzt zusätzlich Erdbebenüberprüfung und „Rampe" im Namen)
- [ ] Jede Mapping-Zeile begründen und in `annahmen.md` eintragen

## Phase 5 – Code neu aufbauen (vektorisiert)

- [ ] Pipeline getrennt aufbauen: `load` → `clean` → `map` → `factors` → `compute_pc` → `export` → `plot`
- [ ] Faktorfunktionen aus `BridgeRisks.py` auf ganze Spalten umschreiben (`.map`, `pd.cut`, `np.select`, `np.where`)
- [ ] Lookups in Schleifen durch einmaligen `merge` ersetzen
- [ ] Erdbebenzonen mit `gpd.sjoin` zuordnen (falls K_13 verwendet)
- [ ] P_c als Produkt der Faktoren (`fillna(1).prod(axis=1)`, nach Anwendung der KUBA-Defaults)
- [ ] Regressionstest: neuer Code liefert für ASTRA dieselben P_c wie KUBA
- [ ] Visualisierung aggregiert (Histogramme, Choroplethen pro Staat, Hexbin) statt Einzelmarker

## Phase 6 – Basisfall rechnen

- [ ] NBI-Basisfall rechnen, Ergebnisse als Parquet speichern
- [ ] ASTRA mit demselben Faktorsatz durch dieselbe Pipeline
- [ ] Mehrere Alterungsmodelle rechnen (analog Bild 3/4 im Paper)

## Phase 7 – Sensitivitätsanalyse

- [ ] Varianten definieren (jeweils nur eine Annahme ändern):
  - [ ] Zustandsmapping (Minimum vs. nur Überbau, alternative Klassengrenzen)
  - [ ] Baujahr vs. Umbaujahr
  - [ ] Durchlässe ein/aus
  - [ ] Regel unbekanntes System: 22 m vs. 30 m
  - [ ] Zuordnung Holz / unbekannte Typen
- [ ] Pro Variante Histogramm und normierter Median (analog Bild 6 / Tab. 2)
- [ ] Optional: Stabilität der Rangliste (analog Bild 5)

## Phase 8 – Vergleich und Auswertung

- [ ] Histogramme (Zehnerpotenz-Klassen, relative Häufigkeiten) NBI vs. ASTRA
- [ ] Mediane auf ASTRA normieren
- [ ] Auswertung pro Baustoff
- [ ] Unterauswahlen: Bundesstaat/Klimazone, Eigentümer (`OWNER_022`), angeglichene Alters- und Typverteilung
- [ ] Bimodalität prüfen und Ursache untersuchen

## Phase 9 – Plausibilisierung und Kritik

- [ ] Vergleich mit beobachteten US-Einstürzen (Grössenordnung, z. B. Taricska 2014)
- [ ] Grenzen diskutieren: Korrelationen, überhöhte Absolutwerte, Datenqualität

## Phase 10 – Bericht und Abgabe

- [ ] Bericht schreiben (siehe `aufbau.md`)
- [ ] Code aufräumen: README, Reproduktionsanleitung, Mapping-Tabellen im Anhang
- [ ] `ki-log.md` vervollständigen und KI-Hilfsmittelverzeichnis im Bericht daraus befüllen
- [ ] Kernergebnisse für mögliche Veröffentlichung aufbereiten
