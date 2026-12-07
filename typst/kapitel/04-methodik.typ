#import "../vorlage/bfh.typ": gls

// Zahlen stammen aus der Ausgabe von `python -m src.prepare_nbi`,
// aus `notebooks/nbi_rohdaten_sichtung.py` und aus den Tests in `tests/`.
// Faktorwerte: mappings/faktoren.csv und mappings/klassengrenzen.csv;
// Wertebereiche von P_c: results/pc/astra_basisfall.parquet und nbi_basisfall.parquet.

= Methodik <sec:methodik>

Dieses Kapitel beschreibt, wie die Einsturzwahrscheinlichkeit für jede Brücke der beiden Datensätze berechnet wird.
Zunächst werden die Berechnungsformel und der verwendete Faktorsatz festgelegt (@sec:formel), gefolgt von der Aufbereitung der Rohdaten (@sec:aufbereitung) und der Zuordnung der NBI-Codes zu den Kategorien von #gls("kuba") (@sec:mapping).
Anschliessend erläutert @sec:fehlende-daten, welche Werte Brücken mit fehlenden Angaben erhalten.
Den Abschluss bilden die Umsetzung in Python und ihre Prüfung an einem Referenzergebnis von #gls("kuba") (@sec:umsetzung).
Technische Einzelheiten wie Skripte, gespeicherte Dateien, Rechenzeiten und automatische Tests sind im Anhang dokumentiert (@sec:code-reproduktion).

Leitgedanke aller Schritte ist es, die Brücken des #gls("astra") und des #gls("nbi") mit demselben Faktorsatz und derselben Berechnung zu bewerten.
Nur so lassen sich Unterschiede in den Ergebnissen auf die Brückenbestände zurückführen statt auf unterschiedliche Rechenregeln.
Wo beide Datensätze nicht dieselben Angaben enthalten, ist eine dokumentierte Annahme mit eigener Kennung (A01, A02, …) erforderlich; die vollständige Übersicht findet sich im Anhang (@sec:annahmen).

== Berechnungsformel und verwendeter Faktorsatz <sec:formel>

Ausgangspunkt ist die Formel des ASTRA-Berichts mit dem Grundwert $P_"f" dot K_4$ und zwölf Korrekturfaktoren (@eq:pc-allgemein in @sec:korrekturfaktoren).
Die Faktoren $K_2$, $K_5$, $K_10$ und $K_12$ sind bereits in #gls("kuba") fest auf 1 gesetzt.
Damit wird in dieser Arbeit für jede Brücke folgende Einsturzwahrscheinlichkeit pro Jahr berechnet:

$ P_"c" = (0.7 dot H_1 + 0.3 dot H_2) dot K_1 dot K_3 dot K_6 dot K_7 dot K_8 dot K_9 dot K_11 dot K_13 $ <eq:pc-arbeit>

Der Klammerausdruck ist der Grundwert nach @eq:grundwert aus Zustand ($H_1$) und Alter ($H_2$).
Die Robustheit $K_11$ ist wie in #gls("kuba") gleich 1, weil sie über die Normgeneration bereits in $K_1$ enthalten ist (A09).
Der Erdbebenfaktor $K_13$ wird für beide Datensätze auf 1 gesetzt (A10).
Er ist in #gls("kuba") zwar wirksam, würde aber eine räumliche Verschneidung mit unterschiedlichen nationalen Gefährdungskarten erfordern und zählt nicht zu den Kernparametern des Vergleichs (@sec:einleitung[Kapitel]).
Wirksam sind damit der Grundwert und die sechs Faktoren $K_1$, $K_3$, $K_6$, $K_7$, $K_8$ und $K_9$.

Der Wertebereich der wirksamen Faktoren im Basisfall ist in @tab:faktoren-bereich zusammengestellt und unterscheidet sich stark zwischen den einzelnen Merkmalen.
Die Faktoren $K_3$ und $K_1$ können die Einsturzwahrscheinlichkeit einer Brücke um mehr als eine Zehnerpotenz verändern, $K_7$ dagegen nur um rund 20 %.
Wie sich diese unterschiedlichen Wertebereiche auf die Verteilung der Ergebnisse auswirken, zeigt @sec:gipfel.

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (left, left, right, right, right),
    table.header([Faktor], [Bedeutung], [kleinster Wert], [grösster Wert], [Verhältnis]),
    [$P_"f" dot K_4$], [Zustand und Alter (Grundwert)], [1.04·10#super[−6]], [5.16·10#super[−5]], [50],
    [$K_1$], [menschliche Fehler (Normgeneration)], [0.5], [9], [18],
    [$K_3$], [statische Bestimmtheit], [0.014], [1], [71],
    [$K_6$], [Überführung], [1], [8.7], [8.7],
    [$K_7$], [statische Berechnung (Spannweite)], [0.712], [0.846], [1.2],
    [$K_8$], [Brückentyp], [0.4], [3], [7.5],
    [$K_9$], [Baustoff], [1], [6.67], [6.7],
    [$K_11$, $K_13$], [Robustheit, Erdbeben], [1], [1], [1],
  ),
  caption: [Wertebereich der Faktoren im Basisfall; Werte aus `mappings/faktoren.csv` und `mappings/klassengrenzen.csv`],
) <tab:faktoren-bereich>

Multipliziert man jeweils alle kleinsten und alle grössten Werte, liegt die Einsturzwahrscheinlichkeit zwischen rund 2·10#super[−9] und 7·10#super[−2] pro Jahr.
Tatsächlich berechnet werden im Basisfall Werte zwischen 1.4·10#super[−7] und 4.4·10#super[−2] für die ASTRA-Brücken und zwischen 3.2·10#super[−8] und 6.8·10#super[−2] für die NBI-Brücken.
Die absoluten Werte gelten nach Einschätzung der Autoren der Methode als überhöht @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Die Ergebnisse werden deshalb vor allem als relativer Vergleich der beiden Bestände ausgewertet; die absoluten Werte werden zusätzlich angegeben.

Die Faktorwerte, Klassengrenzen und Ersatzwerte werden aus dem Programmcode von #gls("kuba") (`BridgeRisks.py`) übernommen, dessen fachliche Grundlage der ASTRA-Bericht bildet @proskeASTRABericht.
An einigen Stellen weichen Programmcode und Bericht voneinander ab (@tab:abweichungen-kuba).
Im Basisfall gilt dann der Programmcode, damit die neue Berechnung für die ASTRA-Brücken mit #gls("kuba") übereinstimmt und daran geprüft werden kann (@sec:regressionstest).
Eine Ausnahme bildet der Wert bei fehlendem Norm- und Baujahr, da der Programmcode dort wegen eines Programmfehlers von der vorgesehenen Regel abweicht (A35).
Die Regel für mehrere Überführungen wurde mit dem Betreuer festgelegt und gilt sowohl in der neuen Berechnung als auch in der KUBA-Referenz (A31; D. Proske, persönliche Mitteilung, 28.10.2026).

