#import "../vorlage/bfh.typ": gls

= Ergebnisse <sec:ergebnisse>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/faktorvergleich/ (kennwerte_pc.csv, faktoren.csv, anteile.csv, kontext.csv; python -m src.faktorvergleich)
// und results/sensitivitaet/kennwerte.csv (Vertrauensbereiche, Variante basisfall), Rechenjahr 2026.

== Basisfall USA

Für die 476 122 amerikanischen Brücken ohne Durchlässe beträgt der Median der Einsturzwahrscheinlichkeit 1.46·10#super[−4] pro Jahr, der Mittelwert 1.96·10#super[−3] pro Jahr.
23.3 % der Brücken haben eine Einsturzwahrscheinlichkeit von 10#super[−3] pro Jahr oder mehr.
Der Mittelwert liegt weit über dem Median, weil wenige Brücken mit sehr hohen Werten ihn nach oben ziehen; dasselbe gilt für die Schweizer Brücken (@tab:kennwerte-pc).
// TODO: Weitere Auswertungen des Basisfalls USA höchstens nach Bundesstaat, siehe @sec:unterauswahlen.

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

// Zahlen: results/faktorvergleich/unsicherheit_pc.csv (python -m src.faktorvergleich).
@tab:unsicherheit-pc zeigt die Streuung der Einsturzwahrscheinlichkeit und die Unsicherheit von Mittelwert und Median.
Die Standardabweichung ist in beiden Datensätzen grösser als der Mittelwert; der Variationskoeffizient beträgt 2.65 beim #gls("nbi") und 3.45 bei ASTRA.
Die Verteilung ist also stark schief, und wenige Brücken mit hohen Werten bestimmen den Mittelwert.
Der Standardfehler des Mittelwerts folgt aus der Standardabweichung und der Anzahl Brücken.
Für den Median gibt es keine solche einfache Formel; sein Standardfehler ist deshalb die Standardabweichung der Mediane aus dem Bootstrap.
Wegen der grossen Zahl amerikanischer Brücken sind Mittelwert und Median des #gls("nbi") sehr genau bestimmt.
Die Unsicherheit des Vergleichs stammt fast ganz aus den 4 336 Schweizer Brücken.
Beim Mittelwert stimmen der Vertrauensbereich aus der Normalverteilung und jener aus dem Bootstrap trotz der schiefen Verteilung gut überein.
Der Mittelwert des #gls("nbi") ist 3.14-mal so hoch wie jener von ASTRA (95 %-VB 2.82–3.47).

