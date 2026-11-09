#import "../vorlage/bfh.typ": gls

= Ergebnisse

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/faktorvergleich/ (kennwerte_pc.csv, faktoren.csv, anteile.csv, kontext.csv; python -m src.faktorvergleich)
// und results/sensitivitaet/kennwerte.csv (Vertrauensbereiche, Variante basisfall), Rechenjahr 2026.

== Basisfall USA

Für die 476 122 amerikanischen Brücken ohne Durchlässe beträgt der Median der Einsturzwahrscheinlichkeit 1.46·10#super[−4] pro Jahr, der Mittelwert 1.96·10#super[−3] pro Jahr.
23.3 % der Brücken haben eine Einsturzwahrscheinlichkeit von 10#super[−3] pro Jahr oder mehr.
Der Mittelwert liegt weit über dem Median, weil wenige Brücken mit sehr hohen Werten ihn nach oben ziehen; dasselbe gilt für die Schweizer Brücken (@tab:kennwerte-pc).
// TODO: Weitere Auswertungen des Basisfalls USA (z. B. nach Bundesstaat) in @sec:unterauswahlen oder hier.

== Vergleich USA–Schweiz

#figure(
  image("../bilder/sensitivitaet/histogramm_basisfall.png", width: 100%),
  caption: [Einsturzwahrscheinlichkeit im Basisfall in Klassen von Zehnerpotenzen, NBI und ASTRA, analog @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Bild 2]],
) <fig:histogramm-basisfall>

@fig:histogramm-basisfall zeigt die Verteilung der Einsturzwahrscheinlichkeit beider Datensätze im Basisfall.
In den mittleren Klassen sind die Anteile ähnlich, in den beiden höchsten Klassen ab 10#super[−3] liegen dagegen deutlich mehr amerikanische als Schweizer Brücken.
@tab:kennwerte-pc fasst die Kennwerte zusammen.
Je nach Kennwert ist die Einsturzwahrscheinlichkeit der amerikanischen Brücken 1.47- bis 3.1-mal so hoch wie jene der Schweizer Brücken.
Der Median zeigt den kleinsten Unterschied, der Mittelwert den grössten, weil er von den hohen Werten bestimmt wird.