#figure(
  table(
    columns: (auto, 1fr, 1fr, auto),
    align: (left, left, left, left),
    table.header([Angabe], [Programmcode KUBA], [ASTRA-Bericht], [Basisfall]),
    [$K_9$ Stahl], [5.67], [3.67], [Code (A25)],
    [$H_2$ zweite Stufe], [bis 2 Jahre], [bis 3 Jahre], [Code (A41)],
    [$K_1$ ohne Norm- und Baujahr], [0.5 (Programmfehler)], [ungünstigster Wert 9], [Bericht (A35)],
    [$K_7$ Spannweite 0], [gilt als Angabe], [gilt als fehlend], [Bericht (A30)],
    [$K_6$ mehrere Überführungen], [erster Eintrag], [nicht geregelt], [Gewässer massgebend (A31)],
  ),
  caption: [Abweichungen zwischen Programmcode von #gls("kuba") und ASTRA-Bericht und gewählte Regel im Basisfall],
) <tab:abweichungen-kuba>

Die Abweichung bei $K_7$ betrifft nur das #gls("nbi") (430 Brücken), weil im ASTRA-Datensatz keine Spannweite 0 vorkommt.
Die Abweichung bei $K_6$ betrifft dagegen nur ASTRA: 35 Brücken haben mehrere «Überquert»-Einträge, und bei 24 davon steht ein anderer Eintrag vor dem Gewässer.
Im #gls("nbi") ist jede Kombination als ein einziger Code erfasst; dieselbe Regel gilt dort über die Zuordnung (A29).
Der Wert für Stahl wird in der Sensitivitätsanalyse als Variante geprüft (@sec:sensitivitaet[Kapitel]).

Das Alter jeder Brücke wird wie in #gls("kuba") aus dem aktuellen Kalenderjahr und dem Baujahr berechnet (A01).
Alle Ergebnisse dieser Arbeit beziehen sich auf das Rechenjahr 2026, das mit den Ergebnissen gespeichert wird.
Eine Rechnung in einem späteren Jahr ergibt für ältere Brücken einen höheren Grundwert.

== Datenaufbereitung <sec:aufbereitung>

Die Rohdaten des #gls("nbi") und des #gls("astra") werden einmalig eingelesen, bereinigt und für die weitere Berechnung gespeichert.
Die folgenden Abschnitte beschreiben zuerst das #gls("nbi"), danach die Unterschiede bei den ASTRA-Daten.
Das Ergebnis ist eine gespeicherte Tabelle mit einer Zeile pro Brücke und nur jenen Angaben, die für Korrekturfaktoren, Kontrollen und Sensitivitätsvarianten benötigt werden.
Alle weiteren Schritte greifen ausschliesslich auf diese Tabelle zurück.

Einlesen, Bereinigen und Speichern sind bewusst getrennte Schritte.
Das Einlesen verändert keinen Wert, sodass jede spätere Regel auf die unveränderten Rohdaten zurückgeführt werden kann.
Die Bereinigung wandelt Werte nur in ihren Datentyp um, interpretiert sie aber nicht.
Eine Zustandsnote «N» (nicht bewertet) bleibt zum Beispiel erhalten und erhält erst bei der Berechnung der Faktoren nach den Regeln von #gls("kuba") den ungünstigsten Wert (@sec:fehlende-daten).
So liegen alle fachlichen Regeln an einer Stelle.
Die zugehörigen Skripte, Dateien und automatischen Tests sind im Anhang beschrieben (@sec:code-reproduktion).

=== Einlesen

Alle Felder werden zunächst als Text eingelesen, damit führende Nullen erhalten bleiben, etwa im State Code `01` für Alabama oder im Brückentyp `02`.

Eine einzige Zeile der Rohdatei, die zur Brücke `000000000021795` in Pennsylvania gehört, weist 124 statt 123 Felder auf.
Ursache ist ein Komma ohne Anführungszeichen im Freitextfeld `OTHR_STATE_STRUC_NO_099` (Inhalt `1sDPG,2sDIB`).
Dieses Komma wird als Trennzeichen gelesen und verschiebt alle folgenden Felder um eine Stelle.
Die Zeile wird beim Einlesen repariert, indem die beiden Teile des Felds wieder zusammengefügt werden; die Brücke bleibt damit im Datensatz (A15).
Tritt eine weitere fehlerhafte Zeile auf, bricht das Einlesen mit einer Fehlermeldung ab, damit neue Fehler in späteren Versionen der Rohdatei nicht unbemerkt bleiben.

=== Bereinigung

Wie sich der amerikanische Datenbestand durch die einzelnen Filterschritte reduziert, fasst @tab:nbi-filter zusammen.

#figure(
  table(
    columns: (1fr, auto),
    table.header([Schritt], [Anzahl]),
    [Datenzeilen in der Rohdatei], [739~897],
    [Brücken (Record Type 1), inklusive reparierter Zeile], [623~904],
    [davon Durchlässe (`STRUCTURE_TYPE_043B` = 19)], [147~782],
    [Brücken im Basisfall (ohne Durchlässe)], [476~122],
  ),
  caption: [Datenbestand nach den Filterschritten],
) <tab:nbi-filter>

Durchlässe werden im Basisfall ganz ausgeschlossen, weil der ASTRA-Datensatz keinen Bauwerkstyp «Durchlass» kennt (A12).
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
    [`YEAR_BUILT_027`], [Ganzzahl], [Alter ($H_2$) und $K_1$ (A16, A21)],
    [`YEAR_RECONSTRUCTED_106`], [Ganzzahl], [nur Dokumentation, nicht verwendet (A16)],
    [`DESIGN_LOAD_031`], [Code], [Lastklasse, für die Diskussion von $K_1$ (A21)],
    [`DEGREES_SKEW_034`], [Ganzzahl], [Schiefe, nur für eine spätere Variante mit $K_13$ (A10)],
    [`SERVICE_UND_042B`], [Code], [überquerter Verkehrsweg oder Gewässer, $K_6$],
    [`STRUCTURE_KIND_043A`], [Code], [Baustoff und Durchlaufwirkung, $K_9$ und $K_3$],
    [`STRUCTURE_TYPE_043B`], [Code], [Brückentyp ($K_8$), Code 19 = Durchlass (A12)],
    [`MAIN_UNIT_SPANS_045`], [Ganzzahl], [Anzahl Felder, $K_3$],
    [`MAX_SPAN_LEN_MT_048`], [Dezimalzahl], [grösste Spannweite in m, $K_7$ (A06)],
    [`STRUCTURE_LEN_MT_049`], [Dezimalzahl], [Bauwerkslänge in m, Ersatzwert für $K_7$ (A06)],
    [`DECK_COND_058`], [Code], [Zustandsnote Fahrbahn],
    [`SUPERSTRUCTURE_COND_059`], [Code], [Zustandsnote Überbau, Sensitivitätsvariante (A19)],
    [`SUBSTRUCTURE_COND_060`], [Code], [Zustandsnote Unterbau],
    [`CULVERT_COND_062`], [Code], [Zustandsnote Durchlass],
    [`LOWEST_RATING`], [Code], [massgebende Zustandsnote, $H_1$ (A18–A20)],
    [`BRIDGE_LEN_IND_112`], [Code], [Mindestlänge von 20 ft (6.1 m) erfüllt],
    [`LAT_016`, `LONG_017`], [Text], [Koordinaten in Grad, Minuten, Sekunden; nicht umgerechnet],
    [`OTHR_STATE_STRUC_NO_099`], [Text], [nur Dokumentation der Reparatur (A15)],
  ),
  caption: [Behaltene Spalten des NBI mit Datentyp und Verwendung],
) <tab:nbi-spalten>

