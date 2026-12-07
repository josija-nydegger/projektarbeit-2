#import "../vorlage/bfh.typ": gls

= Ergebnisse <sec:ergebnisse>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/faktorvergleich/ (kennwerte_pc.csv, faktoren.csv, anteile.csv, kontext.csv, unsicherheit_pc.csv; python -m src.faktorvergleich),
// results/auswertung_gruppen/ (gruppen_baustoff.csv, gruppen_brueckentyp.csv, gruppen_tragsystem.csv, gruppen_gipfel.csv,
// gipfel_zusammensetzung.csv, bimodalitaet.csv, histogramm_fein.csv; python -m src.auswertung_gruppen)
// und results/sensitivitaet/kennwerte.csv (Vertrauensbereiche, Variante basisfall), Rechenjahr 2026.

Dieses Kapitel stellt die Ergebnisse des Basisfalls vor, der auf den in @sec:methodik[Kapitel] festgelegten Annahmen beruht.
Zunächst werden die Kennwerte der amerikanischen Brücken für sich betrachtet, bevor beide Bestände gegenübergestellt und die Unterschiede auf die einzelnen Korrekturfaktoren zurückgeführt werden.
Anschliessend zeigt eine Aufteilung nach Baustoff, Brückentyp sowie nach den dominierenden Faktoren (Tragsystem und Normgeneration), in welchen Teilgruppen die Abweichungen entstehen.
Wie stark sich die Ergebnisse mit anderen Annahmen ändern, wird in @sec:sensitivitaet[Kapitel] untersucht.

Die absoluten Einsturzwahrscheinlichkeiten werden im Folgenden durchgehend ausgewiesen, gelten jedoch wie in @sec:formel erläutert nach Einschätzung der Autoren der Methode als überhöht @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Für den Vergleich beider Bestände stehen daher die relativen Verhältnisse im Vordergrund.

== Basisfall USA

Für die 476~122 amerikanischen Brücken ohne Durchlässe ergibt sich im Basisfall ein Median der Einsturzwahrscheinlichkeit von 1.46·10#super[−4] pro Jahr und ein Mittelwert von 1.96·10#super[−3] pro Jahr.
Ein Anteil von 23.3 % der Brücken erreicht oder überschreitet eine Einsturzwahrscheinlichkeit von 10#super[−3] pro Jahr.
Weil wenige Brücken mit sehr hohen Werten den Durchschnitt nach oben ziehen, liegt der Mittelwert mehr als zehnmal so hoch wie der Median.
Auch bei den Schweizer Brücken liegt der Mittelwert deutlich über dem Median (@tab:kennwerte-pc).
Zur Beschreibung des typischen Bestands ist daher der Median aussagekräftiger, für die erwartete Zahl der Einstürze dagegen der Mittelwert (@sec:plausibilisierung).

== Vergleich USA–Schweiz

Die Verteilung der Einsturzwahrscheinlichkeit beider Datensätze ist in @fig:histogramm-basisfall in Klassen von je einer Zehnerpotenz gegenübergestellt.
Die mittleren Klassen weisen in beiden Datensätzen ähnliche Anteile auf.
In den beiden höchsten Klassen ab 10#super[−3] pro Jahr liegen dagegen deutlich mehr amerikanische als Schweizer Brücken.
Ein vergleichbares Bild zeigte sich bereits bei Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026, wo die Unterschiede zwischen den beiden Betreibern ebenfalls vor allem im Bereich hoher Einsturzwahrscheinlichkeiten auftraten @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154].

#figure(
  image("../bilder/sensitivitaet/histogramm_basisfall.svg", width: 100%),
  caption: [Einsturzwahrscheinlichkeit im Basisfall in Klassen von Zehnerpotenzen, NBI und ASTRA, analog @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Bild 2]],
) <fig:histogramm-basisfall>

