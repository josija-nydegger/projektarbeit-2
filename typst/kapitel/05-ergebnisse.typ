#import "../vorlage/bfh.typ": gls

= Ergebnisse <sec:ergebnisse>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/faktorvergleich/ (kennwerte_pc.csv, faktoren.csv, anteile.csv, kontext.csv, unsicherheit_pc.csv; python -m src.faktorvergleich),
// results/auswertung_gruppen/ (gruppen_baustoff.csv, gruppen_brueckentyp.csv, gruppen_tragsystem.csv, gruppen_gipfel.csv,
// gipfel_zusammensetzung.csv, bimodalitaet.csv, histogramm_fein.csv; python -m src.auswertung_gruppen)
// und results/sensitivitaet/kennwerte.csv (Vertrauensbereiche, Variante basisfall), Rechenjahr 2026.

Dieses Kapitel zeigt die Ergebnisse des Basisfalls, also der Rechnung mit allen Annahmen, wie sie in @sec:methodik[Kapitel] festgelegt sind.
Zuerst werden die amerikanischen Brücken für sich beschrieben, danach werden die beiden Bestände verglichen und der Unterschied auf die einzelnen Faktoren zurückgeführt.
Zum Schluss werden die Brücken nach Baustoff, Brückentyp sowie nach den dominierenden Faktoren (Tragsystem und Normgeneration) aufgeteilt, um zu sehen, in welchen Gruppen der Unterschied entsteht.
Wie robust die Ergebnisse gegenüber den Annahmen sind, wird in @sec:sensitivitaet[Kapitel] untersucht.

Die absoluten Einsturzwahrscheinlichkeiten werden angegeben, sie gelten nach Einschätzung der Autoren der Methode aber als überhöht @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Für die Aussagen dieser Arbeit sind deshalb vor allem die Verhältnisse zwischen den beiden Beständen massgebend.

== Basisfall USA

Für die 476~122 amerikanischen Brücken ohne Durchlässe beträgt der Median der Einsturzwahrscheinlichkeit 1.46·10#super[−4] pro Jahr, der Mittelwert 1.96·10#super[−3] pro Jahr.
23.3 % der Brücken haben eine Einsturzwahrscheinlichkeit von 10#super[−3] pro Jahr oder mehr.
Der Mittelwert liegt mehr als zehnmal so hoch wie der Median, weil wenige Brücken mit sehr hohen Werten ihn nach oben ziehen.
Dasselbe gilt für die Schweizer Brücken (@tab:kennwerte-pc).
Für die Beschreibung des typischen Bestands ist deshalb der Median aussagekräftiger, für die erwartete Zahl der Einstürze dagegen der Mittelwert (@sec:plausibilisierung).

== Vergleich USA–Schweiz

@fig:histogramm-basisfall zeigt die Verteilung der Einsturzwahrscheinlichkeit beider Datensätze im Basisfall, in Klassen von je einer Zehnerpotenz.
In den mittleren Klassen sind die Anteile ähnlich.
In den beiden höchsten Klassen ab 10#super[−3] pro Jahr liegen dagegen deutlich mehr amerikanische als Schweizer Brücken.
Dasselbe Bild zeigte sich beim Vergleich von #cite(<proskeVergleichEinsturzwahrscheinlichkeitBruecken2026>, form: "prose"), wo sich die beiden Betreiber ebenfalls vor allem in den Klassen hoher Einsturzwahrscheinlichkeiten unterschieden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154].

#figure(
  image("../bilder/sensitivitaet/histogramm_basisfall.png", width: 100%),
  caption: [Einsturzwahrscheinlichkeit im Basisfall in Klassen von Zehnerpotenzen, NBI und ASTRA, analog @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Bild 2]],
) <fig:histogramm-basisfall>

@tab:kennwerte-pc fasst die Kennwerte zusammen.
Je nach Kennwert ist die Einsturzwahrscheinlichkeit der amerikanischen Brücken 1.47- bis 3.14-mal so hoch wie jene der Schweizer Brücken.
Der Median zeigt den kleinsten Unterschied, weil er von den hohen Werten kaum beeinflusst wird.
Der Mittelwert zeigt den grössten, weil er gerade von diesen hohen Werten bestimmt wird.
Das geometrische Mittel liegt dazwischen; es eignet sich für die Zerlegung nach Faktoren in @sec:faktorbeitrag.