Codes werden als Kategorien gespeichert, damit führende Nullen erhalten bleiben und weniger Speicher benötigt wird.
Leerzeichen am Feldrand werden entfernt, ein kleines «n» bei der Zustandsnote wird in «N» umgewandelt, und leere Felder gelten nach der Bereinigung als fehlend.
Bei der Umwandlung in Zahlen geht kein Wert verloren: Jedes nicht leere Feld der Zahlenspalten enthält eine gültige Zahl.

Die Kombination aus State Code und Brückennummer ist nicht eindeutig, da in Massachusetts und Virginia je zwei unterschiedliche Brücken dieselbe Nummer tragen (abweichend in Lage, Baujahr und Länge).
Beide Brücken jedes Paars bleiben im Datensatz, und die Identifikation erfolgt über die Zeile statt über die Nummer (A24).

Die Koordinaten `LAT_016` und `LONG_017` sind im #gls("nbi") als Grad, Minuten und Sekunden ohne Trennzeichen erfasst @federalhighwayadministrationRecordingCodingGuide1995 und bleiben ohne Umrechnung in Dezimalgrad als Text gespeichert.
Für die Einsturzwahrscheinlichkeit werden sie nicht benötigt, weil $K_13$ auf 1 gesetzt ist (A10) und keine Karten erstellt werden; räumliche Auswertungen sind im Ausblick aufgeführt (@sec:ausblick).

=== Aufbereitung der ASTRA-Daten <sec:aufbereitung-astra>

Die ASTRA-Daten werden nach demselben Muster zunächst vollständig als Text eingelesen, bereinigt und gespeichert (@sec:code-reproduktion).
Gelesen werden die beiden Tabellenblätter der Excel-Datei, die auch KUBA verwendet: «Alle Brücken mit Zusatzinfos» mit einer Zeile pro Brücke und «Alle Bauwerke mit Zusatzinfo» mit der Funktion der Bauwerke.

Da die Spaltennamen der Excel-Datei geschützte Leerzeichen enthalten, erhalten die 15 benötigten Spalten einfache Namen, etwa `baujahr` statt «Baujahr» oder `groesste_spannweite_m` statt «Grösste Spannweite [m]».
Geschützte Leerzeichen in den Werten werden durch normale Leerzeichen ersetzt.
Wie beim #gls("nbi") werden die Werte bei der Bereinigung nur in ihren Datentyp umgewandelt.
Einträge wie die Zustandsklasse 9 oder das Baujahr −1 bleiben erhalten und werden erst bei der Berechnung der Faktoren als unbekannt behandelt (A03).
Alle 4~336 Brücken bleiben im Datensatz, einschliesslich der 8 Brücken ohne Koordinaten, weil die Koordinaten nur für die hier nicht berücksichtigte Erdbebenzone ($K_13$) benötigt werden (A10, A11).
KUBA überspringt solche Brücken, weil sich ohne Koordinaten kein Punkt auf der Karte setzen lässt; für die Einsturzwahrscheinlichkeit spielt das keine Rolle.
Auch im #gls("nbi") wird keine Brücke allein wegen fehlender Koordinaten ausgeschlossen.

Die Angabe, was eine Brücke überquert ($K_6$), steht nicht im Brückenblatt, sondern wird über die Bauwerksnummer aus dem zweiten Tabellenblatt zugeordnet.
Berücksichtigt werden dabei nur Einträge, die mit «Überquert» beginnen, was für 897 Brücken (21 %) zutrifft.
Insgesamt 35 Brücken weisen mehrere solche Einträge auf, etwa «Überquert Strasse / Weg» und «Überquert Gewässer».
KUBA verwendet in diesem Fall den ersten Eintrag in der Reihenfolge des Tabellenblatts.
In dieser Arbeit ist dagegen das Gewässer massgebend, sobald einer der Einträge ein Gewässer ist, weil Hochwasser die Einstürze dominiert @proskeASTRABericht (A31).
Dies betrifft 24 Brücken, bei denen ein anderer Eintrag vor dem Gewässer steht (22 mit Strasse oder Bahn, 2 mit «Überquert Natur»).
Dieselbe Regel gilt für Kombinationen im #gls("nbi") (A29).
Für den Vergleich mit KUBA wird deshalb auch die Referenzrechnung mit dieser Regel durchgeführt (@sec:kuba-referenz).
Zusätzlich bleiben alle Einträge gespeichert, damit die ursprüngliche Reihenfolge von KUBA als Variante möglich bleibt.

== Mapping NBI → KUBA-Kategorien <sec:mapping>

// Zahlen aus data/processed/nbi_2024.parquet (476 122 Brücken ohne Durchlässe)
// und results/datensichtung/ (python -m src.datensichtung); Entscheide: meetings/2026-10-28.md.

=== Vorgehen

Die Korrekturfaktoren von KUBA sind für die Codes der ASTRA-Datenbank festgelegt @proskeASTRABericht.
Damit das #gls("nbi") mit denselben Faktoren gerechnet werden kann, werden seine Codes zuerst den Gruppen von KUBA zugeordnet.
Diese Zuordnung ist nicht im Programmcode hinterlegt, sondern in Tabellen im Ordner `mappings/` festgelegt (@tab:mapping-tabellen).
Pro Faktor ordnet eine Tabelle jedem NBI-Code eine KUBA-Gruppe mit Begründung und Verweis auf die jeweilige Annahme zu.
Die Faktorwerte selbst stehen ausschliesslich in der gemeinsamen Tabelle `faktoren.csv`, auf die beide Datensätze über ihre jeweiligen Gruppentabellen zugreifen.
Damit ist sichergestellt, dass beide Bestände mit demselben Faktorsatz gerechnet werden.

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    table.header([Faktor], [NBI-Feld], [ASTRA-Feld], [Zuordnungstabellen]),
    [$H_1$], [`LOWEST_RATING`], [Zustandsklasse], [`zustand_nbi_astra.csv`],
    [$K_3$], [`043A`, `045`], [Typ-Code], [`statik_nbi.csv`, `statik_astra.csv`],
    [$K_6$], [`042B`], [Funktion], [`ueberfuehrung_nbi.csv`, `ueberfuehrung_astra.csv`],
    [$K_8$], [`043B`], [Typ-Code], [`brueckentyp_nbi.csv`, `brueckentyp_astra.csv`],
    [$K_9$], [`043A`], [Bauart-Code], [`baustoff_nbi.csv`, `baustoff_astra.csv`],
  ),
  caption: [Zuordnungstabellen in `mappings/`; die Faktorwerte stehen in `faktoren.csv`],
) <tab:mapping-tabellen>

