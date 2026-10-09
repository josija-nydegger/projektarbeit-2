# CLAUDE.md

Anweisungen für Claude Code in diesem Repository.

## Projekt

BSc-Projektarbeit Bauingenieurwesen, Berner Fachhochschule (Betreuer: Prof. Dr. Dirk Proske).
Thema: Berechnung der **Einsturzwahrscheinlichkeit** amerikanischer Strassenbrücken (National Bridge Inventory, NBI) und Vergleich mit Schweizer Brücken (ASTRA/KUBA).
Titel laut Themeneingabe: „Risikobewertung amerikanischer Strassenbrücken und Vergleich mit Schweizer Brücken".
Die Themeneingabe erwähnt zusätzlich einen Vergleich mit deutschen Strassenbrücken; dieser wird aktuell nicht durchgeführt sondern nur Vergleich mit ASTRA/KUBA.

- Untersucht wird **ausschliesslich die Einsturzwahrscheinlichkeit P_c**, nicht das finanzielle Risiko.
  Schadenskosten, Verkehrsdaten (AADT) und Risikoranglisten sind nicht Teil der Arbeit.
- Methode nach Proske et al. (2020) und Proske & Sarokhan (2026), umgesetzt in `reference/kuba/BridgeRisks.py`:
  P_c = (0.7 · H1(Zustandsklasse) + 0.3 · H2(Alter)) × K_1 · K_3 · K_6 · K_7 · K_8 · K_9 · K_11 · K_13.
  Faktoren: K_1 menschliche Fehler (Normjahr), K_3 statische Bestimmtheit, K_6 Überführung, K_7 Spannweite, K_8 Brückentyp, K_9 Baustoff, K_11 Robustheit (in KUBA fix 1), K_13 Erdbeben.
- NBI und ASTRA müssen mit **demselben Faktorsatz** und derselben Pipeline gerechnet werden, sonst ist der Vergleich ungültig.
- Ergebnisse sind als **relativer Vergleich** zu interpretieren; die absoluten Werte gelten laut Autoren als überhöht.

## Repository-Struktur

```
CLAUDE.md        # this file
todo.md          # task list with checkboxes
aufbau.md        # report outline
ki-log.md        # log of all AI assistance (mandatory, see below)
annahmen.md      # assumptions with IDs (A01, A02, ...)
typst/           # Typst report: main.typ, kapitel/, vorlage/bfh.typ, glossar.typ, bilder/, fonts/, bibliography.bib
src/             # Python pipeline
notebooks/       # exploration only, no core logic
reference/kuba/  # original KUBA code and ASTRA data of the supervisor, read-only (not in git)
data/raw/        # original NBI data (not in git)
data/processed/  # parquet files (not in git)
results/         # computed results and figures (parquet/png/csv not in git)
```

- Die ASTRA-Rohdaten liegen in `reference/kuba/data/` (`Bauwerksdaten aus KUBA.xlsx`, Erdbebenzonen).
  Nur lesen; für die eigene Pipeline nach `data/raw/` kopieren.
- Formatierung des Berichts nur in `typst/vorlage/bfh.typ` ändern, Inhalt in `typst/kapitel/`.

## KI-Log – Pflicht

Jede Anpassung oder Ergänzung durch Claude wird in `ki-log.md` festgehalten.

- Tabellenspalten: `Datum | Werkzeug | Wofür eingesetzt? | Was übernommen/verändert? | Wie geprüft?`
- Kurz fassen: ein bis zwei Sätze pro Zelle.
- Gibt es am selben Tag bereits einen Eintrag zum selben Thema, wird dieser ergänzt statt eine neue Zeile anzulegen.
- Neue Zeile nur bei neuem Thema oder neuem Tag.
- Werkzeug konkret angeben (z. B. `Claude Code (Sonnet 5)`).
- „Wie geprüft?": angeben, was Claude selbst geprüft hat (Test, Regressionsvergleich, Build); was der Student noch prüfen muss, als „ausstehend: …" vermerken.
- Neue Annahmen zusätzlich in `annahmen.md` eintragen.

## Allgemein

- Sprache Bericht und Dokumentation: Deutsch, Schweizer Rechtschreibung (ss statt ß).
- Code-Kommentare: Englisch, verständlich für Nicht-Programmierer, aber übersichtlich.
- Keine Quellen, Zahlen oder NBI-Codes erfinden. Unsicheres als unsicher markieren und auf die Originalquelle (Paper, FHWA Coding Guide) verweisen.
- Bei unklaren fachlichen Entscheiden (Mapping, Annahmen) nachfragen statt raten.

