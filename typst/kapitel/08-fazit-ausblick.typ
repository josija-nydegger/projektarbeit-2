#import "../vorlage/bfh.typ": gls

= Fazit und Ausblick <sec:fazit>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen aus Kap. 4 bis 7 bzw. results/ (faktorvergleich, sensitivitaet/kennwerte.csv, plausibilisierung/vergleich.csv,
// regression/astra_abweichungen.csv, laufzeit/laufzeit.csv), Rechenjahr 2026.

== Zusammenfassung der Kernaussagen <sec:kernaussagen>

In dieser Arbeit wurde die jährliche Einsturzwahrscheinlichkeit der 476~122 amerikanischen Strassenbrücken des #gls("nbi") 2024 berechnet und mit jener der 4~336 Schweizer Nationalstrassenbrücken des #gls("astra") verglichen.
Um beide Bestände vergleichbar zu halten, wurden sie mit derselben Methode und demselben Faktorsatz des Referenzprogramms gerechnet.
Die Ergebnisse werden im Folgenden entlang der drei Teilfragen aus @sec:einleitung[Kapitel] zusammengefasst, bevor abschliessend die Hauptfrage beantwortet wird.

*Übertragbarkeit und Datenharmonisierung.*
Die Felder des #gls("nbi") lassen sich für alle wirksamen Korrekturfaktoren auf die Kategorien des Referenzprogramms abbilden, erfordern dafür jedoch mehrere fachliche Annahmen (@sec:mapping).
Zu den wichtigsten zählen die Zustandsumrechnung (A18), die Zuordnung der Brückentypen zu den Gruppen des Referenzprogramms (A23, A26) sowie die Ableitung des Tragsystems aus der Durchlaufwirkung (A28).
Die wichtigste Vereinfachung betrifft den Faktor $K_1$: Weil das #gls("nbi") kein Normjahr enthält, werden die Schweizer Normgenerationen mit dem Baujahr angewendet (A21).
Für die Berechnung wurde der Rechenkern in Python spaltenweise vektorisiert neu aufgebaut.
Bei den ASTRA-Daten reproduziert er die Ergebnisse des Referenzprogramms bis auf 17 Brücken ohne Norm- und Baujahr, bei denen er der dokumentierten Regel folgt (A35, @sec:kuba-referenz).
Die eigentliche Berechnung aller amerikanischen Brücken dauert auf dem verwendeten Rechner rund eine Sekunde.
// Laufzeit: results/laufzeit/laufzeit.csv, NBI-Basisfall map 0.49 s + factors/compute_pc 0.42 s (Messung 29.10.2026, Rechner in laufzeit_meta.json).

*Ländervergleich und Ursachen.*
Im Basisfall liegt die berechnete Einsturzwahrscheinlichkeit der amerikanischen Brücken im Median 1.47-mal so hoch wie jene der Schweizer Nationalstrassenbrücken (1.46·10#super[−4] gegenüber 9.91·10#super[−5] pro Jahr), im Mittelwert 3.14-mal.
Besonders deutlich fällt der Abstand bei den hohen Werten aus, wo 23.3 % der amerikanischen und 11.8 % der Schweizer Brücken Werte ab 10#super[−3] pro Jahr erreichen.
Massgebend sind die statische Bestimmtheit und der Baustoff, weil der amerikanische Bestand weniger Durchlaufträger und sehr viel mehr Stahlbrücken umfasst.
Innerhalb desselben Baustoffs liegen die Mediane beider Länder nahe beieinander.
Der Unterschied entsteht somit vor allem aus der Bestandszusammensetzung, insbesondere aus den alten, statisch bestimmten Stahl- und Holzbrücken im #gls("nbi") (@sec:interpretation).
Der deutlich schlechtere Zustand der amerikanischen Brücken wirkt sich dagegen kaum aus.
Der Grund ist, dass im Zustands- und Alterungsmodell der Altersanteil trotz geringerer Gewichtung (0.3 gegenüber 0.7) meist deutlich grösser ist als der Zustandsanteil.

*Robustheit und Plausibilität.*
In allen Varianten und Kombinationen ist der Anteil der Brücken ab 10#super[−3] pro Jahr im #gls("nbi") höher als bei ASTRA, mit einem Verhältnis von mindestens 1.46 (@sec:sens-zusammenfassung).
Das Verhältnis der Mediane ist dagegen nicht robust: Es reicht in den Einzelvarianten von 1.02 bis 3.50 und kehrt sich in den ungünstigen Kombinationen um.
Den grössten Einfluss üben die Strafwerte für fehlende Angaben, die Klassengrenzen von $K_1$ sowie die Zuordnung der Brückentypen aus.
Weil die Strafwerte fast ausschliesslich ASTRA treffen, wäre der Unterschied zwischen beiden Ländern ohne sie deutlich grösser.
Der Abgleich mit beobachteten amerikanischen Einstürzen zeigt, dass die berechneten Absolutwerte rund 25- bis 36-mal zu hoch liegen (@sec:plausibilisierung).
Dies bestätigt die Einschätzung der Autoren der Methode, dass nur relative Aussagen sinnvoll sind.
Die relativen Unterschiede zwischen den Baustoffen bildet die Methode hingegen in der richtigen Grössenordnung ab.

Damit lässt sich die Hauptfrage wie folgt beantworten: Im amerikanischen Bestand weist ein grösserer Anteil der Brücken hohe Einsturzwahrscheinlichkeiten auf als bei den Schweizer Nationalstrassenbrücken, und diese Aussage ist gegenüber den geprüften Annahmen robust.
Der Einfluss fehlender Korrelationen zwischen den Faktoren ist damit allerdings nicht geprüft (@sec:grenzen-methode).
Der Unterschied geht vor allem auf die Zusammensetzung der Bestände zurück und kaum auf Unterschiede zwischen Brücken desselben Baustoffs.
Wie gross der Unterschied im Einzelnen ausfällt, hängt stark von den Angleichungsannahmen und von der Vollständigkeit der Daten ab.
Die Ergebnisse beschreiben somit, wie sich bekannte Risikomerkmale auf beide Bestände verteilen, stellen aber kein unmittelbares Mass für die tatsächliche Sicherheit der Brücken dar.
Methodisch zeigt die Arbeit zudem, dass sich das Verfahren der Korrekturfaktoren mit vertretbarem Aufwand auf einen sehr grossen, anders aufgebauten Brückenbestand übertragen lässt.

== Ausblick <sec:ausblick>

Aus den Grenzen dieser Arbeit (@sec:grenzen) ergeben sich mehrere Ansätze für weiterführende Untersuchungen.

*Weiterentwicklung der Methode.*
Bisher werden die Korrekturfaktoren multipliziert, als wären sie voneinander unabhängig, obwohl gerade bei alten, statisch bestimmten Stahl- und Holzbrücken mehrere ungünstige Merkmale zusammentreffen.
Korrelationen zwischen den Faktoren zu berücksichtigen, wie Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 vorschlagen, würde realistischere Absolutwerte liefern und den Länderunterschied vermutlich verkleinern @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Zu prüfen wäre zudem die Gewichtung von Zustand und Alter im Grundwert $P_"f" dot K_4$, weil der Zustand in der bisherigen Form kaum Einfluss hat.
Ein wesentlicher nächster Schritt wäre, die Methode so anzupassen, dass die berechneten Ergebnisse mit den beobachteten Einsturzhäufigkeiten übereinstimmen (D. Proske, persönliche Mitteilung, 07.12.2026).
Wie gross diese Anpassung ausfallen müsste, deutet die Plausibilisierung an: Die berechneten Mittelwerte liegen für die amerikanischen Brücken rund 25- bis 36-mal und für die ASTRA-Brücken rund 30- bis 46-mal über den beobachteten Häufigkeiten (@sec:plausibilisierung).
Eine solche Kalibrierung setzt allerdings voraus, dass die Einstürze vollständig erfasst sind, da die beobachteten Häufigkeiten wegen der Untererfassung eher zu tief liegen.
Innerhalb des #gls("nbi") liessen sich zudem die Angaben zur Kolkgefährdung (Item 113) und zu bruchkritischen Bauteilen (Item 92A) nutzen, um $K_6$ und $K_3$ zu verfeinern (@sec:nbi-kolk).

*Normgenerationen für die USA.*
Die Übernahme der Schweizer Normgenerationen für $K_1$ bleibt die wichtigste Vereinfachung dieser Arbeit (@sec:k1-diskussion).
Klassengrenzen entlang amerikanischer Bemessungsnormen, etwa der #gls("aashto")-Ausgaben, würden den Faktor für die amerikanischen Brücken fachlich besser begründen, setzten jedoch eine Quelle zur Geschichte dieser Normen voraus.

*Bessere Datengrundlage und Kontrollrechnung.*
Die Empfehlungen zur Datenharmonisierung (@sec:empfehlungen) zielen vor allem auf die fehlenden Angaben bei ASTRA sowie das fehlende Normjahr im #gls("nbi") ab.
Mit vollständigeren Daten liesse sich der Einfluss der Strafwerte vermeiden.
Offen ist zudem, wie sich die unterschiedliche Abgrenzung der Bestände auswirkt: Nationalstrassenbrücken sind meist in besserem Zustand als kommunale Brücken, das #gls("nbi") schliesst aber kleine Brücken unter 6.1 m aus (@sec:grenzen).
Ebenso wäre zu prüfen, ob die Vorschriften zur Ermittlung der Zustandsklassen in beiden Ländern dieselben Parameter und Wichtungen verwenden.
Als zusätzliche Prüfung der Zuordnung bietet sich eine Kontrollrechnung in umgekehrter Richtung an, bei der die Schweizer Daten in die Beschreibung des #gls("nbi") überführt werden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156–157].

*Vertiefte Auswertungen.*
Aus Zeitgründen offen blieben Auswertungen nach Teilbeständen, etwa nach Eigentümer, Klimazone oder mit einer an die Schweiz angeglichenen Altersverteilung.
Für die Bundesstaaten zeigt eine erste Übersicht im Anhang deutliche regionale Unterschiede (@sec:bundesstaaten), deren Ursachen aber nicht vertieft untersucht wurden.
Auch Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 empfehlen solche Teilauswahlen, um Unterschiede in Klima, Alter und Brückentypen auszugleichen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156].
In der Sensitivitätsanalyse wurde abgesehen von zwei Kombinationen (@sec:sens-kombinationen) jeweils nur eine Annahme verändert.
Mit einer Hauptkomponentenanalyse (Principal component analysis) liesse sich untersuchen, welche Parameter die Streuung der Einsturzwahrscheinlichkeit gemeinsam bestimmen, um anschliessend gezielt zwei Varianten oder Parameter miteinander verknüpft zu prüfen (D. Proske, persönliche Mitteilung, 08.12.2026).
Über die Koordinaten des #gls("nbi") liessen sich zudem räumliche Auswertungen wie regionale Karten der Einsturzwahrscheinlichkeit erstellen.
Mit den Koordinaten liesse sich auch eine Variante mit dem Erdbebenfaktor $K_13$ rechnen, der in dieser Arbeit für beide Länder auf 1 gesetzt ist (A10).

*Risiko und weitere Länder.*
Da sich diese Arbeit auf die Einsturzwahrscheinlichkeit beschränkt, müssten für eine Risikobetrachtung zusätzlich die Folgen eines Einsturzes über Verkehrsmengen, Umleitungen und Schadenskosten erfasst werden.
Schliesslich liesse sich der Vergleich auf weitere Länder ausdehnen, naheliegend zunächst auf deutsche Strassenbrücken gemäss Themeneingabe (A14), denkbar aber auch auf Österreich oder Japan.
Die hier erstellten Zuordnungstabellen und die Python-Pipeline können dafür direkt als Ausgangspunkt dienen.