Die Faktorwerte stammen aus dem KUBA-Code und dem Quelldokument @proskeASTRABericht, die Bedeutung der NBI-Codes aus dem Coding Guide @federalhighwayadministrationRecordingCodingGuide1995.
Für das Alter ($H_2$), $K_1$ und $K_7$ braucht es keine Zuordnungstabelle, weil diese Faktoren direkt aus Jahreszahlen und Längen berechnet werden.
Ein automatischer Test (`tests/test_mappings.py`) prüft, dass jeder Code, der in den Daten vorkommt, zugeordnet ist und jede Gruppe einen Faktorwert hat.
Die Tabellen in den folgenden Abschnitten enthalten alle Codes, die im Basisfall vorkommen, mit der Anzahl betroffener NBI-Brücken.
Die Begründung jeder einzelnen Zuordnung steht in den Dateien in `mappings/` und in den vollständigen Zuordnungstabellen im Anhang (@sec:mapping-tabellen); eine Übersicht aller Faktoren mit Klassen, Werten und Ersatzwerten gibt @tab:faktoruebersicht.

=== Zustand und Alter ($H_1$, $H_2$)

Das #gls("nbi") bewertet Fahrbahn, Überbau, Unterbau und Durchlass einzeln mit Noten von 0 bis 9 @federalhighwayadministrationRecordingCodingGuide1995.
Massgebend ist die tiefste dieser Noten (`LOWEST_RATING`), also das Bauteil im schlechtesten Zustand (A19).
Die Noten werden nach einer Tabelle des Betreuers in die fünf ASTRA-Zustandsklassen umgerechnet (A18, @tab:mapping-zustand; D. Proske, persönliche Mitteilung, 14.10.2026).
Die Note 0 («failed») fehlt in dieser Tabelle und wird der Klasse 5 zugeordnet (A20).
Brücken ohne Note («N») erhalten wie in KUBA den ungünstigsten Wert (A03).

#figure(
  table(
    columns: (auto, auto, auto),
    align: (left, center, right),
    table.header([NBI-Note], [ASTRA-Zustandsklasse], [NBI-Brücken]),
    [9, 8], [1], [41~365],
    [7, 6], [2], [295~039],
    [5], [3], [100~472],
    [4, 3], [4], [36~338],
    [2, 1, 0], [5], [2~336],
    [N], [unbekannt], [572],
  ),
  caption: [Umrechnung der NBI-Zustandsnoten in ASTRA-Zustandsklassen],
) <tab:mapping-zustand>

Nach der Umrechnung liegen 29 % der NBI-Brücken in den Klassen 3 bis 5, bei ASTRA 8 % (@sec:datensichtung).
Der Betreuer beurteilt diesen Unterschied als plausibel (D. Proske, persönliche Mitteilung, 28.10.2026).

Das Alter für $H_2$ wird wie in KUBA aus dem aktuellen Kalenderjahr und dem im Feld `YEAR_BUILT_027` erfassten Baujahr berechnet (A01).
Ein späterer Umbau (`YEAR_RECONSTRUCTED_106`) bleibt unberücksichtigt, da auch KUBA ausschliesslich das Baujahr verwendet (A16).

=== Menschliche Fehler ($K_1$)

$K_1$ hängt von der Normengeneration ab, nach der eine Brücke bemessen wurde @proskeASTRABericht.
KUBA liest dafür das Jahr der Belastungsnorm aus der ASTRA-Datenbank und verwendet nur ersatzweise das Baujahr (A02).
Da das #gls("nbi") kein Normjahr enthält, wird für alle amerikanischen Brücken ersatzweise das Baujahr mit den Klassengrenzen der Schweizer Normengenerationen verwendet (A21, @tab:mapping-k1).

#figure(
  table(
    columns: (auto, auto, auto),
    align: (left, right, right),
    table.header([Baujahr], [$K_1$], [NBI-Brücken]),
    [vor 1967 oder unbekannt], [9], [158~861 (33.4 %)],
    [1967–1972], [6], [43~720 (9.2 %)],
    [1973–1978], [4], [35~710 (7.5 %)],
    [1979–1984], [2], [31~960 (6.7 %)],
    [1985–2002], [1], [110~847 (23.3 %)],
    [ab 2003], [0.5], [95~024 (20.0 %)],
  ),
  caption: [$K_1$ nach Baujahr für die NBI-Brücken],
) <tab:mapping-k1>

Ein Drittel der amerikanischen Brücken erhält damit den höchsten Wert 9.
Diese Vereinfachung unterstellt, dass sich die amerikanischen Normen ungefähr zur gleichen Zeit entwickelt haben wie die schweizerischen.
Ihr Einfluss wird in der Sensitivitätsanalyse mit um fünf Jahre verschobenen Klassengrenzen geprüft (A39, @sec:sensitivitaet[Kapitel]) und in @sec:k1-diskussion diskutiert, auch im Hinblick auf die Bemessungslast `DESIGN_LOAD_031`.

=== Statische Bestimmtheit ($K_3$) <sec:mapping-k3>

$K_3$ unterscheidet bei Balkenbrücken zwischen statisch bestimmten Einfeld- und Gerberträgern (1) und statisch unbestimmten Durchlaufträgern (0.014) @proskeASTRABericht.
Alle anderen Brücken erhalten 1 (A04).
In KUBA ergibt sich die Unterscheidung direkt aus dem ASTRA-Typ-Code.
Im #gls("nbi") ist die Durchlaufwirkung dagegen im Baustoff-Code `043A` enthalten: Die Codes 2, 4 und 6 bezeichnen durchlaufenden Beton, Stahl und Spannbeton @federalhighwayadministrationRecordingCodingGuide1995.
Gerberträger sind im #gls("nbi") nicht erkennbar, sie haben aber denselben Faktor wie Einfeldträger.

Für das #gls("nbi") gelten folgende Regeln (A28, A32):

- $K_3$ gilt nur für die Gruppen Balken und Plattenbalken (Tee Beam, @sec:mapping-k8), weil ein T-Träger statisch wie ein Balken trägt.
- Durchlaufende Platten (34~028 Brücken) erhalten wie die ASTRA-Plattenbrücken 1.
- Holz, Mauerwerk, Eisen und andere Baustoffe (`043A` = 7, 8, 9, 0) enthalten keine Angabe zur Durchlaufwirkung und gelten als Einfeldträger, also mit dem ungünstigsten Wert.
- 3~163 Brücken sind als durchlaufend codiert, haben laut `MAIN_UNIT_SPANS_045` aber nur ein Feld; 2~600 davon sind Balken oder Plattenbalken.
  Sie gelten ebenfalls als Einfeldträger.

