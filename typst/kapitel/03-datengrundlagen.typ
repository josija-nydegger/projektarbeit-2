#import "../vorlage/bfh.typ": gls

// Zahlen stammen aus `notebooks/nbi_rohdaten_sichtung.py` und der Ausgabe von `python -m src.prepare_nbi`.

= Datengrundlagen

== ASTRA/KUBA-Datenbank

// TODO: Aufbau der ASTRA-Daten, Anzahl Brücken, fehlende Angaben (siehe notebooks/astra_rohdaten_sichtung.py).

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

== Gegenüberstellung der Bestände

// TODO: Anzahl, Baujahre, Baustoffe, Typen, Zustände NBI neben ASTRA.