#figure(
  table(
    columns: (1.6fr, auto, auto, 1.4fr),
    align: (left, right, right, right),
    table.header([Kennwert], [#gls("nbi")], [ASTRA], [NBI / ASTRA (95 %-VB)]),
    [Anzahl Brücken], [476 122], [4 336], [–],
    [Median], [1.46·10#super[−4]], [9.91·10#super[−5]], [1.47 (1.29–1.90)],
    [Mittelwert], [1.96·10#super[−3]], [6.25·10#super[−4]], [3.1],
    [Geometrisches Mittel], [1.64·10#super[−4]], [7.83·10#super[−5]], [2.09],
    [Anteil mit P#sub[c] ≥ 10#super[−3]], [23.3 %], [11.8 %], [1.97 (1.82–2.14)],
  ),
  caption: [Kennwerte der Einsturzwahrscheinlichkeit pro Jahr im Basisfall; Vertrauensbereiche (VB) aus einem Bootstrap mit 2 000 Wiederholungen],
) <tab:kennwerte-pc>

Die Vertrauensbereiche zeigen nur die statistische Unsicherheit der Daten, nicht die Unsicherheit der Methode oder der Annahmen; diese wird in @sec:sensitivitaet untersucht.
// TODO: Standardabweichung, Standardfehler und Vertrauensbereich des Mittelwerts ergänzen (Mail Betreuer 07.11., todo.md Phase 8).

=== Beitrag der einzelnen Faktoren <sec:faktorbeitrag>

Um zu sehen, welche Faktoren den Unterschied verursachen, werden die Faktoren beider Datensätze verglichen.
Die Mediane der einzelnen Faktoren eignen sich dafür kaum, weil die Faktoren nur wenige Werte annehmen und ihre Mediane in beiden Datensätzen deshalb meist gleich sind.
Verglichen wird stattdessen das geometrische Mittel jedes Faktors.
Weil die Einsturzwahrscheinlichkeit ein Produkt der Faktoren ist, ergibt das Produkt der Verhältnisse aller Faktoren genau das Verhältnis der geometrischen Mittel der Einsturzwahrscheinlichkeit (2.09, @tab:faktorbeitrag).
Ein Verhältnis über 1 bedeutet, dass der Faktor die amerikanischen Brücken ungünstiger macht.

#figure(
  table(
    columns: (1.5fr, auto, 2fr, auto, auto),
    align: (left, right, left, right, right),
    table.header([Faktor], [NBI / ASTRA], [Massgebender Anteil], [#gls("nbi")], [ASTRA]),
    [K#sub[3] statische Bestimmtheit], [1.80], [Durchlaufträger (0.014)], [18.9 %], [32.6 %],
    [K#sub[9] Baustoff], [1.50], [Stahl (5.67)], [32.9 %], [0.6 %],
    [], [], [Holz, Mauerwerk, Sonstiges (6.67)], [3.4 %], [11.6 %],
    [K#sub[8] Brückentyp], [1.10], [Platte, Plattenbalken, Rahmen (0.5)], [26.0 %], [47.3 %],
    [K#sub[7] Spannweite], [1.00], [–], [], [],
    [K#sub[6] Überführung], [0.96], [Wasser oder unbekannt (8.7)], [77.4 %], [85.3 %],
    [P#sub[f]·K#sub[4] Zustand und Alter], [0.88], [Zustandsklasse 3 bis 5], [29.2 %], [8.5 %],
    [], [], [Median Alter], [48 Jahre], [51 Jahre],
    [K#sub[1] menschliche Fehler], [0.84], [K#sub[1] = 9 (vor 1967)], [33.4 %], [20.6 %],
    [], [], [K#sub[1] = 6 (1967–1972)], [9.2 %], [35.1 %],
    [K#sub[11], K#sub[13]], [1.00], [immer 1 (A09, A10)], [], [],
    [*Einsturzwahrscheinlichkeit*], [*2.09*], [Produkt aller Faktoren], [], [],
  ),
  caption: [Verhältnis der geometrischen Mittel der Faktoren (NBI / ASTRA) im Basisfall und Anteile der Brücken, die den Unterschied bestimmen; Anteile bezogen auf alle Brücken eines Datensatzes, bei der Zustandsklasse einschliesslich Brücken ohne Angabe],
) <tab:faktorbeitrag>

Die amerikanischen Brücken sind vor allem wegen der statischen Bestimmtheit (1.80) und des Baustoffs (1.50) ungünstiger, in geringerem Mass wegen des Brückentyps (1.10).
Sie haben deutlich weniger Durchlaufträger und deutlich mehr Stahlbrücken als die Schweizer Brücken; Platten, Plattenbalken und Rahmen mit dem tiefen Faktor 0.5 sind dagegen in der Schweiz häufiger.
Die Spannweite hat keinen Einfluss.

Drei Faktoren fallen bei den Schweizer Brücken ungünstiger aus:
Bei der Überführung (0.96) liegt das am grossen Anteil von ASTRA-Brücken ohne Angabe, die den ungünstigsten Wert 8.7 erhalten (A05).
Bei K#sub[1] (0.84) liegen 35.1 % der Schweizer Brücken in der Klasse 1967 bis 1972, weil für ASTRA das Jahr der Belastungsnorm verwendet wird; im #gls("nbi") gibt es nur das Baujahr (A21, @sec:mapping).
Beim Faktor P#sub[f]·K#sub[4] (0.88) sind die amerikanischen Brücken zwar in deutlich schlechterem Zustand, der Zustandsanteil H1 ist im #gls("nbi") 1.19-mal so hoch.
Der Altersanteil H2 ist aber 0.88-mal so hoch, weil die amerikanischen Brücken im Median etwas jünger sind, und H2 bestimmt den Faktor stärker als H1.
// TODO: Gewichtung von H1 und H2 in Kap. 7 diskutieren (H2 rund 5·10^-5, H1 je nach Klasse 10^-6 bis 3·10^-5, siehe mappings/klassengrenzen.csv).

== Auswertung nach Baustoff, Brückentyp und Alter

// TODO

== Unterauswahlen <sec:unterauswahlen>

// TODO: Bundesstaaten, Eigentümer, Klima.