Damit erhalten 89~917 NBI-Brücken (18.9 %) den Wert 0.014, darunter 8~109 Plattenbalken; im ASTRA-Bestand sind es 1~415 Brücken (32.6 %).
Weil sich der Faktor um das Siebzigfache unterscheidet, wird die Behandlung der Plattenbalken in der Sensitivitätsanalyse geprüft (Variante ohne $K_3$).

=== Überführung ($K_6$)

$K_6$ berücksichtigt, was eine Brücke überquert, weil Hochwasser die Einstürze dominiert @proskeASTRABericht.
Im #gls("nbi") ist das im Feld `SERVICE_UND_042B` erfasst (@tab:mapping-k6).
Kombinationen mit einem Gewässer und Entlastungsbrücken für Hochwasser («Relief for waterway») werden wie Gewässer behandelt (A29).
Der Code «Other» entspricht dem ASTRA-Eintrag «Überquert anderes» und erhält 5.
Bei fehlender Angabe gilt wie in KUBA der ungünstigste Wert 8.7 (A05).
Für ASTRA-Brücken mit mehreren Einträgen gilt dieselbe Regel: Ist ein Gewässer darunter, ist dieses massgebend (A31, @sec:aufbereitung-astra).

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (center, left, left, right, right),
    table.header([`042B`], [Bezeichnung], [Gruppe], [$K_6$], [NBI-Brücken]),
    [1], [Highway, with or without pedestrian], [Verkehr], [5], [81~628],
    [2], [Railroad], [Verkehr], [5], [15~182],
    [3], [Pedestrian-bicycle], [Verkehr], [5], [954],
    [4], [Highway-railroad], [Verkehr], [5], [5~887],
    [5], [Waterway], [Wasser], [8.7], [355~879],
    [6], [Highway-waterway], [Wasser], [8.7], [5~139],
    [7], [Railroad-waterway], [Wasser], [8.7], [1~761],
    [8], [Highway-waterway-railroad], [Wasser], [8.7], [1~717],
    [9], [Relief for waterway], [Wasser], [8.7], [4~082],
    [0], [Other], [Überquert anderes], [5], [3~867],
    [leer], [–], [Fehlend], [8.7], [26],
  ),
  caption: [Zuordnung der NBI-Überführung (`042B`) zu $K_6$],
) <tab:mapping-k6>

=== Spannweite ($K_7$)

Der Faktor $K_7$ hängt von der Spannweite ab und berechnet sich über einen vierstufigen, spannweitenabhängigen Hilfswert $H_3$ als $K_7 = 0.7 + 5 dot H_3$ (@tab:faktoruebersicht) @proskeASTRABericht.
$K_7$ liegt damit nur zwischen 0.71 und 0.85 und erfordert keine eigene Code-Zuordnungstabelle, sondern nur eine Regel für fehlende Werte.
KUBA verwendet dafür die grösste Spannweite, ersatzweise die Spannweite, dann die Länge und zuletzt den Ersatzwert 25 m (A06).
Da das #gls("nbi") keine separate Spannweite führt, wird dort die grösste Spannweite (`MAX_SPAN_LEN_MT_048`) und ersatzweise die Gesamtlänge (`STRUCTURE_LEN_MT_049`) herangezogen.
Eine grösste Spannweite von 0 gilt wie im Quelldokument als fehlend (A30), was 430 NBI-Brücken betrifft.
Im ASTRA-Datensatz treten keine Nullwerte auf, weshalb diese Regel dort nichts ändert.

=== Brückentyp ($K_8$) <sec:mapping-k8>

Der Brückentyp ist im #gls("nbi") im Feld `STRUCTURE_TYPE_043B` mit 23 Codes erfasst @federalhighwayadministrationRecordingCodingGuide1995.
KUBA kennt dagegen nur sieben Gruppen: Platte, Balken, Bogen, Rahmen, Andere, Hängebrücke und Unbekannt.
Im Basisfall werden die NBI-Typen diesen Gruppen nach ihrer Bezeichnung zugeordnet (A23), damit beide Datensätze mit denselben Faktoren gerechnet werden (@tab:mapping-k8).

Das Quelldokument enthält in Tab. 3.27 zusätzlich Werte für Typen, die in der ASTRA-Datenbank nicht vorkommen, etwa Kastenbalken oder Fachwerke @proskeASTRABericht.
Diese Typen sind die übersetzten Brückentypen aus der Auswertung amerikanischer Brückeneinstürze von Taricska @taricskaCivilEngineeringGraduate.
Sie entsprechen in derselben Reihenfolge den Typen in deren Abb. 3-12 und damit direkt den NBI-Codes.
Diese Werte werden als Variante in der Sensitivitätsanalyse gerechnet (A26).

Der Tee Beam (T-Träger) entspricht der Zeile «Plattenbalken» in Tab. 3.27 und bildet eine eigene Gruppe mit dem Wert 0.5, analog zu den ASTRA-Plattenbrücken (A32).

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (center, left, left, left, right),
    table.header([`043B`], [Bezeichnung], [Basisfall], [Variante], [NBI-Brücken]),
    [01], [Slab], [Platte 0.5], [Vollplatte 0.5], [82~445],
    [04], [Tee Beam], [Plattenbalken 0.5], [Plattenbalken 0.5], [35~027],
    [02], [Stringer/Multi-beam or Girder], [Balken 1], [Balken 1], [242~268],
    [03], [Girder and Floorbeam System], [Balken 1], [Querträger 0.04], [4~866],
    [05, 06, 21], [Box Beam or Girders, Segmental Box], [Balken 1], [Kastenbalken 0.04], [70~645],
    [22], [Channel Beam], [Balken 1], [Rippenplatte 1.2], [16~273],
    [08], [Orthotropic], [Balken 1], [orthotrope Platte 3.21], [36],
    [11, 12], [Arch], [Bogen 2], [Bogen 2], [6~855],
    [07], [Frame], [Rahmen 0.5], [Rahmen 0.5], [6~240],
    [09], [Truss - Deck], [Andere 3], [Fachwerk oben 2.2], [378],
    [10], [Truss - Thru], [Andere 3], [Fachwerk unten 3.6], [7~159],
    [15–17], [Movable], [Andere 3], [Zugbrücke 1], [793],
    [14], [Stayed Girder], [Andere 3], [Andere 3], [69],
    [00], [Other], [Andere 3], [Andere 3], [2~908],
    [13], [Suspension], [Hängebrücke 3], [Hängebrücke 3], [96],
    [20, leer], [Mixed types, keine Angabe], [Unbekannt 0.4], [Unbekannt 0.4], [64],
  ),
  caption: [Zuordnung der NBI-Brückentypen (`043B`) zu $K_8$ im Basisfall und in der Variante nach Tab. 3.27],
) <tab:mapping-k8>

