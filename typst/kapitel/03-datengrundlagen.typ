#import "../vorlage/bfh.typ": gls

// Zahlen stammen aus `notebooks/nbi_rohdaten_sichtung.py`, `notebooks/astra_rohdaten_sichtung.py`,
// der Ausgabe von `python -m src.prepare_nbi` und `python -m src.prepare_astra`
// sowie aus `results/datensichtung/` (`python -m src.datensichtung`).

= Datengrundlagen <sec:datengrundlagen>

Dieses Kapitel beschreibt die beiden Datenbanken, aus denen die Brücken stammen.
Zuerst wird der Auszug der Schweizer Nationalstrassenbrücken aus der Datenbank #gls("kuba") vorgestellt, danach das amerikanische #gls("nbi") mit seinem Umfang und seiner Codierung.
Am Schluss werden beide Bestände anhand der Merkmale gegenübergestellt, die in die Korrekturfaktoren und den Grundwert eingehen, und es wird gezeigt, wo Angaben fehlen (@sec:datensichtung).
Wie die Daten für die Berechnung aufbereitet und zugeordnet werden, folgt in @sec:methodik[Kapitel].

== Datenbank KUBA des ASTRA

Die Schweizer Nationalstrassenbrücken stammen aus #gls("kuba") (Kunstbauten und Tunnel), der Datenbank des #gls("astra")#footnote[#link("https://www.astra.admin.ch/de/kuba-kunstbauten-und-tunnel")].
Der Betreuer stellte einen Auszug als Excel-Datei zur Verfügung, mit dem auch das Referenzprogramm rechnet @proskeASTRABericht.
Die Daten wurden 2024 abgefragt; wann die einzelnen Angaben erfasst wurden, ist nicht bekannt.
Der Auszug umfasst die Brücken der Nationalstrassen, also nur einen Teil der Schweizer Strassenbrücken.
Stützbauwerke sind ebenfalls in der Datenbank KUBA erfasst, werden in dieser Arbeit aber nicht einbezogen (A34).
@tab:astra-rohdaten fasst die verwendeten Teile der Datei zusammen.

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Eigenschaft], [Wert]),
    [Datei], [`Bauwerksdaten aus KUBA.xlsx`],
    [Abfrage], [2024],
    [Grösse], [4.5 MB],
    [Blatt «Alle Brücken mit Zusatzinfos»], [4~336 Brücken mit 26 Spalten],
    [Blatt «Alle Bauwerke mit Zusatzinfo»], [2~250 Bauwerke mit 91 Spalten, darunter die Funktion («Überquert …»)],
    [Brückentypen], [17 Typen, kein Typ «Durchlass»],
    [Brücken ohne Koordinaten], [8],
  ),
  caption: [Verwendete Teile der ASTRA-Datei],
) <tab:astra-rohdaten>

Die Datei enthält weitere Blätter, etwa zu Erdbebenüberprüfungen und Erhaltungsmassnahmen.
Sie werden in dieser Arbeit nicht verwendet, weil $K_13 = 1$ gesetzt wird (A10) und nur das Baujahr in das Alter eingeht (A16).

Für die Faktoren sind nicht alle Angaben vollständig.
Am häufigsten fehlt die Angabe, was die Brücke überquert: Nur 897 Brücken (21 %) haben im zweiten Blatt einen Eintrag «Überquert …» (A05).
Bei 459 Brücken (10.6 %) fehlt der Baustoff, bei 442 (10.2 %) die Belastungsnorm und bei 201 (4.6 %) eine gültige Zustandsklasse.
Wie diese Lücken behandelt werden, beschreibt @sec:datensichtung.

== National Bridge Inventory <sec:nbi-datensatz>

