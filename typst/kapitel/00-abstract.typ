#import "../vorlage/bfh.typ": gls

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen aus Kap. 5 bis 8 bzw. results/ (faktorvergleich, sensitivitaet/kennwerte.csv, plausibilisierung/vergleich.csv), Rechenjahr 2026.

Die Einsturzwahrscheinlichkeit von Brücken lässt sich mit dem Verfahren der Korrekturfaktoren aus Merkmalen abschätzen, die in den Datenbanken der Betreiber erfasst sind.
Für die Schweizer Nationalstrassenbrücken ist das Verfahren im Programm #gls("kuba") umgesetzt.
In dieser Arbeit wird es auf die amerikanischen Strassenbrücken des #gls("nbi") 2024 übertragen, und die jährliche Einsturzwahrscheinlichkeit der 476~122 amerikanischen Brücken wird mit jener der 4~336 Schweizer Nationalstrassenbrücken des #gls("astra") verglichen.

Beide Bestände werden mit demselben Faktorsatz gerechnet.
Dafür werden die Merkmale des #gls("nbi") den Kategorien von #gls("kuba") zugeordnet; wo das nicht eindeutig möglich ist, werden die Annahmen dokumentiert.
Die wichtigste Vereinfachung betrifft den Faktor für menschliche Fehler: Weil das #gls("nbi") kein Normjahr enthält, gelten die Schweizer Normgenerationen mit dem Baujahr.
Der Rechenkern wird in Python vektorisiert neu aufgebaut und liefert für die ASTRA-Daten bis auf einen dokumentierten Programmfehler in #gls("kuba") dieselben Ergebnisse.
Eine Sensitivitätsanalyse mit 14 Varianten und zwei ungünstigen Kombinationen prüft die Annahmen, und die berechneten Werte werden mit beobachteten Einstürzen in den USA verglichen.

Im Basisfall ist die Einsturzwahrscheinlichkeit der amerikanischen Brücken im Median 1.47-mal so hoch wie jene der Schweizer Nationalstrassenbrücken (1.46·10#super[−4] gegenüber 9.91·10#super[−5] pro Jahr).
Der Unterschied liegt vor allem bei den hohen Werten: 23.3 % der amerikanischen und 11.8 % der Schweizer Brücken haben eine Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr.
Er entsteht vor allem aus der Zusammensetzung der Bestände, insbesondere aus den alten, statisch bestimmten Stahl- und Holzbrücken im #gls("nbi").
Brücken aus demselben Baustoff liegen in beiden Ländern nahe beieinander.

Der höhere Anteil hoher Einsturzwahrscheinlichkeiten im #gls("nbi") bleibt in allen Varianten und Kombinationen erhalten.
Das Verhältnis der Mediane hängt dagegen stark von den Annahmen ab, vor allem von den ungünstigsten Werten für fehlende Angaben, die fast nur die Schweizer Daten betreffen, und von den Klassengrenzen der Normgenerationen.
Der Vergleich mit beobachteten Einstürzen bestätigt, dass die berechneten Werte absolut deutlich überhöht sind und nur relativ interpretiert werden dürfen.
Die Arbeit zeigt, dass sich das Verfahren auf einen sehr grossen, anders aufgebauten Bestand übertragen lässt, und gibt Empfehlungen für eine bessere Abstimmung der Brückendatenbanken.
// TODO: Prüfen, ob die Vorlage zusätzlich ein englisches Abstract oder eine Längenvorgabe verlangt.
