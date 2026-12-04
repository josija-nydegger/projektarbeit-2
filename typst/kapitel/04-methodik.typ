#import "../vorlage/bfh.typ": gls

// Zahlen stammen aus der Ausgabe von `python -m src.prepare_nbi`,
// aus `notebooks/nbi_rohdaten_sichtung.py` und aus den Tests in `tests/`.

= Methodik <sec:methodik>

== Berechnungsformel und verwendeter Faktorsatz

// TODO: P_c = (0.7 H1 + 0.3 H2) x K1 K3 K6 K7 K8 K9 K11 K13; K11 = 1, K13 = 1 (A09, A10).

== Datenaufbereitung

Die Rohdaten des #gls("nbi") und des #gls("astra") werden einmalig eingelesen, bereinigt und für die weitere Berechnung gespeichert.
Die folgenden Abschnitte beschreiben zuerst das #gls("nbi"), danach die Unterschiede bei den ASTRA-Daten.
Das Ergebnis ist eine Tabelle mit einer Zeile pro Brücke und nur den Angaben, die für die Korrekturfaktoren, die Kontrollen und die Sensitivitätsvarianten benötigt werden.
Alle folgenden Schritte laden diese gespeicherte Tabelle.

=== Ablauf und Skripte

Die Aufbereitung ist in drei Python-Skripte aufgeteilt, die nacheinander ausgeführt werden (@tab:nbi-skripte).
Gestartet wird sie mit dem Befehl `python -m src.prepare_nbi` im Projektordner.

#figure(
  table(
    columns: (auto, auto, 1fr),
    table.header([Skript], [Schritt], [Aufgabe]),
    [`src/nbi_load.py`], [Einlesen], [Rohdatei vollständig als Text einlesen und die fehlerhafte Zeile reparieren],
    [`src/nbi_clean.py`], [Bereinigen], [Brücken filtern, benötigte Spalten auswählen, Datentypen setzen, Durchlässe ausschliessen],
    [`src/prepare_nbi.py`], [Speichern], [Beide Schritte ausführen und das Ergebnis als Parquet-Dateien speichern],
  ),
  caption: [Skripte der Datenaufbereitung],
) <tab:nbi-skripte>

Die Schritte sind bewusst getrennt.
Das Einlesen verändert keinen Wert, sodass jede spätere Regel auf die unveränderten Rohdaten zurückgeführt werden kann.
Die Bereinigung wandelt Werte nur in ihren Datentyp um, interpretiert sie aber nicht.
Ein Baujahr 0 bleibt zum Beispiel 0 und wird erst bei der Berechnung der Faktoren nach den Regeln von KUBA als unbekannt behandelt (A02–A08).
So liegen alle fachlichen Regeln an einer Stelle.

=== Einlesen

Alle Felder werden zunächst als Text eingelesen.
Damit bleiben führende Nullen erhalten, etwa im State Code `01` für Alabama oder im Brückentyp `02`.

Eine einzige Zeile der Rohdatei hat 124 statt 123 Felder.
Sie gehört zur Brücke `000000000021795` in Pennsylvania.
Ursache ist ein Komma ohne Anführungszeichen im Freitextfeld `OTHR_STATE_STRUC_NO_099` mit dem Inhalt `1sDPG,2sDIB`.
Das Komma wird als Trennzeichen gelesen, sodass alle folgenden Felder um eine Stelle verschoben sind.
Die Zeile wird beim Einlesen repariert, indem die beiden Teile des Felds wieder zusammengefügt werden; die Brücke bleibt damit im Datensatz (A15).
Tritt eine andere fehlerhafte Zeile auf, bricht das Einlesen mit einer Fehlermeldung ab.
Dadurch können neue Fehler in einer späteren Version der Rohdatei nicht unbemerkt bleiben.

=== Bereinigung

@tab:nbi-filter zeigt, wie sich der Datenbestand durch die Filter verändert.

#figure(
  table(
    columns: (1fr, auto),
    table.header([Schritt], [Anzahl]),
    [Datenzeilen in der Rohdatei], [739 897],
    [Brücken (Record Type 1), inklusive reparierter Zeile], [623 904],
    [davon Durchlässe (`STRUCTURE_TYPE_043B` = 19)], [147 782],
    [Brücken im Basisfall (ohne Durchlässe)], [476 122],
  ),
  caption: [Datenbestand nach den Filterschritten],
) <tab:nbi-filter>

Durchlässe werden im Basisfall ganz ausgeschlossen, weil der ASTRA-Datensatz keinen Bauwerkstyp „Durchlass" kennt (A12).
Das #gls("nbi") kennzeichnet Durchlässe über den Bauwerkstyp und nicht über die Länge @federalhighwayadministrationRecordingCodingGuide1995.
Ein Längenfilter wäre auch nicht geeignet, denn Durchlässe sind im Median 9.1 m lang und übrige Brücken 30.2 m, die Bereiche überschneiden sich jedoch stark.
Für die Sensitivitätsvariante mit Durchlässen wird der Datenbestand mit Durchlässen zusätzlich gespeichert.

Von den 123 Spalten werden 23 behalten (@tab:nbi-spalten).
Dazu gehören alle Angaben für die Korrekturfaktoren, die Felder für Kontrollen und Sensitivitätsvarianten sowie einzelne Felder, die nur zur Dokumentation dienen.

