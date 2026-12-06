#import "../vorlage/bfh.typ": gls

= Sensitivitätsanalyse <sec:sensitivitaet>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/sensitivitaet/kennwerte.csv, uebersicht.md, rangliste_stabilitaet.csv und <variante>.md
// (python -m src.berechnung --alle-varianten, python -m src.sensitivitaet, python -m src.plot_sensitivitaet), Rechenjahr 2026.

Für den Vergleich mussten die beiden Datensätze in eine gemeinsame Beschreibung gebracht werden (@sec:mapping).
Dabei waren an mehreren Stellen Annahmen nötig, weil das #gls("nbi") andere Merkmale erfasst als KUBA oder weil Angaben fehlen.
Die Sensitivitätsanalyse prüft, wie stark die Ergebnisse von diesen Annahmen abhängen und welche Aussagen des Vergleichs auch unter anderen Annahmen gelten.

Das Vorgehen lehnt sich an Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 an.
Jede Variante ändert genau eine Annahme gegenüber dem Basisfall, alle anderen bleiben gleich.
Beide Datensätze werden in jeder Variante mit derselben Pipeline und demselben Faktorsatz gerechnet, damit der Vergleich gültig bleibt.
Weil die absoluten Einsturzwahrscheinlichkeiten nach Einschätzung der Autoren der Methode überhöht sind, werden die Varianten vor allem über zwei relative Kennwerte verglichen:

- das Verhältnis des Medians des #gls("nbi") zum Median von ASTRA und
- das Verhältnis der Anteile der Brücken mit einer Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr, also in den beiden höchsten Klassen des Histogramms.

Der zweite Kennwert entspricht dem Bereich, in dem Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 die deutlichsten Unterschiede zwischen den beiden Betreibern fanden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154].
Zu beiden Verhältnissen wird ein 95 %-Vertrauensbereich angegeben.
Er stammt aus einem Bootstrap mit 2~000 Wiederholungen, bei dem beide Datensätze mit Zurücklegen neu gezogen werden.
Der Vertrauensbereich zeigt nur die statistische Unsicherheit, die aus der begrenzten Zahl der Brücken folgt, nicht die Unsicherheit der Methode oder der Annahmen.

== Definition der Varianten

@tab:varianten fasst die Varianten zusammen.
Die Varianten mit den $K_1$-Grenzen und mit unbekannten Brückentypen bestehen aus zwei bzw. drei Rechnungen, insgesamt sind es 14 Varianten und zwei Kombinationen.
Die meisten Varianten betreffen nur das #gls("nbi"), weil dort die Angleichung an die KUBA-Kategorien die meisten Annahmen erforderte.

