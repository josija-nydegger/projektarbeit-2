#import "../vorlage/bfh.typ": gls

= Diskussion

== Interpretation der Unterschiede

// TODO

== Plausibilisierung mit beobachteten Einstürzen

// TODO: z. B. Taricska (2014) @taricskaCivilEngineeringGraduate

== Grenzen der Methode und der Daten

// TODO: u. a. K6 bei ASTRA meist Default (A05).
// TODO: KUBA-Referenz: K1 = 0.5 bei fehlendem Norm- und Baujahr im KUBA-Code (A35), Abhängigkeit von Paketversionen (Koordinaten, A11).

=== Menschliche Fehler mit Schweizer Normgenerationen (K#sub[1])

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
