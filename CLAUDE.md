# CLAUDE.md

Anweisungen für Claude Code in diesem Repository.

## Projekt

BSc-Projektarbeit Bauingenieurwesen, Berner Fachhochschule (Betreuer: Prof. Dr. Dirk Proske).
Thema: Berechnung der **Einsturzwahrscheinlichkeit** amerikanischer Strassenbrücken (National Bridge Inventory, NBI) und Vergleich mit Schweizer Brücken (ASTRA/KUBA).
Titel (gemäss offiziellen Angaben, Sitzung 28.10.2026): „Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken".
**Termine:** Abgabe der Projektarbeit Freitag, 11.12.2026; Präsentation Mittwoch, 16.12.2026.
Arbeitsversion des Berichts rund eine Woche vor der Abgabe an den Betreuer (Angebot Betreuer 28.10.).
Die Themeneingabe erwähnt zusätzlich einen Vergleich mit deutschen Strassenbrücken; dieser wird aktuell nicht durchgeführt sondern nur Vergleich mit ASTRA/KUBA.

- Untersucht wird **ausschliesslich die Einsturzwahrscheinlichkeit P_c**, nicht das finanzielle Risiko.
  Stützbauwerke aus KUBA werden nicht einbezogen (A34).
  Schadenskosten, Verkehrsdaten (AADT) und Risikoranglisten sind nicht Teil der Arbeit.
- Methode nach Proske et al. (2020) und Proske & Sarokhan (2026), umgesetzt in `reference/kuba/BridgeRisks.py`:
  P_c = (0.7 · H1(Zustandsklasse) + 0.3 · H2(Alter)) × K_1 · K_3 · K_6 · K_7 · K_8 · K_9 · K_11 · K_13.
  Faktoren: K_1 menschliche Fehler (Normjahr), K_3 statische Bestimmtheit, K_6 Überführung, K_7 Spannweite, K_8 Brückentyp, K_9 Baustoff, K_11 Robustheit, K_13 Erdbeben.
  K_11 = 1 (in K_1 enthalten) und K_13 = 1 für beide Datensätze (A09, A10); nur das Alterungsmodell aus KUBA (A17).
- Fachliche Grundlage der Faktoren ist das Quelldokument `reference/kuba/ASTRA-Bericht.pdf` (Entwurf ASTRA-Dokumentation 82025, Proske & Standtke).
  Im Bericht als „unveröffentlicht" zitieren und immer „ASTRA-Bericht" nennen; „Quelldokument" ist nur ein internes Arbeitswort (annahmen.md, mappings, Code).
- NBI und ASTRA müssen mit **demselben Faktorsatz** und derselben Pipeline gerechnet werden, sonst ist der Vergleich ungültig.
- Ergebnisse sind als **relativer Vergleich** zu interpretieren; die absoluten Werte gelten laut Autoren als überhöht.
- **Keine Vertraulichkeitsauflage:** Absolute Einsturzwahrscheinlichkeiten dürfen im Bericht gezeigt werden, und die Betreiber werden **namentlich genannt** (ASTRA für die Schweiz, FHWA/NBI für die USA), ohne Anonymisierung.
  Im Vergleich von Proske & Sarokhan (2026) (`reference/Beton und Stahlbetonbau - 2025 - Proske - ...pdf`) sind die Betreiber anonymisiert und nur normierte Mediane angegeben; laut Student, weil ein Betreiber die Veröffentlichung der echten Werte nicht erlaubte (im Paper selbst nicht begründet).
  Diese Bedingung gilt für diese Arbeit nicht.
  Normierte Mediane (auf ASTRA bzw. auf den Basisfall) bleiben als Darstellung sinnvoll, weil die Absolutwerte überhöht sind; sie werden aber **zusätzlich** zu den Absolutwerten angegeben, nicht stattdessen.

## Repository-Struktur

