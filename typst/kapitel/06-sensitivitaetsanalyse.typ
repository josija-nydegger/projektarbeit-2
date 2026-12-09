#import "../vorlage/bfh.typ": gls

= Sensitivitätsanalyse <sec:sensitivitaet>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/sensitivitaet/kennwerte.csv, uebersicht.md, rangliste_stabilitaet.csv und <variante>.md
// (python -m src.berechnung --alle-varianten, python -m src.sensitivitaet, python -m src.plot_sensitivitaet), Rechenjahr 2026.

Für den Vergleich beider Brückenbestände mussten die Datensätze in eine gemeinsame Beschreibung überführt werden (@sec:mapping).
Da das #gls("nbi") teilweise andere Merkmale erfasst als die Datenbank KUBA und einzelne Angaben fehlen, waren dafür an mehreren Stellen Annahmen erforderlich.
Die nachfolgende Sensitivitätsanalyse prüft, wie stark die Ergebnisse von diesen Annahmen abhängen und welche Aussagen auch unter veränderten Annahmen gelten.

Methodisch lehnt sich das Vorgehen an Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 an.
Jede Einzelvariante ändert genau eine Annahme gegenüber dem Basisfall und belässt alle übrigen Festlegungen unverändert.
Um die Vergleichbarkeit zu wahren, werden beide Datensätze jeweils mit derselben Pipeline und demselben Faktorsatz gerechnet.
Da die absoluten Einsturzwahrscheinlichkeiten nach Einschätzung der Autoren der Methode überhöht sind (@sec:formel), erfolgt der Vergleich der Varianten vor allem über zwei relative Kennwerte:

- das Verhältnis des Medians des #gls("nbi") zum Median von ASTRA und
- das Verhältnis der Anteile der Brücken mit einer Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr, also in den beiden höchsten Klassen des Histogramms.

Der zweite Kennwert erfasst genau jenen Bereich, in dem Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 die deutlichsten Unterschiede zwischen den beiden Betreibern fanden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154].
Für beide Verhältnisse wird zusätzlich ein 95 %-Vertrauensbereich aus einem Bootstrap mit 2~000 Wiederholungen angegeben, bei dem beide Datensätze mit Zurücklegen neu gezogen werden.
Wie im Basisfall erfasst dieser Vertrauensbereich ausschliesslich die statistische Unsicherheit infolge der begrenzten Brückenzahl, nicht aber die Unsicherheit der Methode oder der Annahmen.

== Definition der Varianten

Die untersuchten Varianten und die jeweils geänderten Annahmen sind in @tab:varianten zusammengestellt.
Die $K_1$-Grenzen werden mit zwei und die unbekannten Brückentypen mit drei Rechnungen geprüft; insgesamt sind es 14 Einzelvarianten und zwei Kombinationen.
Der überwiegende Teil betrifft ausschliesslich das #gls("nbi"), weil die Angleichung an die Kategorien des Referenzprogramms dort die meisten Annahmen erforderte.

