#import "../vorlage/bfh.typ": gls

// Zahlen stammen aus der Ausgabe von `python -m src.prepare_nbi`,
// aus `notebooks/nbi_rohdaten_sichtung.py` und aus den Tests in `tests/`.
// Faktorwerte: mappings/faktoren.csv und mappings/klassengrenzen.csv;
// Wertebereiche von P_c: results/pc/astra_basisfall.parquet und nbi_basisfall.parquet.

= Methodik <sec:methodik>

Dieses Kapitel beschreibt, wie die Einsturzwahrscheinlichkeit für jede Brücke der beiden Datensätze berechnet wird.
Zuerst werden die Berechnungsformel und der verwendete Faktorsatz festgelegt (@sec:formel).
Danach folgen die Aufbereitung der Rohdaten (@sec:aufbereitung) und die Zuordnung der NBI-Codes zu den Kategorien von #gls("kuba") (@sec:mapping).
@sec:fehlende-daten erläutert, welche Werte Brücken mit fehlenden Angaben erhalten.
Zum Schluss werden die Umsetzung in Python und ihre Prüfung an einem Referenzergebnis von #gls("kuba") beschrieben (@sec:umsetzung).

Leitgedanke aller Schritte ist, dass die Brücken des #gls("astra") und des #gls("nbi") mit demselben Faktorsatz und derselben Berechnung bewertet werden.
Nur so lässt sich ein Unterschied in den Ergebnissen auf die Brückenbestände zurückführen und nicht auf unterschiedliche Rechenregeln.
Wo die beiden Datensätze nicht dieselben Angaben enthalten, ist eine Annahme nötig.
Jede Annahme hat eine Kennung (A01, A02, …), die im Text angegeben ist; die vollständige Liste steht im Anhang (@sec:annahmen).

== Berechnungsformel und verwendeter Faktorsatz <sec:formel>

Ausgangspunkt ist die Formel des ASTRA-Berichts mit dem Grundwert P#sub[f] · K#sub[4] und zwölf Korrekturfaktoren (@eq:pc-allgemein in @sec:korrekturfaktoren).
Die Faktoren K#sub[2], K#sub[5], K#sub[10] und K#sub[12] sind bereits in #gls("kuba") fest auf 1 gesetzt.
Damit wird in dieser Arbeit für jede Brücke folgende Einsturzwahrscheinlichkeit pro Jahr berechnet:

$ P_"c" = (0.7 dot H_1 + 0.3 dot H_2) dot K_1 dot K_3 dot K_6 dot K_7 dot K_8 dot K_9 dot K_11 dot K_13 $ <eq:pc-arbeit>