Verwendet wird das #gls("nbi") 2024 mit allen Bundesstaaten, dem District of Columbia und den Territorien Puerto Rico, Guam und Virgin Islands (A13).
Die #gls("fhwa") stellt die Daten als Textdatei bereit, die Bedeutung der Felder ist im Coding Guide beschrieben @federalhighwayadministrationRecordingCodingGuide1995.
@tab:nbi-rohdaten fasst die Eigenschaften der Datei zusammen.

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Eigenschaft], [Wert]),
    [Datei], [`2024AllRecordsDelimitedAllStates.txt`],
    [Grösse], [289 MB],
    [Trennzeichen], [Komma; Textfelder in einfachen Anführungszeichen],
    [Zeichenkodierung], [UTF-8; 41 Zeilen mit Sonderzeichen in Ortsbeschreibungen],
    [Spalten], [123],
    [Datenzeilen], [739~897],
    [State Codes], [54 (50 Bundesstaaten, District of Columbia, 3 Territorien)],
  ),
  caption: [Eigenschaften der NBI-Rohdatei],
) <tab:nbi-rohdaten>

Eine Datenzeile entspricht nicht immer einer Brücke.
Das Feld `RECORD_TYPE_005A` unterscheidet die Brücke selbst (Record Type 1) von Zeilen, die einen unter der Brücke verlaufenden Verkehrsweg beschreiben (Record Types 2 und A bis Z) @federalhighwayadministrationRecordingCodingGuide1995.
Ohne Filter würden Brücken mit mehreren unterführten Verkehrswegen mehrfach gezählt.

Das #gls("nbi") dient den US-Bundesstaaten und Bundesbehörden zur Erfüllung der Meldepflichten gemäss den National Bridge Inspection Standards (#gls("nbis"), 23 CFR 650.3) @federalhighwayadministrationRecordingCodingGuide1995[S. vi, viii].
Als Brücke gilt darin jedes Verkehrsbauwerk mit einer lichten Öffnung von mehr als 20 ft (6.1 m) entlang der Strassenachse, einschliesslich mehrzelliger Rahmendurchlässe und eng liegender Rohrgruppen @federalhighwayadministrationRecordingCodingGuide1995[S. viii, 73].
Das Feld `BRIDGE_LEN_IND_112` gibt an, ob ein Bauwerk diese Mindestlänge erfüllt (`Y` oder `N`) @federalhighwayadministrationRecordingCodingGuide1995[S. 73].
Im Datensatz 2024 erfüllen fast alle Bauwerke das Kriterium: Von den 623~904 Datensätzen mit Record Type 1 sind 623~713 mit `Y`, 163 mit `N` und 28 ohne Angabe erfasst; im Basisfall ohne Durchlässe (476~122 Brücken) sind es 71 mit `N` und 28 ohne Angabe.
Diese 99 Bauwerke bleiben wie alle übrigen Datensätze mit Record Type 1 im Basisfall (A43).
Anders als der ASTRA-Auszug beschränkt sich das #gls("nbi") nicht auf ein einzelnes übergeordnetes Netz, sondern umfasst öffentliche Strassenbrücken aller Verwaltungsebenen.
Zudem kennt der ASTRA-Auszug keine Mindestlänge: 362 der 4~057 ASTRA-Brücken mit Längenangabe sind höchstens 6.1 m lang und wären damit im #gls("nbi") in der Regel nicht als Brücke erfasst.
Dieser Vergleich ist nur ungefähr, weil das #gls("nbi") die Öffnung zwischen den Widerlagern misst, die ASTRA-Daten dagegen die Länge des Bauwerks.

Der Coding Guide legt für alle nummerierten Datenfelder (Items) feste Codes, Wertebereiche und metrische Einheiten fest; einzelne Behörden können intern eigene Schemata führen, müssen ihre Daten für die Meldung an die #gls("fhwa") aber in dieses Format übersetzen @federalhighwayadministrationRecordingCodingGuide1995[S. vi–vii].
Für die Berechnung der Einsturzwahrscheinlichkeit sind vor allem die codierten Angaben zu Baustoff und Durchlaufwirkung (`STRUCTURE_KIND_043A`), Brückentyp (`STRUCTURE_TYPE_043B`), überquertem Hindernis (`SERVICE_UND_042B`), die getrennt bewerteten Bauteil-Zustandsnoten von 0 bis 9 (`DECK_COND_058`, `SUPERSTRUCTURE_COND_059`, `SUBSTRUCTURE_COND_060`, `CULVERT_COND_062`) und die Längenangaben (`MAX_SPAN_LEN_MT_048`, `STRUCTURE_LEN_MT_049`) massgebend.
Die tiefste der Zustandsnoten liegt in der Datei der #gls("fhwa") zusätzlich als abgeleitetes Feld `LOWEST_RATING` vor; dieses Feld ist kein Item des Coding Guide.
Die Auswahl der 23 verwendeten Spalten und die Bereinigung der Rohdatei beschreibt @sec:aufbereitung, die Zuordnung der Codes zu den Kategorien des Referenzprogramms @sec:mapping.