#figure(
  table(
    columns: (1.3fr, auto, 2.4fr, auto),
    table.header([Variante], [Annahme], [Änderung gegenüber dem Basisfall], [betrifft]),
    [Zustand nur Überbau], [A19], [Zustand nur aus der Überbaunote `059` statt aus der tiefsten Note aller Bauteile], [#gls("nbi")],
    [Stahl 3.67], [A25], [$K_9$ für Stahl 3.67 gemäss ASTRA-Bericht statt 5.67 gemäss Referenzprogramm], [beide],
    [$K_8$ nach Taricska], [A26], [alle 14 Brückentypen aus Tab. 3.27 des ASTRA-Berichts statt der Gruppen des Referenzprogramms], [#gls("nbi")],
    [Tee Beam ohne $K_3$], [A32], [Tee Beams erhalten kein $K_3$], [#gls("nbi")],
    [$K_6$ Reihenfolge Referenzprogramm], [A31], [bei mehreren «Überquert»-Einträgen der erste Eintrag statt des Gewässers], [ASTRA],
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

Die erste Gruppe von Varianten prüft jene Entscheide, die bei der Zuordnung der amerikanischen Daten zu den Kategorien des Referenzprogramms getroffen wurden.
Für den Zustand wird statt der tiefsten Note aller Bauteile nur die Überbaunote verwendet; dies betrifft 71~740 amerikanische Brücken.
Beim Baustoff erhält Stahl den Wert 3.67 aus dem ASTRA-Bericht statt 5.67 aus dem Referenzprogramm (156~519 amerikanische und 25 Schweizer Brücken).
Der ASTRA-Bericht senkt diesen Faktor, weil alte Stahlfachwerke in der Schweiz selten sind; da diese Begründung auf die USA nicht zutrifft, gilt im Basisfall der Wert des Referenzprogramms.

Für den Faktor $K_1$ prüfen drei Varianten die Vereinfachung, im #gls("nbi") mangels Normjahr das Baujahr auf die Schweizer Normgenerationen anzuwenden (@sec:k1-diskussion).
Zwei Rechnungen verschieben dafür alle Klassengrenzen im #gls("nbi") um fünf Jahre früher bzw. später.
Da keine Quelle zu amerikanischen Normgenerationen vorliegt, dienen diese fünf Jahre als reine Sensitivitätsprüfung.
Umgekehrt rechnet eine dritte Variante auch den ASTRA-Bestand ausschliesslich mit dem Baujahr.
So lässt sich an einem Datensatz mit bekanntem Normjahr abschätzen, wie stark diese Vereinfachung wirkt (2~089 Schweizer Brücken ändern sich).

Weitere Varianten betreffen den Brückentyp und das Tragsystem.
Tee Beams werden im Basisfall den Plattenbalken zugeordnet und erhalten wie Balken den Faktor $K_3$, der in der zugehörigen Variante für 8~109 durchlaufende Tee Beams entfällt.
Für unbekannte Tragsysteme wird die 22-m-Regel von Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 übernommen: Balken ohne Angabe zur Durchlaufwirkung gelten ab dieser Spannweite als Durchlaufträger.
Im Basisfall werden sie dagegen immer als Einfeldträger mit dem ungünstigsten Wert behandelt.
Auf die zusätzliche 30-m-Variante aus dem Paper wird verzichtet, weil jede Brücke, die mit der Grenze von 30 m als Durchlaufträger gilt, auch mit der Grenze von 22 m als Durchlaufträger gilt.
Sie würde daher nur eine Teilmenge jener Brücken verändern, die schon bei 22 m wechseln (A37).
Da selbst bei 22 m lediglich 115 Brücken die Kategorie wechseln und der Median unverändert bleibt, wäre der Einfluss bei 30 m noch kleiner.
Ebenfalls aus dem Paper stammen die drei Varianten für unbekannte Brückentypen (Balken, Plattenbalken oder Platte statt $K_8 = 0.4$), von denen jedoch nur 64 amerikanische Brücken betroffen sind.

Eine Sonderstellung nimmt die Variante $K_8$ nach Taricska ein, die für das #gls("nbi") alle 14 Brückentypen aus Tab. 3.27 des ASTRA-Berichts entsprechend den Typen nach Taricska @taricskaCivilEngineeringGraduate verwendet.
Diese Variante wirkt jedoch einseitig, weil die Brückentypen der Datenbank KUBA vor allem das Tragsystem (Einfeld-, Durchlauf- oder Gerberträger, Rahmen, Bogen) und nicht den Querschnitt beschreiben.
Typen wie Kastenträger oder Brücken mit Querträgern lassen sich den Schweizer Brücken deshalb nicht zuordnen.
So erhalten amerikanische Kastenträger $K_8 = 0.04$, Schweizer Hohlkastenbrücken, die vermutlich unter den Balkenbrücken erfasst sind, hingegen weiterhin $K_8 = 1$.
Damit gilt für beide Datensätze nicht mehr derselbe Faktorsatz, und das Verhältnis zwischen #gls("nbi") und ASTRA wird nach unten verzerrt.
Die Variante ist daher nicht als Annäherung beider Länder zu verstehen, sondern zeigt lediglich, wie stark die feinere Typeneinteilung die amerikanischen Werte beeinflusst.

Auf Schweizer Seite prüft zudem eine Variante die Reihenfolge mehrerer «Überquert»-Einträge.
Bei mehreren Einträgen ist im Basisfall das Gewässer massgebend, weil Hochwasser die Einstürze dominiert; das Referenzprogramm wählt stattdessen den ersten Eintrag (24 Brücken ändern sich).
Schliesslich untersucht die Variante mit Durchlässen die Abgrenzung des amerikanischen Bestands.
Die 147~782 Durchlässe sind im Basisfall ausgeschlossen, weil ASTRA keinen Typ Durchlass führt (A12), und werden in dieser Variante mit unbekanntem Brückentyp einbezogen.

=== Variante ohne Strafwerte für fehlende Angaben

Wie in @sec:fehlende-daten beschrieben, erhalten Brücken ohne Angabe im Basisfall meist den ungünstigsten Faktorwert, den Strafwert.
Diese Strafwerte treffen fast ausschliesslich den ASTRA-Datensatz (@tab:fehlende-angaben): Bei 79 % der Schweizer Brücken fehlt die Überführung, bei 10.6 % der Baustoff und bei 4.6 % eine gültige Zustandsklasse.
In der Variante ohne Strafwerte wird diesen Brücken stattdessen die häufigste bekannte Klasse desselben Datensatzes zugewiesen.
Für ASTRA entspricht dies der Überführung eines Verkehrswegs ($K_6 = 5$ statt 8.7), dem Baustoff Beton ($K_9 = 1$ statt 6.67) sowie der Zustandsklasse 2.
Auf amerikanischer Seite betrifft dies nur die 572 Brücken ohne Zustandsnote, weil Gewässer im #gls("nbi") die häufigste Überführung sind und die 26 Brücken ohne Angabe unverändert bleiben.
Fehlende Baujahre und Spannweiten werden wie im Basisfall behandelt, ebenso unbekannte Brückentypen, für die bereits eigene Varianten bestehen.

Die häufigste Klasse dient dabei als einfacher Ersatzwert und ist nicht zwingend die wahrscheinlichste Angabe für die einzelne Brücke.
Die Variante macht daher vor allem sichtbar, wie stark die Strafwerte das Ergebnis beeinflussen.
Um den Beitrag der einzelnen fehlenden Angaben zu trennen, wird sie zusätzlich in drei Teilrechnungen zerlegt, die jeweils nur eine Angabe ersetzen.
Diese drei Rechnungen zählen nicht als eigene Varianten.
Der Betreuer hat diese Ersatzregel als Variante bestätigt (A42; D. Proske, persönliche Mitteilung, 05.12.2026).

=== Kombinationen <sec:sens-kombinationen>

Die beiden Kombinationen fassen alle Einzelvarianten zusammen, die das Verhältnis der Mediane für sich genommen senken.
Dazu zählen Zustand nur aus dem Überbau, fünf Jahre frühere $K_1$-Grenzen, $K_8$ nach Taricska, $K_1$ bei ASTRA nur aus dem Baujahr und Stahl mit 3.67.
Gemeinsam bilden sie den ungünstigsten Fall für die Aussage, dass amerikanische Brücken höhere Einsturzwahrscheinlichkeiten aufweisen als Schweizer Brücken.
Da die Taricska-Variante einseitig wirkt, wird die Kombination zusätzlich ohne diese Anpassung gerechnet.
Die Variante ohne Strafwerte vergrössert das Verhältnis hingegen und fliesst daher in keine der beiden Kombinationen ein.

== Ergebnisse und Robustheit der Aussagen

=== Verteilung der Einsturzwahrscheinlichkeit

Im Basisfall entfallen 23.3 % der amerikanischen und 11.8 % der Schweizer Brücken auf die beiden höchsten Klassen ab 10#super[−3] pro Jahr (@fig:histogramm-basisfall).
Wie sich die Klassenanteile in den einzelnen Varianten gegenüber diesem Basisfall verändern, zeigt @fig:histogramme-differenz.
Aufgeführt sind dabei nur Varianten, die den Anteil in mindestens einer Klasse um wenigstens 0.5 Prozentpunkte verschieben.
Die 22-m-Regel für unbekannte Tragsysteme, die Varianten für unbekannte Brückentypen sowie die $K_6$-Reihenfolge bei ASTRA bleiben darunter und erscheinen daher nicht in der Abbildung.

#figure(
  image("../bilder/sensitivitaet/histogramme_differenz.svg", width: 100%),
  caption: [Änderung des Anteils der Brücken pro Klasse der Einsturzwahrscheinlichkeit gegenüber dem Basisfall, NBI und ASTRA, nur Varianten mit sichtbarer Änderung],
) <fig:histogramme-differenz>

Am stärksten verschieben die Brückentypen nach Taricska die amerikanischen Brücken in tiefere Klassen.
In den Kombinationen kommt hinzu, dass die Schweizer Brücken durch die Berechnung von $K_1$ allein aus dem Baujahr in höhere Klassen rücken.
Ohne Strafwerte verlagern sich dagegen die Schweizer Brücken deutlich in tiefere Klassen, und ihr Anteil ab 10#super[−3] pro Jahr sinkt von 11.8 % auf 4.2 %.

=== Verhältnis der Mediane

Im Basisfall beträgt der Median der Einsturzwahrscheinlichkeit 1.46·10#super[−4] pro Jahr für die amerikanischen und 9.91·10#super[−5] pro Jahr für die Schweizer Brücken.
Daraus ergibt sich ein Verhältnis von 1.47 zwischen #gls("nbi") und ASTRA, mit einem 95 %-Vertrauensbereich von 1.29 bis 1.90.
Wie sich dieses Verhältnis in den einzelnen Varianten verändert, stellt @fig:verhaeltnis-tornado in Anlehnung an @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Bild 1] als Tornado-Plot dar.
Die logarithmische Achse sorgt dabei dafür, dass eine Halbierung und eine Verdoppelung gleich lang erscheinen.

#figure(
  image("../bilder/sensitivitaet/verhaeltnis_tornado.svg", width: 100%),
  caption: [Median NBI bezogen auf Median ASTRA pro Variante, ausgehend vom Basisfall (1.47), mit 95 %-Vertrauensbereichen (Striche, grau hinterlegt für den Basisfall); Varianten ohne Einfluss auf den Median sind weggelassen; analog @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Tab. 2]],
) <fig:verhaeltnis-tornado>