#figure(
  table(
    columns: (1.8fr, auto, auto),
    align: (left, right, right),
    table.header([Kennwert], [#gls("nbi")], [ASTRA]),
    [Mittelwert], [1.96·10#super[−3]], [6.25·10#super[−4]],
    [Standardabweichung], [5.19·10#super[−3]], [2.16·10#super[−3]],
    [Variationskoeffizient], [2.65], [3.45],
    [Standardfehler des Mittelwerts], [7.5·10#super[−6]], [3.3·10#super[−5]],
    [95 %-VB Mittelwert (Normalverteilung)], [1.94–1.97·10#super[−3]], [5.61–6.89·10#super[−4]],
    [95 %-VB Mittelwert (Bootstrap)], [1.94–1.97·10#super[−3]], [5.64–6.94·10#super[−4]],
    [Median], [1.46·10#super[−4]], [9.91·10#super[−5]],
    [Standardfehler des Medians (Bootstrap)], [1.4·10#super[−6]], [9.3·10#super[−6]],
    [95 %-VB Median (Bootstrap)], [1.44–1.49·10#super[−4]], [7.75–11.3·10#super[−5]],
  ),
  caption: [Streuung der Einsturzwahrscheinlichkeit pro Jahr und Unsicherheit von Mittelwert und Median im Basisfall; Bootstrap mit 2 000 Wiederholungen],
) <tab:unsicherheit-pc>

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

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/auswertung_gruppen/ (gruppen_baustoff.csv, gruppen_gipfel.csv, gipfel_zusammensetzung.csv,
// bimodalitaet.csv, histogramm_fein.csv; python -m src.auswertung_gruppen), Rechenjahr 2026.

=== Baustoff

#figure(
  table(
    columns: (1.4fr, auto, auto, auto, auto, auto, auto, auto),
    align: (left, right, right, right, right, right, right, right),
    table.header(
      table.cell(rowspan: 2)[Baustoff], table.cell(colspan: 3)[#gls("nbi")], table.cell(colspan: 3)[ASTRA], table.cell(rowspan: 2)[Median NBI / ASTRA],
      [Anteil], [Median], [≥ 10#super[−3]], [Anteil], [Median], [≥ 10#super[−3]],
    ),
    [Beton], [63.7 %], [8.5·10#super[−5]], [8.8 %], [86.3 %], [6.7·10#super[−5]], [6.5 %], [1.26],
    [Stahl], [32.9 %], [5.3·10#super[−4]], [46.5 %], [0.6 %], [5.2·10#super[−4]], [48.0 %], [1.03],
    [Holz, Mauerwerk], [3.4 %], [5.1·10#super[−3]], [69.9 %], [0.6 %], [1.6·10#super[−3]], [59.3 %], [3.20],
    [Verbund], [–], [–], [–], [1.5 %], [4.4·10#super[−5]], [20.3 %], [–],
    [Sonstiges], [0.04 %], [2.7·10#super[−4]], [39.4 %], [0.4 %], [4.2·10#super[−3]], [78.9 %], [0.06],
    [ohne Angabe], [–], [–], [–], [10.6 %], [5.3·10#super[−4]], [46.2 %], [–],
  ),
  caption: [Einsturzwahrscheinlichkeit pro Jahr nach Baustoff im Basisfall: Anteil der Brücken, Median und Anteil mit P#sub[c] ≥ 10#super[−3]\; Brücken ohne Angabe zum Baustoff erhalten den ungünstigsten Wert (A08)],
) <tab:baustoff>

@tab:baustoff zeigt die Einsturzwahrscheinlichkeit getrennt nach Baustoff.
Innerhalb desselben Baustoffs liegen die beiden Datensätze nahe beieinander.
Bei den Betonbrücken, die in beiden Ländern die Mehrheit bilden, ist der Median des #gls("nbi") 1.26-mal so hoch wie jener von ASTRA, bei den Stahlbrücken 1.03-mal.
Der Unterschied im ganzen Bestand (1.47) entsteht deshalb vor allem durch die Zusammensetzung: Ein Drittel der amerikanischen Brücken ist aus Stahl, bei ASTRA sind es 0.6 %.
Bei Holz und Mauerwerk sowie bei „Sonstiges" sind die Schweizer Gruppen mit 27 bzw. 19 Brücken zu klein für einen Vergleich.
Bei ASTRA fehlt für 10.6 % der Brücken der Baustoff; sie erhalten den ungünstigsten Wert und liegen mit einem Median von 5.3·10#super[−4] etwa so hoch wie Stahlbrücken.
// TODO: Prüfen, welche ASTRA-Brücken keinen Baustoff haben; mit Angabe würden die Schweizer Werte eher sinken (Variante A08, todo.md Phase 7).

=== Verteilung mit mehreren Gipfeln <sec:gipfel>

Die Verteilung der Einsturzwahrscheinlichkeit hat in beiden Datensätzen mehrere Gipfel (@fig:histogramm-basisfall).
In feineren Klassen von einer Viertel-Zehnerpotenz werden sie deutlich (@fig:histogramm-gipfel).
Ursache sind die beiden Faktoren mit den grössten Sprüngen.
K#sub[3] trennt die Durchlaufträger (0.014) von den übrigen Brücken um fast zwei Zehnerpotenzen.
K#sub[1] trennt die Brücken vor 1973 (6 oder 9) von den neueren (0.5 bis 4) um etwa eine Zehnerpotenz.
Teilt man die Brücken nach diesen beiden Faktoren in drei Gruppen, liegt jeder Gipfel fast ganz in einer Gruppe.

#figure(
  image("../bilder/auswertung/histogramm_gipfel.png", width: 100%),
  caption: [Einsturzwahrscheinlichkeit im Basisfall in Klassen von einer Viertel-Zehnerpotenz, aufgeteilt in Durchlaufträger, übrige Brücken ab 1973 und übrige Brücken vor 1973 (nach K#sub[1]); Anteile bezogen auf alle Brücken eines Datensatzes],
) <fig:histogramm-gipfel>

Die drei Gruppen erklären 65 % (#gls("nbi")) bzw. 71 % (ASTRA) der Varianz des Logarithmus der Einsturzwahrscheinlichkeit.
Gemessen wird das mit dem Anteil der Varianz zwischen den Gruppen an der gesamten Varianz (η#super[2]).
Beim #gls("nbi") erklärt K#sub[1] allein mehr (49 %) als K#sub[3] (34 %); die beiden höchsten Gipfel bei etwa 10#super[−4] und 10#super[−3] sind neuere und ältere Brücken.
Bei ASTRA ist K#sub[3] der wichtigere Faktor (59 % gegenüber 26 %); der tiefe Gipfel bei 10#super[−5] besteht fast nur aus Durchlaufträgern.
Ein weiterer kleiner Gipfel des #gls("nbi") bei 10#super[−2] gehört ebenfalls zu den Brücken vor 1973.
// TODO: Zusammensetzung dieses Gipfels (vermutlich Stahl, Holz, Mauerwerk) bei Bedarf auswerten; Zahl liegt noch nicht in results/.
// TODO: Bimodalität im Paper Proske & Sarokhan (2026) erwähnt? Falls ja, vergleichen.

#figure(
  table(
    columns: (1.8fr, auto, auto, auto, auto, auto),
    align: (left, right, right, right, right, right),
    table.header([Gruppe], [Anteil NBI], [Anteil ASTRA], [Median NBI], [Median ASTRA], [Median NBI / ASTRA]),
    [Durchlaufträger (K#sub[3] = 0.014)], [18.9 %], [32.6 %], [7.0·10#super[−6]], [9.6·10#super[−6]], [0.73],
    [übrige, ab 1973 (K#sub[1] ≤ 4)], [46.6 %], [31.0 %], [8.0·10#super[−5]], [6.7·10#super[−5]], [1.19],
    [übrige, vor 1973 (K#sub[1] ≥ 6)], [34.5 %], [36.3 %], [1.5·10#super[−3]], [5.4·10#super[−4]], [2.85],
  ),
  caption: [Anteil der Brücken und Median der Einsturzwahrscheinlichkeit pro Jahr in den drei Gruppen von @fig:histogramm-gipfel im Basisfall],
) <tab:gipfel>

Die Gruppen zeigen auch, wo der Unterschied zwischen den Ländern entsteht (@tab:gipfel).
Bei den Durchlaufträgern liegt der Median des #gls("nbi") unter jenem von ASTRA, bei den neueren übrigen Brücken nur wenig darüber (1.19).
Der grosse Unterschied liegt bei den älteren Brücken ohne Durchlaufwirkung: Hier ist der Median des #gls("nbi") 2.85-mal so hoch, und 58.6 % dieser amerikanischen Brücken haben eine Einsturzwahrscheinlichkeit ab 10#super[−3], gegenüber 26.1 % der Schweizer Brücken.
In dieser Gruppe sind 80.8 % der amerikanischen Brücken vor 1967 gebaut oder ohne Baujahr (K#sub[1] = 9), bei ASTRA 40.4 %.
42.5 % haben einen höheren Baustofffaktor als Beton (K#sub[9] > 1), bei ASTRA 12.8 %.
Nur 34.2 % sind Platten, Plattenbalken oder Rahmen (K#sub[8] = 0.5), bei ASTRA 74.2 %.
Der Unterschied zwischen den Ländern geht damit vor allem auf alte, statisch bestimmte Stahl- und Holzbrücken im #gls("nbi") zurück.
// TODO: Auswertung nach Brückentyp (results/auswertung_gruppen/gruppen_brueckentyp.csv) nur bei Bedarf; Gruppen bei ASTRA teils sehr klein.

== Unterauswahlen <sec:unterauswahlen>

// Entscheid 17.11. (Abgabetermin): höchstens eine Auswertung, sonst Abschnitt streichen.
// TODO optional: Bundesstaat als Choroplethenkarte; Staatscode (STATE_CODE_001) genügt, keine Koordinaten nötig; gute Abbildung für die Präsentation.
// Eigentümer (OWNER_022), Klima und angeglichene Altersverteilung werden nicht ausgewertet, nur im Ausblick erwähnt (Kap. 8.2).