Einige Zuordnungen sind nicht eindeutig und wurden mit dem Betreuer festgelegt (A27; D. Proske, persönliche Mitteilung, 28.10.2026):
«Other» ist ein bekannter Typ ohne passende Kategorie und erhält wie die ASTRA-Gruppe «Spezielle Brücke» den Wert 3.
«Mixed types» ist laut Coding Guide nur für Anschlussfelder vorgesehen und gilt im Hauptfeld als unbekannt.
Orthotrope Platten werden im Basisfall als Balken gerechnet, weil das Quelldokument sie über den Baustoff Stahl berücksichtigt @proskeASTRABericht.
Die grössten Unterschiede zwischen Basisfall und Variante betreffen die 70~645 Kastenträger, deren Faktor in der Variante 25-mal kleiner ist.

=== Baustoff ($K_9$) <sec:mapping-k9>

Der Baustoff ist im #gls("nbi") in der ersten Stelle des Bauwerkstyps (`STRUCTURE_KIND_043A`) erfasst (@tab:mapping-k9) @federalhighwayadministrationRecordingCodingGuide1995.

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (center, left, left, right, right),
    table.header([`043A`], [Bezeichnung], [Gruppe], [$K_9$], [NBI-Brücken]),
    [1, 2], [Concrete (continuous)], [Beton], [1], [130~430],
    [5, 6], [Prestressed concrete (continuous)], [Beton], [1], [172~753],
    [3, 4], [Steel (continuous)], [Stahl], [5.67], [156~243],
    [9], [Aluminum, Wrought Iron, or Cast Iron], [Stahl], [5.67], [276],
    [7], [Wood or Timber], [Holz/Mauerwerk], [6.67], [15~274],
    [8], [Masonry], [Holz/Mauerwerk], [6.67], [971],
    [0], [Other], [Sonstiges], [6.67], [175],
  ),
  caption: [Zuordnung der NBI-Baustoffe (`043A`) zu $K_9$],
) <tab:mapping-k9>

Für Stahl wird im Basisfall der Wert 5.67 aus dem KUBA-Code übernommen (A25), statt des im Quelldokument genannten Werts 3.67 @proskeASTRABericht.
Das Quelldokument senkte diesen Faktor, weil der höhere Ausgangswert vor allem auf alte Stahlfachwerkbrücken zurückgeht, die in der Schweiz kaum vorkommen.
Da diese Begründung auf die USA nicht zutrifft und der Basisfall mit dem KUBA-Code übereinstimmen muss, wird 3.67 nur als Variante gerechnet.
Da ein Drittel der NBI-Brücken aus Stahl ist, aber nur 0.6 % der ASTRA-Brücken, betrifft diese Wahl fast nur den amerikanischen Bestand.

Aluminium, Schmiede- und Gusseisen werden der Gruppe Stahl zugeordnet (A22).
Verbundbrücken sind im #gls("nbi") nicht als eigene Kategorie erfasst; in KUBA erhalten sie den Wert 1.
Die 140~450 Stahlträgerbrücken (`043A` = 3, 4 und `043B` = 02) werden deshalb als Stahl gerechnet, auch wenn ein Teil davon vermutlich als Verbundträger wirkt (A33).

== Annahmen bei fehlenden Daten <sec:fehlende-daten>

// Anzahlen: results/datensichtung/fehlende_werte.csv (über @tab:fehlende-angaben),
// results/pc/*_basisfall.parquet (K_3 nicht definiert), data/processed/*.parquet (Sonderwerte).

Da nicht für jede Brücke alle benötigten Angaben vorliegen, legt #gls("kuba") für jeden Faktor Regeln für fehlende Werte fest.
Diese Regeln wurden mit dem Betreuer abgesprochen und unverändert für beide Datensätze übernommen (A02–A08; D. Proske, persönliche Mitteilung, 14.10.2026).
Eine Übersicht der geltenden Ersatzwerte gibt @tab:fehlende-regeln; die Anzahl betroffener Brücken ist in @tab:fehlende-angaben (@sec:datensichtung) aufgeführt.

Dabei sind drei Fälle zu unterscheiden:

- *Ersatzangabe:* Fehlt die eigentliche Angabe, wird eine verwandte Angabe verwendet.
  Für $K_1$ ersetzt das Baujahr das fehlende Jahr der Belastungsnorm (A02), für $K_7$ ersetzen die Spannweite und die Länge die fehlende grösste Spannweite (A06).
  Im #gls("nbi") wird für $K_1$ immer das Baujahr verwendet, weil es kein Normjahr gibt (A21).
- *Ersatzwert:* Ist keine verwertbare Angabe vorhanden, gilt ein fester Wert.
  Meist ist das der ungünstigste Wert des Faktors; er wird im Folgenden als Strafwert bezeichnet.
  Eine Brücke mit fehlender Angabe wird damit nicht günstiger eingestuft, als sie möglicherweise ist.