#figure(
  table(
    columns: (1.3fr, auto, 2.4fr, auto),
    table.header([Variante], [Annahme], [Änderung gegenüber dem Basisfall], [betrifft]),
    [Zustand nur Überbau], [A19], [Zustand nur aus der Überbaunote `059` statt aus der tiefsten Note aller Bauteile], [#gls("nbi")],
    [Stahl 3.67], [A25], [$K_9$ für Stahl 3.67 gemäss Quelldokument statt 5.67 gemäss KUBA-Code], [beide],
    [$K_8$ nach Taricska], [A26], [alle 14 Brückentypen aus Tab. 3.27 des Quelldokuments statt der KUBA-Gruppen], [#gls("nbi")],
    [Tee Beam ohne $K_3$], [A32], [Tee Beams erhalten kein $K_3$], [#gls("nbi")],
    [$K_6$ KUBA-Reihenfolge], [A31], [bei mehreren «Überquert»-Einträgen der erste Eintrag statt des Gewässers], [ASTRA],
    [$K_1$ nur Baujahr], [A21], [$K_1$ nur aus dem Baujahr, ohne Normjahr], [ASTRA],
    [$K_1$-Grenzen −5 und +5 Jahre], [A39], [alle Klassengrenzen von $K_1$ fünf Jahre früher bzw. später], [#gls("nbi")],
    [Einfeldträger bis 22 m], [A37], [Balken ohne Angabe zur Durchlaufwirkung ab 22 m Spannweite als Durchlaufträger], [#gls("nbi")],
    [Unbekannt als Balken, Plattenbalken, Platte], [A38], [unbekannte Brückentypen mit $K_8 = 1$ bzw. 0.5 statt 0.4], [#gls("nbi")],
    [mit Durchlässen], [A12, A36], [die 147~782 Durchlässe eingeschlossen, Brückentyp unbekannt], [#gls("nbi")],
    [ohne Strafwerte], [A42], [fehlende Überführung, fehlender Baustoff und fehlende Zustandsklasse erhalten die häufigste bekannte Klasse statt des ungünstigsten Werts], [beide],
    [Kombination ungünstig], [A40], [Zustand nur Überbau, $K_1$-Grenzen −5 Jahre, $K_8$ nach Taricska, $K_1$ nur Baujahr, Stahl 3.67 gleichzeitig], [beide],
    [Kombination ohne Taricska], [A40], [wie Kombination ungünstig, ohne $K_8$ nach Taricska], [beide],
  ),
  caption: [Varianten der Sensitivitätsanalyse; jede Variante ändert eine Annahme gegenüber dem Basisfall, die Kombinationen mehrere],
) <tab:varianten>

=== Varianten zur Angleichung der Daten

Die erste Gruppe von Varianten prüft Entscheide, die bei der Zuordnung der amerikanischen Daten zu den KUBA-Kategorien getroffen wurden.
Beim Zustand wird statt der tiefsten Note aller Bauteile nur die Note des Überbaus verwendet (71~740 amerikanische Brücken ändern sich).
Beim Baustoff erhält Stahl den Wert 3.67 aus dem Quelldokument statt 5.67 aus dem KUBA-Code.
Das Quelldokument senkt den Wert, weil alte Stahlfachwerke in der Schweiz selten sind; diese Begründung trifft auf die USA nicht zu, deshalb gilt im Basisfall der KUBA-Wert.
Die Variante betrifft 156~519 amerikanische und 25 Schweizer Brücken.

Beim $K_1$ wird die Vereinfachung geprüft, dass das #gls("nbi") kein Normjahr enthält und deshalb die Schweizer Normgenerationen mit dem Baujahr verwendet werden (@sec:k1-diskussion).
Zwei Varianten verschieben dafür alle Klassengrenzen für das #gls("nbi") um fünf Jahre früher bzw. später.
Eine Quelle zu amerikanischen Normgenerationen liegt nicht vor, die fünf Jahre sind deshalb eine reine Sensitivität.
Eine dritte Variante rechnet umgekehrt auch ASTRA nur mit dem Baujahr, wie es beim #gls("nbi") nötig ist.
Damit wird sichtbar, wie stark die Vereinfachung dort wirkt, wo das Normjahr bekannt ist (2~089 Schweizer Brücken ändern sich).

Mehrere Varianten betreffen Brückentyp und Tragsystem.
Tee Beams sind im Basisfall Plattenbalken und erhalten wie Balken den Faktor $K_3$; in der Variante entfällt $K_3$ für sie (8~109 durchlaufende Tee Beams).
Die Regel von Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 für unbekannte Tragsysteme wird mit der Grenze von 22 m übernommen: Balken ohne Angabe zur Durchlaufwirkung gelten ab dieser Spannweite als Durchlaufträger.
Im Basisfall gelten sie dagegen immer als Einfeldträger, also mit dem ungünstigsten Wert.
Die zusätzliche Variante mit 30 m aus dem Paper wird nicht gerechnet.
Jede Brücke, die mit der Grenze von 30 m als Durchlaufträger gilt, gilt das auch mit 22 m.
Eine Variante mit 30 m würde deshalb nur einen Teil der Brücken ändern, die schon in der Variante mit 22 m wechseln (A37).
Schon mit 22 m wechseln nur 115 Brücken, und der Median ändert sich nicht; mit 30 m wäre der Einfluss noch kleiner.
// TODO: Prüfen, ob diese Begründung deinem Entscheid entspricht (A37), sonst in eigenen Worten ersetzen.
Die drei Varianten für unbekannte Brückentypen übernehmen ebenfalls die Annahmen aus dem Paper (Balken, Plattenbalken oder Platte statt $K_8 = 0.4$); sie betreffen nur 64 amerikanische Brücken.

Die Variante $K_8$ nach Taricska verwendet für das #gls("nbi") alle 14 Brückentypen aus Tab. 3.27 des Quelldokuments, die den amerikanischen Typen nach Taricska @taricskaCivilEngineeringGraduate entsprechen.
Diese Variante ist einseitig.
Die KUBA-Typen beschreiben vor allem das Tragsystem (Einfeld-, Durchlauf- oder Gerberträger, Rahmen, Bogen), nicht aber den Querschnitt.
Typen wie Kastenträger oder Brücken mit Querträgern lassen sich den Schweizer Brücken deshalb nicht zuordnen.
So erhalten amerikanische Kastenträger $K_8 = 0.04$, während Schweizer Hohlkastenbrücken, die vermutlich unter den Balkenbrücken erfasst sind, weiterhin $K_8 = 1$ erhalten.
Damit gilt für die beiden Datensätze nicht mehr derselbe Faktorsatz, und das Verhältnis zwischen #gls("nbi") und ASTRA ist in dieser Variante nach unten verzerrt.
Sie ist deshalb nicht als Annäherung der beiden Länder zu lesen, sondern zeigt nur, wie stark die feineren Typen die amerikanischen Werte verändern.

Bei ASTRA prüft eine Variante die Reihenfolge der «Überquert»-Einträge.
Hat eine Brücke mehrere Einträge, ist im Basisfall das Gewässer massgebend, weil Hochwasser die Einstürze dominiert; der KUBA-Code nimmt dagegen den ersten Eintrag (24 Brücken ändern sich).
Die Variante mit Durchlässen schliesslich prüft die Abgrenzung des amerikanischen Bestands.
Im Basisfall sind die 147~782 Durchlässe ausgeschlossen, weil ASTRA keinen Typ Durchlass kennt (A12); in der Variante werden sie mit unbekanntem Brückentyp eingeschlossen.

=== Variante ohne Strafwerte für fehlende Angaben

Im Basisfall erhalten Brücken ohne Angabe wie in KUBA meist den ungünstigsten Wert, im Folgenden Strafwert genannt (@sec:fehlende-daten).
Diese Strafwerte treffen fast nur den ASTRA-Datensatz (@tab:fehlende-angaben): Bei 79 % der Schweizer Brücken fehlt die Überführung, bei 10.6 % der Baustoff und bei 4.6 % eine gültige Zustandsklasse.
In der Variante ohne Strafwerte erhalten diese Brücken stattdessen die häufigste bekannte Klasse desselben Datensatzes.
Bei ASTRA sind das die Überführung eines Verkehrswegs ($K_6 = 5$ statt 8.7), Beton ($K_9 = 1$ statt 6.67) und die Zustandsklasse 2.
Im #gls("nbi") ändert die Variante nur die 572 Brücken ohne Zustandsnote, weil dort Gewässer die häufigste Überführung sind und die 26 Brücken ohne Angabe damit unverändert bleiben.
Fehlende Baujahre und Spannweiten bleiben wie im Basisfall, ebenso unbekannte Brückentypen, für die bereits eigene Varianten gerechnet werden.

Die häufigste Klasse ist ein einfacher Ersatzwert und nicht die wahrscheinlichste Angabe für die einzelne Brücke.
Die Variante zeigt deshalb vor allem, wie stark die Strafwerte das Ergebnis prägen.
Um zu sehen, welche fehlende Angabe wie stark wirkt, wird sie zusätzlich in drei Rechnungen zerlegt, die jeweils nur eine der drei Angaben ersetzen; diese Rechnungen zählen nicht als eigene Varianten.
Der Betreuer hat diese Ersatzregel als Variante bestätigt (A42; D. Proske, persönliche Mitteilung, Dezember 2026).
// TODO: Genaues Datum der Mail des Betreuers einsetzen (auch bei den übrigen Mitteilungen «Dezember 2026»).

=== Kombinationen

Die beiden Kombinationen fassen alle Varianten zusammen, die das Verhältnis der Mediane einzeln senken: Zustand nur Überbau, $K_1$-Grenzen fünf Jahre früher, $K_8$ nach Taricska, $K_1$ bei ASTRA nur aus dem Baujahr und Stahl mit 3.67.
Sie bilden den ungünstigsten Fall für die Aussage, dass die amerikanischen Brücken höhere Einsturzwahrscheinlichkeiten haben als die Schweizer Brücken.
Weil die Variante nach Taricska einseitig ist, wird die Kombination zusätzlich ohne sie gerechnet.
Die Variante ohne Strafwerte erhöht das Verhältnis und ist deshalb in keiner Kombination enthalten.

== Ergebnisse und Robustheit der Aussagen

=== Verteilung der Einsturzwahrscheinlichkeit

Im Basisfall liegen 23.3 % der amerikanischen und 11.8 % der Schweizer Brücken in den beiden höchsten Klassen ab 10#super[−3] pro Jahr (@fig:histogramm-basisfall).
@fig:histogramme-differenz zeigt, wie sich der Anteil der Brücken pro Klasse in den Varianten gegenüber dem Basisfall ändert.
Dargestellt sind nur die Varianten mit einer Änderung von mindestens 0.5 Prozentpunkten in einer Klasse.
Die Regel für unbekannte Tragsysteme, die Varianten für unbekannte Brückentypen und die $K_6$-Reihenfolge bei ASTRA ändern die Verteilung weniger und sind nicht dargestellt.

#figure(
  image("../bilder/sensitivitaet/histogramme_differenz.svg", width: 100%),
  caption: [Änderung des Anteils der Brücken pro Klasse der Einsturzwahrscheinlichkeit gegenüber dem Basisfall, NBI und ASTRA, nur Varianten mit sichtbarer Änderung],
) <fig:histogramme-differenz>

Die Brückentypen nach Taricska verschieben die amerikanischen Brücken am deutlichsten in tiefere Klassen.
In den Kombinationen kommt dazu, dass die Schweizer Brücken mit $K_1$ nur aus dem Baujahr in höhere Klassen rücken.
Ohne Strafwerte verschieben sich dagegen die Schweizer Brücken deutlich in tiefere Klassen; der Anteil ab 10#super[−3] pro Jahr sinkt bei ASTRA von 11.8 % auf 4.2 %.

=== Verhältnis der Mediane

Im Basisfall beträgt der Median der Einsturzwahrscheinlichkeit 1.46·10#super[−4] pro Jahr für die amerikanischen und 9.91·10#super[−5] pro Jahr für die Schweizer Brücken.
Der Median des #gls("nbi") ist damit 1.47-mal so hoch wie jener von ASTRA, mit einem Vertrauensbereich von 1.29 bis 1.90.
@fig:verhaeltnis-tornado zeigt, wie sich dieses Verhältnis in den Varianten ändert.
Die Darstellung als Tornado-Plot lehnt sich an @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Bild 1] an.
Die Achse ist logarithmisch, damit eine Halbierung und eine Verdoppelung gleich lang dargestellt werden.

#figure(
  image("../bilder/sensitivitaet/verhaeltnis_tornado.svg", width: 100%),
  caption: [Median NBI bezogen auf Median ASTRA pro Variante, ausgehend vom Basisfall (1.47), mit 95 %-Vertrauensbereichen (Striche, grau hinterlegt für den Basisfall); Varianten ohne Einfluss auf den Median sind weggelassen; analog @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Tab. 2]],
) <fig:verhaeltnis-tornado>

Einzeln ändert der Verzicht auf die Strafwerte das Verhältnis am stärksten (3.50), gefolgt von den $K_1$-Grenzen (1.19 bzw. 2.38), den Brückentypen nach Taricska (1.02) und dem Verzicht auf $K_3$ bei Tee Beams (2.03).
Bei ASTRA ändern zwei Varianten den Median merklich.
Mit $K_1$ nur aus dem Baujahr steigt er um den Faktor 1.15, das Verhältnis sinkt dadurch auf 1.28.
Ohne Strafwerte sinkt er auf das 0.42-fache, das Verhältnis steigt dadurch auf 3.50 (@sec:sens-strafwerte).
Die Regel für unbekannte Tragsysteme (115 Brücken), die Varianten für unbekannte Brückentypen (64 Brücken) und die $K_6$-Reihenfolge bei ASTRA (24 Brücken) ändern den Median nicht.

Auffällig ist, dass schon kleine Gruppen von Brücken den Median deutlich verschieben können.
Ohne $K_3$ bei den Tee Beams ändern sich nur 1.7 % der amerikanischen Brücken, der Median des #gls("nbi") steigt aber um den Faktor 1.38.
Der Grund ist die Verteilung mit mehreren Gipfeln (@sec:gipfel): Rund um den Median liegen die Einsturzwahrscheinlichkeiten weit auseinander.
Im #gls("nbi") liegt der Wert beim 50. Perzentil bei 1.46·10#super[−4], beim 51. Perzentil bereits bei rund 2.0·10#super[−4] pro Jahr.
Wechseln wenige Brücken von unterhalb auf oberhalb des Medians, springt der Median deshalb auf einen deutlich anderen Wert.
Bei ASTRA ist dieser Effekt noch stärker, weil die 4~336 Brücken nur 807 verschiedene Werte annehmen; das erklärt auch den breiten Vertrauensbereich des Basisfalls.
// Zahlen: kennwerte.csv, Basisfall, Spalten median_pc, pc_perzentil_51 und verschiedene_pc.

In allen einzelnen Varianten bleibt der Median des #gls("nbi") über jenem von ASTRA; nur bei den Brückentypen nach Taricska schliesst der Vertrauensbereich den Wert 1 ein (0.89 bis 1.30).
In den Kombinationen kehrt sich das Verhältnis dagegen um.
Mit allen ungünstigen Annahmen gleichzeitig beträgt es 0.65 (0.63 bis 0.74), ohne die einseitige Variante nach Taricska 0.88 (0.86 bis 1.00).
Die Aussage, dass der Median der amerikanischen Brücken höher liegt, hängt also von den Annahmen ab und ist für sich allein nicht robust.

=== Anteil hoher Einsturzwahrscheinlichkeiten

Robuster ist der Anteil der Brücken mit einer Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr (@tab:anteil-hoch).
Im Basisfall liegen in diesem Bereich 1.97-mal so viele amerikanische wie Schweizer Brücken.
In allen Varianten und auch in beiden Kombinationen bleibt dieses Verhältnis über 1, mindestens bei 1.46, und auch die Vertrauensbereiche liegen überall über 1.
Der Anteil hängt weniger von einzelnen Brücken um den Median ab und beschreibt den Bereich, in dem sich die beiden Bestände am deutlichsten unterscheiden.
Am stärksten sinkt das Verhältnis mit den Durchlässen (1.58), weil nur wenige der zusätzlichen amerikanischen Bauwerke im Bereich ab 10#super[−3] liegen, und in den Kombinationen (1.46 bzw. 1.58).

#figure(
  table(
    columns: (1.6fr, auto, auto, 1fr, 1fr),
    align: (left, right, right, right, right),
    table.header([Variante], [Anteil ab 10#super[−3] NBI], [ASTRA], [Anteil NBI / ASTRA (95 %-VB)], [Median NBI / ASTRA (95 %-VB)]),
    [Basisfall], [23.3 %], [11.8 %], [1.97 (1.82–2.14)], [1.47 (1.29–1.90)],
    [Zustand nur Überbau], [23.0 %], [11.8 %], [1.95 (1.79–2.12)], [1.44 (1.26–1.85)],
    [Stahl 3.67], [22.3 %], [11.7 %], [1.90 (1.75–2.07)], [1.29 (1.12–1.65)],
    [$K_8$ nach Taricska], [21.2 %], [11.8 %], [1.79 (1.66–1.95)], [1.02 (0.89–1.30)],
    [Tee Beam ohne $K_3$], [23.3 %], [11.8 %], [1.98 (1.83–2.15)], [2.03 (1.78–2.61)],
    [$K_1$ nur Baujahr], [23.3 %], [12.5 %], [1.85 (1.72–2.01)], [1.28 (1.24–1.46)],
    [$K_1$-Grenzen −5 Jahre], [20.9 %], [11.8 %], [1.77 (1.64–1.93)], [1.19 (1.04–1.53)],
    [$K_1$-Grenzen +5 Jahre], [25.8 %], [11.8 %], [2.18 (2.02–2.38)], [2.38 (2.08–3.04)],
    [mit Durchlässen], [18.6 %], [11.8 %], [1.58 (1.46–1.73)], [1.76 (1.53–2.26)],
    [ohne Strafwerte], [23.2 %], [4.2 %], [5.57 (4.87–6.46)], [3.50 (2.80–3.92)],
    [Kombination ungünstig], [18.1 %], [12.5 %], [1.46 (1.35–1.58)], [0.65 (0.63–0.74)],
    [Kombination ohne Taricska], [19.7 %], [12.5 %], [1.58 (1.47–1.71)], [0.88 (0.86–1.00)],
  ),
  caption: [Anteil der Brücken mit einer Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr und Verhältnisse NBI / ASTRA mit 95 %-Vertrauensbereichen (VB); Varianten ohne Einfluss auf Median und Anteil sind weggelassen],
) <tab:anteil-hoch>

=== Einfluss der Strafwerte für fehlende Angaben <sec:sens-strafwerte>

Ohne Strafwerte sinkt der Median der Schweizer Brücken von 9.91·10#super[−5] auf 4.18·10#super[−5] pro Jahr, also auf das 0.42-fache.
Der Median der amerikanischen Brücken bleibt bei 1.46·10#super[−4] pro Jahr, weil im #gls("nbi") kaum Angaben fehlen.
Das Verhältnis der Mediane steigt dadurch von 1.47 auf 3.50 (2.80 bis 3.92), jenes der Anteile ab 10#super[−3] pro Jahr von 1.97 auf 5.57 (4.87 bis 6.46).
Die Vertrauensbereiche der Variante und des Basisfalls überschneiden sich nicht.

@tab:zerlegung-strafwerte zeigt, welche fehlende Angabe wie stark wirkt.
Den grössten Einfluss auf den Median hat die Überführung, die bei den meisten Schweizer Brücken fehlt; ohne diesen Strafwert allein sinkt der Median von ASTRA auf das 0.60-fache.
Beim Anteil ab 10#super[−3] pro Jahr wirkt dagegen der Baustoff stärker, obwohl er nur bei 459 Brücken fehlt.
Mit dem Strafwert 6.67 liegen viele dieser Brücken im obersten Bereich, ohne ihn sinkt der Anteil von 11.8 % auf 7.5 %.
Der fehlende Zustand wirkt am wenigsten, er betrifft auch nur 201 Brücken.
Die drei Einzelwirkungen ergeben zusammen nicht genau die Wirkung der gesamten Variante, weil der Median von der ganzen Verteilung abhängt.

#figure(
  table(
    columns: (1.5fr, 0.9fr, 0.9fr, 0.9fr, 1.2fr, 1.2fr),
    align: (left, right, right, right, right, right),
    table.header([Ersetzte Angabe], [ASTRA geändert], [Median ASTRA / Basisfall], [Anteil ab 10#super[−3] ASTRA], [Median NBI / ASTRA (95 %-VB)], [Anteil NBI / ASTRA (95 %-VB)]),
    [keine (Basisfall)], [–], [1.00], [11.8 %], [1.47 (1.29–1.90)], [1.97 (1.82–2.14)],
    [nur Überführung ($K_6$)], [3~439], [0.60], [8.7 %], [2.46 (2.13–2.72)], [2.67 (2.43–2.95)],
    [nur Baustoff ($K_9$)], [459], [0.74], [7.5 %], [1.99 (1.60–2.33)], [3.11 (2.82–3.49)],
    [nur Zustand ($H_1$)], [201], [0.83], [11.3 %], [1.77 (1.45–1.95)], [2.06 (1.91–2.25)],
    [alle drei], [3~567], [0.42], [4.2 %], [3.50 (2.80–3.92)], [5.57 (4.87–6.46)],
  ),
  caption: [Zerlegung der Variante ohne Strafwerte nach der ersetzten Angabe; «ASTRA geändert»: Anzahl Schweizer Brücken mit anderem $P_"c"$\; im #gls("nbi") ändert sich der Median in keiner der Rechnungen (Anteil ab 10#super[−3] 23.3 % bzw. 23.2 %)],
) <tab:zerlegung-strafwerte>

Der Basisfall ist damit für die Aussage, dass die amerikanischen Brücken höhere Einsturzwahrscheinlichkeiten haben, vorsichtig.
Die Strafwerte erhöhen fast nur die Werte der Schweizer Brücken und verkleinern so den Unterschied zwischen den beiden Ländern.
Gleichzeitig zeigt die Variante, wie stark die Ergebnisse von der Vollständigkeit der Daten abhängen.
Der Vergleich der beiden Bestände ist deshalb zum Teil auch ein Vergleich der Datenqualität.
Welcher Wert für die 3~439 Schweizer Brücken ohne «Überquert»-Eintrag näher an der Wirklichkeit liegt, lässt sich aus den vorliegenden Daten nicht klären.
Auch dem Betreuer ist nicht bekannt, was diese Brücken typischerweise überqueren (D. Proske, persönliche Mitteilung, Dezember 2026).

=== Vergleich mit Proske und Sarokhan

Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 geben für ihren Vergleich zweier Betreiber im Basisfall ein Verhältnis der Mediane von 2.66 an.
In ihren Varianten liegt es zwischen 3.11 und 5.17, mit Ausnahme der Variante, in der alle unbekannten Brückentypen als Plattenbrücken gelten (0.12); diese halten die Autoren selbst nicht für realistisch @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156].
In den beiden höchsten Klassen liegen die Werte des einen Betreibers rund viermal so hoch wie beim anderen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154], und bis auf dieselbe Ausnahme bleiben die Werte dort in allen Varianten höher @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156].

Die Unterschiede zwischen #gls("nbi") und ASTRA sind im Basisfall kleiner (1.47 beim Median, 1.97 beim Anteil ab 10#super[−3]).
Das Muster ist aber dasselbe: Der Unterschied zeigt sich vor allem bei den hohen Einsturzwahrscheinlichkeiten, und er bleibt dort über alle Varianten erhalten.
Der Median reagiert in beiden Arbeiten stärker auf einzelne Annahmen.
Ein direkter Vergleich der Zahlen ist nur eingeschränkt möglich, weil im Paper nur die Daten eines Betreibers an die Beschreibung des anderen angeglichen und variiert wurden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156], während hier auch die Schweizer Daten von einzelnen Varianten betroffen sind.

=== Stabilität der Rangliste

Die Stabilität der Rangliste über alle Varianten ist im Anhang ausgewertet (@fig:rangliste-stabilitaet).
Wie bei Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 sind die Ränge der Brücken mit den höchsten Einsturzwahrscheinlichkeiten am stabilsten @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 155].
// TODO: Entscheiden, ob die Rangliste für den Ländervergleich überhaupt nötig ist (im Paper für die Erhaltungsplanung eines Betreibers gedacht).

== Zusammenfassung <sec:sens-zusammenfassung>

Die Sensitivitätsanalyse führt zu drei Aussagen:

- Der Anteil der Brücken mit einer Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr ist im #gls("nbi") in allen Varianten und Kombinationen höher als bei ASTRA, mindestens 1.46-mal so hoch und im Basisfall 1.97-mal.
  Diese Aussage ist robust.
- Das Verhältnis der Mediane hängt stark von den Annahmen ab.
  Es liegt in den einzelnen Varianten zwischen 1.02 und 3.50 und kehrt sich in den Kombinationen auf 0.65 bzw. 0.88 um.
  Die grössten Einflüsse haben die Strafwerte für fehlende Angaben, die $K_1$-Grenzen für das #gls("nbi") und die Brückentypen nach Taricska.
- Die Strafwerte für fehlende Angaben treffen fast nur ASTRA.
  Ohne sie wäre der Unterschied zwischen den Ländern deutlich grösser; der Basisfall ist in dieser Hinsicht vorsichtig.

Die Annahmen, die nur der Angleichung dienen und wenige Brücken betreffen (unbekannte Tragsysteme und Brückentypen, Reihenfolge der Überführung bei ASTRA), haben keinen messbaren Einfluss.