Unter den Einzelvarianten wirkt sich der Verzicht auf Strafwerte am stärksten auf das Verhältnis aus (3.50).
Deutliche Verschiebungen verursachen zudem die geänderten $K_1$-Grenzen (1.19 bzw. 2.38), die Brückentypen nach Taricska (1.02) sowie der Verzicht auf $K_3$ bei Tee Beams (2.03).
Auf Schweizer Seite beeinflussen zwei Varianten den ASTRA-Median merklich: Mit $K_1$ allein aus dem Baujahr steigt er um den Faktor 1.15, wodurch das Verhältnis auf 1.28 sinkt.
Ohne Strafwerte fällt der ASTRA-Median dagegen auf das 0.42-fache, und das Verhältnis steigt auf 3.50 (@sec:sens-strafwerte).
Keinen Einfluss auf den Median haben hingegen die 22-m-Regel für unbekannte Tragsysteme (115 Brücken), die Varianten für unbekannte Brückentypen (64 Brücken) und die $K_6$-Reihenfolge bei ASTRA (24 Brücken).

Auffällig ist, dass bereits kleine Brückengruppen den Median deutlich verschieben können.
So betrifft der Wegfall von $K_3$ bei den Tee Beams nur 1.7 % des #gls("nbi")-Bestands, lässt dessen Median jedoch um den Faktor 1.38 ansteigen.
Ursache ist die Verteilung mit mehreren Gipfeln (@sec:gipfel): Im Bereich des Medians liegen die Einsturzwahrscheinlichkeiten weit auseinander.
Im #gls("nbi") springt der Wert bereits vom 50. Perzentil (1.46·10#super[−4]) zum 51. Perzentil auf rund 2.0·10#super[−4] pro Jahr.
Wechseln nur wenige Brücken von unterhalb auf oberhalb des Medians, verschiebt sich dieser daher deutlich.
Im ASTRA-Datensatz fällt dieser Effekt noch stärker aus, weil die 4~336 Brücken lediglich 807 verschiedene Werte annehmen; dies erklärt zugleich den breiten Vertrauensbereich im Basisfall.
// Zahlen: kennwerte.csv, Basisfall, Spalten median_pc, pc_perzentil_51 und verschiedene_pc.