- *Nicht definiert:* $K_3$ ist nur für Balken vorgesehen.
  Bei allen anderen Brückentypen fehlt keine Angabe, sondern der Faktor ist für sie nicht festgelegt; er geht dann mit 1 in das Produkt ein (A04).
  Das betrifft 2~446 ASTRA-Brücken (56 %) und 107~007 NBI-Brücken (22 %).

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    align: (left, left, left, left, left),
    table.header([Faktor], [Gilt als fehlend], [Ersatzwert], [Einordnung], [Annahme]),
    [$H_1$], [keine Zustandsklasse; ASTRA-Klasse 9 oder 91; NBI-Note «N»], [3·10#super[−5] (wie Klasse 5)], [ungünstigster], [A03, A20],
    [$H_2$], [kein Baujahr; ASTRA-Baujahr −1; Baujahr in der Zukunft], [1.019·10#super[−4] (wie über 90 Jahre)], [ungünstigster], [A03],
    [$K_1$], [weder Normjahr noch Baujahr], [9 (wie vor 1967)], [ungünstigster], [A02, A35],
    [$K_6$], [ASTRA: kein Eintrag «Überquert …»; NBI: `042B` leer], [8.7 (wie Gewässer)], [ungünstigster], [A05],
    [$K_7$], [weder Spannweite noch Länge; Wert 0], [25 m ($K_7 = 0.819$)], [mittel], [A06, A30],
    [$K_8$], [Brückentyp unbekannt oder nicht zuordenbar], [0.4], [günstigster], [A07],
    [$K_9$], [Bauart unbekannt oder «Andere Bauart»], [6.67], [ungünstigster], [A08],
  ),
  caption: [Ersatzwerte bei fehlenden Angaben nach #gls("kuba"), für ASTRA und #gls("nbi") gleich],
) <tab:fehlende-regeln>

Als fehlend gilt nicht nur ein leeres Feld.
Einige Einträge bedeuten «nicht bekannt» und werden deshalb gleich behandelt: die ASTRA-Zustandsklassen 9 und 91 (18 Brücken), das ASTRA-Baujahr −1 (4 Brücken) und die NBI-Zustandsnote «N» (572 Brücken).
Eine grösste Spannweite von 0 m gilt wie im ASTRA-Bericht als fehlend (A30) @proskeASTRABericht[S. 46]; das betrifft 430 NBI-Brücken, bei denen dann die Gesamtlänge verwendet wird.
Ein Baujahr in der Zukunft würde ebenfalls als unbekannt gelten, kommt aber in keinem der beiden Datensätze vor.
Auch bei der Zuordnung der NBI-Codes wird bei fehlender Information der ungünstigere Wert gewählt, etwa für Balken ohne Angabe zur Durchlaufwirkung, die als Einfeldträger gelten (A28, @sec:mapping-k3).

Zwei Ersatzwerte weichen vom Prinzip des ungünstigsten Werts ab.
Ein unbekannter Brückentyp erhält wie im ASTRA-Bericht den Faktor 0.4 @proskeASTRABericht[S. 46] und damit den kleinsten Wert der Basisfall-Gruppen.
Das betrifft nur 64 NBI-Brücken und keine ASTRA-Brücke; in der Sensitivitätsanalyse werden sie stattdessen als Balken, Plattenbalken oder Platte gerechnet (A38).
Bei fehlender Spannweite gilt 25 m, was mit $K_7 = 0.819$ nahe am grössten Wert von 0.846 liegt.

Fehlen bei einer ASTRA-Brücke sowohl das Normjahr als auch das Baujahr, ist nach der Regel von #gls("kuba") der ungünstigste Wert $K_1 = 9$ vorgesehen (A02).
Der Programmcode liefert in diesem Fall wegen eines Programmfehlers den günstigsten Wert 0.5 (A35).
Die neue Berechnung folgt der vorgesehenen Regel; die Folgen für den Vergleich mit #gls("kuba") sind in @sec:regressionstest beschrieben.

Die Strafwerte betreffen fast nur den ASTRA-Datensatz: Dort fehlt bei 79 % der Brücken die Überführung, bei 10.6 % der Baustoff und bei 4.6 % eine gültige Zustandsklasse (@tab:fehlende-angaben).
Im #gls("nbi") sind diese Angaben dagegen fast vollständig vorhanden.
Die Strafwerte erhöhen damit vor allem die berechnete Einsturzwahrscheinlichkeit der Schweizer Brücken und verkleinern den Unterschied zwischen beiden Ländern.
Im Basisfall werden sie trotzdem beibehalten, weil beide Datensätze nach denselben Regeln wie in #gls("kuba") gerechnet werden sollen.
Wie stark sie das Ergebnis beeinflussen, zeigt die Variante ohne Strafwerte, in der fehlende Angaben die häufigste bekannte Klasse desselben Datensatzes erhalten (A42, @sec:sens-strafwerte).

== Umsetzung in Python <sec:umsetzung>

// KI-Entwurf (Claude Code, 2026-12-04) nach der Gliederung des Studenten, vom Studenten zu überarbeiten.
// Zahlen: results/laufzeit/laufzeit.csv und laufzeit_meta.json (gemessen 2026-10-29),
// results/regression/astra_abweichungen.csv, results/pc/meta_basisfall.json; Tests: python -m pytest tests (2026-12-04).

#gls("kuba") ist als Jupyter-Notebook für die Anzeige der Ergebnisse geschrieben und rechnet die Brücken einzeln nacheinander (@sec:kuba-referenz).
Für die 476~122 amerikanischen Brücken des Basisfalls, mit Durchlässen über 600~000, und rund 20 Rechenvarianten wurde die Berechnung deshalb in Python neu aufgebaut.
Der fachliche Inhalt, also Faktorwerte, Klassengrenzen und Ersatzwerte, stammt aus #gls("kuba"); neu sind der Aufbau und die Art der Berechnung.
Der Code liegt im Ordner `src/` und wird aus dem Projektordner gestartet.

=== Aufbau der Berechnung <sec:pipeline>

Die Berechnung ist in getrennte Schritte gegliedert, die je eine klar abgegrenzte Aufgabe haben: Zuordnung der Codes (map), Berechnung der Faktoren (factors), Berechnung von $P_"c"$ (compute_pc) und Speichern (export).
Die zugehörigen Dateien zeigt @tab:pipeline im Anhang.
Die Aufbereitung der Rohdaten ist in @sec:aufbereitung beschrieben; die folgenden Schritte laden nur noch die gespeicherten Parquet-Dateien.

Nur der Schritt der Zuordnung unterscheidet zwischen ASTRA und #gls("nbi").
Je eine eigene Funktion pro Datensatz erzeugt dieselbe Tabelle mit acht Spalten: Normjahr, Baujahr, Zustandsklasse, Tragsystem, Gruppe der Überführung, Gruppe des Brückentyps, Gruppe des Baustoffs und Spannweite.
Ab diesem Punkt durchlaufen beide Datensätze genau dieselben Funktionen; damit ist auch im Code ein einheitlicher Faktorsatz sichergestellt.

Fehlende Angaben bleiben bei der Zuordnung zunächst leer und erhalten erst in den Faktorfunktionen die Ersatzwerte nach @sec:fehlende-daten.
Danach darf ausschliesslich $K_3$ leer bleiben, wenn die Brücke kein Balken ist; das Programm prüft dies und bricht sonst ab.
Erst anschliessend wird $P_"c"$ als Produkt aller Faktoren gebildet, und der nicht definierte Faktor $K_3$ geht mit 1 ein.
So kann kein fehlender Wert unbemerkt als 1 in das Ergebnis eingehen.

Das Ergebnis ist pro Datensatz und Variante eine Parquet-Datei in `results/pc/` mit einer Zeile pro Brücke, allen Eingangswerten, allen Faktoren und $P_"c"$.
Eine zusätzliche Datei hält das Rechenjahr und die Mediane fest (A01).
Abbildungen und weitere Auswertungen entstehen in eigenen Skripten, die diese Ergebnisse lesen; die Berechnung selbst enthält keine Karten oder Grafiken.

=== Berechnung ganzer Spalten

#gls("kuba") ruft die Faktorfunktionen für jede Brücke einzeln auf.
Die neue Berechnung wendet jede Regel dagegen auf eine ganze Spalte gleichzeitig an, ähnlich wie eine Formel in einer Tabellenkalkulation, die für alle Zeilen auf einmal gilt.
Ein Faktor mit Klassengrenzen, etwa $K_1$, wird für alle Brücken mit einem einzigen Vergleich gegen die Liste der Grenzen bestimmt.
Ein Faktor nach Gruppen, etwa $K_9$, wird aus einer Nachschlagetabelle Gruppe → Wert gelesen.
Jede Faktorfunktion erhält eine Spalte, gibt eine Spalte zurück und lässt sich daher einzeln prüfen.

Für die 476~122 NBI-Brücken des Basisfalls dauern Zuordnung, Faktoren und Einsturzwahrscheinlichkeit zusammen rund 0.9 s, also etwa 2 µs pro Brücke (@tab:laufzeit im Anhang).

=== Faktorwerte und Varianten in Tabellen

Die Faktorwerte stehen in `mappings/faktoren.csv` und die Klassengrenzen von $K_1$, $H_1$, $H_2$ und $H_3$ in `mappings/klassengrenzen.csv`, jeweils mit Quellenangabe.
Da der Code diese Tabellen einliest und selbst keine Faktorwerte enthält, lässt sich jeder Wert an einer einzigen Stelle ändern und gilt automatisch für beide Datensätze.

Die Varianten der Sensitivitätsanalyse sind in `src/varianten.py` als Schalter festgelegt (@tab:varianten).
Jeder Schalter wirkt nur im Schritt der Zuordnung: Er ändert, welcher Gruppe oder Klasse eine Brücke angehört, aber nie die Faktorfunktionen selbst.
Für die Variante mit Stahl 3.67 (A25) zeigen die Stahlbrücken zum Beispiel auf eine eigene Gruppe «Stahl (Quelldokument)», deren Wert in `faktoren.csv` steht.
Einzig die Variante mit Durchlässen lädt einen anderen Datenbestand (A36).
Automatische Tests prüfen, dass die Varianten nur die Faktoren verändern, die sie betreffen sollen.

=== Referenzrechnung mit KUBA <sec:kuba-referenz>

// Zahlen aus results/kuba_referenz/astra_kuba_referenz_meta.json und der Prüfung der Referenz (ki-log.md, 2026-10-29).

Die neue Berechnung wird an einem Referenzergebnis geprüft, das mit dem Programm KUBA selbst erzeugt wird.
KUBA ist für die Anzeige in einem Jupyter-Notebook geschrieben und rechnet jede Brücke einzeln.
Die Ergebnisse erscheinen direkt auf einer Karte, in einer Tabelle und in Grafiken, werden aber nicht gespeichert.
Für die Referenz wird KUBA deshalb mit einem eigenen Steuerskript in einer separaten Python-Umgebung ausgeführt, das alle berechneten Werte pro Brücke speichert.
Die Dateien und die technischen Einzelheiten dazu stehen im Anhang (@sec:kuba-umgebung).
Die Berechnung selbst läuft unverändert im Code von KUBA.
Stützbauwerke werden nicht gerechnet (A34), und Schadenskosten sowie Verkehrsdaten werden nicht gespeichert.

Am Code von KUBA wird nur die Regel für mehrere «Überquert»-Einträge geändert (A31).
Die Änderung ist als Patch-Datei dokumentiert und wird beim Anlegen der Kopie automatisch angewendet.
Sie betrifft 24 Brücken, die dadurch $K_6 = 8.7$ erhalten, 22 davon statt 5 und 2 statt 1.

Da KUBA die Einsturzwahrscheinlichkeit mit $K_13$ berechnet, werden sowohl das Originalergebnis mit $K_13$ als auch das Produkt aller übrigen Faktoren ohne $K_13$ gespeichert (A10).
Der zweite Wert bildet das Referenzergebnis für diese Arbeit.
Weil das Alter vom aktuellen Jahr abhängt, wird das Rechenjahr 2026 mit den Ergebnissen gespeichert (A01).

Bei der Ausführung zeigten sich zwei technische Unterschiede zur ursprünglichen Umgebung von KUBA; sie verändern die berechneten Faktoren nicht und sind im Anhang beschrieben (@sec:kuba-umgebung).

Fehlen bei einer Brücke sowohl Normjahr als auch Baujahr, vergibt der KUBA-Code den günstigsten Wert $K_1 = 0.5$ statt des vorgesehenen ungünstigsten Werts 9 (A02).
Ursache ist, dass ein fehlendes Baujahr im Code nicht als fehlend erkannt wird und daher für 17 ASTRA-Brücken keine der Jahresgrenzen zutrifft.
Die Referenz rechnet bewusst wie KUBA, damit sie nur in der dokumentierten Regel A31 vom Original abweicht.
Die neue Berechnung verwendet für diese Brücken den Wert 9; im Vergleich mit der Referenz werden sie gesondert behandelt (A35).

Die Referenz selbst wurde auf drei Punkte geprüft:

- Alle 4~336 Brücken sind berechnet.
- Die massgebende Funktion für $K_6$ stimmt für alle Brücken mit der eigenen Aufbereitung der ASTRA-Daten überein.
- Das Produkt der Faktoren ohne $K_13$, multipliziert mit $K_13$, ergibt exakt die Einsturzwahrscheinlichkeit von KUBA.

=== Vergleich mit dem Referenzergebnis <sec:regressionstest>

Die neue Berechnung wird für die ASTRA-Brücken über die eindeutige Objekt-ID der ASTRA-Datenbank Brücke für Brücke mit dem Referenzergebnis verglichen.
Verglichen werden das Alter, die für $K_7$ verwendete Spannweite, der Grundwert $P_"f" dot K_4$, die Faktoren $K_1$, $K_3$, $K_6$, $K_7$, $K_8$, $K_9$ und $K_11$ sowie die Einsturzwahrscheinlichkeit ohne $K_13$.
Zwei Werte gelten als gleich, wenn sie bis auf Rundungsfehler übereinstimmen (relative Abweichung höchstens 10#super[−12]).
Weil das Alter vom Rechenjahr abhängt, prüft der Vergleich zuerst, dass die Referenz im selben Kalenderjahr berechnet wurde (A01).

Der Vergleich liefert ein eindeutiges Ergebnis: Alle 4~336 Brücken sind in beiden Ergebnissen enthalten, einschliesslich der 8 Brücken ohne Koordinaten.
Bei allen Brücken stimmen alle verglichenen Werte überein, ausgenommen die 17 Brücken ohne Norm- und Baujahr (A35).
Bei diesen unterscheidet sich nur $K_1$ (9 statt 0.5), und ihre Einsturzwahrscheinlichkeit liegt genau 18-mal so hoch wie in #gls("kuba").
Weitere Abweichungen treten nicht auf.
Die Liste der Abweichungen wird bei jeder Berechnung des Basisfalls neu geschrieben (`results/regression/astra_abweichungen.csv`).
Auf den Median der ASTRA-Brücken haben die 17 Brücken praktisch keinen Einfluss: Mit dem Wert aus dem KUBA-Code wäre er um weniger als 0.1 % tiefer.

Damit ist gezeigt, dass die neue Berechnung die Methode von #gls("kuba") für die ASTRA-Daten korrekt wiedergibt.
Weil das #gls("nbi") ab der Zuordnung dieselben Funktionen durchläuft (@sec:pipeline), gilt das auch für die Berechnung der amerikanischen Brücken.
Nicht abgedeckt ist dadurch die Zuordnung der NBI-Codes selbst; sie beruht auf den Annahmen in @sec:mapping und wird mit eigenen Tests sowie der Sensitivitätsanalyse geprüft.

Der Vergleich ist Teil der automatischen Tests, die im Anhang beschrieben sind (@sec:tests).
