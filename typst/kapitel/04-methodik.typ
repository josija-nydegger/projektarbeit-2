#import "../vorlage/bfh.typ": gls

// Zahlen stammen aus der Ausgabe von `python -m src.prepare_nbi`,
// aus `notebooks/nbi_rohdaten_sichtung.py` und aus den Tests in `tests/`.

= Methodik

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
Alle 4 336 Brücken bleiben im Datensatz, auch die 8 ohne Koordinaten, die KUBA überspringt (A11).

Die Angabe, was eine Brücke überquert (K#sub[6]), steht nicht im Brückenblatt, sondern im zweiten Blatt.
Sie wird über die Bauwerksnummer zugeordnet, und zwar wie in KUBA: Massgebend ist der erste Eintrag, der mit „Überquert" beginnt.
Für 897 Brücken (21 %) ist ein solcher Eintrag vorhanden.
35 Brücken haben mehrere solche Einträge, zum Beispiel „Überquert Strasse / Weg" und „Überquert Gewässer".
Deshalb werden zusätzlich alle Einträge gespeichert, sodass auch eine Variante mit dem Gewässer als massgebende Überführung möglich ist (A31).

// TODO: A31 nach Sitzung 28.10. (Entscheid Betreuer) nachführen.

Die Prüfung erfolgt wie beim #gls("nbi") mit automatischen Tests (`tests/test_astra.py`).
Sie stellen sicher, dass alle 4 336 Brücken erhalten bleiben, beim Umwandeln kein Wert verloren geht, die Zahlen mit einem direkten Einlesen der Excel-Datei übereinstimmen und die Funktion für jede Brücke dieselbe ist wie im KUBA-Vorgehen.
Die gespeicherte Datei ist 0.39 MB gross, die Excel-Datei 4.5 MB.

== Mapping NBI → KUBA-Kategorien <sec:mapping>

// Fliesstext erst nach der Sitzung vom 28.10.2026 ausformulieren (meetings/2026-10-28.md).
// Zahlen aus data/processed/nbi_2024.parquet (476 122 Brücken ohne Durchlässe).

=== Vorgehen

// TODO: Zwei Tabellen pro Faktor: NBI-Code → KUBA-Gruppe (mappings/*_nbi.csv) und Gruppe → Faktorwert (mappings/faktoren.csv).
// TODO: faktoren.csv gilt für ASTRA und NBI → derselbe Faktorsatz, Voraussetzung für den Vergleich.
// TODO: Faktorwerte aus KUBA-Code und Quelldokument (Tab. 3.22–3.28), NBI-Codes nach Coding Guide (S. 23–25).
// TODO: Jede Zuordnung mit Begründung und Annahme-ID; vollständige Tabellen im Anhang.
// TODO: Prüfung: tests/test_mappings.py (jeder Code im Datensatz zugeordnet, jede Gruppe mit Faktorwert).

=== Zustand und Alter (H1, H2)

// TODO: LOWEST_RATING als massgebende Note (A19), Umrechnung NBI-Note → ASTRA-Zustandsklasse gemäss Betreuer (A18, mappings/zustand_nbi_astra.csv).
// TODO: Note 0 → Klasse 5, N/leer → ungünstigster Wert (A20).
// TODO: Alter nur aus Baujahr YEAR_BUILT_027, kein Umbaujahr (A16); Bezugsjahr wie KUBA (A01).

=== Menschliche Fehler (K#sub[1])

// TODO: Kein Normjahr im NBI → Baujahr mit Schweizer Normgenerationen (A21).
// TODO: Vereinfachung hier nur nennen, Diskussion in Kap. 7.

=== Statische Bestimmtheit (K#sub[3])

// TODO: Nur für K_8-Gruppe Balken, wie KUBA (A04, A28); setzt das Mapping K_8 voraus.
// TODO: Durchlaufträger = 043A 2, 4, 6 ("continuous"), sonst Einfeldträger; Gerberträger im NBI nicht erkennbar, gleicher Faktor.
// TODO: Sonderfälle: 043A 7, 8, 9, 0 ohne Angabe → Einfeldträger; 045 = 1 bei "continuous" (3 163) → Einfeldträger (A28).
// TODO: Durchlaufende Platten (34 028) erhalten 1 wie ASTRA-Plattenbrücken; Antwort Betreuer 28.10. einarbeiten.
// TODO: Tabelle mappings/statik_nbi.csv.

=== Überführung (K#sub[6])

// TODO: 042B: Verkehr (5), Wasser inkl. Kombinationen und Relief for waterway (8.7), Other → "Überquert anderes" (5), leer → 8.7 (A05, A29).
// TODO: Begründung Hochwasser dominiert (Quelldokument S. 45); Anteil Wasser NBI vs. fehlende Angaben ASTRA (79 %, A05).
// TODO: Tabelle mappings/ueberfuehrung_nbi.csv; Bestätigung Betreuer 28.10. einarbeiten.

=== Spannweite (K#sub[7])

// TODO: Kein Mapping, nur Fallback: 048 → 049 → 25 m (A06); Spannweite 0 (430 Brücken) gilt als fehlend (A30).
// TODO: Abweichung vom KUBA-Code (prüft nur leere Werte) und Folge für den Regressionstest nennen.

=== Brückentyp (K#sub[8])

// TODO: Zuordnung 043B → KUBA-Gruppen (A23), Grenzfälle 00, 08, 18, 20, 22 (A27).
// TODO: Basisfall nur KUBA-Gruppen, Variante mit US-Typen aus Tab. 3.27 (Kastenbalken 0.04 usw.) (A26) – nach Entscheid Betreuer 28.10.
// TODO: Tee Beam (04): Basisfall Balken, Variante Rippenplatte (A26) – nach Entscheid Betreuer 28.10.
// TODO: Zusammenfassende Tabelle (Code, Bezeichnung, Anzahl, Gruppe, Faktor) aus mappings/brueckentyp_nbi.csv.

=== Baustoff (K#sub[9])

// TODO: 043A → Beton, Stahl, Holz/Mauerwerk, Sonstiges; Aluminium/Eisen wie Stahl (A22); kein eigener Code für Verbund.
// TODO: Stahl 5.67 (KUBA-Code) vs. 3.67 (Quelldokument) (A25) – nach Entscheid Betreuer 28.10.
// TODO: Tabelle mappings/baustoff_nbi.csv.

== Annahmen bei fehlenden Daten

// TODO: KUBA-Defaults (A02–A08), Sonderwerte wie Baujahr 0 oder Umbaujahr 9999.

== Umsetzung in Python

// TODO: Vektorisierung, Verifikation am ASTRA-Referenzergebnis.