In allen Einzelvarianten bleibt der Median des #gls("nbi") über jenem von ASTRA; einzig bei den Brückentypen nach Taricska schliesst der Vertrauensbereich den Wert 1 ein (0.89 bis 1.30).
Werden die ungünstigen Annahmen kombiniert, kehrt sich das Verhältnis hingegen um.
Mit allen ungünstigen Annahmen gleichzeitig sinkt es auf 0.65 (0.63 bis 0.74), ohne die einseitige Variante nach Taricska auf 0.88 (0.86 bis 1.00).
Die Aussage, dass der Median der amerikanischen Brücken höher liegt, hängt also von den Annahmen ab und ist für sich allein nicht robust.

=== Anteil hoher Einsturzwahrscheinlichkeiten

Robuster verhält sich der Anteil der Brücken mit einer Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr (@tab:anteil-hoch).
Im Basisfall liegt dieser Anteil im #gls("nbi") 1.97-mal so hoch wie bei ASTRA.
In allen Einzelvarianten sowie in beiden Kombinationen bleibt das Verhältnis über 1 (mindestens 1.46); auch die zugehörigen Vertrauensbereiche liegen durchwegs über 1.
Dieser Kennwert reagiert weniger empfindlich auf einzelne Brücken im Bereich des Medians und erfasst jenen Verteilungsbereich, in dem sich beide Bestände am deutlichsten unterscheiden.
Die stärksten Rückgänge ergeben sich in den Kombinationen (1.46 bzw. 1.58) und beim Einschluss der Durchlässe (1.58).
Bei den Durchlässen liegt das daran, dass nur wenige dieser zusätzlichen Bauwerke Werte ab 10#super[−3] erreichen.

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

