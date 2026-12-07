#import "../vorlage/bfh.typ": gls

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen aus Kap. 5 bis 8 bzw. results/ (faktorvergleich, sensitivitaet/kennwerte.csv, plausibilisierung/vergleich.csv), Rechenjahr 2026.

Die jährliche Einsturzwahrscheinlichkeit von Brücken lässt sich mithilfe empirischer Korrekturfaktoren aus Merkmalen abschätzen, die in den Bestandsdatenbanken der Betreiber vorliegen.
Für die Schweizer Nationalstrassenbrücken wurde dieses Verfahren unter Verwendung der Datenbank #gls("kuba") umgesetzt.
In dieser Arbeit wird die Methodik auf die amerikanische Brückendatenbank #gls("nbi") 2024 übertragen, um die 476~122 amerikanischen Strassenbrücken (ohne Durchlässe) mit den 4~336 Schweizer Nationalstrassenbrücken des #gls("astra") zu vergleichen.

Für einen direkten Vergleich werden beide Bestände mit demselben Faktorsatz über eine neu entwickelte Python-Pipeline berechnet.
Dafür werden die Merkmale des #gls("nbi") den Kategorien des Schweizer Verfahrens zugeordnet.
In Fällen, in denen dies nicht eindeutig möglich ist, werden die Annahmen dokumentiert.
Die wichtigste Vereinfachung betrifft den Faktor für menschliche Fehler: Weil das #gls("nbi") kein Normjahr enthält, werden die Schweizer Normgenerationen auf das Baujahr angewendet.
Für die ASTRA-Daten liefert der neue Rechenkern dieselben Ergebnisse wie das bisherige Berechnungsprogramm (#gls("referenzprogramm")), abgesehen von 17 Brücken ohne Norm- und Baujahr.
Eine Sensitivitätsanalyse mit 14 Einzelvarianten und zwei ungünstigen Kombinationen prüft die Annahmen, und ein Abgleich mit beobachteten amerikanischen Einstürzen dient der groben Plausibilisierung.

Im Basisfall liegt die Einsturzwahrscheinlichkeit der amerikanischen Strassenbrücken im Median 1.47-mal so hoch wie jene der Schweizer Nationalstrassenbrücken (1.46·10#super[−4] gegenüber 9.91·10#super[−5] pro Jahr).
Besonders ausgeprägt ist der Abstand im Bereich hoher Einsturzwahrscheinlichkeiten ab 10#super[−3] pro Jahr, in dem 23.3 % der amerikanischen gegenüber 11.8 % der Schweizer Brücken liegen.
Diese Differenz entsteht vor allem aus der Zusammensetzung des Brückenbestandes, insbesondere aus den alten, statisch bestimmten Stahl- und Holzbrücken im #gls("nbi").
Brücken desselben Baustoffs liegen in beiden Ländern dagegen nahe beieinander.

Neben dem Basisfall wurden im Rahmen der Sensitivitätsanalyse auch verschiedene Varianten berechnet.
Dass im #gls("nbi") ein höherer Anteil der Brücken Einsturzwahrscheinlichkeiten ab 10#super[−3] pro Jahr aufweist, bleibt gegenüber allen geprüften Annahmen der Sensitivitätsanalyse robust.
Der Einfluss fehlender Korrelationen zwischen den Faktoren wurde damit allerdings nicht geprüft.
Das Verhältnis der Mediane hängt dagegen stark von den Annahmen ab, insbesondere von den Klassengrenzen für menschliche Fehler und den Strafwerten für fehlende Angaben, die fast nur ASTRA betreffen.
Der Abgleich mit beobachteten Einstürzen bestätigt, dass die berechneten Absolutwerte deutlich überhöht sind.
Die Arbeit zeigt, dass sich das Verfahren auf einen sehr grossen, anders aufgebauten Bestand übertragen lässt, und formuliert abschliessend Empfehlungen zur besseren Abstimmung der Brückendatenbanken.
// TODO: Prüfen, ob die Vorlage zusätzlich ein englisches Abstract oder eine Längenvorgabe verlangt.
