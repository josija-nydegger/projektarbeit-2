#import "../vorlage/bfh.typ": gls

= Diskussion <sec:diskussion>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: Kap. 5 und 6 bzw. results/faktorvergleich/, results/auswertung_gruppen/, results/sensitivitaet/kennwerte.csv,
// results/plausibilisierung/vergleich.csv, results/k1_vereinfachung/kennwerte.json, results/regression/astra_abweichungen.csv;
// Klassenwerte H1 und H2 aus mappings/klassengrenzen.csv. Rechenjahr 2026.

Dieses Kapitel ordnet die Ergebnisse aus @sec:ergebnisse[Kapitel] und @sec:sensitivitaet[Kapitel] ein.
Zuerst wird erklärt, woraus der Unterschied zwischen den beiden Beständen entsteht (@sec:interpretation).
Danach werden die berechneten Werte mit beobachteten Einstürzen in den USA verglichen (@sec:plausibilisierung).
Anschliessend folgen die Grenzen der Daten und der Methode, insbesondere die Vereinfachung bei $K_1$ (@sec:grenzen).
Zum Schluss werden Empfehlungen für eine bessere Abstimmung der Brückendatenbanken abgeleitet (@sec:empfehlungen).

== Interpretation der Unterschiede <sec:interpretation>

Im Basisfall ist die berechnete Einsturzwahrscheinlichkeit der amerikanischen Brücken je nach Kennwert 1.47- bis 3.14-mal so hoch wie jene der Schweizer Nationalstrassenbrücken (@tab:kennwerte-pc).
Der Unterschied ist nicht über die ganze Verteilung gleich gross.
In den mittleren Klassen sind die Anteile beider Datensätze ähnlich, deutlich verschieden sind sie erst ab 10#super[−3] pro Jahr: Dort liegen 23.3 % der amerikanischen und 11.8 % der Schweizer Brücken (@fig:histogramm-basisfall).
Der Median, der von diesen hohen Werten kaum beeinflusst wird, zeigt deshalb den kleinsten Unterschied, der Mittelwert, der von ihnen bestimmt wird, den grössten.

Eine naheliegende Erwartung ist, dass die amerikanischen Brücken vor allem wegen des Baustoffs Stahl, der statischen Bestimmtheit, der Überführung und des Zustands ungünstiger abschneiden.
Der Vergleich der Faktoren bestätigt das nur zum Teil (@tab:faktorbeitrag).
Die beiden grössten Beiträge liefern tatsächlich die statische Bestimmtheit (Verhältnis 1.80) und der Baustoff (1.50).
Die amerikanischen Brücken haben deutlich weniger Durchlaufträger (18.9 % gegenüber 32.6 %) und sehr viel mehr Stahlbrücken (32.9 % gegenüber 0.6 %).
Der Brückentyp trägt mit 1.10 wenig bei.
Die Überführung (0.96) und der Faktor aus Zustand und Alter (0.88) fallen dagegen bei den Schweizer Brücken ungünstiger aus, ebenso $K_1$ (0.84).
Bei der Überführung liegt das an den fehlenden Angaben bei ASTRA, bei $K_1$ an der Verwendung des Normjahrs für die Schweizer Brücken; beides wird in @sec:grenzen diskutiert.

Dass der Zustand kaum wirkt, obwohl die amerikanischen Brücken deutlich häufiger in den Zustandsklassen 3 bis 5 liegen (29.2 % gegenüber 8.5 %), folgt aus dem Aufbau des Zustands- und Alterungsmodells (@sec:alterungsmodell).
Im Produkt geht $P_"f" dot K_4 = 0.7 dot H_1 + 0.3 dot H_2$ ein.
$H_1$ hängt von der Zustandsklasse ab und liegt zwischen 1·10#super[−6] (Klassen 1 und 2) und 3·10#super[−5] (Klasse 5).
$H_2$ hängt vom Alter ab und beträgt bei einem Alter von 41 bis 50 Jahren 5.1·10#super[−5].
Für eine Brücke in diesem Alter macht der Altersanteil $0.3 dot H_2$ damit rund 1.5·10#super[−5] aus, der Zustandsanteil $0.7 dot H_1$ in den Klassen 1 bis 4 nur 0.7·10#super[−6] bis 7·10#super[−6].
Erst in Klasse 5 sind beide Anteile ähnlich gross.
Der schlechtere Zustand der amerikanischen Brücken erhöht $H_1$ im geometrischen Mittel um den Faktor 1.19, das etwas tiefere Alter (Median 48 gegenüber 51 Jahren) senkt $H_2$ um den Faktor 0.88.
Obwohl $H_2$ mit 0.3 schwächer gewichtet ist als $H_1$ mit 0.7, überwiegt der Alterseffekt, weil der Altersanteil $0.3 dot H_2$ meist deutlich grösser ist als der Zustandsanteil $0.7 dot H_1$.
Nach Auskunft des Betreuers ist diese Gewichtung von Zustand und Alter so gewollt (D. Proske, persönliche Mitteilung, Dezember 2026).