#figure(
  table(
    columns: (auto, auto, 1fr),
    table.header([Spalte], [Datentyp], [Verwendung]),
    [`STRUCTURE_NUMBER_008`], [Text], [Brückennummer],
    [`STATE_CODE_001`], [Code], [Bundesstaat oder Territorium (A13)],
    [`RECORD_TYPE_005A`], [Code], [Filter auf Record Type 1],
    [`OWNER_022`], [Code], [Eigentümer, für spätere Teilauswertungen],
    [`YEAR_BUILT_027`], [Ganzzahl], [Alter (H2) und K#sub[1] (A16, A21)],
    [`YEAR_RECONSTRUCTED_106`], [Ganzzahl], [nur Dokumentation, nicht verwendet (A16)],
    [`DESIGN_LOAD_031`], [Code], [Lastklasse, für die Diskussion von K#sub[1] (A21)],
    [`DEGREES_SKEW_034`], [Ganzzahl], [Schiefe, nur für eine spätere Variante mit K#sub[13] (A10)],
    [`SERVICE_UND_042B`], [Code], [überquerter Verkehrsweg oder Gewässer, K#sub[6]],
    [`STRUCTURE_KIND_043A`], [Code], [Baustoff und Durchlaufwirkung, K#sub[9] und K#sub[3]],
    [`STRUCTURE_TYPE_043B`], [Code], [Brückentyp (K#sub[8]), Code 19 = Durchlass (A12)],
    [`MAIN_UNIT_SPANS_045`], [Ganzzahl], [Anzahl Felder, K#sub[3]],
    [`MAX_SPAN_LEN_MT_048`], [Dezimalzahl], [grösste Spannweite in m, K#sub[7] (A06)],
    [`STRUCTURE_LEN_MT_049`], [Dezimalzahl], [Bauwerkslänge in m, Ersatzwert für K#sub[7] (A06)],
    [`DECK_COND_058`], [Code], [Zustandsnote Fahrbahn],
    [`SUPERSTRUCTURE_COND_059`], [Code], [Zustandsnote Überbau, Sensitivitätsvariante (A19)],
    [`SUBSTRUCTURE_COND_060`], [Code], [Zustandsnote Unterbau],
    [`CULVERT_COND_062`], [Code], [Zustandsnote Durchlass],
    [`LOWEST_RATING`], [Code], [massgebende Zustandsnote, H1 (A18–A20)],
    [`BRIDGE_LEN_IND_112`], [Code], [Mindestlänge von 20 ft (6.1 m) erfüllt],
    [`LAT_016`, `LONG_017`], [Text], [Koordinaten in Grad, Minuten, Sekunden; Umrechnung folgt],
    [`OTHR_STATE_STRUC_NO_099`], [Text], [nur Dokumentation der Reparatur (A15)],
  ),
  caption: [Behaltene Spalten des NBI mit Datentyp und Verwendung],
) <tab:nbi-spalten>

Codes werden als Kategorien gespeichert, sodass führende Nullen erhalten bleiben und die Werte wenig Speicher benötigen.
Leerzeichen am Feldrand werden entfernt, und eine Zustandsnote, die als kleines „n" erfasst ist, wird in „N" umgewandelt.
Leere Felder gelten nach der Bereinigung als fehlend.
Bei der Umwandlung in Zahlen geht kein Wert verloren: Jedes nicht leere Feld der Zahlenspalten ist eine gültige Zahl.

Die Kombination aus State Code und Brückennummer ist nicht eindeutig.
In Massachusetts und Virginia teilen sich je zwei unterschiedliche Brücken dieselbe Nummer; sie unterscheiden sich in Lage, Baujahr und Länge.
Beide Brücken jedes Paars bleiben im Datensatz, und Brücken werden über ihre Zeile statt über die Nummer identifiziert (A24).

// TODO: Umrechnung der Koordinaten von Grad, Minuten, Sekunden in Dezimalgrad ergänzen.

=== Speichern

Das Ergebnis wird im Format Parquet gespeichert, das Datentypen erhält und schnell geladen werden kann.
@tab:nbi-parquet vergleicht die beiden Dateien mit der Rohdatei.

#figure(
  table(
    columns: (1fr, auto, auto, auto),
    table.header([Datei], [Brücken], [Grösse], [Ladezeit]),
    [Rohdatei `2024AllRecordsDelimitedAllStates.txt`], [–], [289 MB], [24 s],
    [`nbi_2024_alle.parquet` (mit Durchlässen)], [623 904], [16.9 MB], [< 0.2 s],
    [`nbi_2024.parquet` (Basisfall)], [476 122], [13.0 MB], [< 0.2 s],
  ),
  caption: [Gespeicherte Dateien in `data/processed/` im Vergleich zur Rohdatei],
) <tab:nbi-parquet>

Die Ladezeit sinkt damit um mehr als das Hundertfache.
Spätere Schritte laden zudem nur die Spalten, die sie benötigen.

=== Prüfung

Die Aufbereitung wird mit automatischen Tests geprüft, die mit dem Befehl `python -m pytest tests` ausgeführt werden.
@tab:nbi-tests listet die Tests und was sie sicherstellen.
Alle 19 Tests sind bestanden.

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Testdatei], [Geprüft wird]),
    [`test_nbi_load.py`], [
      Alle 739 897 Zeilen und 123 Spalten werden gelesen.\
      Alle Werte sind Text, kein Feld fehlt, führende Nullen bleiben erhalten.\
      Genau eine Zeile wird repariert und hat danach 123 Felder.\
      Die reparierte Zeile stimmt Feld für Feld mit der Rohzeile überein (A15).
    ],
    [`test_nbi_clean.py`], [
      Es bleiben nur die 623 904 Brücken mit Record Type 1.\
      Alle Spalten, auf die sich Annahmen und Sitzungsnotizen beziehen, sind vorhanden.\
      Jede Spalte hat den vorgesehenen Datentyp.\
      Ein Wert fehlt nach der Umwandlung nur dort, wo das Rohfeld leer war.\
      Alle 54 State Codes einschliesslich der Territorien sind enthalten (A13).\
      Zustandsnoten enthalten nur 0–9 und N.\
      Die reparierte Brücke ist enthalten.\
      Die zwei Paare mit gleicher Brückennummer sind bekannt (A24).\
      Nach dem Ausschluss der Durchlässe bleiben 476 122 Brücken (A12).
    ],
    [`test_nbi_parquet.py`], [
      Speichern und Laden verändert weder Werte noch Datentypen.\
      Die Dateien in `data/processed/` entsprechen dem aktuellen Stand der Skripte.\
      Einzelne Spalten lassen sich gezielt laden.
    ],
  ),
  caption: [Automatische Tests der Datenaufbereitung],
) <tab:nbi-tests>

Die Kontrollwerte der Tests, etwa die Zahl der Zeilen und Durchlässe, wurden vorab unabhängig mit einem eigenen Auszählskript ermittelt (`notebooks/nbi_rohdaten_sichtung.py`).

=== Aufbereitung der ASTRA-Daten

Die ASTRA-Daten werden nach demselben Muster aufbereitet: einlesen (`src/astra_load.py`), bereinigen (`src/astra_clean.py`) und als Parquet speichern (`src/prepare_astra.py`).
Gestartet wird sie mit dem Befehl `python -m src.prepare_astra`.
Gelesen werden die beiden Tabellenblätter der Excel-Datei, die auch KUBA verwendet: „Alle Brücken mit Zusatzinfos" mit einer Zeile pro Brücke und „Alle Bauwerke mit Zusatzinfo" mit der Funktion der Bauwerke.
Alle Werte werden zuerst als Text eingelesen.

Die Spaltennamen der Excel-Datei enthalten geschützte Leerzeichen.
Deshalb erhalten die 15 benötigten Spalten bei der Bereinigung einfache Namen, etwa `baujahr` statt „Baujahr" oder `groesste_spannweite_m` statt „Grösste Spannweite [m]".
Geschützte Leerzeichen in den Werten werden durch normale Leerzeichen ersetzt.
Wie beim #gls("nbi") werden die Werte nur in ihren Datentyp umgewandelt; eine Zustandsklasse 9 oder ein Baujahr −1 bleibt erhalten und wird erst bei der Berechnung der Faktoren als unbekannt behandelt (A03).
Alle 4 336 Brücken bleiben im Datensatz, auch die 8 ohne Koordinaten (A11).
Die Koordinaten werden nur für die Erdbebenzone (K#sub[13]) benötigt, die in dieser Arbeit nicht berücksichtigt wird (A10).
KUBA überspringt solche Brücken, weil sich ohne Koordinaten kein Punkt auf der Karte setzen lässt; für die Einsturzwahrscheinlichkeit spielt das keine Rolle.
Auch im #gls("nbi") wird keine Brücke allein wegen fehlender Koordinaten ausgeschlossen.

Die Angabe, was eine Brücke überquert (K#sub[6]), steht nicht im Brückenblatt, sondern im zweiten Blatt.
Sie wird über die Bauwerksnummer zugeordnet; berücksichtigt werden nur Einträge, die mit „Überquert" beginnen.
Für 897 Brücken (21 %) ist ein solcher Eintrag vorhanden.
35 Brücken haben mehrere solche Einträge, zum Beispiel „Überquert Strasse / Weg" und „Überquert Gewässer".
KUBA verwendet in diesem Fall den ersten Eintrag in der Reihenfolge des Tabellenblatts.
In dieser Arbeit ist dagegen das Gewässer massgebend, sobald einer der Einträge ein Gewässer ist, weil Hochwasser die Einstürze dominiert @proskeASTRABericht (A31).
Das betrifft 24 Brücken, bei denen ein anderer Eintrag vor dem Gewässer steht: bei 22 Strasse oder Bahn, bei 2 „Überquert Natur".
Dieselbe Regel gilt für Kombinationen im #gls("nbi") (A29).
Für den Vergleich mit KUBA wird deshalb auch die Referenzrechnung mit dieser Regel durchgeführt (@sec:kuba-referenz).
Zusätzlich werden alle Einträge gespeichert, damit die Reihenfolge von KUBA als Variante möglich bleibt.

Die Prüfung erfolgt wie beim #gls("nbi") mit automatischen Tests (`tests/test_astra.py`).
Sie stellen sicher, dass alle 4 336 Brücken erhalten bleiben, beim Umwandeln kein Wert verloren geht, die Zahlen mit einem direkten Einlesen der Excel-Datei übereinstimmen und die Funktion nur bei den 24 Brücken mit Gewässer vom KUBA-Vorgehen abweicht.
Die gespeicherte Datei ist 0.39 MB gross, die Excel-Datei 4.5 MB.

== Mapping NBI → KUBA-Kategorien <sec:mapping>

// Zahlen aus data/processed/nbi_2024.parquet (476 122 Brücken ohne Durchlässe)
// und results/datensichtung/ (python -m src.datensichtung); Entscheide: meetings/2026-10-28.md.

=== Vorgehen

Die Korrekturfaktoren von KUBA sind für die Codes der ASTRA-Datenbank festgelegt @proskeASTRABericht.
Damit das #gls("nbi") mit denselben Faktoren gerechnet werden kann, werden seine Codes zuerst den Gruppen von KUBA zugeordnet.
Diese Zuordnung ist nicht im Programmcode festgelegt, sondern in Tabellen im Ordner `mappings/` (@tab:mapping-tabellen).
Pro Faktor ordnet eine Tabelle jedem NBI-Code eine KUBA-Gruppe zu, mit Begründung und Verweis auf die Annahme.
Die Faktorwerte selbst stehen nur in einer gemeinsamen Tabelle `faktoren.csv`, die für beide Datensätze gilt.
Auch die ASTRA-Codes werden über eigene Tabellen denselben Gruppen zugeordnet.
So ist sichergestellt, dass beide Datensätze mit demselben Faktorsatz gerechnet werden.

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    table.header([Faktor], [NBI-Feld], [ASTRA-Feld], [Zuordnungstabellen]),
    [H1], [`LOWEST_RATING`], [Zustandsklasse], [`zustand_nbi_astra.csv`],
    [K#sub[3]], [`043A`, `045`], [Typ-Code], [`statik_nbi.csv`, `statik_astra.csv`],
    [K#sub[6]], [`042B`], [Funktion], [`ueberfuehrung_nbi.csv`, `ueberfuehrung_astra.csv`],
    [K#sub[8]], [`043B`], [Typ-Code], [`brueckentyp_nbi.csv`, `brueckentyp_astra.csv`],
    [K#sub[9]], [`043A`], [Bauart-Code], [`baustoff_nbi.csv`, `baustoff_astra.csv`],
  ),
  caption: [Zuordnungstabellen in `mappings/`; die Faktorwerte stehen in `faktoren.csv`],
) <tab:mapping-tabellen>

Die Faktorwerte stammen aus dem KUBA-Code und dem Quelldokument @proskeASTRABericht, die Bedeutung der NBI-Codes aus dem Coding Guide @federalhighwayadministrationRecordingCodingGuide1995.
Für das Alter (H2), K#sub[1] und K#sub[7] braucht es keine Zuordnungstabelle, weil diese Faktoren direkt aus Jahreszahlen und Längen berechnet werden.
Ein automatischer Test (`tests/test_mappings.py`) prüft, dass jeder Code, der in den Daten vorkommt, zugeordnet ist und jede Gruppe einen Faktorwert hat.
Die vollständigen Tabellen sind im Anhang wiedergegeben.

// TODO: Verweis auf den Anhang mit Label ergänzen, sobald die Tabellen dort eingefügt sind.

=== Zustand und Alter (H1, H2)

Das #gls("nbi") bewertet Fahrbahn, Überbau, Unterbau und Durchlass einzeln mit Noten von 0 bis 9 @federalhighwayadministrationRecordingCodingGuide1995.
Massgebend ist die tiefste dieser Noten (`LOWEST_RATING`), also das Bauteil im schlechtesten Zustand (A19).
Die Noten werden nach einer Tabelle des Betreuers in die fünf ASTRA-Zustandsklassen umgerechnet (A18, @tab:mapping-zustand).
Die Note 0 („failed") fehlt in dieser Tabelle und wird der Klasse 5 zugeordnet (A20).
Brücken ohne Note („N") erhalten wie in KUBA den ungünstigsten Wert (A03).

#figure(
  table(
    columns: (auto, auto, auto),
    align: (left, center, right),
    table.header([NBI-Note], [ASTRA-Zustandsklasse], [NBI-Brücken]),
    [9, 8], [1], [41 365],
    [7, 6], [2], [295 039],
    [5], [3], [100 472],
    [4, 3], [4], [36 338],
    [2, 1, 0], [5], [2 336],
    [N], [unbekannt], [572],
  ),
  caption: [Umrechnung der NBI-Zustandsnoten in ASTRA-Zustandsklassen],
) <tab:mapping-zustand>

Nach der Umrechnung liegen 29 % der NBI-Brücken in den Klassen 3 bis 5, bei ASTRA 8 % (@sec:datensichtung).
Der Betreuer beurteilt diesen Unterschied als plausibel.

Das Alter für H2 wird wie in KUBA aus dem aktuellen Kalenderjahr und dem Baujahr berechnet (A01).
Im #gls("nbi") ist das Baujahr im Feld `YEAR_BUILT_027` erfasst.
Ein späterer Umbau (`YEAR_RECONSTRUCTED_106`) wird nicht berücksichtigt, auch KUBA verwendet nur das Baujahr (A16).

=== Menschliche Fehler (K#sub[1])

K#sub[1] hängt von der Normengeneration ab, nach der eine Brücke bemessen wurde @proskeASTRABericht.
KUBA liest dafür das Jahr der Belastungsnorm aus der ASTRA-Datenbank und verwendet nur ersatzweise das Baujahr (A02).
Das #gls("nbi") enthält kein Normjahr.
Deshalb wird für alle amerikanischen Brücken das Baujahr mit den Klassengrenzen der Schweizer Normengenerationen verwendet (A21, @tab:mapping-k1).

#figure(
  table(
    columns: (auto, auto, auto),
    align: (left, right, right),
    table.header([Baujahr], [K#sub[1]], [NBI-Brücken]),
    [vor 1967 oder unbekannt], [9], [158 861 (33.4 %)],
    [1967–1972], [6], [43 720 (9.2 %)],
    [1973–1978], [4], [35 710 (7.5 %)],
    [1979–1984], [2], [31 960 (6.7 %)],
    [1985–2002], [1], [110 847 (23.3 %)],
    [ab 2003], [0.5], [95 024 (20.0 %)],
  ),
  caption: [K#sub[1] nach Baujahr für die NBI-Brücken],
) <tab:mapping-k1>

Ein Drittel der amerikanischen Brücken erhält damit den höchsten Wert 9.
Diese Vereinfachung unterstellt, dass die amerikanischen Normen sich ungefähr zur gleichen Zeit entwickelt haben wie die schweizerischen.
Sie wird in Kapitel 7 diskutiert.

// TODO: Verweis auf Kap. 7.3.1 (Diskussion K_1, inkl. DESIGN_LOAD_031) mit Label ergänzen, sobald der Abschnitt überarbeitet ist.

=== Statische Bestimmtheit (K#sub[3]) <sec:mapping-k3>

K#sub[3] unterscheidet bei Balkenbrücken zwischen statisch bestimmten Einfeld- und Gerberträgern (1) und statisch unbestimmten Durchlaufträgern (0.014) @proskeASTRABericht.
Alle anderen Brücken erhalten 1 (A04).
In KUBA ergibt sich die Unterscheidung direkt aus dem ASTRA-Typ-Code.
Im #gls("nbi") ist die Durchlaufwirkung dagegen im Baustoff-Code `043A` enthalten: Die Codes 2, 4 und 6 bezeichnen durchlaufenden Beton, Stahl und Spannbeton @federalhighwayadministrationRecordingCodingGuide1995.
Gerberträger sind im #gls("nbi") nicht erkennbar, sie haben aber denselben Faktor wie Einfeldträger.

Für das #gls("nbi") gelten folgende Regeln (A28, A32):

- K#sub[3] gilt nur für die Gruppen Balken und Plattenbalken (Tee Beam, @sec:mapping-k8), weil ein T-Träger statisch wie ein Balken trägt.
- Durchlaufende Platten (34 028 Brücken) erhalten wie die ASTRA-Plattenbrücken 1.
- Holz, Mauerwerk, Eisen und andere Baustoffe (`043A` = 7, 8, 9, 0) enthalten keine Angabe zur Durchlaufwirkung und gelten als Einfeldträger, also mit dem ungünstigsten Wert.
- 3 163 Brücken sind als durchlaufend codiert, haben laut `MAIN_UNIT_SPANS_045` aber nur ein Feld; 2 600 davon sind Balken oder Plattenbalken.
  Sie gelten ebenfalls als Einfeldträger.

Damit erhalten 89 917 NBI-Brücken (18.9 %) den Wert 0.014, darunter 8 109 Plattenbalken.
Bei ASTRA sind es 1 415 Brücken (32.6 %).
Weil sich der Faktor um das Siebzigfache unterscheidet, wird die Behandlung der Plattenbalken in der Sensitivitätsanalyse geprüft (Variante ohne K#sub[3]).

=== Überführung (K#sub[6])

K#sub[6] berücksichtigt, was eine Brücke überquert, weil Hochwasser die Einstürze dominiert @proskeASTRABericht.
Im #gls("nbi") ist das im Feld `SERVICE_UND_042B` erfasst (@tab:mapping-k6).
Kombinationen mit einem Gewässer und Entlastungsbrücken für Hochwasser („Relief for waterway") werden wie Gewässer behandelt (A29).
„Other" entspricht dem ASTRA-Eintrag „Überquert anderes" und erhält 5.
Fehlt die Angabe, gilt wie in KUBA der ungünstigste Wert 8.7 (A05).
Für ASTRA-Brücken mit mehreren Einträgen gilt dieselbe Regel: Ist ein Gewässer darunter, ist dieses massgebend (A31, @sec:datensichtung).

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (center, left, left, right, right),
    table.header([`042B`], [Bezeichnung], [Gruppe], [K#sub[6]], [NBI-Brücken]),
    [1], [Highway, with or without pedestrian], [Verkehr], [5], [81 628],
    [2], [Railroad], [Verkehr], [5], [15 182],
    [3], [Pedestrian-bicycle], [Verkehr], [5], [954],
    [4], [Highway-railroad], [Verkehr], [5], [5 887],
    [5], [Waterway], [Wasser], [8.7], [355 879],
    [6], [Highway-waterway], [Wasser], [8.7], [5 139],
    [7], [Railroad-waterway], [Wasser], [8.7], [1 761],
    [8], [Highway-waterway-railroad], [Wasser], [8.7], [1 717],
    [9], [Relief for waterway], [Wasser], [8.7], [4 082],
    [0], [Other], [Überquert anderes], [5], [3 867],
    [leer], [–], [Fehlend], [8.7], [26],
  ),
  caption: [Zuordnung der NBI-Überführung (`042B`) zu K#sub[6]],
) <tab:mapping-k6>

=== Spannweite (K#sub[7])

K#sub[7] hängt von der Spannweite ab und liegt nur zwischen 0.71 und 0.85 @proskeASTRABericht.
Eine Zuordnungstabelle ist nicht nötig, es braucht nur eine Regel für fehlende Werte.
KUBA verwendet die grösste Spannweite, ersatzweise die Spannweite, dann die Länge und zuletzt 25 m (A06).
Das #gls("nbi") hat keine separate Spannweite, deshalb wird die grösste Spannweite (`MAX_SPAN_LEN_MT_048`) und ersatzweise die Gesamtlänge (`STRUCTURE_LEN_MT_049`) verwendet.
Eine grösste Spannweite von 0 gilt wie im Quelldokument als fehlend (A30); das betrifft 430 NBI-Brücken.
Im ASTRA-Datensatz kommen keine Nullwerte vor, die Regel ändert dort also nichts.

=== Brückentyp (K#sub[8]) <sec:mapping-k8>

Der Brückentyp ist im #gls("nbi") im Feld `STRUCTURE_TYPE_043B` mit 23 Codes erfasst @federalhighwayadministrationRecordingCodingGuide1995.
KUBA kennt dagegen nur sieben Gruppen: Platte, Balken, Bogen, Rahmen, Andere, Hängebrücke und Unbekannt.
Im Basisfall werden die NBI-Typen diesen Gruppen nach ihrer Bezeichnung zugeordnet (A23), damit beide Datensätze mit denselben Faktoren gerechnet werden (@tab:mapping-k8).

Das Quelldokument enthält in Tab. 3.27 zusätzlich Werte für Typen, die in der ASTRA-Datenbank nicht vorkommen, etwa Kastenbalken oder Fachwerke @proskeASTRABericht.
Diese Typen sind die übersetzten Brückentypen aus der Auswertung amerikanischer Brückeneinstürze von Taricska @taricskaCivilEngineeringGraduate.
Sie entsprechen in derselben Reihenfolge den Typen in deren Abb. 3-12 und damit direkt den NBI-Codes.
Diese Werte werden als Variante in der Sensitivitätsanalyse gerechnet (A26).

Der Tee Beam (T-Träger) entspricht der Zeile „Plattenbalken" in Tab. 3.27.
Er bildet eine eigene Gruppe mit dem Wert 0.5, wie für die ASTRA-Plattenbrücken (A32).

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (center, left, left, left, right),
    table.header([`043B`], [Bezeichnung], [Basisfall], [Variante], [NBI-Brücken]),
    [01], [Slab], [Platte 0.5], [Vollplatte 0.5], [82 445],
    [04], [Tee Beam], [Plattenbalken 0.5], [Plattenbalken 0.5], [35 027],
    [02], [Stringer/Multi-beam or Girder], [Balken 1], [Balken 1], [242 268],
    [03], [Girder and Floorbeam System], [Balken 1], [Querträger 0.04], [4 866],
    [05, 06, 21], [Box Beam or Girders, Segmental Box], [Balken 1], [Kastenbalken 0.04], [70 645],
    [22], [Channel Beam], [Balken 1], [Rippenplatte 1.2], [16 273],
    [08], [Orthotropic], [Balken 1], [orthotrope Platte 3.21], [36],
    [11, 12], [Arch], [Bogen 2], [Bogen 2], [6 855],
    [07], [Frame], [Rahmen 0.5], [Rahmen 0.5], [6 240],
    [09], [Truss - Deck], [Andere 3], [Fachwerk oben 2.2], [378],
    [10], [Truss - Thru], [Andere 3], [Fachwerk unten 3.6], [7 159],
    [15–17], [Movable], [Andere 3], [Zugbrücke 1], [793],
    [14], [Stayed Girder], [Andere 3], [Andere 3], [69],
    [00], [Other], [Andere 3], [Andere 3], [2 908],
    [13], [Suspension], [Hängebrücke 3], [Hängebrücke 3], [96],
    [20, leer], [Mixed types, keine Angabe], [Unbekannt 0.4], [Unbekannt 0.4], [64],
  ),
  caption: [Zuordnung der NBI-Brückentypen (`043B`) zu K#sub[8] im Basisfall und in der Variante nach Tab. 3.27],
) <tab:mapping-k8>

Einige Zuordnungen sind nicht eindeutig und wurden mit dem Betreuer festgelegt (A27):
„Other" ist ein bekannter Typ ohne passende Kategorie und erhält wie die ASTRA-Gruppe „Spezielle Brücke" den Wert 3.
„Mixed types" ist laut Coding Guide nur für Anschlussfelder vorgesehen und gilt im Hauptfeld als unbekannt.
Orthotrope Platten werden im Basisfall als Balken gerechnet, weil das Quelldokument sie über den Baustoff Stahl berücksichtigt @proskeASTRABericht.
Die grössten Unterschiede zwischen Basisfall und Variante betreffen die 70 645 Kastenträger, deren Faktor in der Variante 25-mal kleiner ist.

=== Baustoff (K#sub[9]) <sec:mapping-k9>

Der Baustoff ist im #gls("nbi") in der ersten Stelle des Bauwerkstyps (`STRUCTURE_KIND_043A`) erfasst @federalhighwayadministrationRecordingCodingGuide1995.
@tab:mapping-k9 zeigt die Zuordnung zu den Baustoffgruppen von KUBA.

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (center, left, left, right, right),
    table.header([`043A`], [Bezeichnung], [Gruppe], [K#sub[9]], [NBI-Brücken]),
    [1, 2], [Concrete (continuous)], [Beton], [1], [130 430],
    [5, 6], [Prestressed concrete (continuous)], [Beton], [1], [172 753],
    [3, 4], [Steel (continuous)], [Stahl], [5.67], [156 243],
    [9], [Aluminum, Wrought Iron, or Cast Iron], [Stahl], [5.67], [276],
    [7], [Wood or Timber], [Holz/Mauerwerk], [6.67], [15 274],
    [8], [Masonry], [Holz/Mauerwerk], [6.67], [971],
    [0], [Other], [Sonstiges], [6.67], [175],
  ),
  caption: [Zuordnung der NBI-Baustoffe (`043A`) zu K#sub[9]],
) <tab:mapping-k9>

Für Stahl wird wie im KUBA-Code der Wert 5.67 verwendet (A25).
Das Quelldokument nennt dagegen 3.67 @proskeASTRABericht.
Der Wert wurde dort gesenkt, weil der hohe Ausgangswert vor allem auf alte Stahlfachwerkbrücken zurückgeht, die in der Schweiz kaum vorkommen.
Diese Begründung trifft auf die USA nicht zu; zudem muss der Basisfall mit dem KUBA-Code übereinstimmen.
Der Wert 3.67 wird deshalb nur als Variante gerechnet.
Da ein Drittel der NBI-Brücken aus Stahl ist, aber nur 0.6 % der ASTRA-Brücken, betrifft diese Wahl fast nur den amerikanischen Bestand.

Aluminium, Schmiede- und Gusseisen werden wie Stahl behandelt (A22).
Verbundbrücken sind im #gls("nbi") nicht als eigene Kategorie erfasst.
Die 140 450 Stahlträgerbrücken (`043A` = 3, 4 und `043B` = 02) werden deshalb als Stahl gerechnet, auch wenn ein Teil davon vermutlich als Verbundträger wirkt (A33).
In KUBA erhalten Verbundbrücken den Wert 1.

== Annahmen bei fehlenden Daten <sec:fehlende-daten>

Die Werte bei fehlenden Angaben sind für alle Faktoren in @tab:faktoruebersicht im Anhang zusammengestellt.
Wie stark diese Werte das Ergebnis beeinflussen, wird in @sec:sens-strafwerte mit einer Variante ohne Strafwerte geprüft.

// TODO: KUBA-Defaults (A02–A08), Sonderwerte wie Baujahr 0 oder Umbaujahr 9999.
// TODO: Fehlen Normjahr und Baujahr, gilt K_1 = 9 (A02); der KUBA-Code ergibt 0.5 (A35, @sec:kuba-referenz).

== Umsetzung in Python

// TODO: Vektorisierung, Verifikation am ASTRA-Referenzergebnis.
// TODO: Pipeline map → factors → compute_pc (src/mapping.py, src/factors.py, src/compute_pc.py); nur der map-Schritt unterscheidet ASTRA und NBI.
// TODO: Klassengrenzen und Faktorwerte als Tabellen (mappings/klassengrenzen.csv, mappings/faktoren.csv); Varianten A25, A26, A31, A32 schaltbar (src/varianten.py).
// TODO: Ergebnis Regressionstest (results/regression/astra_abweichungen.csv): alle Faktoren und P_c ohne K_13 für 4 336 Brücken gleich wie KUBA (relative Toleranz 1e-12); einzige Abweichung 17 Brücken nach A35 (K_1 9 statt 0.5, P_c 18-mal höher).
//
// Orientierung für den Abschnitt (vom Studenten selbst zu schreiben):
// 1. Aufbau der Pipeline: map → factors → compute_pc.
//    Nur der map-Schritt unterscheidet ASTRA und NBI; damit ist sichergestellt, dass beide mit demselben Faktorsatz gerechnet werden.
// 2. Warum vektorisiert: über 600 000 Brücken.
//    Statt Brücke für Brücke werden ganze Spalten auf einmal berechnet.
// 3. Werte in Tabellen statt im Code: Klassengrenzen und Faktorwerte stehen in mappings/.
//    Dadurch lassen sich die Varianten einfach umschalten (A25, A26, A31, A32).
// 4. Verifikation: Vergleich Brücke für Brücke mit der KUBA-Referenz über objekt_id.
//    Alle 4 336 Brücken stimmen überein, ausser den 17 nach A35.
//    Bei diesen ist der Unterschied begründet und begrenzt: nur K_1, P_c genau 18-mal höher.
//    Toleranz 1e-12 erwähnen oder weglassen; für Nicht-Programmierer reicht „bis auf Rundungsfehler identisch".
// Zahlen nur aus results/regression/astra_abweichungen.csv bzw. results/pc/meta_basisfall.json.
// Laufzeit (python -m src.laufzeit → results/laufzeit/laufzeit.csv, Rechner in laufzeit_meta.json):
//    NBI-Basisfall map + factors + compute_pc rund 0.9 s für 476 122 Brücken (rund 2 µs pro Brücke); Gesamtlauf aller 5 Varianten für ASTRA und NBI rund 7.6 s.
//    Einmalig vorher: NBI-Rohdaten einlesen rund 24 s, ASTRA-Excel rund 2 s.
//    Kein direkter Vergleich mit KUBA gemessen; K_13 wird nicht gerechnet (A10).

=== Referenzrechnung mit KUBA <sec:kuba-referenz>

// Zahlen aus results/kuba_referenz/astra_kuba_referenz_meta.json und der Prüfung der Referenz (ki-log.md, 2026-10-29).

Die neue Berechnung wird an einem Referenzergebnis geprüft, das mit dem Programm KUBA selbst erzeugt wird.
KUBA ist für die Anzeige in einem Jupyter-Notebook geschrieben: Es rechnet jede Brücke einzeln und zeigt das Ergebnis direkt auf einer Karte, in einer Tabelle und in Grafiken an, speichert es aber nicht.
Für die Referenz wird KUBA deshalb mit einem eigenen Steuerskript ausgeführt (@tab:kuba-referenz-dateien).

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Datei], [Aufgabe]),
    [`kuba/setup_kuba_referenz.py`], [Kopie des KUBA-Codes und der Daten im Ordner `kuba_referenz/` anlegen; das Original bleibt unverändert],
    [`kuba/a31_gewaesser_massgebend.patch`], [einzige Änderung am KUBA-Code: Gewässer massgebend bei K#sub[6] (A31)],
    [`kuba/run_kuba_referenz.py`], [KUBA ohne Karten und Grafiken ausführen und alle Faktoren pro Brücke speichern],
    [`kuba/requirements-kuba.txt`], [Python-Pakete der separaten Umgebung für KUBA],
  ),
  caption: [Dateien der Referenzrechnung mit KUBA],
) <tab:kuba-referenz-dateien>

KUBA läuft in einer eigenen Python-Umgebung, getrennt von der Umgebung dieser Arbeit.
Die Pakete für Karten, interaktive Tabellen und Grafiken werden nicht installiert; das Steuerskript ersetzt diese Teile durch leere Platzhalter.
Der Platzhalter der Brückentabelle zeichnet dabei alle Werte auf, die KUBA für jede Brücke berechnet.
Die Berechnung selbst läuft unverändert im Code von KUBA.
Stützbauwerke werden nicht gerechnet (A34), Schadenskosten und Verkehrsdaten werden nicht gespeichert.

Am Code von KUBA wird nur die Regel für mehrere „Überquert"-Einträge geändert (A31).
Die Änderung ist als Patch-Datei dokumentiert und wird beim Anlegen der Kopie automatisch angewendet.
Sie betrifft 24 Brücken, die dadurch K#sub[6] = 8.7 erhalten, 22 davon statt 5 und 2 statt 1.

KUBA berechnet die Einsturzwahrscheinlichkeit mit K#sub[13].
Gespeichert werden deshalb beide Werte: die Einsturzwahrscheinlichkeit von KUBA mit K#sub[13] und das Produkt aller übrigen Faktoren ohne K#sub[13] (A10).
Das zweite ist das Referenzergebnis für diese Arbeit.
Weil das Alter vom aktuellen Jahr abhängt, wird das Rechenjahr 2026 mit den Ergebnissen gespeichert (A01).

Bei der Ausführung zeigten sich zwei technische Unterschiede zur ursprünglichen Umgebung von KUBA:

- KUBA speichert die Erdbebenzone jeder Brücke in einer Zwischendatei, deren Schlüssel die Koordinaten als Text sind.
  Mit einer neueren Version der Koordinatenumrechnung unterscheiden sich die letzten Nachkommastellen, sodass die Schlüssel nicht mehr passen.
  KUBA bestimmt die Zonen deshalb mit seinem eigenen Code neu; für alle 4 212 Koordinaten der ursprünglichen Zwischendatei ergibt sich dieselbe Zone.
- KUBA soll Brücken ohne Koordinaten überspringen.
  In der aktuellen Version der Geometriebibliothek gilt ein Punkt ohne Koordinaten aber nicht mehr als leer, deshalb rechnet KUBA hier alle 4 336 Brücken.
  In der ursprünglichen Umgebung wurden die 8 Brücken ohne Koordinaten übersprungen.
  Da sie in dieser Arbeit ohnehin berücksichtigt werden (A11), ist das Referenzergebnis für alle Brücken vorhanden.

Fehlen bei einer Brücke sowohl das Normjahr als auch das Baujahr, erhält sie im KUBA-Code K#sub[1] = 0.5, also den günstigsten Wert.
Vorgesehen ist in diesem Fall der ungünstigste Wert 9 (A02).
Die Ursache ist, dass ein fehlendes Baujahr im Code nicht als fehlend erkannt wird, sodass keine der Jahresgrenzen zutrifft.
Das betrifft 17 ASTRA-Brücken.
Die Referenz rechnet bewusst wie KUBA, damit sie nur in der dokumentierten Regel A31 vom Original abweicht.
Die neue Berechnung verwendet für diese Brücken den Wert 9; im Vergleich mit der Referenz werden sie gesondert behandelt (A35).

Die Referenz wurde wie folgt geprüft:
Alle 4 336 Brücken sind berechnet.
Die massgebende Funktion für K#sub[6] stimmt für alle Brücken mit der eigenen Aufbereitung der ASTRA-Daten überein.
Das Produkt der Faktoren ohne K#sub[13], multipliziert mit K#sub[13], ergibt exakt die Einsturzwahrscheinlichkeit von KUBA.