== Gegenüberstellung der Bestände <sec:datensichtung>

Im Folgenden werden die 476~122 Brücken des #gls("nbi") ohne Durchlässe (A12) den 4~336 Brücken des #gls("astra") gegenübergestellt.
Mit «Schweizer Brücken» oder «ASTRA-Brücken» sind in dieser Arbeit stets diese Nationalstrassenbrücken gemeint, nicht der gesamte Schweizer Brückenbestand.
Weil der amerikanische Bestand rund hundertmal grösser ist, zeigen alle Abbildungen den prozentualen Anteil der Brücken im jeweiligen Datensatz.
Baustoff, Brückentyp, Überführung und Tragsystem sind bereits den Gruppen des Referenzprogramms im Basisfall zugeordnet (@sec:mapping), und die NBI-Zustandsnoten sind in ASTRA-Zustandsklassen umgerechnet (A18).
Die Auswertung erstellt das Skript `src/datensichtung.py`, das zu jeder Abbildung auch eine Tabelle mit den Anzahlen speichert.

=== Baujahr

Über das Alter bestimmt das Baujahr den Altersanteil $H_2$ des Grundwerts und im #gls("nbi") mangels Normjahr auch $K_1$, bei dem alle Brücken vor 1967 den höchsten Faktor erhalten (A21).
@fig:baujahr zeigt die Verteilung des Baujahrs nach Jahrzehnten.

#figure(
  image("../bilder/datensichtung/baujahr.svg", width: 100%),
  caption: [Baujahr nach Jahrzehnt, NBI und ASTRA],
) <fig:baujahr>

Der Median des Baujahrs liegt mit 1978 im #gls("nbi") und 1975 bei ASTRA nahe beieinander, doch unterscheiden sich die Verteilungen deutlich.
Die ASTRA-Brücken entstanden zu 78 % zwischen 1960 und 1989, was dem Bau des Nationalstrassennetzes entspricht.
Im #gls("nbi") verteilt sich der Bestand wesentlich breiter, mit 22 % der Brücken vor 1960 und 37 % ab 1990.

=== Baustoff

Der Baustoff geht über den Faktor $K_9$ ein, bei dem Stahl deutlich ungünstiger bewertet wird als Beton.
@fig:baustoff zeigt die Anteile der Baustoffgruppen in beiden Datensätzen.

#figure(
  image("../bilder/datensichtung/baustoff.svg", width: 100%),
  caption: [Baustoff nach Gruppen des Referenzprogramms ($K_9$), NBI und ASTRA],
) <fig:baustoff>

Bei ASTRA bestehen 86 % der Brücken aus Beton und nur 0.6 % aus Stahl, im #gls("nbi") dagegen 64 % aus Beton und ein Drittel aus Stahl.
Dieser Unterschied wirkt sich stark auf den Vergleich aus.
Die Frage, welcher Faktor für Stahl gilt (@sec:mapping-k9), betrifft deshalb fast nur den amerikanischen Bestand.
Weil das #gls("nbi") keine Kategorie für Verbundbrücken kennt, werden die 140~450 amerikanischen Stahlbrücken mit Trägern als Stahl gerechnet, obwohl ein Teil davon vermutlich als Verbundträger wirkt (A33).
Auf Schweizer Seite fehlt bei 10.6 % der ASTRA-Brücken der Baustoff, weshalb diese Brücken den ungünstigsten Wert erhalten (A08).

=== Brückentyp