Die Auswertungen in @sec:ergebnisse[Kapitel] zeigen, dass der Unterschied zwischen den Ländern vor allem aus der Zusammensetzung der Bestände entsteht.
Innerhalb desselben Baustoffs liegen die beiden Datensätze nahe beieinander: Bei den Betonbrücken ist der Median des #gls("nbi") 1.26-mal, bei den Stahlbrücken 1.03-mal so hoch wie bei ASTRA (@tab:baustoff).
Bei den Durchlaufträgern liegt er sogar tiefer (@tab:gipfel).
Der grosse Unterschied liegt bei den älteren Brücken ohne Durchlaufwirkung, die vor 1973 gebaut wurden: Hier ist der Median des #gls("nbi") 2.85-mal so hoch, und 58.6 % dieser amerikanischen Brücken liegen ab 10#super[−3] pro Jahr, gegenüber 26.1 % der Schweizer Brücken.
Die Gruppe ist in beiden Ländern etwa gleich gross (34.5 % bzw. 36.3 %), ihre Brücken haben im #gls("nbi") aber viel häufiger ungünstige Merkmale (@sec:gipfel).
80.8 % der amerikanischen Brücken dieser Gruppe sind vor 1967 gebaut oder ohne Baujahr (ASTRA 40.4 %), und 42.5 % haben einen höheren Baustofffaktor als Beton (ASTRA 12.8 %).
Bei ihnen treffen ein hohes $K_1$, ein hohes $K_9$ für Stahl oder Holz und das fehlende $K_3$ eines Durchlaufträgers zusammen.

Die Methode führt den Unterschied also nicht darauf zurück, dass gleichartige Brücken in den USA schlechter wären, sondern darauf, dass der amerikanische Bestand mehr alte, statisch bestimmte Stahl- und Holzbrücken enthält.
Für diese Bauweisen ergeben die Korrekturfaktoren, die aus der statistischen Auswertung von Brückeneinstürzen abgeleitet sind, höhere Einsturzwahrscheinlichkeiten @proskeASTRABericht[S. 42].
Das Ergebnis beschreibt damit, wie sich die bekannten Risikomerkmale auf die beiden Bestände verteilen, und ist keine unabhängige Messung der tatsächlichen Sicherheit.

Wie belastbar diese Aussage ist, zeigt die Sensitivitätsanalyse (@sec:sens-zusammenfassung).
Dass im #gls("nbi") mehr Brücken eine Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr haben, gilt in allen Varianten und Kombinationen, mit einem Verhältnis von mindestens 1.46.
Das Verhältnis der Mediane hängt dagegen stark von den Annahmen ab und kehrt sich in den ungünstigen Kombinationen um.
Ohne die Strafwerte für fehlende Angaben, die fast nur ASTRA treffen, steigt es von 1.47 auf 3.50.
Der Basisfall ist in dieser Hinsicht vorsichtig, zeigt aber auch, wie stark der Vergleich von der Vollständigkeit der Daten abhängt.

== Plausibilisierung mit beobachteten Einstürzen <sec:plausibilisierung>

// Zahlen: results/plausibilisierung/vergleich.csv (python -m src.plausibilisierung), Quellenwerte in mappings/einstuerze_beobachtet.csv.