```
CLAUDE.md        # this file
todo.md          # task list with checkboxes
aufbau.md        # report outline
ki-log.md        # log of all AI assistance (mandatory, see below)
annahmen.md      # assumptions with IDs (A01, A02, ...)
typst/           # Typst report: main.typ, kapitel/, vorlage/bfh.typ, glossar.typ, bilder/, fonts/, bibliography.bib
src/             # Python pipeline (run as module from the root, e.g. python -m src.prepare_nbi)
tests/           # pytest checks (python -m pytest tests)
notebooks/       # exploration only, no core logic
mappings/        # mapping and factor tables (CSV/YAML) used by the pipeline
meetings/        # meeting notes with the supervisor (one file per date)
reference/kuba/  # original KUBA code, ASTRA data and source document (ASTRA-Bericht.pdf), read-only (not in git)
reference/betreuer/ # other files from the supervisor (e.g. condition class conversion), read-only (not in git)
data/raw/        # original NBI data (not in git)
data/processed/  # parquet files (not in git)
results/         # computed results and figures (parquet/png/csv not in git)
präsentation/    # slides (pptx, BFH template) and presentation guide (PDF, not in git)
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
- **Umfang und Stil:** Texte etwas ausführlicher und erklärender ausformulieren als knappe Stichwort-Entwürfe (z. B. rund 2 bis 3 Seiten für die Einleitung), sodass Zusammenhänge und Begründungen gut nachvollziehbar sind, dabei aber sachlich, präzise und ohne unnötige Längen bleiben.
- Keine unnötig verschachtelten oder komplizierten Konstrukte.
- Quellen werden vom Studenten über Zotero geführt; `typst/bibliography.bib` nicht selbständig ergänzen.
- Das KI-Hilfsmittelverzeichnis (Tabelle in `selbststaendigkeitserklaerung()` in `bfh.typ`) wird zum Schluss aus `ki-log.md` befüllt.
- Abbildungen und Tabellen mit `#figure(...)` und Label, im Text referenziert.
- Interne Verweise auf Kapitel und Abschnitte immer über Labels (z. B. `== Ausblick <sec:ausblick>`, im Text `@sec:ausblick`), nie mit fest eingetippten Nummern, weil sich die Nummerierung verschieben kann; fehlt ein Label, dieses beim Zielabschnitt ergänzen.
- Zahlen im Text müssen aus `results/` stammen und nachvollziehbar sein.
- Nach Änderungen kompilieren (`typst compile`) und Fehler beheben.

## Präsentation

- **Definitiv abgegeben:** Die Präsentation (pptx, Build-Skript, Folien-Grafiken, Sprechkarten) wird nicht mehr geändert, und es werden keine Änderungsvorschläge dazu gemacht.
  Fragen zu den Folien nur noch inhaltlich beantworten (z. B. zur Vorbereitung auf die Diskussion).
- **Termine:** Abgabe der Präsentation Montag, 14.12.2026; Präsentation Mittwoch, 16.12.2026.
- **Dauer:** 15 Minuten Vortrag, danach 20 Minuten Diskussion.
- **Publikum:** Bauingenieur-Studierende, aber nicht aus diesem Fachgebiet (keine Vorkenntnisse zu Einsturzwahrscheinlichkeit, Korrekturfaktoren, KUBA oder NBI).
  Fachbegriffe und Abkürzungen (P_c, K-Faktoren, NBI, ASTRA, KUBA, Median, Zehnerpotenzen) beim ersten Auftreten kurz und anschaulich erklären.
- **Hinweis Betreuer:** Viele Diagramme und Grafiken zeigen, damit die Zuhörer nicht abhängen; wenig Text.
  Zu Beginn das Erhaltungsmanagement erwähnen: Was kann man von anderen Betreibern lernen? (Besprechung 08.12.).
  Die Karte der Bundesstaaten (`results/auswertung_bundesstaaten/abbildungen/karte_bundesstaaten`, Anhang 13.6.2) übernehmen.
- **Dateien:** `präsentation/Nydegger_2026_Einsturzwahrscheinlichkeit_NBI_ASTRA.pptx` (BFH-Vorlage, 16:9, Schrift Lucida Sans, Layouts u. a. Titelfolie, Kapiteltrennseite, Text/Bild, Zwei/Drei Textfelder/Bilder, Zahl und Text, Zitatfolie); Leitfaden `präsentation/Leitfaden für erfolgreiches Präsentieren - final V2.pdf` (BFH-AHB/TI).
  Folien nur mit den Layouts der Vorlage aufbauen; die Musterfolien der Vorlage am Schluss entfernen.
  Foliensatz wird mit `präsentation/build_praesentation.py` aus `präsentation/vorlage/BFH_Vorlage.pptx` gebaut (eigene Umgebung `präsentation/.venv` mit python-pptx und pandas); Folien-Grafiken mit `python -m src.plot_praesentation` nach `results/praesentation/`.
  Das Build-Skript überschreibt die pptx: nach Handänderungen in PowerPoint nicht mehr laufen lassen, sondern die pptx direkt bearbeiten.