Die zugehörigen Kennwerte beider Bestände sind in @tab:kennwerte-pc zusammengefasst.
Je nach Kennwert ist die Einsturzwahrscheinlichkeit der amerikanischen Brücken 1.47- bis 3.14-mal so hoch wie jene der Schweizer Nationalstrassenbrücken.
Am kleinsten fällt der Unterschied beim Median aus, weil einzelne sehr hohe Werte ihn kaum beeinflussen.
Der Mittelwert wird dagegen stark von diesen hohen Werten geprägt und weist daher das grösste Verhältnis auf.
Das geometrische Mittel liegt dazwischen und dient als Grundlage für die Zerlegung nach Faktoren in @sec:faktorbeitrag.

#figure(
  table(
    columns: (1.6fr, auto, auto, 1.4fr),
    align: (left, right, right, right),
    table.header([Kennwert], [#gls("nbi")], [ASTRA], [NBI / ASTRA (95 %-VB)]),
    [Anzahl Brücken], [476~122], [4~336], [–],
    [Median], [1.46·10#super[−4]], [9.91·10#super[−5]], [1.47 (1.29–1.90)],
    [Mittelwert], [1.96·10#super[−3]], [6.25·10#super[−4]], [3.14 (2.82–3.47)],
    [Geometrisches Mittel], [1.64·10#super[−4]], [7.83·10#super[−5]], [2.09],
    [Anteil mit $P_"c"$ ≥ 10#super[−3]], [23.3 %], [11.8 %], [1.97 (1.82–2.14)],
  ),
  caption: [Kennwerte der Einsturzwahrscheinlichkeit pro Jahr im Basisfall; Vertrauensbereiche (VB) aus einem Bootstrap mit 2~000 Wiederholungen],
) <tab:kennwerte-pc>

Die angegebenen Vertrauensbereiche erfassen ausschliesslich die statistische Unsicherheit der Daten, nicht jedoch die Unsicherheit der Methode oder der getroffenen Annahmen, die in @sec:sensitivitaet[Kapitel] untersucht wird.

// Zahlen: results/faktorvergleich/unsicherheit_pc.csv (python -m src.faktorvergleich).
Ergänzend stellt @tab:unsicherheit-pc die Streuung der Einsturzwahrscheinlichkeit sowie die Unsicherheit von Mittelwert und Median im Detail dar.
In beiden Datensätzen ist die Standardabweichung grösser als der Mittelwert; der Variationskoeffizient, also das Verhältnis der beiden, beträgt 2.65 beim #gls("nbi") und 3.45 bei ASTRA.
Dies bestätigt die stark schiefe Form beider Verteilungen, bei der einzelne hohe Werte den Mittelwert prägen.
Der Standardfehler des Mittelwerts ergibt sich direkt aus der Standardabweichung und der Anzahl Brücken.
Da für den Median keine vergleichbar einfache Formel vorliegt, wird sein Standardfehler über die Standardabweichung der Mediane aus dem Bootstrap bestimmt.

Aufgrund der grossen Zahl amerikanischer Brücken lassen sich Mittelwert und Median des #gls("nbi") sehr genau eingrenzen.
Die statistische Unsicherheit des Ländervergleichs ergibt sich daher fast vollständig aus den 4~336 Schweizer Brücken.
Trotz der schiefen Verteilung stimmen beim Mittelwert der Vertrauensbereich aus der Normalverteilung und jener aus dem Bootstrap gut überein.
Insgesamt ist der Mittelwert des #gls("nbi") 3.14-mal so hoch wie jener von ASTRA (95 %-VB 2.82–3.47).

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
  caption: [Streuung der Einsturzwahrscheinlichkeit pro Jahr und Unsicherheit von Mittelwert und Median im Basisfall; Bootstrap mit 2~000 Wiederholungen],
) <tab:unsicherheit-pc>

=== Beitrag der einzelnen Faktoren <sec:faktorbeitrag>

Um den Unterschied zwischen beiden Beständen auf einzelne Bauwerksmerkmale zurückzuführen, werden die Korrekturfaktoren getrennt gegenübergestellt.
Ein Vergleich der Mediane ist dafür kaum geeignet, weil die meisten Faktoren nur wenige Werte annehmen und ihre Mediane in beiden Datensätzen daher häufig zusammenfallen.
Als Mass dient deshalb das geometrische Mittel jedes Faktors.
Da sich die Einsturzwahrscheinlichkeit multiplikativ aus den Einzelfaktoren zusammensetzt, entspricht das Produkt aller Faktorverhältnisse genau dem Verhältnis der geometrischen Mittel von $P_"c"$ (2.09, @tab:faktorbeitrag).
Werte über 1 zeigen dabei an, dass der jeweilige Faktor die amerikanischen Brücken ungünstiger stellt.

#figure(
  table(
    columns: (1.5fr, auto, 2fr, auto, auto),
    align: (left, right, left, right, right),
    table.header([Faktor], [NBI / ASTRA], [Massgebender Anteil], [#gls("nbi")], [ASTRA]),
    [$K_3$ statische Bestimmtheit], [1.80], [Durchlaufträger (0.014)], [18.9 %], [32.6 %],
    [$K_9$ Baustoff], [1.50], [Stahl (5.67)], [32.9 %], [0.6 %],
    [], [], [Holz, Mauerwerk, Sonstiges (6.67)], [3.4 %], [11.6 %],
    [$K_8$ Brückentyp], [1.10], [Platte, Plattenbalken, Rahmen (0.5)], [26.0 %], [47.3 %],
    [$K_7$ Spannweite], [1.00], [–], [], [],
    [$K_6$ Überführung], [0.96], [Wasser oder unbekannt (8.7)], [77.4 %], [85.3 %],
    [$P_"f" dot K_4$ Zustand und Alter], [0.88], [Zustandsklasse 3 bis 5], [29.2 %], [8.5 %],
    [], [], [Median Alter], [48 Jahre], [51 Jahre],
    [$K_1$ menschliche Fehler], [0.84], [$K_1 = 9$ (vor 1967)], [33.4 %], [20.6 %],
    [], [], [$K_1 = 6$ (1967–1972)], [9.2 %], [35.1 %],
    [$K_11$, $K_13$], [1.00], [immer 1 (A09, A10)], [], [],
    [*Einsturzwahrscheinlichkeit*], [*2.09*], [Produkt aller Faktoren], [], [],
  ),
  caption: [Verhältnis der geometrischen Mittel der Faktoren (NBI / ASTRA) im Basisfall und Anteile der Brücken, die den Unterschied bestimmen; Anteile bezogen auf alle Brücken eines Datensatzes, bei der Zustandsklasse einschliesslich Brücken ohne Angabe],
) <tab:faktorbeitrag>

Wie @tab:faktorbeitrag zeigt, schneiden die amerikanischen Brücken vor allem bei der statischen Bestimmtheit (1.80) und beim Baustoff (1.50) sowie in geringerem Mass beim Brückentyp (1.10) ungünstiger ab.
Im amerikanischen Bestand sind Durchlaufträger deutlich seltener und Stahlbrücken weit häufiger als in der Schweiz.
Platten, Plattenbalken und Rahmen mit dem tiefen Faktor 0.5 kommen hingegen im ASTRA-Bestand öfter vor.
Die Spannweite zeigt im Vergleich der geometrischen Mittel keinen Einfluss (1.00).

Umgekehrt fallen drei Faktoren auf Schweizer Seite ungünstiger aus.
Für die Überführung (0.96) geht dies auf den grossen Anteil an ASTRA-Brücken ohne Angabe zurück, die den ungünstigsten Wert 8.7 erhalten (A05).
Das Verhältnis bei $K_1$ (0.84) erklärt sich daraus, dass 35.1 % der Schweizer Brücken über das Jahr der Belastungsnorm in die Klasse 1967 bis 1972 fallen.
Im #gls("nbi") steht dafür nur das Baujahr zur Verfügung (A21, @sec:mapping).
Auch beim Faktor $P_"f" dot K_4$ (0.88) schneidet das #gls("nbi") günstiger ab, obwohl die amerikanischen Brücken einen deutlich schlechteren Zustand aufweisen ($H_1$ ist 1.19-mal so hoch).
Den Ausschlag gibt der Altersanteil $H_2$, weil er den Faktor stärker bestimmt als $H_1$.
$H_2$ ist 0.88-mal so hoch, weil die amerikanischen Brücken im Median etwas jünger sind.
Warum der bauliche Zustand so wenig Einfluss hat, wird in @sec:interpretation näher diskutiert.

== Auswertung nach Baustoff, Brückentyp und Verteilungsstruktur

Die Zerlegung nach Faktoren macht sichtbar, welche Merkmale den Unterschied im Durchschnitt erklären.
Sie lässt jedoch offen, ob die Brücken eines Landes grundsätzlich höhere Werte aufweisen oder ob vor allem die unterschiedliche Zusammensetzung der Bestände den Ausschlag gibt.
Um dies zu klären, werden beide Datensätze nachfolgend nach Baustoff, Brückentyp und den Gipfeln der Verteilung in Teilgruppen aufgeteilt und direkt miteinander verglichen.

=== Baustoff

Die Auswertung getrennt nach Baustoff in @tab:baustoff zeigt, dass beide Datensätze innerhalb derselben Materialgruppe nahe beieinander liegen.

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
  caption: [Einsturzwahrscheinlichkeit pro Jahr nach Baustoff im Basisfall: Anteil der Brücken, Median und Anteil mit $P_"c"$ ≥ 10#super[−3]\; Brücken ohne Angabe zum Baustoff erhalten den ungünstigsten Wert (A08)],
) <tab:baustoff>

Für Betonbrücken, die in beiden Ländern die Mehrheit bilden, liegt der Median des #gls("nbi") 1.26-mal so hoch wie jener von ASTRA, für Stahlbrücken nahezu gleichauf (1.03-mal).
Der Unterschied im Gesamtbestand (1.47) geht deshalb in erster Linie auf die Bestandszusammensetzung zurück: Rund ein Drittel der amerikanischen Brücken besteht aus Stahl, bei ASTRA hingegen nur 0.6 %.
In den Kategorien «Holz, Mauerwerk» und «Sonstiges» umfassen die Schweizer Gruppen lediglich 27 bzw. 19 Brücken und sind damit zu klein für einen Vergleich.

Im ASTRA-Datensatz fehlt für 10.6 % der Brücken die Angabe zum Baustoff.
Sie erhalten deshalb den ungünstigsten Wert (A08) und liegen mit einem Median von 5.3·10#super[−4] etwa auf dem Niveau der Stahlbrücken.
Bei 46.2 % dieser Brücken beträgt die Einsturzwahrscheinlichkeit 10#super[−3] oder mehr.
Würde ihnen stattdessen der häufigste Baustoff Beton zugewiesen, sänke der Anteil aller Schweizer Brücken ab 10#super[−3] von 11.8 % auf 7.5 % (@sec:sens-strafwerte).

=== Brückentyp

Teilt man die Bestände nach dem Brückentyp auf, treten deutlich grössere Unterschiede zwischen den beiden Ländern hervor als bei der Betrachtung nach Baustoff (@tab:brueckentyp).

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
  caption: [Einsturzwahrscheinlichkeit pro Jahr nach Brückentypgruppe des Referenzprogramms ($K_8$) im Basisfall: Anteil der Brücken, Median und Anteil mit $P_"c"$ ≥ 10#super[−3]\; nicht aufgeführt sind Hängebrücken und Brücken mit unbekanntem Typ (zusammen weniger als 0.1 % der Brücken)],
) <tab:brueckentyp>

Am stärksten weichen die Balkenbrücken voneinander ab, die 70.2 % des #gls("nbi")-Bestands ausmachen und dort einen 10.3-mal so hohen Median aufweisen wie bei ASTRA.
Ausschlaggebend dafür ist die statische Bestimmtheit: Bei ASTRA sind drei Viertel der Balkenbrücken Durchlaufträger (1~415 von 1~890), im amerikanischen Bestand dagegen nur rund ein Viertel.
Da Durchlaufträger den Faktor $K_3 = 0.014$ erhalten, fällt ihre Einsturzwahrscheinlichkeit fast zwei Zehnerpotenzen tiefer aus als jene der Einfeldträger.

Ein umgekehrtes Bild zeigt sich bei Platten und Rahmen, wo die Schweizer Brücken höhere Mediane erreichen (0.77 bzw. 0.36).
Rahmen stellen im ASTRA-Bestand 39.0 % aller Brücken, im #gls("nbi") hingegen nur 1.3 %.
// TODO: Ursache für die höheren Werte der Schweizer Platten und Rahmen bei Bedarf prüfen (z. B. Überführung ohne Angabe, K_1 über das Normjahr); nicht ausgewertet.
Bei Bögen sowie in der Gruppe «Andere» liegen die Werte des #gls("nbi") wiederum deutlich über jenen von ASTRA.
Allerdings fasst die Gruppe «Andere» in beiden Datensätzen unterschiedliche Bauwerke zusammen (A23, A26, A27).
Auf amerikanischer Seite entfallen auf diese Gruppe überwiegend Fachwerke sowie nicht näher bezeichnete Typen und bewegliche Brücken.
Der ASTRA-Datensatz vereint darin hingegen vor allem Brückenanlagen, Brücken auf Wanne, spezielle Brücken sowie Schrägseil- und Spannbandbrücken.
// Quelle: Auszählung der Typ-Codes in data/processed mit mappings/brueckentyp_nbi.csv und brueckentyp_astra.csv.
Ein direkter Vergleich innerhalb dieser Gruppe bleibt deshalb nur bedingt aussagekräftig.

=== Verteilung mit mehreren Gipfeln <sec:gipfel>

Bereits im groben Histogramm (@fig:histogramm-basisfall) deutet sich an, dass die Verteilung der Einsturzwahrscheinlichkeit in beiden Datensätzen mehrere Gipfel aufweist.
In der feineren Auflösung von einer Viertel-Zehnerpotenz treten diese Strukturen klar hervor (@fig:histogramm-gipfel).
Auch Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 beschreiben für beide Betreiber eine Verteilung mit zwei Gipfeln.
Sie deuten dieses Muster als Hinweis auf zwei grundsätzlich verschiedene Gruppen von Brücken, etwa nach Norm, Brückentyp oder Baustoff @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154].
Dass die Gipfel lediglich auf der Klasseneinteilung beruhen, haben sie geprüft und ausgeschlossen.

In den vorliegenden Daten gehen diese Gipfel auf die beiden Faktoren mit den grössten Wertesprüngen zurück.
Zum einen verschiebt $K_3$ die Durchlaufträger (0.014) gegenüber den übrigen Brücken um fast zwei Zehnerpotenzen nach unten.
Zum anderen grenzt $K_1$ die Brücken vor 1973 (6 oder 9) um etwa eine Zehnerpotenz von den neueren Brücken (0.5 bis 4) ab.
Teilt man beide Bestände anhand dieser beiden Faktoren in drei Gruppen ein, entfällt jeder Gipfel fast ganz auf eine einzige Gruppe.

#figure(
  image("../bilder/auswertung/histogramm_gipfel.svg", width: 100%),
  caption: [Einsturzwahrscheinlichkeit im Basisfall in Klassen von einer Viertel-Zehnerpotenz, aufgeteilt in Durchlaufträger, übrige Brücken ab 1973 und übrige Brücken vor 1973 (nach $K_1$); Anteile bezogen auf alle Brücken eines Datensatzes],
) <fig:histogramm-gipfel>

Zusammen erklären diese drei Gruppen 65 % (#gls("nbi")) bzw. 71 % (ASTRA) der Varianz des Logarithmus der Einsturzwahrscheinlichkeit.
Als Mass dient der Anteil der Varianz zwischen den Gruppen an der gesamten Varianz (η#super[2]).
Im #gls("nbi") trägt $K_1$ allein mehr dazu bei (49 %) als $K_3$ (34 %); die beiden höchsten Gipfel bei etwa 10#super[−4] und 10#super[−3] bilden neuere und ältere Brücken ab.
Ein weiterer kleiner Gipfel bei 10#super[−2] entfällt im #gls("nbi") ebenfalls auf Brücken vor 1973.
Im ASTRA-Bestand überwiegt dagegen der Einfluss von $K_3$ (59 % gegenüber 26 %); der tiefe Gipfel bei 10#super[−5] besteht dort fast nur aus Durchlaufträgern.
Die Anteile und Mediane der drei Gruppen sind in @tab:gipfel gegenübergestellt.

#figure(
  table(
    columns: (1.8fr, auto, auto, auto, auto, auto),
    align: (left, right, right, right, right, right),
    table.header([Gruppe], [Anteil NBI], [Anteil ASTRA], [Median NBI], [Median ASTRA], [Median NBI / ASTRA]),
    [Durchlaufträger ($K_3 = 0.014$)], [18.9 %], [32.6 %], [7.0·10#super[−6]], [9.6·10#super[−6]], [0.73],
    [übrige, ab 1973 ($K_1$ ≤ 4)], [46.6 %], [31.0 %], [8.0·10#super[−5]], [6.7·10#super[−5]], [1.19],
    [übrige, vor 1973 ($K_1$ ≥ 6)], [34.5 %], [36.3 %], [1.5·10#super[−3]], [5.4·10#super[−4]], [2.85],
  ),
  caption: [Anteil der Brücken und Median der Einsturzwahrscheinlichkeit pro Jahr in den drei Gruppen von @fig:histogramm-gipfel im Basisfall],
) <tab:gipfel>

Die Aufteilung macht zugleich sichtbar, in welcher Teilgruppe der Länderunterschied entsteht.
Bei den Durchlaufträgern liegt der Median des #gls("nbi") unter jenem von ASTRA (0.73), bei den neueren übrigen Brücken nur wenig darüber (1.19).
Der grosse Abstand tritt bei den älteren Brücken ohne Durchlaufwirkung auf, wo der amerikanische Median 2.85-mal so hoch liegt wie der Schweizer.
In dieser Gruppe erreichen 58.6 % der amerikanischen Brücken eine Einsturzwahrscheinlichkeit ab 10#super[−3], verglichen mit 26.1 % der Schweizer Brücken dieser Gruppe.

Obwohl diese dritte Gruppe in beiden Ländern ähnlich gross ist, unterscheidet sich ihre Zusammensetzung stark.
Von den amerikanischen Brücken dieser Gruppe stammen 80.8 % aus der Zeit vor 1967 oder weisen kein Baujahr auf ($K_1 = 9$), gegenüber 40.4 % in der Schweizer Gruppe.
Zudem erhalten 42.5 % einen höheren Baustofffaktor als Beton ($K_9$ > 1), in der Schweizer Gruppe hingegen nur 12.8 %.
Platten, Plattenbalken oder Rahmen mit dem tiefen Faktor $K_8 = 0.5$ stellen in dieser amerikanischen Gruppe lediglich 34.2 %, in der Schweizer Gruppe dagegen 74.2 %.
Der Unterschied zwischen beiden Ländern geht damit vor allem auf alte, statisch bestimmte Stahl- und Holzbrücken im #gls("nbi") zurück.
