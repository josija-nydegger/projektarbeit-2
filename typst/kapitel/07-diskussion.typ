#import "../vorlage/bfh.typ": gls

= Diskussion <sec:diskussion>

== Interpretation der Unterschiede

// TODO: Ausgangspunkt @tab:kennwerte-pc und @tab:faktorbeitrag (Kap. 5): NBI je nach Kennwert 1.47- bis 3.1-mal so hoch, Unterschied vor allem in den hohen Klassen.
// TODO: Vermutung Betreuer (Mail 09.11.): NBI wegen Stahl, statischer Bestimmtheit, Überführung und Zustand deutlich schlechter. Bestätigt für K_3 (1.80), K_9 (1.50), K_8 (1.10); Überführung und K_1 fallen dagegen bei ASTRA ungünstiger aus.
// TODO: Zustand wirkt kaum: In P_f·K_4 = 0.7·H1 + 0.3·H2 dominiert H2 (rund 5·10^-5) gegenüber H1 (10^-6 bis 3·10^-5); schlechterer Zustand im NBI (H1 1.19-fach) wird durch das etwas tiefere Alter (H2 0.88-fach) mehr als ausgeglichen. Ist diese Gewichtung so gewollt? (Betreuer fragen)
// TODO: Robustheit: Anteil ab 10^-3 in allen Varianten höher, Median-Verhältnis kehrt sich in der ungünstigen Kombination um (Kap. 6).
// TODO: Ohne Strafwerte für fehlende Angaben steigt das Median-Verhältnis auf 3.50 (A42, @sec:sens-strafwerte): Basisfall vorsichtig, Unterschied in der Datenqualität (ASTRA lückenhaft, NBI fast vollständig) als Grenze des Vergleichs diskutieren.

== Plausibilisierung mit beobachteten Einstürzen

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/plausibilisierung/vergleich.csv (python -m src.plausibilisierung), Quellenwerte in mappings/einstuerze_beobachtet.csv.

Die berechneten Einsturzwahrscheinlichkeiten lassen sich für die USA grob mit beobachteten Einstürzen vergleichen.
#cite(<taricskaCivilEngineeringGraduate>, form: "prose") hat für die Jahre 2000 bis 2012 341 Voll- und Teileinstürze amerikanischer Brücken zusammengetragen @taricskaCivilEngineeringGraduate[S. 15–16].
Das sind 26 Einstürze pro Jahr.
Bezogen auf die 476 122 Brücken des #gls("nbi") im Basisfall ergibt sich eine beobachtete Einsturzhäufigkeit von 5.5·10#super[−5] pro Jahr.
Bezogen auf die rund 340 000 Brücken, die Taricska für die vier Baustoffe zählt, sind es 7.7·10#super[−5] pro Jahr.

Der Mittelwert der berechneten Einsturzwahrscheinlichkeit beträgt 1.96·10#super[−3] pro Jahr (@tab:kennwerte-pc).
Die Summe über alle Brücken ergibt damit 933 erwartete Einstürze pro Jahr, also rund 25- bis 36-mal so viele wie beobachtet.
Das bestätigt die Einschätzung der Autoren der Methode, dass die berechneten Werte überhöht sind @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.
Der Median liegt mit 1.46·10#super[−4] näher bei der beobachteten Häufigkeit, er ist aber für die Zahl der Einstürze nicht massgebend, weil diese der Summe und damit dem Mittelwert entspricht.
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
  caption: [Beobachtete Einsturzhäufigkeit amerikanischer Brücken 2000 bis 2012 nach #cite(<taricskaCivilEngineeringGraduate>, form: "prose") und berechnete Einsturzwahrscheinlichkeit des #gls("nbi") im Basisfall, pro Brücke und Jahr; „alle Brücken" bezogen auf den Bestand des Basisfalls],
) <tab:plausibilisierung>

Wichtiger als die absolute Höhe ist für diese Arbeit, ob die Methode die Unterschiede zwischen Gruppen richtig wiedergibt.
@tab:plausibilisierung vergleicht deshalb die Baustoffe, für die Taricska die Einstürze auf den Bestand bezogen hat @taricskaCivilEngineeringGraduate[S. 38].
Beobachtet stürzen Stahlbrücken 5.7-mal so häufig ein wie Betonbrücken.
Das entspricht fast genau dem Faktor K#sub[9] für Stahl (5.67) und dem Verhältnis der berechneten Mediane (6.3).
Das Verhältnis der berechneten Mittelwerte ist mit 12 aber doppelt so hoch.
Die Methode überschätzt die Stahlbrücken (34-fach) und die Holz- und Mauerwerksbrücken (48-fach) also stärker als die Betonbrücken (16-fach).
Ein Grund dürfte sein, dass alte Stahl- und Holzbrücken zusätzlich die ungünstigsten Werte bei K#sub[1] und K#sub[3] erhalten (@sec:gipfel), sodass sich die Faktoren gegenseitig verstärken.
Weil das #gls("nbi") viel mehr Stahlbrücken enthält als ASTRA, ist das Verhältnis der Mittelwerte zwischen den beiden Datensätzen (3.14) wahrscheinlich zu hoch.
Das Verhältnis der Mediane (1.47) ist davon weniger betroffen.
// TODO: Mit der Diskussion zu Korrelationen zwischen den Faktoren verknüpfen (Grenzen der Methode, Proske & Sarokhan 2026: Weiterentwicklung mit Korrelationen).