#figure(
  table(
    columns: (1.6fr, auto, auto, 1.4fr),
    align: (left, right, right, right),
    table.header([Kennwert], [#gls("nbi")], [ASTRA], [NBI / ASTRA (95 %-VB)]),
    [Anzahl Brücken], [476 122], [4 336], [–],
    [Median], [1.46·10#super[−4]], [9.91·10#super[−5]], [1.47 (1.29–1.90)],
    [Mittelwert], [1.96·10#super[−3]], [6.25·10#super[−4]], [3.14 (2.82–3.47)],
    [Geometrisches Mittel], [1.64·10#super[−4]], [7.83·10#super[−5]], [2.09],
    [Anteil mit P#sub[c] ≥ 10#super[−3]], [23.3 %], [11.8 %], [1.97 (1.82–2.14)],
  ),
  caption: [Kennwerte der Einsturzwahrscheinlichkeit pro Jahr im Basisfall; Vertrauensbereiche (VB) aus einem Bootstrap mit 2 000 Wiederholungen],
) <tab:kennwerte-pc>

Die Vertrauensbereiche zeigen nur die statistische Unsicherheit der Daten, nicht die Unsicherheit der Methode oder der Annahmen; diese wird in @sec:sensitivitaet[Kapitel] untersucht.

// Zahlen: results/faktorvergleich/unsicherheit_pc.csv (python -m src.faktorvergleich).
@tab:unsicherheit-pc zeigt die Streuung der Einsturzwahrscheinlichkeit und die Unsicherheit von Mittelwert und Median.
Die Standardabweichung ist in beiden Datensätzen grösser als der Mittelwert; der Variationskoeffizient beträgt 2.65 beim #gls("nbi") und 3.45 bei ASTRA.
Die Verteilung ist also stark schief, und wenige Brücken mit hohen Werten bestimmen den Mittelwert.
Der Standardfehler des Mittelwerts folgt aus der Standardabweichung und der Anzahl Brücken.
Für den Median gibt es keine solche einfache Formel; sein Standardfehler ist deshalb die Standardabweichung der Mediane aus dem Bootstrap.
Wegen der grossen Zahl amerikanischer Brücken sind Mittelwert und Median des #gls("nbi") sehr genau bestimmt.
Die Unsicherheit des Vergleichs stammt fast ganz aus den 4~336 Schweizer Brücken.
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

Drei Faktoren fallen bei den Schweizer Brücken ungünstiger aus.
Bei der Überführung (0.96) liegt das am grossen Anteil von ASTRA-Brücken ohne Angabe, die den ungünstigsten Wert 8.7 erhalten (A05).
Bei K#sub[1] (0.84) liegen 35.1 % der Schweizer Brücken in der Klasse 1967 bis 1972, weil für ASTRA das Jahr der Belastungsnorm verwendet wird; im #gls("nbi") gibt es nur das Baujahr (A21, @sec:mapping).
Beim Faktor P#sub[f]·K#sub[4] (0.88) sind die amerikanischen Brücken zwar in deutlich schlechterem Zustand, der Zustandsanteil H1 ist im #gls("nbi") 1.19-mal so hoch.
Der Altersanteil H2 ist aber 0.88-mal so hoch, weil die amerikanischen Brücken im Median etwas jünger sind, und H2 bestimmt den Faktor stärker als H1.
Warum der Zustand so wenig Einfluss hat, wird in @sec:interpretation diskutiert.

== Auswertung nach Baustoff, Brückentyp und Verteilungsstruktur

Die Zerlegung nach Faktoren zeigt, welche Merkmale den Unterschied im Durchschnitt erklären.
Ob die Brücken eines Landes generell höher liegen oder ob der Unterschied aus der Zusammensetzung der Bestände entsteht, zeigt sie aber nicht.
Dafür werden die Brücken in Gruppen aufgeteilt und die beiden Länder innerhalb jeder Gruppe verglichen.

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

Bei ASTRA fehlt für 10.6 % der Brücken der Baustoff.
Sie erhalten den ungünstigsten Wert und liegen mit einem Median von 5.3·10#super[−4] etwa so hoch wie Stahlbrücken; 46.2 % von ihnen haben eine Einsturzwahrscheinlichkeit ab 10#super[−3].
Erhielten sie stattdessen den häufigsten Baustoff Beton, sänke der Anteil aller Schweizer Brücken ab 10#super[−3] von 11.8 % auf 7.5 % (@sec:sens-strafwerte).

=== Brückentyp

#figure(
  table(
    columns: (1.4fr, auto, auto, auto, auto, auto, auto, auto),
    align: (left, right, right, right, right, right, right, right),
    table.header(
      table.cell(rowspan: 2)[Brückentyp], table.cell(colspan: 3)[#gls("nbi")], table.cell(colspan: 3)[ASTRA], table.cell(rowspan: 2)[Median NBI / ASTRA],
      [Anteil], [Median], [≥ 10#super[−3]], [Anteil], [Median], [≥ 10#super[−3]],
    ),
    [Balken], [70.2 %], [1.2·10#super[−4]], [27.1 %], [43.6 %], [1.1·10#super[−5]], [6.5 %], [10.3],
    [Plattenbalken], [7.4 %], [2.9·10#super[−4]], [7.0 %], [–], [–], [–], [–],
    [Platte], [17.3 %], [2.3·10#super[−4]], [3.4 %], [8.3 %], [3.0·10#super[−4]], [11.4 %], [0.77],
    [Rahmen], [1.3 %], [1.1·10#super[−4]], [4.0 %], [39.0 %], [3.0·10#super[−4]], [7.8 %], [0.36],
    [Bogen], [1.4 %], [4.0·10#super[−3]], [78.6 %], [2.7 %], [9.6·10#super[−4]], [48.7 %], [4.16],
    [Andere], [2.4 %], [2.7·10#super[−2]], [80.0 %], [6.5 %], [1.6·10#super[−3]], [57.1 %], [16.9],
  ),
  caption: [Einsturzwahrscheinlichkeit pro Jahr nach KUBA-Gruppe des Brückentyps (K#sub[8]) im Basisfall: Anteil der Brücken, Median und Anteil mit P#sub[c] ≥ 10#super[−3]\; nicht aufgeführt sind Hängebrücken und Brücken mit unbekanntem Typ (zusammen weniger als 0.1 % der Brücken)],
) <tab:brueckentyp>

Nach Brückentyp unterscheiden sich die beiden Länder deutlich stärker als nach Baustoff (@tab:brueckentyp).
Am auffälligsten sind die Balkenbrücken, die im #gls("nbi") 70.2 % des Bestands ausmachen.
Ihr Median liegt dort 10.3-mal so hoch wie bei ASTRA.
Der Grund ist die statische Bestimmtheit: Bei ASTRA sind drei Viertel der Balkenbrücken Durchlaufträger (1~415 von 1~890), im #gls("nbi") ist es rund ein Viertel.
Durchlaufträger erhalten K#sub[3] = 0.014, ihre Einsturzwahrscheinlichkeit liegt deshalb fast zwei Zehnerpotenzen tiefer als jene der Einfeldträger.

Bei Platten und Rahmen liegen dagegen die Schweizer Brücken höher (0.77 bzw. 0.36).
Rahmen machen bei ASTRA 39.0 % des Bestands aus, im #gls("nbi") nur 1.3 %.
// TODO: Ursache für die höheren Werte der Schweizer Platten und Rahmen bei Bedarf prüfen (z. B. Überführung ohne Angabe, K_1 über das Normjahr); nicht ausgewertet.
Bögen und die Gruppe „Andere“ liegen im #gls("nbi") deutlich höher.
Die Gruppe „Andere“ enthält allerdings in den beiden Datensätzen unterschiedliche Bauwerke (A23, A26, A27).
Im #gls("nbi") sind es überwiegend Fachwerke, dazu nicht näher bezeichnete Typen und bewegliche Brücken.
Bei ASTRA sind es überwiegend Brückenanlagen, dazu Brücken auf Wanne, spezielle Brücken sowie Schrägseil- und Spannbandbrücken.
// Quelle: Auszählung der Typ-Codes in data/processed mit mappings/brueckentyp_nbi.csv und brueckentyp_astra.csv.
Ein Vergleich innerhalb dieser Gruppe ist deshalb nur bedingt aussagekräftig.

=== Verteilung mit mehreren Gipfeln <sec:gipfel>

Die Verteilung der Einsturzwahrscheinlichkeit hat in beiden Datensätzen mehrere Gipfel (@fig:histogramm-basisfall).
In feineren Klassen von einer Viertel-Zehnerpotenz werden sie deutlich (@fig:histogramm-gipfel).
#cite(<proskeVergleichEinsturzwahrscheinlichkeitBruecken2026>, form: "prose") beschreiben ebenfalls eine Verteilung mit zwei Gipfeln für beide Betreiber und deuten sie als Hinweis auf zwei Gruppen von Brücken, die sich grundsätzlich unterscheiden, etwa nach Norm, Brückentyp oder Baustoff @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154].
Dass die Gipfel eine Folge der Klasseneinteilung sind, haben sie geprüft und ausgeschlossen.
Hier zeigt sich, welche Faktoren die Gruppen bilden.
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
Die Gruppe ist in beiden Ländern etwa gleich gross, ihre Zusammensetzung unterscheidet sich aber stark.
80.8 % der amerikanischen Brücken dieser Gruppe sind vor 1967 gebaut oder ohne Baujahr (K#sub[1] = 9), bei ASTRA 40.4 %.
42.5 % haben einen höheren Baustofffaktor als Beton (K#sub[9] > 1), bei ASTRA 12.8 %.
Nur 34.2 % sind Platten, Plattenbalken oder Rahmen (K#sub[8] = 0.5), bei ASTRA 74.2 %.
Der Unterschied zwischen den Ländern geht damit vor allem auf alte, statisch bestimmte Stahl- und Holzbrücken im #gls("nbi") zurück.
