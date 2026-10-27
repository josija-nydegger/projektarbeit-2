#import "../vorlage/bfh.typ": gls

// Zahlen stammen aus `notebooks/nbi_rohdaten_sichtung.py`, `notebooks/astra_rohdaten_sichtung.py`,
// der Ausgabe von `python -m src.prepare_nbi` und `python -m src.prepare_astra`
// sowie aus `results/datensichtung/` (`python -m src.datensichtung`).

= Datengrundlagen

== ASTRA/KUBA-Datenbank

Die Schweizer Brücken stammen aus der Datenbank #gls("kuba") des #gls("astra").
Der Betreuer stellte einen Auszug als Excel-Datei zur Verfügung, mit dem auch das Programm KUBA rechnet @proskeASTRABericht.
Er umfasst die Brücken der Nationalstrassen, also nur einen Teil der Schweizer Strassenbrücken.
@tab:astra-rohdaten fasst die verwendeten Teile der Datei zusammen.

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Eigenschaft], [Wert]),
    [Datei], [`Bauwerksdaten aus KUBA.xlsx`],
    [Grösse], [4.5 MB],
    [Blatt „Alle Brücken mit Zusatzinfos"], [4 336 Brücken mit 26 Spalten],
    [Blatt „Alle Bauwerke mit Zusatzinfo"], [2 250 Bauwerke mit 91 Spalten, darunter die Funktion („Überquert …")],
    [Brückentypen], [17 Typen, kein Typ „Durchlass"],
    [Brücken ohne Koordinaten], [8],
  ),
  caption: [Verwendete Teile der ASTRA-Datei],
) <tab:astra-rohdaten>

Die Datei enthält weitere Blätter, etwa zu Erdbebenüberprüfungen und Erhaltungsmassnahmen.
Sie werden in dieser Arbeit nicht verwendet, weil K#sub[13] = 1 gesetzt wird (A10) und nur das Baujahr in das Alter eingeht (A16).

Für die Faktoren sind nicht alle Angaben vollständig.
Am häufigsten fehlt die Angabe, was die Brücke überquert: Nur 897 Brücken (21 %) haben im zweiten Blatt einen Eintrag „Überquert …" (A05).
Bei 459 Brücken (10.6 %) fehlt der Baustoff, bei 442 (10.2 %) die Belastungsnorm und bei 201 (4.6 %) eine gültige Zustandsklasse.
Wie diese Lücken behandelt werden, beschreibt @sec:datensichtung.

// TODO: Mit Betreuer klären, ob die Datei einen bestimmten Stand (Datum) hat, und hier angeben.

== National Bridge Inventory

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
    [Datenzeilen], [739 897],
    [State Codes], [54 (50 Bundesstaaten, District of Columbia, 3 Territorien)],
  ),
  caption: [Eigenschaften der NBI-Rohdatei],
) <tab:nbi-rohdaten>

Eine Datenzeile entspricht nicht immer einer Brücke.
Das Feld `RECORD_TYPE_005A` unterscheidet die Brücke selbst (Record Type 1) von Zeilen, die einen unter der Brücke verlaufenden Verkehrsweg beschreiben (Record Types 2 und A bis Z) @federalhighwayadministrationRecordingCodingGuide1995.
Ohne Filter würden Brücken mit mehreren unterführten Verkehrswegen mehrfach gezählt.

// TODO: Erfassungsumfang (Mindestlänge 20 ft, BRIDGE_LEN_IND_112) und Codierung weiter beschreiben.

== Gegenüberstellung der Bestände <sec:datensichtung>

Verglichen werden die 476 122 Brücken des #gls("nbi") ohne Durchlässe (A12) mit den 4 336 Brücken des #gls("astra").
Weil der amerikanische Bestand rund hundertmal grösser ist, zeigen alle Abbildungen den Anteil in Prozent der Brücken des jeweiligen Datensatzes.
Baustoff und Brückentyp sind bereits den Gruppen von KUBA zugeordnet, damit beide Datensätze dieselben Kategorien haben (Basisfall, @sec:mapping).
Die NBI-Zustandsnoten sind in ASTRA-Zustandsklassen umgerechnet (A18).
Die Auswertung erstellt das Skript `src/datensichtung.py`; es speichert zu jeder Abbildung auch eine Tabelle mit den Anzahlen.

// TODO: Nach Sitzung 28.10. prüfen, ob sich Zuordnungen geändert haben (A25, A26, A31), und Skript neu laufen lassen.

=== Baujahr

#figure(
  image("../bilder/datensichtung/baujahr.png", width: 100%),
  caption: [Baujahr nach Jahrzehnt, NBI und ASTRA],
) <fig:baujahr>

Der Median des Baujahrs ist in beiden Datensätzen ähnlich: 1978 im #gls("nbi") und 1975 bei ASTRA (@fig:baujahr).
Die Verteilung ist jedoch sehr verschieden.
Die ASTRA-Brücken wurden zu 78 % zwischen 1960 und 1989 gebaut, was dem Bau des Nationalstrassennetzes entspricht.
Im #gls("nbi") sind dagegen 22 % der Brücken vor 1960 und 37 % ab 1990 gebaut.
Das ist für K#sub[1] wichtig, weil alle Brücken vor 1967 den höchsten Faktor erhalten (A21).

=== Baustoff