Der Vergleich ist nur eine grobe Plausibilisierung.
Taricska weist selbst darauf hin, dass nicht alle Staaten Einstürze melden; die beobachtete Häufigkeit ist deshalb eher zu tief @taricskaCivilEngineeringGraduate[S. 15].
Umgekehrt zählt sie auch Teileinstürze und Einstürze im Bauzustand, die die berechnete Einsturzwahrscheinlichkeit nicht erfasst.
Die Angaben zum Bestand sind in der Quelle nicht einheitlich (rund 310 000 Brücken im Text, rund 340 000 in der Auswertung nach Baustoff), und der Beobachtungszeitraum 2000 bis 2012 liegt vor dem verwendeten #gls("nbi") 2024.
Auch mit diesen Unsicherheiten liegt die berechnete Zahl der Einstürze aber deutlich mehr als eine Grössenordnung über der beobachteten.

== Grenzen der Methode und der Daten

// TODO: u. a. K6 bei ASTRA meist Default (A05): 79 % ohne Angabe erhalten 8.7; macht ASTRA ungünstiger (K_6-Verhältnis 0.96, @tab:faktorbeitrag).
// TODO: KUBA-Referenz: K1 = 0.5 bei fehlendem Norm- und Baujahr im KUBA-Code (A35), Abhängigkeit von Paketversionen (Koordinaten, A11).

=== Menschliche Fehler mit Schweizer Normgenerationen (K#sub[1]) <sec:k1-diskussion>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/k1_vereinfachung/kennwerte.json und nbi_k1_designlast.csv (python -m src.auswertung_k1, nach python -m src.berechnung --alle-varianten).

K#sub[1] ordnet jeder Brücke über die Normgeneration, nach der sie bemessen wurde, einen Faktor für menschliche Fehler zu; die Robustheit ist darin enthalten (A09).
Für die amerikanischen Brücken ist diese Zuordnung in zwei Punkten vereinfacht (A21).
Erstens wird das Baujahr statt des Normjahrs verwendet, weil das #gls("nbi") kein Normjahr enthält.
Zweitens gelten die Klassengrenzen der Schweizer Normgenerationen, obwohl sich die amerikanischen Normen nicht zu denselben Zeitpunkten geändert haben müssen.

Wie stark sich die erste Vereinfachung auswirkt, lässt sich an den ASTRA-Daten abschätzen.
Für 3 152 der 4 336 ASTRA-Brücken ist ein Normjahr erfasst.
Rechnet man diese Brücken wie das #gls("nbi") nur mit dem Baujahr, behalten 1 063 denselben Wert K#sub[1], 1 403 erhalten einen tieferen und 686 einen höheren Wert.
Rund zwei Drittel der Brücken wechseln damit die Klasse.
Im Median liegt das Baujahr 7 Jahre nach dem Normjahr, was dazu passt, dass eine Brücke nach der bei der Planung gültigen Norm bemessen wird.
Bei 705 Brücken liegt das Baujahr vor dem Normjahr.
// TODO: Ursache prüfen (Vermutung: nach einer späteren Norm nachgerechnet oder verstärkt).
Der Median der Einsturzwahrscheinlichkeit aller ASTRA-Brücken steigt dadurch von 9.9·10#super[−5] auf 1.1·10#super[−4], also um rund 15 %.
Die Vereinfachung verschiebt damit viele einzelne Brücken deutlich, den Median aber nur mässig.
Damit die Regel für beide Datensätze gleich ist, wird ASTRA in der Sensitivitätsanalyse zusätzlich nur mit dem Baujahr gerechnet (Variante `k1_nur_baujahr`).

Die zweite Vereinfachung lässt sich nicht direkt prüfen.
Das #gls("nbi") enthält mit der Bemessungslast (`DESIGN_LOAD_031`) zwar eine Angabe zur Bemessung, aber kein Jahr @federalhighwayadministrationRecordingCodingGuide1995[S. 16].
Die Codes 1 bis 9 bezeichnen Lastmodelle wie H 15 oder HS 20; die im Datensatz zusätzlich vorkommenden Codes A, B und C sind im Coding Guide von 1995 nicht beschrieben.
// TODO: Bedeutung der Codes A, B, C in einer neueren FHWA-Quelle nachschlagen, nicht raten.
Das Lastmodell HS 20 (Code 5) kommt in allen Altersklassen häufig vor: bei 28 % der Brücken mit K#sub[1] = 9 und bei 25 % der Brücken mit K#sub[1] = 0.5.
Die Bemessungslast trennt deshalb keine Normgenerationen und kann das Normjahr nicht ersetzen.
Einzig Code A tritt fast nur bei neueren Brücken auf: Er betrifft 44 % der Brücken mit K#sub[1] = 0.5, aber nur 2 % der Brücken mit K#sub[1] = 9.
Klassengrenzen nach amerikanischen Normgenerationen, zum Beispiel nach den Ausgaben der AASHTO-Bemessungsnormen, wären fachlich besser begründet.
Sie müssten aber aus einer Quelle zur Geschichte der amerikanischen Normen hergeleitet werden und sind deshalb ein Ansatz für weitere Arbeiten.
// TODO: Quelle zur AASHTO-Normengeschichte, falls die Variante „K_1 für NBI mit anderen Klassengrenzen" (A21) gerechnet wird.

Für den Vergleich ist K#sub[1] wichtig, weil der Faktor zwischen 0.5 und 9 liegt, also um den Faktor 18 schwankt.
Ein Drittel der amerikanischen Brücken (33 %) erhält den höchsten Wert 9, bei ASTRA sind es 21 %.
Ein Teil des Unterschieds zwischen den beiden Datensätzen geht deshalb direkt auf das höhere Alter der amerikanischen Brücken und auf die Schweizer Klassengrenzen zurück.
// TODO: Mit den Ergebnissen aus Kap. 6 verknüpfen (Anteil des Unterschieds, der auf K_1 entfällt).

== Empfehlungen zur Datenharmonisierung

// TODO