Der Klammerausdruck ist der Grundwert nach @eq:grundwert aus Zustand (H#sub[1]) und Alter (H#sub[2]).
Die Robustheit K#sub[11] ist wie in #gls("kuba") gleich 1, weil sie über die Normgeneration bereits in K#sub[1] enthalten ist (A09).
Der Erdbebenfaktor K#sub[13] wird für beide Datensätze auf 1 gesetzt (A10).
Er ist in #gls("kuba") zwar wirksam, würde aber eine räumliche Verschneidung mit unterschiedlichen nationalen Gefährdungskarten erfordern und zählt nicht zu den Kernparametern des Vergleichs (@sec:einleitung[Kapitel]).
Wirksam sind damit der Grundwert und die sechs Faktoren K#sub[1], K#sub[3], K#sub[6], K#sub[7], K#sub[8] und K#sub[9].

@tab:faktoren-bereich zeigt, in welchem Bereich die wirksamen Faktoren im Basisfall liegen.
Die Spannweite der Werte ist sehr unterschiedlich.
K#sub[3] und K#sub[1] können die Einsturzwahrscheinlichkeit einer Brücke um mehr als eine Zehnerpotenz verändern, K#sub[7] dagegen nur um rund 20 %.
Wie sich das auf die Verteilung der Ergebnisse auswirkt, zeigt @sec:gipfel.

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (left, left, right, right, right),
    table.header([Faktor], [Bedeutung], [kleinster Wert], [grösster Wert], [Verhältnis]),
    [P#sub[f] · K#sub[4]], [Zustand und Alter (Grundwert)], [1.04·10#super[−6]], [5.16·10#super[−5]], [50],
    [K#sub[1]], [menschliche Fehler (Normgeneration)], [0.5], [9], [18],
    [K#sub[3]], [statische Bestimmtheit], [0.014], [1], [71],
    [K#sub[6]], [Überführung], [1], [8.7], [8.7],
    [K#sub[7]], [statische Berechnung (Spannweite)], [0.712], [0.846], [1.2],
    [K#sub[8]], [Brückentyp], [0.4], [3], [7.5],
    [K#sub[9]], [Baustoff], [1], [6.67], [6.7],
    [K#sub[11], K#sub[13]], [Robustheit, Erdbeben], [1], [1], [1],
  ),
  caption: [Wertebereich der Faktoren im Basisfall; Werte aus `mappings/faktoren.csv` und `mappings/klassengrenzen.csv`],
) <tab:faktoren-bereich>

Multipliziert man jeweils alle kleinsten und alle grössten Werte, liegt die Einsturzwahrscheinlichkeit zwischen rund 2·10#super[−9] und 7·10#super[−2] pro Jahr.
Tatsächlich berechnet werden im Basisfall Werte zwischen 1.4·10#super[−7] und 4.4·10#super[−2] für die ASTRA-Brücken und zwischen 3.2·10#super[−8] und 6.8·10#super[−2] für die NBI-Brücken.
Die absoluten Werte gelten nach Einschätzung der Autoren der Methode als überhöht @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Die Ergebnisse werden deshalb vor allem als relativer Vergleich der beiden Bestände ausgewertet; die absoluten Werte werden zusätzlich angegeben.

Die Faktorwerte, Klassengrenzen und Ersatzwerte werden aus dem Programmcode von #gls("kuba") übernommen (`BridgeRisks.py`).
Fachliche Grundlage ist der ASTRA-Bericht @proskeASTRABericht.
An einigen Stellen weichen Programmcode und Bericht voneinander ab (@tab:abweichungen-kuba).
Im Basisfall gilt dann der Programmcode, damit die neue Berechnung für die ASTRA-Brücken mit #gls("kuba") übereinstimmt und daran geprüft werden kann (@sec:regressionstest).
Eine Ausnahme bildet der Wert bei fehlendem Norm- und Baujahr, weil der Programmcode dort wegen eines Programmfehlers von der vorgesehenen Regel abweicht (A35).
Die Regel für mehrere Überführungen wurde mit dem Betreuer neu festgelegt und gilt sowohl in der neuen Berechnung als auch in der Referenzrechnung mit #gls("kuba") (A31).

#figure(
  table(
    columns: (auto, 1fr, 1fr, auto),
    align: (left, left, left, left),
    table.header([Angabe], [Programmcode KUBA], [ASTRA-Bericht], [Basisfall]),
    [K#sub[9] Stahl], [5.67], [3.67], [Code (A25)],
    [H#sub[2] zweite Stufe], [bis 2 Jahre], [bis 3 Jahre], [Code (A41)],
    [K#sub[1] ohne Norm- und Baujahr], [0.5 (Programmfehler)], [ungünstigster Wert 9], [Bericht (A35)],
    [K#sub[7] Spannweite 0], [gilt als Angabe], [gilt als fehlend], [Bericht (A30)],
    [K#sub[6] mehrere Überführungen], [erster Eintrag], [nicht geregelt], [Gewässer massgebend (A31)],
  ),
  caption: [Abweichungen zwischen Programmcode von #gls("kuba") und ASTRA-Bericht und gewählte Regel im Basisfall],
) <tab:abweichungen-kuba>

Die Abweichung bei K#sub[7] betrifft nur das #gls("nbi") (430 Brücken), weil im ASTRA-Datensatz keine Spannweite 0 vorkommt.
Die Abweichung bei K#sub[6] betrifft dagegen nur ASTRA: 35 Brücken haben mehrere „Überquert“-Einträge, und bei 24 davon steht ein anderer Eintrag vor dem Gewässer.
Im #gls("nbi") ist jede Kombination als ein einziger Code erfasst; dieselbe Regel gilt dort über die Zuordnung (A29).
Der Wert für Stahl wird in der Sensitivitätsanalyse als Variante geprüft (@sec:sensitivitaet[Kapitel]).

Das Alter jeder Brücke wird wie in #gls("kuba") aus dem aktuellen Kalenderjahr und dem Baujahr berechnet (A01).
Alle Ergebnisse dieser Arbeit beziehen sich auf das Rechenjahr 2026, das mit den Ergebnissen gespeichert wird.
Eine Rechnung in einem späteren Jahr ergibt für ältere Brücken einen höheren Grundwert.

== Datenaufbereitung <sec:aufbereitung>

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
Eine Zustandsnote „N“ (nicht bewertet) bleibt zum Beispiel erhalten und erhält erst bei der Berechnung der Faktoren nach den Regeln von #gls("kuba") den ungünstigsten Wert (@sec:fehlende-daten).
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
    [`OWNER_022`], [Code], [Eigentümer, nur für spätere Teilauswertungen (@sec:ausblick)],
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
    [`LAT_016`, `LONG_017`], [Text], [Koordinaten in Grad, Minuten, Sekunden; nicht umgerechnet],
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

Die Koordinaten `LAT_016` und `LONG_017` sind im #gls("nbi") als Grad, Minuten und Sekunden ohne Trennzeichen erfasst @federalhighwayadministrationRecordingCodingGuide1995.
Sie bleiben als Text gespeichert und werden nicht in Dezimalgrad umgerechnet.
Für die Einsturzwahrscheinlichkeit werden sie nicht benötigt, weil K#sub[13] auf 1 gesetzt ist (A10) und keine Karten erstellt werden; räumliche Auswertungen sind im Ausblick aufgeführt (@sec:ausblick).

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
Alle 19 Tests der Datenaufbereitung sind bestanden; sie sind Teil der gesamten Testsammlung, die in @sec:regressionstest beschrieben ist.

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

=== Aufbereitung der ASTRA-Daten <sec:aufbereitung-astra>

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

Die Angabe, was eine Brücke überquert (K#sub[6]), steht nicht im Brückenblatt, sondern im zweiten Tabellenblatt.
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
Die Tabellen in den folgenden Abschnitten enthalten alle Codes, die im Basisfall vorkommen, mit der Anzahl betroffener NBI-Brücken.
Die Begründung jeder einzelnen Zuordnung steht in den Dateien in `mappings/` und in den vollständigen Zuordnungstabellen im Anhang (@sec:mapping-tabellen); eine Übersicht aller Faktoren mit Klassen, Werten und Ersatzwerten gibt @tab:faktoruebersicht.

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
Diese Vereinfachung unterstellt, dass sich die amerikanischen Normen ungefähr zur gleichen Zeit entwickelt haben wie die schweizerischen.
Ihr Einfluss wird in der Sensitivitätsanalyse mit um fünf Jahre verschobenen Klassengrenzen geprüft (A39, @sec:sensitivitaet[Kapitel]) und in @sec:k1-diskussion diskutiert, auch im Hinblick auf die Bemessungslast `DESIGN_LOAD_031`.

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
Für ASTRA-Brücken mit mehreren Einträgen gilt dieselbe Regel: Ist ein Gewässer darunter, ist dieses massgebend (A31, @sec:aufbereitung-astra).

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

// Anzahlen: results/datensichtung/fehlende_werte.csv (über @tab:fehlende-angaben),
// results/pc/*_basisfall.parquet (K_3 nicht definiert), data/processed/*.parquet (Sonderwerte).

Nicht für jede Brücke sind alle Angaben vorhanden, die für die Faktoren benötigt werden.
#gls("kuba") legt für jeden Faktor fest, welcher Wert dann gilt.
Diese Regeln werden für beide Datensätze unverändert übernommen (A02–A08); sie wurden mit dem Betreuer abgesprochen.
@tab:fehlende-regeln fasst sie zusammen.
Wie viele Brücken jeweils betroffen sind, zeigt @tab:fehlende-angaben in @sec:datensichtung.

Dabei sind drei Fälle zu unterscheiden:

- *Ersatzangabe:* Fehlt die eigentliche Angabe, wird eine verwandte Angabe verwendet.
  Für K#sub[1] ersetzt das Baujahr das fehlende Jahr der Belastungsnorm (A02), für K#sub[7] ersetzen die Spannweite und die Länge die fehlende grösste Spannweite (A06).
  Im #gls("nbi") wird für K#sub[1] immer das Baujahr verwendet, weil es kein Normjahr gibt (A21).
- *Ersatzwert:* Ist keine verwertbare Angabe vorhanden, gilt ein fester Wert.
  Meist ist das der ungünstigste Wert des Faktors; er wird im Folgenden als Strafwert bezeichnet.
  Eine Brücke mit fehlender Angabe wird damit nicht günstiger eingestuft, als sie möglicherweise ist.
- *Nicht definiert:* K#sub[3] ist nur für Balken vorgesehen.
  Bei allen anderen Brückentypen fehlt keine Angabe, sondern der Faktor ist für sie nicht festgelegt; er geht dann mit 1 in das Produkt ein (A04).
  Das betrifft 2 446 ASTRA-Brücken (56 %) und 107 007 NBI-Brücken (22 %).

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (left, left, left, left, left),
    table.header([Faktor], [Gilt als fehlend], [Ersatzwert], [Einordnung], [Annahme]),
    [H#sub[1]], [keine Zustandsklasse; ASTRA-Klasse 9 oder 91; NBI-Note „N“], [3·10#super[−5] (wie Klasse 5)], [ungünstigster], [A03, A20],
    [H#sub[2]], [kein Baujahr; ASTRA-Baujahr −1; Baujahr in der Zukunft], [1.019·10#super[−4] (wie über 90 Jahre)], [ungünstigster], [A03],
    [K#sub[1]], [weder Normjahr noch Baujahr], [9 (wie vor 1967)], [ungünstigster], [A02, A35],
    [K#sub[6]], [ASTRA: kein Eintrag „Überquert …“; NBI: `042B` leer], [8.7 (wie Gewässer)], [ungünstigster], [A05],
    [K#sub[7]], [weder Spannweite noch Länge; Wert 0], [25 m (K#sub[7] = 0.819)], [mittel], [A06, A30],
    [K#sub[8]], [Brückentyp unbekannt oder nicht zuordenbar], [0.4], [günstigster], [A07],
    [K#sub[9]], [Bauart unbekannt oder „Andere Bauart“], [6.67], [ungünstigster], [A08],
  ),
  caption: [Ersatzwerte bei fehlenden Angaben nach #gls("kuba"), für ASTRA und #gls("nbi") gleich],
) <tab:fehlende-regeln>

Als fehlend gilt nicht nur ein leeres Feld.
Einige Einträge bedeuten „nicht bekannt“ und werden deshalb gleich behandelt: die ASTRA-Zustandsklassen 9 und 91 (18 Brücken), das ASTRA-Baujahr −1 (4 Brücken) und die NBI-Zustandsnote „N“ (572 Brücken).
Eine grösste Spannweite von 0 m gilt wie im ASTRA-Bericht als fehlend (A30) @proskeASTRABericht[S. 46]; das betrifft 430 NBI-Brücken, bei denen dann die Gesamtlänge verwendet wird.
Ein Baujahr in der Zukunft würde ebenfalls als unbekannt gelten, kommt aber in keinem der beiden Datensätze vor.
Auch bei der Zuordnung der NBI-Codes wird bei fehlender Information der ungünstigere Wert gewählt, etwa für Balken ohne Angabe zur Durchlaufwirkung, die als Einfeldträger gelten (A28, @sec:mapping-k3).

Zwei Ersatzwerte sind nicht die ungünstigsten.
Ein unbekannter Brückentyp erhält wie im ASTRA-Bericht 0.4 @proskeASTRABericht[S. 46] und damit den kleinsten Wert der Basisfall-Gruppen.
Das betrifft nur 64 NBI-Brücken und keine ASTRA-Brücke; in der Sensitivitätsanalyse werden sie stattdessen als Balken, Plattenbalken oder Platte gerechnet (A38).
Bei fehlender Spannweite gilt 25 m, was mit K#sub[7] = 0.819 nahe am grössten Wert von 0.846 liegt.

Fehlen bei einer ASTRA-Brücke sowohl das Normjahr als auch das Baujahr, ist nach der Regel von #gls("kuba") der ungünstigste Wert K#sub[1] = 9 vorgesehen (A02).
Der Programmcode liefert in diesem Fall wegen eines Programmfehlers den günstigsten Wert 0.5 (A35).
Die neue Berechnung folgt der vorgesehenen Regel; die Folgen für den Vergleich mit #gls("kuba") sind in @sec:regressionstest beschrieben.

Die Strafwerte betreffen fast nur den ASTRA-Datensatz.
Bei 79 % der Schweizer Brücken fehlt die Überführung, bei 10.6 % der Baustoff und bei 4.6 % eine gültige Zustandsklasse (@tab:fehlende-angaben).
Im #gls("nbi") sind diese Angaben dagegen fast vollständig.
Die Strafwerte erhöhen deshalb die berechnete Einsturzwahrscheinlichkeit der Schweizer Brücken und verkleinern den Unterschied zwischen den Ländern.
Im Basisfall werden sie trotzdem beibehalten, weil beide Datensätze nach denselben Regeln wie in #gls("kuba") gerechnet werden sollen.
Wie stark sie das Ergebnis beeinflussen, zeigt die Variante ohne Strafwerte, in der fehlende Angaben die häufigste bekannte Klasse desselben Datensatzes erhalten (A42, @sec:sens-strafwerte).

== Umsetzung in Python <sec:umsetzung>

// KI-Entwurf (Claude Code, 2026-12-04) nach der Gliederung des Studenten, vom Studenten zu überarbeiten.
// Zahlen: results/laufzeit/laufzeit.csv und laufzeit_meta.json (gemessen 2026-10-29),
// results/regression/astra_abweichungen.csv, results/pc/meta_basisfall.json; Tests: python -m pytest tests (2026-12-04).

#gls("kuba") ist als Jupyter-Notebook für die Anzeige der Ergebnisse geschrieben und rechnet die Brücken einzeln nacheinander (@sec:kuba-referenz).
Für die 476 122 amerikanischen Brücken des Basisfalls, mit Durchlässen über 600 000, und rund 20 Rechenvarianten wurde die Berechnung deshalb in Python neu aufgebaut.
Der fachliche Inhalt, also Faktorwerte, Klassengrenzen und Ersatzwerte, stammt aus #gls("kuba"); neu sind der Aufbau und die Art der Berechnung.
Der Code liegt im Ordner `src/` und wird aus dem Projektordner gestartet.

=== Aufbau der Berechnung <sec:pipeline>

Die Berechnung ist in getrennte Schritte gegliedert, die je eine klar abgegrenzte Aufgabe haben (@tab:pipeline).
Die Aufbereitung der Rohdaten ist in @sec:aufbereitung beschrieben; die folgenden Schritte laden nur noch die gespeicherten Parquet-Dateien.

#figure(
  table(
    columns: (auto, auto, 1fr),
    table.header([Schritt], [Datei], [Aufgabe]),
    [Aufbereitung], [`src/prepare_nbi.py`, `src/prepare_astra.py`], [Rohdaten einlesen, bereinigen und als Parquet speichern (@sec:aufbereitung)],
    [Zuordnung (map)], [`src/mapping.py`], [Codes beider Datensätze in eine gemeinsame Tabelle mit KUBA-Gruppen, Jahren, Zustandsklasse und Spannweite überführen],
    [Faktoren (factors)], [`src/factors.py`], [eine Funktion pro Faktor mit Klassengrenzen, Gruppenwerten und Ersatzwerten],
    [Berechnung (compute_pc)], [`src/compute_pc.py`], [Alter, alle Faktoren und P#sub[c] für jede Brücke berechnen],
    [Speichern (export)], [`src/berechnung.py`], [Ergebnisse pro Datensatz und Variante als Parquet speichern, zusammen mit dem Rechenjahr],
  ),
  caption: [Schritte der Berechnung und zugehörige Dateien],
) <tab:pipeline>

Nur der Schritt der Zuordnung unterscheidet zwischen ASTRA und #gls("nbi").
Er enthält je eine Funktion für jeden Datensatz, die beide dieselbe Tabelle mit acht Spalten erzeugen: Normjahr, Baujahr, Zustandsklasse, Tragsystem, Gruppe der Überführung, Gruppe des Brückentyps, Gruppe des Baustoffs und Spannweite.
Ab hier durchlaufen beide Datensätze genau dieselben Funktionen.
Damit ist auch im Code sichergestellt, dass beide mit demselben Faktorsatz gerechnet werden.

Fehlende Angaben bleiben bei der Zuordnung zunächst leer.
Erst die Faktorfunktionen setzen die Ersatzwerte nach @sec:fehlende-daten ein.
Danach darf nur noch K#sub[3] leer sein, wenn die Brücke kein Balken ist; das Programm prüft dies und bricht sonst ab.
Erst dann wird P#sub[c] als Produkt aller Faktoren gebildet, wobei der nicht definierte Faktor K#sub[3] als 1 zählt.
So kann ein fehlender Wert nicht unbemerkt als 1 in das Ergebnis eingehen.

Gestartet wird die Berechnung mit `python -m src.berechnung`, für alle Varianten mit dem Zusatz `--alle-varianten`.
Das Ergebnis ist pro Datensatz und Variante eine Parquet-Datei in `results/pc/` mit einer Zeile pro Brücke, allen Eingangswerten, allen Faktoren und P#sub[c].
Eine zusätzliche Datei hält das Rechenjahr und die Mediane fest (A01).
Abbildungen und weitere Auswertungen entstehen in eigenen Skripten, die diese Ergebnisse lesen; die Berechnung selbst enthält keine Karten oder Grafiken.

=== Berechnung ganzer Spalten

#gls("kuba") ruft die Faktorfunktionen für jede Brücke einzeln auf.
Die neue Berechnung wendet jede Regel dagegen auf eine ganze Spalte gleichzeitig an, ähnlich wie eine Formel in einer Tabellenkalkulation, die für alle Zeilen auf einmal gilt.
Ein Faktor mit Klassengrenzen, etwa K#sub[1], wird für alle Brücken mit einem einzigen Vergleich gegen die Liste der Grenzen bestimmt.
Ein Faktor nach Gruppen, etwa K#sub[9], wird aus einer Nachschlagetabelle Gruppe → Wert gelesen.
Jede Faktorfunktion erhält eine Spalte und gibt eine Spalte zurück, sodass sie einzeln geprüft werden kann.

@tab:laufzeit zeigt die gemessene Rechenzeit.
Gemessen wurde mit dem Skript `src/laufzeit.py` als Median aus fünf Wiederholungen auf einem Windows-Rechner mit acht logischen Prozessorkernen.

#figure(
  table(
    columns: (1fr, auto, auto),
    align: (left, right, right),
    table.header([Schritt], [Brücken], [Rechenzeit]),
    [NBI-Rohdaten einlesen (einmalig)], [739 897], [24 s],
    [ASTRA-Excel-Datei einlesen (einmalig)], [4 336], [1.8 s],
    [ASTRA: Zuordnung, Faktoren und P#sub[c]], [4 336], [0.07 s],
    [NBI: Zuordnung, Faktoren und P#sub[c]], [476 122], [0.9 s],
    [Basisfall und die vier damals umgesetzten Varianten für beide Datensätze, mit Speichern und Vergleich mit #gls("kuba")], [480 458], [7.6 s],
  ),
  caption: [Rechenzeit der Berechnung, Median aus fünf Wiederholungen; Messung vom 29.10.2026 mit den damals umgesetzten Varianten Stahl 3.67, K#sub[8] nach Taricska, K#sub[6]-Reihenfolge und Tee Beam ohne K#sub[3] (`results/laufzeit/laufzeit.csv`)],
) <tab:laufzeit>

Die Berechnung aller Faktoren und der Einsturzwahrscheinlichkeit dauert damit rund 2 µs pro NBI-Brücke.
Am längsten dauert das einmalige Einlesen der Textdatei des #gls("nbi").
Die Rechenzeit von #gls("kuba") wurde nicht gemessen, weil das Referenzergebnis dabei hätte neu erzeugt werden müssen; ein direkter Vergleich ist deshalb nicht möglich.

=== Faktorwerte und Varianten in Tabellen

Die Faktorwerte stehen in `mappings/faktoren.csv` und die Klassengrenzen von K#sub[1], H#sub[1], H#sub[2] und H#sub[3] in `mappings/klassengrenzen.csv`, jeweils mit Quellenangabe.
Der Code liest diese Tabellen ein und enthält selbst keine Faktorwerte.
Eine Änderung eines Werts ist damit an einer einzigen Stelle möglich und gilt automatisch für beide Datensätze.

Die Varianten der Sensitivitätsanalyse sind in `src/varianten.py` als Schalter festgelegt (@tab:varianten).
Jeder Schalter wirkt nur im Schritt der Zuordnung: Er ändert, welcher Gruppe oder Klasse eine Brücke angehört, aber nie die Faktorfunktionen selbst.
Für die Variante mit Stahl 3.67 (A25) zeigen die Stahlbrücken zum Beispiel auf eine eigene Gruppe „Stahl (Quelldokument)“, deren Wert in `faktoren.csv` steht.
Einzig die Variante mit Durchlässen lädt einen anderen Datenbestand (A36).
Automatische Tests prüfen, dass die Varianten nur die Faktoren verändern, die sie betreffen sollen.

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

Die Referenz selbst wurde auf drei Punkte geprüft:

- Alle 4 336 Brücken sind berechnet.
- Die massgebende Funktion für K#sub[6] stimmt für alle Brücken mit der eigenen Aufbereitung der ASTRA-Daten überein.
- Das Produkt der Faktoren ohne K#sub[13], multipliziert mit K#sub[13], ergibt exakt die Einsturzwahrscheinlichkeit von KUBA.

=== Vergleich mit dem Referenzergebnis <sec:regressionstest>

Die neue Berechnung wird für die ASTRA-Brücken Brücke für Brücke mit dem Referenzergebnis verglichen.
Die Zuordnung erfolgt über die eindeutige Objekt-ID der ASTRA-Datenbank.
Verglichen werden das Alter, die für K#sub[7] verwendete Spannweite, der Grundwert P#sub[f] · K#sub[4], die Faktoren K#sub[1], K#sub[3], K#sub[6], K#sub[7], K#sub[8], K#sub[9] und K#sub[11] sowie die Einsturzwahrscheinlichkeit ohne K#sub[13].
Zwei Werte gelten als gleich, wenn sie bis auf Rundungsfehler übereinstimmen (relative Abweichung höchstens 10#super[−12]).
Weil das Alter vom Rechenjahr abhängt, prüft der Vergleich zuerst, dass die Referenz im selben Kalenderjahr berechnet wurde (A01).

Das Ergebnis ist eindeutig:
Alle 4 336 Brücken sind in beiden Ergebnissen enthalten, auch die 8 ohne Koordinaten.
Für alle Brücken stimmen alle verglichenen Werte überein, mit Ausnahme der 17 Brücken ohne Norm- und Baujahr (A35).
Bei diesen unterscheidet sich nur K#sub[1] (9 statt 0.5), und die Einsturzwahrscheinlichkeit ist genau 18-mal so hoch wie in #gls("kuba").
Eine weitere Abweichung gibt es nicht.
Die Liste der Abweichungen wird bei jeder Berechnung des Basisfalls neu geschrieben (`results/regression/astra_abweichungen.csv`).
Auf den Median der ASTRA-Brücken haben die 17 Brücken praktisch keinen Einfluss: Mit dem Wert aus dem KUBA-Code wäre er um weniger als 0.1 % tiefer.

Damit ist gezeigt, dass die neue Berechnung die Methode von #gls("kuba") für die ASTRA-Daten korrekt wiedergibt.
Weil das #gls("nbi") ab der Zuordnung dieselben Funktionen durchläuft (@sec:pipeline), gilt das auch für die Berechnung der amerikanischen Brücken.
Nicht abgedeckt ist dadurch die Zuordnung der NBI-Codes selbst; sie beruht auf den Annahmen in @sec:mapping und wird mit eigenen Tests sowie der Sensitivitätsanalyse geprüft.

Der Vergleich ist Teil der automatischen Tests im Ordner `tests/`, die mit `python -m pytest tests` ausgeführt werden.
Die 106 Tests in 13 Dateien prüfen die Aufbereitung, die Zuordnungstabellen, die Faktorfunktionen mit Beispielwerten an den Klassengrenzen, die Varianten, den Vergleich mit #gls("kuba") und die Auswertungen.
Beim letzten Lauf am 4.12.2026 waren alle Tests bestanden.
Dass der Vergleich eine Abweichung auch tatsächlich erkennt, wurde mit einem absichtlich verfälschten Wert geprüft.
