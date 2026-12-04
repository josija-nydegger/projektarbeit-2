#import "../vorlage/bfh.typ": gls

= Fazit und Ausblick <sec:fazit>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen aus Kap. 4 bis 7 bzw. results/ (faktorvergleich, sensitivitaet/kennwerte.csv, plausibilisierung/vergleich.csv,
// regression/astra_abweichungen.csv, laufzeit/laufzeit.csv), Rechenjahr 2026.

== Zusammenfassung der Kernaussagen <sec:kernaussagen>

In dieser Arbeit wurde die jährliche Einsturzwahrscheinlichkeit der 476~122 amerikanischen Strassenbrücken des #gls("nbi") 2024 berechnet und mit jener der 4~336 Schweizer Nationalstrassenbrücken des #gls("astra") verglichen.
Beide Bestände wurden mit derselben Methode und demselben Faktorsatz nach #gls("kuba") gerechnet.
Die Ergebnisse beantworten die drei Forschungsfragen aus @sec:einleitung[Kapitel] wie folgt.

*Übertragbarkeit und Datenharmonisierung.*
Die Felder des #gls("nbi") lassen sich für alle wirksamen Korrekturfaktoren auf die Kategorien von #gls("kuba") abbilden (@sec:mapping).
Dafür sind aber mehrere fachliche Annahmen nötig.
Die wichtigsten sind die Umrechnung der amerikanischen Zustandsnoten in Schweizer Zustandsklassen (A18), die Zuordnung der amerikanischen Brückentypen zu den KUBA-Gruppen (A23, A26), die Ableitung des Tragsystems aus der Angabe zur Durchlaufwirkung (A28) und vor allem K#sub[1]: Weil das #gls("nbi") kein Normjahr enthält, gelten die Schweizer Normgenerationen mit dem Baujahr (A21).
Der Rechenkern wurde in Python vektorisiert neu aufgebaut.
Für die ASTRA-Daten liefert er dieselben Faktoren und Einsturzwahrscheinlichkeiten wie #gls("kuba"), mit Ausnahme von 17 Brücken, bei denen der KUBA-Code wegen eines Programmfehlers einen zu günstigen Wert verwendet (A35, @sec:kuba-referenz).
Die eigentliche Berechnung aller amerikanischen Brücken dauert auf dem verwendeten Rechner rund eine Sekunde.
// Laufzeit: results/laufzeit/laufzeit.csv, NBI-Basisfall map 0.49 s + factors/compute_pc 0.42 s (Messung 29.10.2026, Rechner in laufzeit_meta.json).

*Ländervergleich und Ursachen.*
Im Basisfall ist die berechnete Einsturzwahrscheinlichkeit der amerikanischen Brücken im Median 1.47-mal so hoch wie jene der Schweizer Brücken (1.46·10#super[−4] gegenüber 9.91·10#super[−5] pro Jahr), im Mittelwert 3.1-mal.
Der Unterschied zeigt sich vor allem bei den hohen Werten: 23.3 % der amerikanischen und 11.8 % der Schweizer Brücken haben eine Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr.
Massgebend sind die statische Bestimmtheit und der Baustoff, weil der amerikanische Bestand weniger Durchlaufträger und sehr viel mehr Stahlbrücken enthält.
Innerhalb desselben Baustoffs liegen die beiden Länder nahe beieinander.
Der Unterschied entsteht damit vor allem aus der Zusammensetzung der Bestände, insbesondere aus den alten, statisch bestimmten Stahl- und Holzbrücken im #gls("nbi") (@sec:interpretation).
Der deutlich schlechtere Zustand der amerikanischen Brücken wirkt sich dagegen kaum aus, weil das Alter im Zustands- und Alterungsmodell stärker gewichtet ist als der Zustand.

*Robustheit und Plausibilität.*
Dass im #gls("nbi") mehr Brücken eine hohe Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr haben, gilt in allen Varianten der Sensitivitätsanalyse, mit einem Verhältnis von mindestens 1.46 (@sec:sens-zusammenfassung).
Das Verhältnis der Mediane ist dagegen nicht robust: Es liegt in den einzelnen Varianten zwischen 1.02 und 3.50 und kehrt sich in den ungünstigen Kombinationen um.
Die grössten Einflüsse haben die Strafwerte für fehlende Angaben, die Klassengrenzen von K#sub[1] und die Zuordnung der Brückentypen.
Die Strafwerte treffen fast nur ASTRA; ohne sie wäre der Unterschied zwischen den Ländern deutlich grösser.
Der Vergleich mit beobachteten Einstürzen in den USA zeigt, dass die berechneten Werte absolut rund 25- bis 36-mal zu hoch sind (@sec:plausibilisierung).
Das bestätigt die Einschätzung der Autoren der Methode, dass nur relative Aussagen sinnvoll sind.
Die Unterschiede zwischen den Baustoffen gibt die Methode dagegen in der richtigen Grössenordnung wieder.

Insgesamt lässt sich das Verfahren von #gls("kuba") mit vertretbarem Aufwand auf einen sehr grossen, anders aufgebauten Brückenbestand übertragen.
Die Aussage, dass die amerikanischen Brücken mehr hohe Einsturzwahrscheinlichkeiten aufweisen als die Schweizer Nationalstrassenbrücken, ist robust.
Wie gross der Unterschied genau ist, hängt aber stark von den Annahmen zur Angleichung und von der Vollständigkeit der Daten ab.
Die Ergebnisse beschreiben, wie sich bekannte Risikomerkmale auf die beiden Bestände verteilen; sie sind kein unmittelbares Mass für die tatsächliche Sicherheit der Brücken.

== Ausblick <sec:ausblick>

Aus den Grenzen dieser Arbeit (@sec:grenzen) ergeben sich mehrere Ansätze für weiterführende Arbeiten.

*Weiterentwicklung der Methode.*
Die Korrekturfaktoren werden heute multipliziert, als wären sie voneinander unabhängig.
Gerade bei alten, statisch bestimmten Stahl- und Holzbrücken treffen aber mehrere ungünstige Faktoren zusammen.
Eine Berücksichtigung der Korrelationen zwischen den Faktoren, wie sie #cite(<proskeVergleichEinsturzwahrscheinlichkeitBruecken2026>, form: "prose") vorschlagen, würde realistischere Absolutwerte liefern und den Unterschied zwischen den Ländern vermutlich verkleinern @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Zu prüfen wäre zudem die Gewichtung von Zustand und Alter im Grundwert P#sub[f]·K#sub[4], weil der Zustand in der heutigen Form kaum Einfluss hat.

*Normgenerationen für die USA.*
Die Übernahme der Schweizer Normgenerationen für K#sub[1] ist die wichtigste Vereinfachung dieser Arbeit (@sec:k1-diskussion).
Klassengrenzen nach den Ausgaben der amerikanischen Bemessungsnormen, zum Beispiel der AASHTO, würden den Faktor für die amerikanischen Brücken fachlich besser begründen.
Dafür ist eine Quelle zur Geschichte dieser Normen nötig.

*Bessere Datengrundlage und Kontrollrechnung.*
Die Empfehlungen zur Datenharmonisierung (@sec:empfehlungen) betreffen vor allem die fehlenden Angaben bei ASTRA und das fehlende Normjahr im #gls("nbi").
Mit vollständigeren Daten liesse sich der Einfluss der Strafwerte vermeiden.
Als Prüfung der Zuordnung bietet sich zudem eine Kontrollrechnung in die umgekehrte Richtung an, bei der die Schweizer Daten in die Beschreibung des #gls("nbi") überführt werden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156–157].

*Vertiefte Auswertungen.*
Aus Zeitgründen nicht durchgeführt wurden Auswertungen nach Teilbeständen, zum Beispiel nach Bundesstaat oder Eigentümer der amerikanischen Brücken, nach Klimazonen oder mit einer an die Schweiz angeglichenen Altersverteilung.
#cite(<proskeVergleichEinsturzwahrscheinlichkeitBruecken2026>, form: "prose") schlagen solche Unterauswahlen ebenfalls vor, um Unterschiede in Klima, Alter und Brückentypen auszugleichen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156].
Mit den Koordinaten des #gls("nbi") wären auch räumliche Auswertungen möglich, etwa Karten der Einsturzwahrscheinlichkeit nach Region oder eine Variante mit dem Erdbebenfaktor K#sub[13], der in dieser Arbeit für beide Länder auf 1 gesetzt ist (A10).

*Risiko und weitere Länder.*
Diese Arbeit beschränkt sich auf die Einsturzwahrscheinlichkeit.
Für eine Risikobetrachtung müssten zusätzlich die Folgen eines Einsturzes erfasst werden, zum Beispiel über Verkehrsmengen, Umleitungen und Schadenskosten.
Schliesslich liesse sich der Vergleich auf weitere Länder ausdehnen.
Naheliegend ist der in der Themeneingabe vorgesehene Vergleich mit deutschen Strassenbrücken (A14), denkbar sind auch Österreich oder Japan.
Die in dieser Arbeit erstellten Zuordnungstabellen und die Pipeline lassen sich dafür als Ausgangspunkt verwenden.
// TODO: Prüfen, ob Bundesstaaten als Unterauswahl doch noch ausgewertet werden (Kap. 5, @sec:unterauswahlen); sonst so lassen.