## Git

- **Keine Commits**, ausser der Student verlangt es ausdrücklich im Chat. Der Student prüft den Code und committet selbst.
- **Niemals pushen.** Push erfolgt immer durch den Student.
- Keine Daten aus `data/` und nichts aus `reference/` einchecken (beide in `.gitignore`).

## Typst (Bericht)

- **Ein Satz pro Zeile.** Keine Leerzeile zwischen Sätzen; Leerzeile nur bei neuem Absatz.
- Keine unnötig verschachtelten oder komplizierten Konstrukte.
- Quellen werden vom Studenten über Zotero geführt; `typst/bibliography.bib` nicht selbständig ergänzen.
- Das KI-Hilfsmittelverzeichnis (Tabelle in `selbststaendigkeitserklaerung()` in `bfh.typ`) wird zum Schluss aus `ki-log.md` befüllt.
- Abbildungen und Tabellen mit `#figure(...)` und Label, im Text referenziert.
- Zahlen im Text müssen aus `results/` stammen und nachvollziehbar sein.
- Nach Änderungen kompilieren (`typst compile`) und Fehler beheben.

## Python

- Inhaltlichen Kern von KUBA übernehmen (Faktoren, Klassengrenzen, Defaults), aber **Methodik neu und effizient** für Parquet und grosse Datenmengen (> 600 000 Brücken) aufbauen.
- **Keine zeilenweisen for-Schleifen** über Brücken. Vektorisiert arbeiten: `.map()`, `pd.cut()`, `np.select()`, `np.where()`, `merge()`, `gpd.sjoin()`.
- Rohdaten einmalig als Strings einlesen (`dtype=str`), dann gezielt typisieren und als Parquet speichern; danach nur noch Parquet laden.
- Nur benötigte Spalten laden (`columns=[...]` bei `read_parquet`).
- Pipeline strikt getrennt: `load` → `clean` → `map` → `factors` → `compute_pc` → `export` → `plot`.
  Keine Widgets, Karten oder Progressbars im Rechenkern.
- Mappings (NBI → KUBA-Kategorien) und Faktorwerte als externe Tabellen (CSV/YAML), nicht hart codiert, damit Sensitivitätsvarianten austauschbar sind.
- Faktorfunktionen: kleine, reine Funktionen mit Type Hints und kurzem Docstring; Eingabe und Ausgabe `pd.Series`.
- Fehlende Eingangsdaten erhalten die faktorspezifischen KUBA-Defaults, meist den ungünstigsten Wert (siehe `annahmen.md`, A02–A08).
  Nur ein nicht definierter Faktor (in KUBA `None`, z. B. K_3 bei anderen Systemen als Balken) geht mit 1 ein; P_c als `fillna(1).prod(axis=1)` erst nach Anwendung der Defaults.
- **Regressionstest:** Der neue Code muss für die ASTRA-Daten dieselben P_c liefern wie das KUBA-Referenzergebnis. Bei Änderungen am Rechenkern Test laufen lassen.
  KUBA berechnet das Alter mit dem aktuellen Jahr (`datetime.now()`); für den Vergleich dasselbe feste Bezugsjahr verwenden (A01).
- KUBA-Spaltennamen enthalten geschützte Leerzeichen (`\xa0`, siehe `reference/kuba/Labels.py`); beim Einlesen der ASTRA-Daten beachten.
- Kommentare erklären das *Warum* und die fachliche Bedeutung (z. B. welcher Faktor, welche Annahme mit ID aus `annahmen.md`).
- Ergebnisse (alle Faktoren + P_c pro Brücke) als Parquet in `results/` speichern.
- Visualisierung aggregiert (Histogramme, Choroplethen, Hexbin), keine Einzelmarker für Hunderttausende Brücken.

## Fachliche Hinweise NBI

- Nur `RECORD_TYPE_005A == "1"` verwenden (sonst Duplikate).
- Durchlässe (`STRUCTURE_TYPE_043B == 19`) gesondert behandeln (Entscheid in `annahmen.md`).
- Koordinaten `LAT_016` / `LONG_017` liegen in Grad-Minuten-Sekunden vor; Länge in den USA negativ.
- Feldnamen können sich zwischen altem NBI-Format und SNBI unterscheiden; vor Verwendung prüfen.