Verzichtet man auf die Strafwerte, sinkt der Median der Schweizer Brücken von 9.91·10#super[−5] auf 4.18·10#super[−5] pro Jahr und damit auf das 0.42-fache.
Auf amerikanischer Seite bleibt der Median unverändert bei 1.46·10#super[−4] pro Jahr, weil im #gls("nbi") kaum Angaben fehlen.
In der Folge steigt das Verhältnis der Mediane von 1.47 auf 3.50 (2.80 bis 3.92) und jenes der Anteile ab 10#super[−3] pro Jahr von 1.97 auf 5.57 (4.87 bis 6.46).
Die Vertrauensbereiche dieser Variante und des Basisfalls überschneiden sich nicht.

Welchen Anteil die einzelnen fehlenden Angaben an diesem Effekt haben, schlüsselt @tab:zerlegung-strafwerte auf.
Den grössten Einfluss auf den Median hat die fehlende Überführung, die bei den meisten Schweizer Brücken nicht erfasst ist.
Allein ohne diesen Strafwert sinkt der ASTRA-Median auf das 0.60-fache.
Für den Anteil ab 10#super[−3] pro Jahr fällt dagegen der fehlende Baustoff stärker ins Gewicht, obwohl davon nur 459 Brücken betroffen sind.
Durch den Strafwert 6.67 liegen viele dieser Brücken im obersten Bereich; ohne ihn sinkt der Schweizer Anteil ab 10#super[−3] von 11.8 % auf 7.5 %.
Am wenigsten wirkt der fehlende Zustand, der auch nur 201 Brücken betrifft.
Die drei Einzelwirkungen lassen sich nicht einfach zum Gesamteffekt zusammensetzen, weil der Median von der gesamten Verteilung abhängt.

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

Für die Aussage, dass die amerikanischen Brücken höhere Einsturzwahrscheinlichkeiten aufweisen, ist der Basisfall damit vorsichtig.
Die Strafwerte heben fast ausschliesslich die Werte der Schweizer Brücken an und verringern dadurch den Abstand zwischen beiden Ländern.
Zugleich macht diese Variante sichtbar, wie stark die Ergebnisse von der Vollständigkeit der Daten abhängen, weshalb der Vergleich zum Teil auch ein Vergleich der Datenqualität ist.
Welcher Wert für die 3~439 Schweizer Brücken ohne «Überquert»-Eintrag der Wirklichkeit näher liegt, lässt sich aus den vorliegenden Daten nicht klären.
Auch dem Betreuer ist nicht bekannt, was diese Brücken typischerweise überqueren (D. Proske, persönliche Mitteilung, 05.12.2026).

=== Vergleich mit Proske und Sarokhan

Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 berichten für ihren Vergleich zweier Betreiber im Basisfall ein Verhältnis der Mediane von 2.66.
In den Varianten liegt dieses Verhältnis zwischen 3.11 und 5.17, ausser wenn alle unbekannten Brückentypen als Plattenbrücken gelten (0.12), was die Autoren nicht für realistisch halten @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156].
In den beiden höchsten Klassen liegen die Werte des einen Betreibers rund viermal so hoch wie beim anderen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154].
Bis auf dieselbe Ausnahme bleiben die Werte dort über alle Varianten hinweg höher @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156].

