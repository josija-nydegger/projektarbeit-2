# Designvarianten für die Abbildungen der Datensichtung

Stand: 27.10.2026, Entscheid 09.12.2026.

**Entscheid des Studenten (09.12.2026):** Titel in den Abbildungen bleiben. Baujahr als Spiegelbalken (C), Baustoff als horizontale Balken mit Werten (A), Brückentyp als Säulen mit Prozentwerten, Zustand als gestapelte 100-%-Balken (D) mit allen Prozentwerten (kleine Anteile ausserhalb mit Linie), Spannweite, Überführung und Tragsystem wie bisher.
Umgesetzt in `src/datensichtung.py`; dieses Skript bleibt nur zur Dokumentation der Varianten.

Die Varianten A–G zeichnen dieselben Daten wie die Abbildungen im Bericht, nur in anderer Form.
Grundlage sind die Tabellen in `results/datensichtung/` (`verteilung_*.csv`).
Erzeugt werden sie mit:

```bash
.venv\Scripts\python -m src.datensichtung
.venv\Scripts\python notebooks/plot_designvarianten.py
```

Die Abbildungen landen als PNG und SVG in `results/designvarianten/` (nicht in Git).
Die Abbildungen in `results/datensichtung/` und `typst/bilder/` werden dabei nicht verändert.

## Möglichkeiten in Python

| Bibliothek | Art | Stärken | Schwächen für diese Arbeit |
|---|---|---|---|
| matplotlib (im Einsatz) | statisch | volle Kontrolle, Export als PNG, SVG oder PDF, eigene Schrift möglich | mehr Code für schöne Ergebnisse |
| seaborn | statisch, baut auf matplotlib auf | statistische Diagramme mit wenig Code, gute Grundeinstellungen | bei bereits ausgezählten Daten wenig Mehrwert |
| plotnine | statisch, Grammatik wie ggplot2 (R) | kleine Vielfache (Facetten) sehr einfach | zusätzliche Abhängigkeit, weniger verbreitet |
| plotly | interaktiv (HTML) | Zoomen, Werte beim Darüberfahren, gut zum Erkunden | für ein gedrucktes PDF ungeeignet; statischer Export braucht ein Zusatzpaket |
| altair, bokeh | interaktiv (Web) | elegante Syntax, Dashboards | wie plotly |
| geopandas + matplotlib | statisch, Karten | Choroplethen pro Bundesstaat (Phase 8) | nur für Karten |

Ausserhalb von Python gibt es Plot-Pakete für Typst selbst (z. B. „lilaq"), die CSV direkt im Bericht lesen; Schrift und Grösse passen dann automatisch.
Nicht geprüft.

Im Projekt ist nur matplotlib installiert (`requirements.txt`).

**Empfehlung:** bei matplotlib bleiben, denn für einen gedruckten Bericht ist es die verlässlichste Wahl.
Die anderen Bibliotheken ändern vor allem den Code, nicht das Ergebnis auf Papier.
Unabhängig von der Diagrammform lohnen sich:

1. **SVG statt PNG:** Typst bindet SVG ein, die Abbildung bleibt im PDF scharf.
2. **Schrift Lucida Sans** wie im Fliesstext (Schrift aus `typst/fonts` mit `font_manager.addfont` laden; `axes.unicode_minus` ausschalten, weil Lucida Sans kein typografisches Minus hat).
3. **Kein Titel in der Abbildung**, weil die Beschriftung im Bericht dasselbe sagt.

## Varianten

Alle Varianten verwenden dieselben zwei Farben (NBI blau `#2a78d6`, ASTRA orange `#eb6834`), geprüft auf Farbsehschwäche und Kontrast auf Weiss.

| | Datei | Form | Gezeigt an | Eignet sich für | Grenzen |
|---|---|---|---|---|---|
| A | `A_balken_horizontal_baustoff` | horizontale Balken mit Werten | Baustoff | wenige Kategorien mit sehr unterschiedlichen Anteilen; Beschriftungen gut lesbar, genaue Prozente direkt am Balken | bei vielen Kategorien unübersichtlich |
| B | `B_punktdiagramm_brueckentyp` | Punktdiagramm mit Verbindungslinie | Brückentyp | Unterschied zwischen NBI und ASTRA pro Kategorie sofort sichtbar (z. B. Rahmen, Balken); kompakt | Punkte überdecken sich bei sehr kleinen Anteilen |
| C | `C_spiegelbalken_baujahr` | Spiegelbalken (wie Alterspyramide) | Baujahr | Konzentration der ASTRA-Brücken auf 1960–1989 am deutlichsten | nur für zwei Datensätze |
| D | `D_gestapelt_zustand` | gestapelte 100 %-Balken, hell = gut, dunkel = schlecht | Zustand | geordnete Klassen; Anteil Klasse 3–5 auf einen Blick | sehr kleine Anteile (Klasse 5) kaum sichtbar |
| E | `E_summenkurve_baujahr` | Summenkurve | Baujahr | Anteil gebaut bis zu einem Jahrzehnt; passt zur Diskussion von K_1 (Anteil vor 1967) | Verteilung selbst schwerer zu lesen |
| F | `F_differenz_brueckentyp` | Unterschied in Prozentpunkten | Brückentyp | zeigt nur den Unterschied, gut für die Diskussion | absolute Anteile fehlen, eher als Ergänzung |
| G | `G_uebersicht_kleine_vielfache` | vier Felder in einer Abbildung | Baustoff, Typ, Zustand, Spannweite | Übersicht auf einer Seite, Präsentation oder Anhang | einzelne Felder klein |

## Vorschlag für Kapitel 3.3

- Baujahr: C, eventuell E zusätzlich in der Diskussion zu K_1
- Baustoff: A
- Brückentyp: B
- Zustand: D
- Spannweite: Histogramm wie bisher, weil dort die K_7-Grenzen wichtig sind
- G für Präsentation oder Anhang

Umsetzung: die gewählten Formen aus `notebooks/plot_designvarianten.py` in `src/datensichtung.py` übernehmen, als SVG speichern und die Pfade in `typst/kapitel/03-datengrundlagen.typ` anpassen.