Die berechneten Einsturzwahrscheinlichkeiten lassen sich für die USA grob mit beobachteten Einstürzen vergleichen.
Taricska @taricskaCivilEngineeringGraduate hat für die Jahre 2000 bis 2012 341 Voll- und Teileinstürze amerikanischer Brücken zusammengetragen @taricskaCivilEngineeringGraduate[S. 15–16].
Das sind 26 Einstürze pro Jahr.
Bezogen auf die 476~122 Brücken des #gls("nbi") im Basisfall ergibt sich eine beobachtete Einsturzhäufigkeit von 5.5·10#super[−5] pro Jahr.
Bezogen auf die rund 340~000 Brücken, die Taricska für die vier Baustoffe zählt, sind es 7.7·10#super[−5] pro Jahr.

Der Mittelwert der berechneten Einsturzwahrscheinlichkeit beträgt 1.96·10#super[−3] pro Jahr (@tab:kennwerte-pc).
Die Summe über alle Brücken ergibt damit 933 erwartete Einstürze pro Jahr, also rund 25- bis 36-mal so viele wie beobachtet.
Das bestätigt die Einschätzung der Autoren der Methode, dass die berechneten Werte überhöht sind @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Der Median liegt mit 1.46·10#super[−4] näher bei der beobachteten Häufigkeit.
Für die Zahl der Einstürze ist er aber nicht massgebend, weil diese der Summe über alle Brücken und damit dem Mittelwert entspricht.
Für die Schweiz liegen keine vergleichbaren Zählungen vor.
Das Quelldokument schätzt die mittlere Einsturzhäufigkeit Schweizer Brücken auf 10#super[−5] bis 10#super[−4] pro Jahr @proskeASTRABericht[S. 59].
Der berechnete Mittelwert der ASTRA-Brücken von 6.25·10#super[−4] liegt rund 6- bis 60-mal darüber.

