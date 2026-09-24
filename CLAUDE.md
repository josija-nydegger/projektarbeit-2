# CLAUDE.md

Anweisungen für Claude Code in diesem Repository.

## Projekt

BSc-Projektarbeit Bauingenieurwesen, Berner Fachhochschule (Betreuer: Prof. Dr. Dirk Proske).
Thema: Berechnung der **Einsturzwahrscheinlichkeit** amerikanischer Strassenbrücken (National Bridge Inventory, NBI) und Vergleich mit Schweizer Brücken (ASTRA/KUBA).

- Untersucht wird **ausschliesslich die Einsturzwahrscheinlichkeit P_c**, nicht das finanzielle Risiko.
  Schadenskosten, Verkehrsdaten (AADT) und Risikoranglisten sind nicht Teil der Arbeit.
- Methode nach Proske et al. (2020) und Proske & Sarokhan (2026): P_c = initiale Versagenswahrscheinlichkeit (abhängig von Alter und Zustand) × Korrekturfaktoren.
- NBI und ASTRA müssen mit **demselben Faktorsatz** und derselben Pipeline gerechnet werden, sonst ist der Vergleich ungültig.
- Ergebnisse sind als **relativer Vergleich** zu interpretieren; die absoluten Werte gelten laut Autoren als überhöht.

## Repository-Struktur (Vorschlag, bei Bedarf anpassen)

```
CLAUDE.md        # this file
todo.md          # task list with checkboxes
aufbau.md        # report outline
ki-log.md        # log of all AI assistance (mandatory, see below)
annahmen.md      # assumptions with IDs (A01, A02, ...)
typst/           # Typst report (main.typ, bilder/, kapitel/, vorlage/, bibliography.bib, etc.)
src/             # Python pipeline
notebooks/       # exploration only, no core logic
reference/kuba/  # original KUBA code of the supervisor, do not modify
data/raw/        # original data (not in git)
data/processed/  # parquet files (not in git)
results/         # computed results and figures
```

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
- Keine Daten aus `data/` einchecken.

## Typst (Bericht)

- **Ein Satz pro Zeile.** Keine Leerzeile zwischen Sätzen; Leerzeile nur bei neuem Absatz.
- Keine unnötig verschachtelten oder komplizierten Konstrukte.
- Quellen führe ich über Zotero, die Datei `bibliogryphy.bib`also nicht selbständig ergänzen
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
- Fehlende Faktoren = 1 (wie in KUBA), P_c als `fillna(1).prod(axis=1)`.
- **Regressionstest:** Der neue Code muss für die ASTRA-Daten dieselben P_c liefern wie das KUBA-Referenzergebnis. Bei Änderungen am Rechenkern Test laufen lassen.
- Kommentare erklären das *Warum* und die fachliche Bedeutung (z. B. welcher Faktor, welche Annahme mit ID aus `annahmen.md`).
- Ergebnisse (alle Faktoren + P_c pro Brücke) als Parquet in `results/` speichern.
- Visualisierung aggregiert (Histogramme, Choroplethen, Hexbin), keine Einzelmarker für Hunderttausende Brücken.

## Fachliche Hinweise NBI

- Nur `RECORD_TYPE_005A == "1"` verwenden (sonst Duplikate).
- Durchlässe (`STRUCTURE_TYPE_043B == 19`) gesondert behandeln (Entscheid in `annahmen.md`).
- Koordinaten `LAT_016` / `LONG_017` liegen in Grad-Minuten-Sekunden vor; Länge in den USA negativ.
- Feldnamen können sich zwischen altem NBI-Format und SNBI unterscheiden; vor Verwendung prüfen.