Der Brückentyp beeinflusst zwei Faktoren: Balkenbrücken werden bei $K_8$ ungünstiger bewertet als Rahmen und Platten, und nur für Balken sowie Plattenbalken gilt zusätzlich $K_3$.
@fig:brueckentyp zeigt die Verteilung der Brückentypen im Basisfall.

#figure(
  image("../bilder/datensichtung/brueckentyp.svg", width: 100%),
  caption: [Brückentyp nach Gruppen des Referenzprogramms ($K_8$, Basisfall), NBI und ASTRA],
) <fig:brueckentyp>

Im #gls("nbi") sind 70 % der Brücken Balkenbrücken gegenüber 44 % bei ASTRA.
Hinzu kommen im #gls("nbi") 7 % Plattenbalken (Tee Beams), die bei ASTRA nicht als eigener Typ erfasst sind (A32).
Plattenbrücken sind im #gls("nbi") mit 17 % rund doppelt so häufig wie bei ASTRA, Rahmenbrücken mit 1.3 % gegenüber 39 % bei ASTRA dagegen selten.
Nach Auskunft des Betreuers ist der geringe Rahmenanteil ein echter Unterschied im Bestand, da in den USA deutlich weniger Rahmenbrücken gebaut werden (D. Proske, persönliche Mitteilung, 28.10.2026).
Zusätzlich sind Rahmendurchlässe im #gls("nbi") als Durchlass codiert und damit ausgeschlossen (A12).

=== Spannweite

Die Spannweite geht über den Faktor $K_7$ mit den Klassengrenzen 6, 12 und 18 m ein.
@fig:spannweite zeigt ihre Verteilung in beiden Datensätzen.

#figure(
  image("../bilder/datensichtung/spannweite.svg", width: 100%),
  caption: [Spannweite für $K_7$ mit den Klassengrenzen 6, 12 und 18 m, NBI und ASTRA],
) <fig:spannweite>

Die ASTRA-Brücken weisen im Mittel grössere Spannweiten auf, mit einem Median von 20.5 m gegenüber 15.2 m im #gls("nbi").
Entsprechend liegen 55 % der ASTRA-Brücken in der obersten Spannweitenklasse von $K_7$ ab 18 m, gegenüber 41 % der amerikanischen Brücken.
Auf die Einsturzwahrscheinlichkeit wirkt sich dieser Unterschied allerdings kaum aus, weil $K_7$ insgesamt nur zwischen 0.71 und 0.85 liegt.
Bei 430 NBI-Brücken ist die grösste Spannweite mit 0 erfasst; für sie wird die Gesamtlänge verwendet (A30).
Bei 51 ASTRA-Brücken fehlen alle Längenangaben, weshalb das Referenzprogramm ersatzweise 25 m ansetzt (A06).

// TODO: Klassenverteilung (bilder/datensichtung/spannweite_klassen.svg) nur bei Bedarf zusätzlich zeigen.

=== Zustand

Die Zustandsklasse geht über $H_1$ in den Grundwert ein; die NBI-Noten werden dafür nach A18 in ASTRA-Zustandsklassen umgerechnet.
@fig:zustand zeigt die Verteilung der Zustandsklassen.

#figure(
  image("../bilder/datensichtung/zustand.svg", width: 100%),
  caption: [Zustandsklasse, NBI-Noten nach A18 umgerechnet, NBI und ASTRA],
) <fig:zustand>

Nach der Umrechnung der NBI-Noten ist der Zustand der amerikanischen Brücken deutlich schlechter: 29 % liegen in den Klassen 3 bis 5, gegenüber nur 8 % bei ASTRA.
Allein die NBI-Note 5 («fair») führt 21 % der amerikanischen Brücken in Klasse 3.
Da der Betreuer diesen Unterschied als plausibel beurteilt, wird die Umrechnung ohne Variante übernommen (A18; D. Proske, persönliche Mitteilung, 28.10.2026).
Bei 4.6 % der ASTRA-Brücken ist die Zustandsklasse unbekannt; diese Brücken erhalten den ungünstigsten Wert (A03).

=== Überführung