Zwischen #gls("nbi") und ASTRA fallen die Unterschiede im Basisfall kleiner aus (1.47 beim Median und 1.97 beim Anteil ab 10#super[−3]).
Dennoch zeigt sich dasselbe Grundmuster: Der Abstand tritt vor allem bei den hohen Einsturzwahrscheinlichkeiten auf und bleibt dort in allen Varianten bestehen.
Der Median reagiert dagegen in beiden Untersuchungen empfindlicher auf einzelne Annahmen.
Ein direkter Vergleich ist nur eingeschränkt möglich, weil im Paper nur ein Betreiber an die Beschreibung des anderen angeglichen und variiert wurde @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156].
In der vorliegenden Arbeit sind dagegen auch die Schweizer Daten von einzelnen Varianten betroffen.

Für die Ersatzregel bei unbekannten Tragsystemen und die drei Annahmen zu unbekannten Brückentypen lassen sich die Ergebnisse direkt mit dem Paper vergleichen.
Dort verschieben diese Varianten das Verhältnis der Mediane deutlich, auf 3.11 bis 5.17 oder im Fall der Plattenbrücken auf 0.12 @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156].
Im #gls("nbi") betreffen die entsprechenden Varianten dagegen nur 115 bzw. 64 Brücken, und das Verhältnis bleibt bei 1.47.
Das #gls("nbi") gibt Brückentyp und Anzahl Felder fast lückenlos an, sodass diese Ersatzregeln kaum zur Anwendung kommen; beim zweiten Betreiber im Paper dürften die entsprechenden Angaben häufiger gefehlt haben.
Die Variante 5 des Papers, in der Verbundbrücken als Plattenbalken statt als Balken gelten (4.40), betrifft wie die Variante ohne $K_3$ bei den Tee Beams (2.03) die Zuordnung zu den Plattenbalken.
Gemeinsam ist beiden Untersuchungen, dass sich das Verhältnis der Mediane nur unter ungünstigen Annahmen umkehrt.
Im Paper ist dies einzig bei der Variante mit Plattenbrücken der Fall, welche die Autoren nicht für realistisch halten @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156].
Hier kehrt es sich in keiner Einzelvariante um, sondern nur in den Kombinationen aller ungünstigen Annahmen (0.65 bzw. 0.88).
Der Anteil hoher Einsturzwahrscheinlichkeiten bleibt dagegen in beiden Arbeiten in allen realistischen Varianten beim selben Betreiber höher.

=== Stabilität der Rangliste

Ergänzend ist im Anhang ausgewertet, wie stabil die Rangliste über alle Varianten bleibt (@fig:rangliste-stabilitaet).
Wie bei Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 sind die Ränge der Brücken mit den höchsten Einsturzwahrscheinlichkeiten am stabilsten @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 155].

== Zusammenfassung <sec:sens-zusammenfassung>

Die Sensitivitätsanalyse lässt sich in drei Aussagen zusammenfassen:

- Der Anteil der Brücken mit einer Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr ist im #gls("nbi") in allen Varianten und Kombinationen höher als bei ASTRA (Basisfall 1.97-mal, mindestens 1.46-mal).
  Gegenüber den hier geprüften Annahmen ist diese Aussage robust; der Einfluss der fehlenden Korrelationen zwischen den Faktoren ist damit nicht geprüft (@sec:grenzen-methode).
- Das Verhältnis der Mediane hängt stark von den Annahmen ab.
  Es reicht in den Einzelvarianten von 1.02 bis 3.50 und kehrt sich in den Kombinationen auf 0.65 bzw. 0.88 um.
  Am stärksten wirken sich die Strafwerte für fehlende Angaben, die $K_1$-Grenzen für das #gls("nbi") und die Brückentypen nach Taricska aus.
- Die Strafwerte für fehlende Angaben treffen fast ausschliesslich den ASTRA-Bestand.
  Ohne sie wäre der Unterschied zwischen beiden Ländern deutlich grösser; der Basisfall bleibt in dieser Hinsicht vorsichtig.

Annahmen zur Datenangleichung, die nur wenige Brücken betreffen (unbekannte Tragsysteme und Brückentypen sowie die Reihenfolge der Überführung bei ASTRA), zeigen dagegen keinen messbaren Einfluss.