- **Abbildungen:** aus `typst/bilder/` und `results/` übernehmen (SVG, Lucida Sans); Zahlen nur aus dem Bericht bzw. `results/`.
  Für Folien vereinfachen, wo nötig (grössere Schrift, weniger Kategorien, Kernaussage als Folientitel); neue Abbildungen über die Skripte in `src/` erzeugen, nicht von Hand.
- **Leitfaden (Kernpunkte):**
  - Dreierstruktur: Einleitung ca. 10–20 %, Hauptteil ca. 70–80 %, Schluss ca. 10 %; Hauptteil mit 3–5 klar abgegrenzten Abschnitten mit je einer Kernbotschaft und klaren Übergängen (roter Faden).
  - Packender Einstieg (Frage, überraschendes Bild, erstaunliche Zahl, Handzeichen-Umfrage), Relevanz und Ziel nennen; am Schluss Klammer zum Einstieg, Take-Home-Message, Überleitung zur Diskussion.
  - KISS: eine Aussage pro Folie, Stichworte statt Sätze, höchstens fünf Aufzählungspunkte, Schrift ab 20 pt (Titel mindestens 4 pt grösser), höchstens vier Farben, hoher Kontrast.
  - Diagramme korrekt und gut lesbar beschriften; komplexe Grafiken schrittweise einblenden oder mit Hervorhebungen lenken; keine «Datenfriedhöfe» in Tabellen.
  - Quellen aller übernommenen Abbildungen angeben, mindestens auf einer Quellenfolie am Schluss.
  - Puffer-Folien einplanen, die bei Zeitnot wegfallen; Backup-Folien für erwartete kritische Fragen in der Diskussion bereithalten.
  - Frei sprechen mit nummerierten Stichwortkarten (Sprechernotizen), nicht ablesen.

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
  Das Alter wird wie in KUBA mit dem aktuellen Jahr (`datetime.now()`) berechnet (A01); Regressionstest und Vergleichsrechnungen im selben Kalenderjahr laufen lassen und das Rechenjahr mit den Ergebnissen speichern.
- KUBA-Spaltennamen enthalten geschützte Leerzeichen (`\xa0`, siehe `reference/kuba/Labels.py`); beim Einlesen der ASTRA-Daten beachten.
- Kommentare erklären das *Warum* und die fachliche Bedeutung (z. B. welcher Faktor, welche Annahme mit ID aus `annahmen.md`).
- Ergebnisse (alle Faktoren + P_c pro Brücke) als Parquet in `results/` speichern.
- Visualisierung aggregiert (Histogramme, Choroplethen, Hexbin), keine Einzelmarker für Hunderttausende Brücken.

## Fachliche Hinweise NBI

- Nur `RECORD_TYPE_005A == "1"` verwenden (sonst Duplikate).
- Durchlässe (`STRUCTURE_TYPE_043B == 19`) werden ganz ausgeschlossen (A12).
- Zustand: NBI-Noten über `mappings/zustand_nbi_astra.csv` in ASTRA-Zustandsklassen umrechnen (A18).
- Alter nur aus dem Baujahr `YEAR_BUILT_027`, Umbaujahr `106` nicht verwenden (A16).
- **K_1 ist eine bewusste Vereinfachung:** Das NBI hat kein Normjahr, deshalb gelten die Schweizer Klassengrenzen (Normgenerationen) mit dem Baujahr (A21).
  Im Bericht muss diese Vereinfachung dokumentiert und diskutiert werden (Methodik und Grenzen der Methode).
- Koordinaten `LAT_016` / `LONG_017` liegen in Grad-Minuten-Sekunden vor; Länge in den USA negativ.
- Feldnamen können sich zwischen altem NBI-Format und SNBI unterscheiden; vor Verwendung prüfen.