Der Faktor $K_6$ berücksichtigt, was eine Brücke überquert, und gewichtet Gewässerquerungen am stärksten (@sec:einsturzursachen).
@fig:ueberfuehrung zeigt die Anteile der Überführungsgruppen in beiden Datensätzen.

#figure(
  image("../bilder/datensichtung/ueberfuehrung.svg", width: 100%),
  caption: [Überführung nach Gruppen des Referenzprogramms ($K_6$), NBI und ASTRA],
) <fig:ueberfuehrung>

Im #gls("nbi") überqueren 77 % der Brücken ein Gewässer und 22 % einen Verkehrsweg.
Bei ASTRA fehlt die Angabe zur Überführung dagegen für 79 % der Brücken, die daher wie Gewässerquerungen den ungünstigsten Wert 8.7 erhalten (A05).
Zusammen mit den 6 % bekannten Gewässerquerungen rechnen damit 85 % der ASTRA-Brücken mit 8.7, gegenüber 77 % im #gls("nbi").
Der Faktor $K_6$ wirkt deshalb in beiden Datensätzen ähnlich, beruht bei ASTRA aber überwiegend auf einem Ersatzwert statt auf einer erfassten Angabe.

=== Tragsystem

Der Faktor $K_3$ unterscheidet nur bei Balken und Plattenbalken zwischen Durchlaufträgern (0.014) und Einfeld- oder Gerberträgern (1), und alle anderen Brücken erhalten ebenfalls 1 (A04, A32).
@fig:tragsystem zeigt, wie sich die Brücken auf diese Gruppen verteilen.

#figure(
  image("../bilder/datensichtung/tragsystem.svg", width: 100%),
  caption: [Tragsystem für $K_3$, NBI und ASTRA],
) <fig:tragsystem>

Bei ASTRA sind 33 % der Brücken Durchlaufträger und nur 11 % Einfeldträger, im #gls("nbi") dagegen 19 % Durchlaufträger und 59 % Einfeldträger.
Weil sich die beiden Faktorwerte um das Siebzigfache unterscheiden, ist dieser Unterschied für den Bestandsvergleich besonders bedeutsam.

=== Fehlende Angaben

@tab:fehlende-angaben fasst zusammen, bei wie vielen Brücken eine für die Faktoren benötigte Angabe fehlt oder nicht verwertbar ist.
Solche Datenlücken betreffen fast ausschliesslich den ASTRA-Datensatz, vor allem bei der Überführung ($K_6$) und beim Baustoff ($K_9$).
Da das Referenzprogramm für fehlende Angaben meist den ungünstigsten Wert einsetzt, erhöhen diese Lücken die berechnete Einsturzwahrscheinlichkeit der Schweizer Brücken und müssen beim Vergleich der Ergebnisse berücksichtigt werden.
Wie stark diese Ersatzwerte das Ergebnis beeinflussen, zeigt eine Variante, in der sie durch die häufigste bekannte Klasse ersetzt werden (@sec:sens-strafwerte).

#figure(
  table(
    columns: (1fr, auto, auto, 1fr),
    align: (left, right, right, left),
    table.header([Angabe], [NBI], [ASTRA], [Behandlung]),
    [Überführung ($K_6$)], [26], [3~439], [8.7 (A05)],
    [Baustoff ($K_9$)], [–], [459], [6.67 (A08)],
    [Belastungsnorm ($K_1$)], [kein Feld], [442], [Baujahr (A02)],
    [Zustandsklasse ($H_1$)], [572], [201], [ungünstigster Wert (A03, A20)],
    [Spannweite ($K_7$)], [–], [51], [25 m (A06)],
    [Baujahr ($H_2$, $K_1$)], [25], [38], [ungünstigster Wert (A03)],
    [Normjahr und Baujahr ($K_1$)], [25], [17], [9 (A02); im Referenzprogramm 0.5 (A35)],
  ),
  caption: [Brücken ohne verwertbare Angabe pro Faktor],
) <tab:fehlende-angaben>

// TODO: Gegenüberstellung als Tabelle analog Tab. 1 in Proske & Sarokhan (2026) prüfen.