#figure(
  image("../bilder/datensichtung/baustoff.png", width: 100%),
  caption: [Baustoff nach KUBA-Gruppen (K#sub[9]), NBI und ASTRA],
) <fig:baustoff>

Bei ASTRA sind 86 % der Brücken aus Beton, im #gls("nbi") 64 % (@fig:baustoff).
Der grösste Unterschied betrifft Stahl: Ein Drittel der amerikanischen Brücken ist aus Stahl, bei ASTRA sind es 0.6 %.
Verbundbrücken sind im #gls("nbi") nicht als eigene Kategorie erfasst und erscheinen dort als Stahl.
Bei 10.6 % der ASTRA-Brücken fehlt der Baustoff; sie erhalten später den ungünstigsten Wert (A08).

// TODO: Nach Sitzung 28.10.: Umgang mit Stahl (A25) und mit Stahlträgerbrücken als mögliche Verbundbrücken ergänzen.

=== Brückentyp

#figure(
  image("../bilder/datensichtung/brueckentyp.png", width: 100%),
  caption: [Brückentyp nach KUBA-Gruppen (K#sub[8], Basisfall), NBI und ASTRA],
) <fig:brueckentyp>

Im #gls("nbi") sind 78 % der Brücken Balkenbrücken, bei ASTRA 44 % (@fig:brueckentyp).
Rahmen sind bei ASTRA mit 39 % fast so häufig wie Balken, im #gls("nbi") machen sie nur 1.3 % aus.
Ein Teil dieses Unterschieds kommt vermutlich aus der Erfassung: Rahmendurchlässe sind im #gls("nbi") als Durchlass codiert und deshalb ausgeschlossen (A12).
Plattenbrücken sind im #gls("nbi") mit 17 % rund doppelt so häufig wie bei ASTRA.

// TODO: Nach Sitzung 28.10.: Erklärung des Unterschieds bei den Rahmen (Betreuer) ergänzen; Variante K_8 (A26) erwähnen.

=== Spannweite

#figure(
  image("../bilder/datensichtung/spannweite.png", width: 100%),
  caption: [Spannweite für K#sub[7] mit den Klassengrenzen 6, 12 und 18 m, NBI und ASTRA],
) <fig:spannweite>

Die ASTRA-Brücken haben im Mittel grössere Spannweiten: Der Median liegt bei 20.5 m gegenüber 15.2 m im #gls("nbi") (@fig:spannweite).
In der höchsten Klasse von K#sub[7] (ab 18 m) liegen 55 % der ASTRA-Brücken und 41 % der amerikanischen.
Der Einfluss auf die Einsturzwahrscheinlichkeit ist gering, weil K#sub[7] nur zwischen 0.71 und 0.85 liegt.
Bei 430 NBI-Brücken ist die grösste Spannweite 0; für sie wird die Gesamtlänge verwendet (A30).
Bei 51 ASTRA-Brücken fehlen alle Längenangaben, KUBA nimmt dann 25 m an (A06).

// TODO: Klassenverteilung (bilder/datensichtung/spannweite_klassen.png) nur bei Bedarf zusätzlich zeigen.

=== Zustand

#figure(
  image("../bilder/datensichtung/zustand.png", width: 100%),
  caption: [Zustandsklasse, NBI-Noten nach A18 umgerechnet, NBI und ASTRA],
) <fig:zustand>

Nach der Umrechnung ist der Zustand der amerikanischen Brücken deutlich schlechter (@fig:zustand).
In den Klassen 3 bis 5 liegen 29 % der NBI-Brücken, aber nur 8 % der ASTRA-Brücken.
Allein die NBI-Note 5 („fair") führt 21 % der amerikanischen Brücken in Klasse 3.
Bei 4.6 % der ASTRA-Brücken ist die Zustandsklasse unbekannt; sie erhalten den ungünstigsten Wert (A03).

// TODO: Nach Sitzung 28.10.: Einschätzung des Betreuers zur Umrechnung (Note 5 → Klasse 3) und mögliche Variante ergänzen.

=== Fehlende Angaben

@tab:fehlende-angaben zeigt, wie viele Brücken für einen Faktor keine verwertbare Angabe haben.
Fehlende Angaben betreffen fast nur den ASTRA-Datensatz.
Weil KUBA dafür meist den ungünstigsten Wert einsetzt, erhöhen sie die berechnete Einsturzwahrscheinlichkeit der Schweizer Brücken.
Beim Vergleich der Ergebnisse ist das zu berücksichtigen.

#figure(
  table(
    columns: (1fr, auto, auto, 1fr),
    align: (left, right, right, left),
    table.header([Angabe], [NBI], [ASTRA], [Behandlung]),
    [Überführung (K#sub[6])], [26], [3 439], [8.7 (A05)],
    [Baustoff (K#sub[9])], [–], [459], [6.67 (A08)],
    [Belastungsnorm (K#sub[1])], [kein Feld], [442], [Baujahr (A02)],
    [Zustandsklasse (H1)], [572], [201], [ungünstigster Wert (A03, A20)],
    [Spannweite (K#sub[7])], [–], [51], [25 m (A06)],
    [Baujahr (H2, K#sub[1])], [25], [38], [ungünstigster Wert (A03)],
  ),
  caption: [Brücken ohne verwertbare Angabe pro Faktor],
) <tab:fehlende-angaben>

// TODO: Gegenüberstellung als Tabelle analog Tab. 1 in Proske & Sarokhan (2026) prüfen.