#figure(
  table(
    columns: (1.6fr, 1fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right, right),
    table.header([Baustoff], [beobachtet], [berechnet Mittelwert], [berechnet Median], [Mittelwert / beobachtet]),
    [Beton], [2.3·10#super[−5]], [3.7·10#super[−4]], [8.5·10#super[−5]], [16],
    [Stahl], [1.3·10#super[−4]], [4.5·10#super[−3]], [5.3·10#super[−4]], [34],
    [Holz, Mauerwerk], [1.5·10#super[−4]], [7.4·10#super[−3]], [5.1·10#super[−3]], [48],
    [alle Brücken], [5.5·10#super[−5]], [2.0·10#super[−3]], [1.5·10#super[−4]], [36],
  ),
  caption: [Beobachtete Einsturzhäufigkeit amerikanischer Brücken 2000 bis 2012 nach Taricska @taricskaCivilEngineeringGraduate und berechnete Einsturzwahrscheinlichkeit des #gls("nbi") im Basisfall, pro Brücke und Jahr; «alle Brücken» bezogen auf den Bestand des Basisfalls],
) <tab:plausibilisierung>

Wichtiger als die absolute Höhe ist für diese Arbeit, ob die Methode die Unterschiede zwischen Gruppen richtig wiedergibt.
@tab:plausibilisierung vergleicht deshalb die Baustoffe, für die Taricska die Einstürze auf den Bestand bezogen hat @taricskaCivilEngineeringGraduate[S. 38].
Beobachtet stürzen Stahlbrücken 5.7-mal so häufig ein wie Betonbrücken.
Das entspricht fast genau dem Faktor $K_9$ für Stahl (5.67) und dem Verhältnis der berechneten Mediane (6.3).
Das Verhältnis der berechneten Mittelwerte ist mit 12 aber doppelt so hoch.
Die Methode überschätzt die Stahlbrücken (34-fach) und die Holz- und Mauerwerksbrücken (48-fach) also stärker als die Betonbrücken (16-fach).
Ein Grund dürfte sein, dass alte Stahl- und Holzbrücken zusätzlich die ungünstigsten Werte bei $K_1$ und $K_3$ erhalten (@sec:gipfel), sodass sich die Faktoren gegenseitig verstärken (@sec:grenzen-methode).
Weil das #gls("nbi") viel mehr Stahlbrücken enthält als ASTRA, ist das Verhältnis der Mittelwerte zwischen den beiden Datensätzen (3.14) wahrscheinlich zu hoch.
Das Verhältnis der Mediane (1.47) ist davon weniger betroffen.

Der Vergleich ist nur eine grobe Plausibilisierung.
Taricska weist selbst darauf hin, dass nicht alle Staaten Einstürze melden; die beobachtete Häufigkeit ist deshalb eher zu tief @taricskaCivilEngineeringGraduate[S. 15].
Umgekehrt zählt sie auch Teileinstürze und Einstürze im Bauzustand, die die berechnete Einsturzwahrscheinlichkeit nicht erfasst.
Die Angaben zum Bestand sind in der Quelle nicht einheitlich (rund 310~000 Brücken im Text, rund 340~000 in der Auswertung nach Baustoff), und der Beobachtungszeitraum 2000 bis 2012 liegt vor dem verwendeten #gls("nbi") 2024.
Auch mit diesen Unsicherheiten liegt die berechnete Zahl der Einstürze aber deutlich mehr als eine Grössenordnung über der beobachteten.
Die Unterschiede zwischen den Baustoffen gibt die Methode dagegen in der richtigen Grössenordnung wieder.

== Grenzen der Methode und der Daten <sec:grenzen>

=== Abgrenzung und Vollständigkeit der Daten

Die beiden Bestände sind nicht gleich abgegrenzt (@sec:einleitung[Kapitel]).
Auf Schweizer Seite stehen die 4~336 Brücken der Nationalstrassen, also das Netz eines einzelnen Betreibers.
Auf amerikanischer Seite steht mit 476~122 Brücken der gesamte öffentliche Strassenbrückenbestand eines Landes, über alle Verwaltungsebenen.
Ein Teil des Unterschieds kann deshalb auf diese Abgrenzung zurückgehen und ist nicht allein als Länderunterschied zu deuten.
Die kleine Zahl der Schweizer Brücken bestimmt zudem fast die ganze statistische Unsicherheit des Vergleichs (@tab:unsicherheit-pc).

Die Vollständigkeit der Daten ist sehr unterschiedlich (@tab:fehlende-angaben).
Im #gls("nbi") fehlen kaum Angaben, bei ASTRA fehlt für 79 % der Brücken die Überführung, für 10.6 % der Baustoff und für 4.6 % eine gültige Zustandsklasse.
Wie in KUBA erhalten diese Brücken den ungünstigsten Wert.
Die Variante ohne diese Strafwerte zeigt, dass sie den Median von ASTRA mehr als verdoppeln (@sec:sens-strafwerte).
Das Ergebnis für die Schweiz hängt damit stark davon ab, wie mit fehlenden Angaben umgegangen wird, und der Vergleich ist zum Teil ein Vergleich der Datenqualität.
Welcher Wert für die Brücken ohne Angabe zur Überführung tatsächlich zutrifft, lässt sich aus den vorliegenden Daten nicht klären.

Weil das Alter wie in KUBA mit dem aktuellen Jahr berechnet wird, gelten alle Ergebnisse für das Rechenjahr 2026 (A01).
Für den relativen Vergleich spielt das kaum eine Rolle, weil beide Datensätze im selben Lauf gerechnet werden.

=== Angleichung der Datensätze

Das #gls("nbi") beschreibt die Brücken mit anderen Merkmalen als KUBA, und nicht jedes Merkmal lässt sich eindeutig übertragen (@sec:mapping).
Am deutlichsten zeigt sich das beim Brückentyp.
Die KUBA-Typen beschreiben vor allem das Tragsystem, die amerikanischen Typen dagegen eher die Form des Querschnitts, etwa Kastenträger oder Plattenbalken.
Die feineren Typen nach Taricska lassen sich deshalb nur für das #gls("nbi") verwenden; diese Variante verletzt den gemeinsamen Faktorsatz und senkt das Verhältnis der Mediane auf 1.02 (@sec:sensitivitaet[Kapitel]).
Auch die Durchlaufwirkung ist im #gls("nbi") nur für Beton, Spannbeton und Stahl erfasst; Holz-, Mauerwerks- und Eisenbrücken gelten deshalb als Einfeldträger (A28).

Der Zustand beruht in beiden Ländern auf Inspektionen, aber mit unterschiedlichen Skalen.
Die amerikanischen Noten werden nach einer Umrechnungstabelle des Betreuers in Schweizer Zustandsklassen übertragen (A18; D. Proske, persönliche Mitteilung, 14.10.2026).
Diese Umrechnung ist eine Annahme; wegen des geringen Einflusses des Zustands auf den Grundwert (@sec:interpretation) wirkt sie sich aber nur wenig aus.
Auch die Variante, die nur die Note des Überbaus verwendet, ändert das Verhältnis der Mediane kaum (1.44 statt 1.47).

Die Durchlässe sind im Basisfall ausgeschlossen, weil ASTRA keinen entsprechenden Typ führt (A12).
Mit ihnen steigt das Verhältnis der Mediane auf 1.76, das Verhältnis der Anteile ab 10#super[−3] sinkt auf 1.58.
Die Abgrenzung des Bestands beeinflusst den Vergleich also merklich, ändert aber die Richtung der Aussagen nicht.

=== Methode der Korrekturfaktoren <sec:grenzen-methode>

Die Plausibilisierung bestätigt, dass die berechneten Einsturzwahrscheinlichkeiten absolut überhöht sind (@sec:plausibilisierung), wie es auch die Autoren der Methode festhalten @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Die Ergebnisse sind deshalb nur als relativer Vergleich zu verwenden.

Die Korrekturfaktoren werden multipliziert, als wären sie voneinander unabhängig.
Tatsächlich hängen sie zusammen: Alte Brücken sind häufiger aus Stahl oder Holz, häufiger statisch bestimmt und nach älteren Normen bemessen.
Bei diesen Brücken treffen mehrere ungünstige Faktoren zusammen und verstärken sich im Produkt.
Darauf deutet auch die Plausibilisierung hin, in der die Methode die Stahl- und Holzbrücken deutlich stärker überschätzt als die Betonbrücken.
Weil diese Brücken im #gls("nbi") viel häufiger sind, dürfte der Unterschied zwischen den Ländern vor allem beim Mittelwert und bei den hohen Klassen zu gross ausfallen.
Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 nennen die fehlenden Korrelationen selbst als Schwäche des Verfahrens und schlagen vor, sie in einer Weiterentwicklung zu berücksichtigen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 155, 157].
Nur zwischen $K_11$ und $K_1$ ist eine Abhängigkeit berücksichtigt: Die Robustheit gilt als vollständig in $K_1$ enthalten (A09).

Wie in @sec:interpretation gezeigt, bestimmt im Faktor $P_"f" dot K_4$ das Alter das Ergebnis stärker als der Zustand.
Ein schlechter Zustand erhöht die Einsturzwahrscheinlichkeit erst in Zustandsklasse 5 merklich.
Für einen Vergleich, bei dem sich die Bestände gerade im Zustand deutlich unterscheiden, ist das eine wichtige Einschränkung.

Die Faktorwerte und Klassengrenzen stammen aus dem Quelldokument für Schweizer Brücken @proskeASTRABericht.
Für die amerikanischen Brücken werden sie unverändert übernommen, damit beide Datensätze mit demselben Faktorsatz gerechnet werden.
Wo das Quelldokument Schweizer Verhältnisse berücksichtigt, ist diese Übertragung fraglich, so beim Stahl (3.67 im Quelldokument wegen der in der Schweiz seltenen alten Fachwerke, 5.67 im KUBA-Code und in dieser Arbeit, A25) und bei den Normgenerationen von $K_1$ (@sec:k1-diskussion).
Erdbeben ($K_13$) werden in beiden Datensätzen nicht berücksichtigt (A10).

=== Menschliche Fehler mit Schweizer Normgenerationen ($K_1$) <sec:k1-diskussion>

// Zahlen: results/k1_vereinfachung/kennwerte.json und nbi_k1_designlast.csv (python -m src.auswertung_k1, nach python -m src.berechnung --alle-varianten).

$K_1$ ordnet jeder Brücke über die Normgeneration, nach der sie bemessen wurde, einen Faktor für menschliche Fehler zu; die Robustheit ist darin enthalten (A09).
Für die amerikanischen Brücken ist diese Zuordnung in zwei Punkten vereinfacht (A21).
Erstens wird das Baujahr statt des Normjahrs verwendet, weil das #gls("nbi") kein Normjahr enthält.
Zweitens gelten die Klassengrenzen der Schweizer Normgenerationen, obwohl sich die amerikanischen Normen nicht zu denselben Zeitpunkten geändert haben müssen.

Wie stark sich die erste Vereinfachung auswirkt, lässt sich an den ASTRA-Daten abschätzen.
Für 3~152 der 4~336 ASTRA-Brücken ist ein Normjahr erfasst.
Rechnet man diese Brücken wie das #gls("nbi") nur mit dem Baujahr, behalten 1~063 denselben Wert $K_1$, 1~403 erhalten einen tieferen und 686 einen höheren Wert.
Rund zwei Drittel der Brücken wechseln damit die Klasse.
Im Median liegt das Baujahr 7 Jahre nach dem Normjahr, was dazu passt, dass eine Brücke nach der bei der Planung gültigen Norm bemessen wird.
Bei 705 Brücken liegt das Baujahr vor dem Normjahr.
// TODO: Ursache prüfen (Vermutung: nach einer späteren Norm nachgerechnet oder verstärkt).
Der Median der Einsturzwahrscheinlichkeit aller ASTRA-Brücken steigt dadurch von 9.9·10#super[−5] auf 1.1·10#super[−4], also um rund 15 %.
Die Vereinfachung verschiebt damit viele einzelne Brücken deutlich, den Median aber nur mässig.
Rechnet man ASTRA wie das #gls("nbi") nur mit dem Baujahr, sinkt das Verhältnis der Mediane von 1.47 auf 1.28 (@sec:sensitivitaet[Kapitel]).

Die zweite Vereinfachung lässt sich nicht direkt prüfen.
Das #gls("nbi") enthält mit der Bemessungslast (`DESIGN_LOAD_031`) zwar eine Angabe zur Bemessung, aber kein Jahr @federalhighwayadministrationRecordingCodingGuide1995[S. 16].
Die Codes 1 bis 9 bezeichnen Lastmodelle wie H 15 oder HS 20; die im Datensatz zusätzlich vorkommenden Codes A, B und C sind im Coding Guide von 1995 nicht beschrieben.
// TODO: Bedeutung der Codes A, B, C in einer neueren FHWA-Quelle nachschlagen, nicht raten.
Das Lastmodell HS 20 (Code 5) kommt in allen Altersklassen häufig vor: bei 28 % der Brücken mit $K_1 = 9$ und bei 25 % der Brücken mit $K_1 = 0.5$.
Die Bemessungslast trennt deshalb keine Normgenerationen und kann das Normjahr nicht ersetzen.
Einzig Code A tritt fast nur bei neueren Brücken auf: Er betrifft 44 % der Brücken mit $K_1 = 0.5$, aber nur 2 % der Brücken mit $K_1 = 9$.
Wie empfindlich das Ergebnis auf die Lage der Klassengrenzen reagiert, zeigen die beiden Varianten, die alle Grenzen für das #gls("nbi") um fünf Jahre verschieben.
Das Verhältnis der Mediane liegt dann bei 1.19 bzw. 2.38; $K_1$ gehört damit zu den Annahmen mit dem grössten Einfluss (@sec:sens-zusammenfassung).
Klassengrenzen nach amerikanischen Normgenerationen, zum Beispiel nach den Ausgaben der AASHTO-Bemessungsnormen, wären fachlich besser begründet.
Sie müssten aber aus einer Quelle zur Geschichte der amerikanischen Normen hergeleitet werden und sind deshalb ein Ansatz für weitere Arbeiten.
// TODO: Quelle zur AASHTO-Normengeschichte, falls die Variante «K_1 für NBI mit anderen Klassengrenzen» (A21) gerechnet wird.

Für den Vergleich ist $K_1$ wichtig, weil der Faktor zwischen 0.5 und 9 liegt, also um den Faktor 18 schwankt.
Ein Drittel der amerikanischen Brücken (33 %) erhält den höchsten Wert 9, bei ASTRA sind es 21 %.
Im geometrischen Mittel fällt $K_1$ trotzdem bei den Schweizer Brücken ungünstiger aus (0.84, @tab:faktorbeitrag), weil 35.1 % von ihnen über das Normjahr in die Klasse 1967 bis 1972 fallen.
Die Vereinfachung wirkt damit in beide Richtungen und ist eine der wichtigsten Unsicherheiten des Vergleichs.

=== Umsetzung und Referenzrechnung

Die Berechnung wurde für die ASTRA-Daten mit einem Referenzergebnis aus KUBA selbst geprüft (@sec:kuba-referenz).
Für alle 4~336 Brücken stimmen alle Faktoren und die Einsturzwahrscheinlichkeit ohne $K_13$ mit der Referenz überein, mit Ausnahme von 17 Brücken.
Bei ihnen fehlen Normjahr und Baujahr; der KUBA-Code gibt ihnen wegen eines Programmfehlers den günstigsten Wert $K_1 = 0.5$ statt des vorgesehenen ungünstigsten Werts 9 (A35).
Die eigene Berechnung folgt hier der dokumentierten Regel.
Für das #gls("nbi") gibt es kein Referenzergebnis; geprüft wurden dort die Zuordnungen und Zählungen mit Tests.

== Empfehlungen zur Datenharmonisierung <sec:empfehlungen>

Der Vergleich hat gezeigt, dass die Ergebnisse stark von der Beschreibung und Vollständigkeit der Daten abhängen.
Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 halten fest, dass Brückendatenbanken meist nicht für solche Auswertungen aufgebaut wurden und dass ihre Korrektur viel Aufwand verursacht @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Sie empfehlen, dass sich die Betreiber über Aufbau und Definitionen ihrer Datenbanken abstimmen.
Aus den Erfahrungen dieser Arbeit ergeben sich dafür folgende konkrete Punkte:

+ *Überführung bei ASTRA vollständig erfassen.*
  Bei 79 % der Schweizer Brücken fehlt ein «Überquert»-Eintrag.
  Ohne den Strafwert für diese Angabe allein sinkt der Median von ASTRA um rund 40 % (@sec:sens-strafwerte); keine andere fehlende Angabe wirkt so stark auf den Median.
+ *Baustoff bei ASTRA ergänzen.*
  Die 459 Brücken ohne Baustoff erhalten den ungünstigsten Wert und machen einen grossen Teil der Schweizer Brücken mit hoher Einsturzwahrscheinlichkeit aus.
  Ohne diesen Strafwert sinkt der Anteil ab 10#super[−3] pro Jahr bei ASTRA von 11.8 % auf 7.5 %.
+ *Bemessungsnorm im #gls("nbi") erfassen.*
  Das #gls("nbi") enthält nur das Lastmodell, nicht die Norm und ihre Ausgabe.
  Ein Feld mit der Bemessungsnorm würde die wichtigste Vereinfachung dieser Arbeit (A21) überflüssig machen.
+ *Tragsystem und Querschnitt getrennt erfassen.*
  KUBA beschreibt vor allem das Tragsystem, das #gls("nbi") eher den Querschnitt.
  Zwei getrennte Merkmale würden eine eindeutige Zuordnung in beide Richtungen erlauben.
+ *Durchlaufwirkung für alle Baustoffe angeben.*
  Im #gls("nbi") fehlt sie für Holz, Mauerwerk und Eisen, obwohl $K_3$ den grössten Beitrag zum Unterschied zwischen den Ländern liefert.
+ *Unbekannt und nicht zutreffend unterscheiden.*
  Beide Datensätze verwenden Codes für nicht beurteilte Zustände (ASTRA Klassen 9 und 91, #gls("nbi") Note N).
  Eine klare Unterscheidung zwischen «nicht erfasst» und «nicht zutreffend» würde den Einsatz von Strafwerten auf die Fälle beschränken, in denen die Angabe tatsächlich fehlt.
+ *Zuordnungen offenlegen und in beide Richtungen prüfen.*
  Die Zuordnungstabellen dieser Arbeit liegen als eigene Dateien vor und lassen sich für weitere Länder wiederverwenden.
  Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 empfehlen zusätzlich eine Kontrollrechnung, bei der die Daten in die jeweils andere Beschreibung überführt werden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156–157].
// TODO: Empfehlungen in eigenen Worten prüfen und gewichten; allenfalls mit dem Betreuer abstimmen, welche für ASTRA realistisch sind.
