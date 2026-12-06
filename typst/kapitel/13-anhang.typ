#import "../vorlage/bfh.typ": gls, anhang, ohne-umbruch

#show: anhang

= Anhang <sec:anhang>

== Übersicht der Faktoren <sec:faktoruebersicht>

// Quelle: mappings/faktoren.csv, mappings/klassengrenzen.csv, src/mapping.py, src/factors.py, annahmen.md.

@tab:faktoruebersicht fasst für jeden Faktor zusammen, aus welchen Angaben er bei ASTRA und im #gls("nbi") bestimmt wird, welche Klassen und Werte gelten und welcher Wert bei fehlender Angabe verwendet wird.
Die Werte gelten für den Basisfall und für beide Datensätze gleich.
In allen Tabellen des Anhangs bezeichnet „Quelldokument“ den ASTRA-Bericht @proskeASTRABericht und „Coding Guide“ den Recording and Coding Guide der #gls("fhwa") @federalhighwayadministrationRecordingCodingGuide1995.

#figure(
  table(
    columns: (1.05fr, 1.1fr, 1.3fr, 1.75fr, 1fr, 1fr),
    table.header([Faktor], [ASTRA], [#gls("nbi")], [Klassen und Werte], [Fehlend], [Annahme]),
    [H1 (Zustand)], [Zustands-?klasse], [`LOWEST_RATING`, umgerechnet in ASTRA-Klassen], [Klasse 1–2: 1·10#super[−6]\; 3: 3·10#super[−6]\; 4: 1·10#super[−5]\; 5: 3·10#super[−5]], [3·10#super[−5] (auch Klasse 9/91, Note N)], [A03, A18–A20],
    [H2 (Alter)], [Baujahr], [`YEAR_BUILT_027`], [Alter = Rechenjahr − Baujahr; 14 Klassen von 1.128·10#super[−6] (≤ 1 Jahr) bis 1.019·10#super[−4] (> 90 Jahre)], [1.019·10#super[−4] (auch Baujahr −1 oder in der Zukunft)], [A01, A03, A16, A17],
    [P#sub[f]·K#sub[4]], [–], [–], [0.7 · H1 + 0.3 · H2], [–], [–],
    [K#sub[1] (menschliche Fehler)], [Jahr der Belastungs-?norm, sonst Baujahr], [`YEAR_BUILT_027` (kein Normjahr)], [vor 1967: 9; 1967–1972: 6; 1973–1978: 4; 1979–1984: 2; 1985–2002: 1; ab 2003: 0.5], [9], [A02, A21, A35],
    [K#sub[3] (statische Bestimmtheit)], [Typ-Code (Einfeld-, Durchlauf-, Gerberträger)], [`043A` (continuous) und `045`, nur Balken und Plattenbalken], [Einfeld- und Gerberträger: 1; Durchlaufträger: 0.014; andere Typen: nicht definiert (1)], [1], [A04, A28, A32],
    [K#sub[6] (Überführung)], [Funktion „Überquert …“], [`042B`], [Verkehr: 5; Wasser: 8.7; Überquert anderes: 5; Natur, Leitungen: 1], [8.7], [A05, A29, A31],
    [K#sub[7] (statische Berechnung)], [grösste Spannweite, Spannweite, Länge], [`048`, `049`], [0.7 + 5 · H3; H3: unter 6 m: 0.0023; 6–12 m: 0.0047; 12–18 m: 0.0291; ab 18 m: 0.0238], [25 m (K#sub[7] = 0.819)], [A06, A30],
    [K#sub[8] (Brückentyp)], [Typ-Code], [`043B`], [Platte: 0.5; Plattenbalken: 0.5; Balken: 1; Bogen: 2; Rahmen: 0.5; Andere: 3; Hängebrücke: 3], [0.4], [A07, A23, A26, A27, A32],
    [K#sub[9] (Baustoff)], [Bauart-Code], [`043A`], [Beton: 1; Stahl: 5.67; Holz/Mauerwerk: 6.67; Verbund: 1; Sonstiges: 6.67], [6.67], [A08, A22, A25, A33],
    [K#sub[11] (Robustheit)], [–], [–], [1 (in K#sub[1] enthalten)], [–], [A09],
    [K#sub[13] (Erdbeben)], [–], [–], [1], [–], [A10],
  ),
  caption: [Übersicht der Faktoren: Eingangsangaben, Klassen und Werte im Basisfall, Wert bei fehlender Angabe],
) <tab:faktoruebersicht>

Die Klassengrenzen und Faktorwerte sind im Code nicht fest eingetragen, sondern werden aus den Tabellen `mappings/klassengrenzen.csv` und `mappings/faktoren.csv` gelesen.
Die Varianten der Sensitivitätsanalyse ändern nur die Zuordnung zu den Gruppen, zum Beispiel Stahl mit 3.67 statt 5.67 (A25) oder die Brückentypen nach Tab. 3.27 des Quelldokuments (A26).

== Mapping-Tabellen <sec:mapping-tabellen>

Die folgenden Tabellen geben den vollständigen Inhalt der gemeinsamen Faktortabelle sowie der NBI-Zuordnungstabellen aus dem Ordner `mappings/` wieder (`faktoren.csv`, `zustand_nbi_astra.csv`, `baustoff_nbi.csv`, `statik_nbi.csv`, `ueberfuehrung_nbi.csv` und `brueckentyp_nbi.csv`).
Die entsprechenden Zuordnungstabellen für die ASTRA-Codes (`baustoff_astra.csv`, `brueckentyp_astra.csv`, `ueberfuehrung_astra.csv`, `statik_astra.csv`) sowie die Klassengrenzen (`klassengrenzen.csv`) sind ebenfalls im Ordner `mappings/` abgelegt.
Die Zeilen für fehlende Angaben (Zustandsnote „N“, leere Überführung) stehen nicht in den Dateien, sondern folgen aus den Ersatzwerten nach @sec:fehlende-daten; sie sind in den Tabellen zur Vollständigkeit ergänzt.

@tab:anhang-faktoren enthält alle Gruppen mit ihrem Faktorwert, der Quelle und einer Bemerkung, einschliesslich der Gruppen, die nur in Sensitivitätsvarianten verwendet werden.
Zwei Gruppen von K#sub[8] beruhen auf derselben Zeile des Quelldokuments.
In Tab. 3.27 ist die ASTRA-Plattenbrücke unter dem Brückentyp „Plattenbalken“ mit 0.5 aufgeführt @proskeASTRABericht[S. 47].
In dieser Arbeit heisst diese Gruppe wie im KUBA-Code „Platte“.
Die amerikanischen Tee Beams sind Plattenbalken im eigentlichen Sinn und bilden deshalb eine eigene Gruppe „Plattenbalken“ mit demselben Wert 0.5, für die aber wie bei Balken K#sub[3] gilt (A32).
Die NBI-Plattenbrücken (Slab) gehören im Basisfall zur Gruppe „Platte“ und in der Variante nach Tab. 3.27 zur Gruppe „Vollplattenbrücke“, die ebenfalls den Wert 0.5 hat (A26).

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.3fr, auto, 1.6fr, 1.9fr),
      align: (left, left, right, left, left),
      table.header([Faktor], [Gruppe], [Wert], [Quelle], [Bemerkung]),
      [K#sub[3]], [Einfeldträger], [1], [Quelldokument Tab. 3.22; `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [Gilt nur für Balken und Plattenbalken (A04, A28, A32)],
      [K#sub[3]], [Gerberträger], [1], [Quelldokument Tab. 3.22; `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [Im #gls("nbi") nicht von Einfeldträger unterscheidbar; gleicher Wert],
      [K#sub[3]], [Durchlaufträger], [0.014], [Quelldokument Tab. 3.22; `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [Gilt nur für Balken und Plattenbalken (A04, A28, A32)],
      [K#sub[6]], [Verkehr], [5], [Quelldokument Tab. 3.25; `BridgeRisks.getOverpassFactor()`], [ASTRA: Überquert Bahnanlage, Strasse / Weg, Verkehrsweg, anderes Infrastrukturobjekt, übrige Infrastruktur],
      [K#sub[6]], [Wasser], [8.7], [Quelldokument Tab. 3.25; `BridgeRisks.getOverpassFactor()`], [ASTRA: Überquert Fluss, Gewässer, Kanal],
      [K#sub[6]], [Überquert anderes], [5], [Quelldokument Tab. 3.25; `BridgeRisks.getOverpassFactor()`], [Im Dokument als „Unbekannt“ bezeichnet; bekannte Angabe ohne passende Kategorie],
      [K#sub[6]], [Natur/Leitungen], [1], [Quelldokument Tab. 3.25; `BridgeRisks.getOverpassFactor()`], [ASTRA: Überquert Natur, Leitungen; im #gls("nbi") keine Entsprechung],
      [K#sub[6]], [Fehlend], [8.7], [Quelldokument S. 45; `BridgeRisks.getOverpassFactor()`], [Keine Angabe → ungünstigster Wert (A05)],
      [K#sub[8]], [Platte], [0.5], [Quelldokument Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Plattenbrücke; in Tab. 3.27 unter dem Brückentyp „Plattenbalken“ aufgeführt],
      [K#sub[8]], [Plattenbalken], [0.5], [Quelldokument Tab. 3.27 (Zeile Plattenbalken = Tee Beam bei Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12])], [Nur #gls("nbi") Tee Beam (A32); gleiche Zeile und gleicher Wert wie Platte, aber K#sub[3] gilt],
      [K#sub[8]], [Balken], [1], [Quelldokument Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Brücke mit Einfeld-, Durchlauf-, Gerberträger],
      [K#sub[8]], [Bogen], [2], [Quelldokument Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Bogentragwerk, Stabbogen, Viadukt, Gewölbe, Rahmen-/Bogenbrücken],
      [K#sub[8]], [Rahmen], [0.5], [Quelldokument Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Rahmentragwerk, Sprengwerk],
      [K#sub[8]], [Andere], [3], [Quelldokument Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Wanne, Schrägseil, Brückenanlage, Spannband, Spezielle Brücke],
      [K#sub[8]], [Hängebrücke], [3], [Quelldokument Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [],
      [K#sub[8]], [Unbekannt], [0.4], [Quelldokument S. 46; `BridgeRisks.getBridgeTypeFactor()`], [Kein oder nicht zuordenbarer Typ (A07)],
      [K#sub[8]], [Vollplattenbrücke], [0.5], [Quelldokument Tab. 3.27], [Nur Variante K#sub[8] (A26); nicht im KUBA-Code],
      [K#sub[8]], [Rippenplattenbrücke], [1.2], [Quelldokument Tab. 3.27], [Nur Variante K#sub[8] (A26); nicht im KUBA-Code],
      [K#sub[8]], [Brücke mit Querträgern], [0.04], [Quelldokument Tab. 3.27], [Nur Variante K#sub[8] (A26); nicht im KUBA-Code],
      [K#sub[8]], [Kastenbalken], [0.04], [Quelldokument Tab. 3.27], [Nur Variante K#sub[8] (A26); nicht im KUBA-Code],
      [K#sub[8]], [Orthotrope Platte], [3.21], [Quelldokument Tab. 3.27], [Nur Variante K#sub[8] (A26); nicht im KUBA-Code],
      [K#sub[8]], [Fachwerk mit oben liegender Fahrbahn], [2.2], [Quelldokument Tab. 3.27], [Nur Variante K#sub[8] (A26); nicht im KUBA-Code],
      [K#sub[8]], [Fachwerk mit unten liegender Fahrbahn], [3.6], [Quelldokument Tab. 3.27], [Nur Variante K#sub[8] (A26); nicht im KUBA-Code],
      [K#sub[8]], [Zugbrücke], [1], [Quelldokument Tab. 3.27], [Nur Variante K#sub[8] (A26); nicht im KUBA-Code],
      [K#sub[9]], [Beton], [1], [Quelldokument Tab. 3.28; `BridgeRisks.getMaterialFactor()`], [Inkl. Stahlbeton und Spannbeton],
      [K#sub[9]], [Stahl], [5.67], [`BridgeRisks.getMaterialFactor()`], [Quelldokument Tab. 3.28 nennt 3.67; Basisfall wie KUBA-Code (A25)],
      [K#sub[9]], [Holz/Mauerwerk], [6.67], [Quelldokument Tab. 3.28; `BridgeRisks.getMaterialFactor()`], [],
      [K#sub[9]], [Verbund], [1], [Quelldokument Tab. 3.28; `BridgeRisks.getMaterialFactor()`], [Im #gls("nbi") keine eigene Kategorie],
      [K#sub[9]], [Sonstiges], [6.67], [Quelldokument Tab. 3.28; `BridgeRisks.getMaterialFactor()`], [Inkl. fehlender Angabe (A08)],
      [K#sub[9]], [Stahl (Quelldokument)], [3.67], [Quelldokument Tab. 3.28], [Nur Variante Stahl 3.67 (A25); nicht im KUBA-Code],
    )
  },
  caption: [Vollständige Faktortabelle für ASTRA und #gls("nbi") (`mappings/faktoren.csv`)],
) <tab:anhang-faktoren>

@tab:anhang-zustand zeigt die Umrechnung der NBI-Zustandsnoten in die fünf ASTRA-Zustandsklassen, aus denen H#sub[1] bestimmt wird.

#ohne-umbruch[
#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, auto),
      align: (center, center),
      table.header([NBI-Note], [ASTRA-Zustandsklasse]),
      [9], [1],
      [8], [1],
      [7], [2],
      [6], [2],
      [5], [3],
      [4], [4],
      [3], [4],
      [2], [5],
      [1], [5],
      [0], [5],
      [N], [unbekannt, H#sub[1] = 3·10#super[−5]],
    )
  },
  caption: [Umrechnung der NBI-Zustandsnoten in ASTRA-Zustandsklassen (`mappings/zustand_nbi_astra.csv`); Noten 9 bis 1 nach Unterlagen des Betreuers (A18), Note 0 in dieser Arbeit ergänzt (A20), Note „N“ als unbekannt mit dem ungünstigsten Wert (A03, A20, nicht in der Datei)],
) <tab:anhang-zustand>
]

@tab:anhang-baustoff-nbi ordnet die Baustoffcodes des #gls("nbi") den Baustoffgruppen von K#sub[9] zu.

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.3fr, 1.0fr, 2.3fr, auto),
      align: (center, left, left, left, left),
      table.header([`043A`], [Bezeichnung NBI], [K#sub[9]-Gruppe], [Begründung], [Annahme]),
      [1], [Concrete], [Beton], [Gleiche Bauart wie ASTRA „Betonkonstruktion“/„Stahlbetonkonstruktion“], [],
      [2], [Concrete continuous], [Beton], [Wie Code 1; Durchlaufwirkung geht nur in K#sub[3] ein], [A28],
      [3], [Steel], [Stahl], [Gleiche Bauart wie ASTRA „Stahlkonstruktion“; Verbundträger sind im #gls("nbi") nicht getrennt erfasst und fallen hierunter], [A25, A33],
      [4], [Steel continuous], [Stahl], [Wie Code 3; Durchlaufwirkung geht nur in K#sub[3] ein], [A25],
      [5], [Prestressed concrete], [Beton], [Spannbeton ist in #gls("kuba") Beton (ASTRA-Bauart „Spannbetonkonstruktion“ mit Code 1125); vorgespannter Beton im #gls("nbi") inkl. nachträglich vorgespannt], [],
      [6], [Prestressed concrete continuous], [Beton], [Wie Code 5; Durchlaufwirkung geht nur in K#sub[3] ein], [],
      [7], [Wood or Timber], [Holz/Mauerwerk], [Gleiche Bauart wie ASTRA „Holzkonstruktion“], [],
      [8], [Masonry], [Holz/Mauerwerk], [Gleiche Bauart wie ASTRA „Mauerwerk“], [],
      [9], [Aluminum, Wrought Iron, or Cast Iron], [Stahl], [Metallbauweise; gemäss Betreuer wie Stahl], [A22],
      [0], [Other], [Sonstiges], [Entspricht ASTRA „Andere Bauart“], [A08],
    )
  },
  caption: [Zuordnung der NBI-Baustoffe (`STRUCTURE_KIND_043A`) zu K#sub[9] (`mappings/baustoff_nbi.csv`)],
) <tab:anhang-baustoff-nbi>

@tab:anhang-statik-nbi zeigt, wie aus demselben Code das Tragsystem für K#sub[3] abgeleitet wird.
K#sub[3] gilt nur für Balken und Plattenbalken, und als durchlaufend codierte Brücken mit nur einem Feld (`MAIN_UNIT_SPANS_045` = 1) gelten als Einfeldträger (A28).

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.2fr, 1.0fr, auto, 2.1fr, auto),
      align: (center, left, left, center, left, left),
      table.header([`043A`], [Bezeichnung NBI], [Tragsystem], [Durchlauf-\ wirkung\ erfasst], [Begründung], [Annahme]),
      [1], [Concrete], [Einfeldträger], [ja], [Nicht als durchlaufend codiert; Gerberträger sind im #gls("nbi") nicht getrennt erfasst und haben denselben Faktor], [A28],
      [2], [Concrete continuous], [Durchlaufträger], [ja], [„continuous“ kennzeichnet Durchlaufträger], [A28],
      [3], [Steel], [Einfeldträger], [ja], [Nicht als durchlaufend codiert], [A28],
      [4], [Steel continuous], [Durchlaufträger], [ja], [„continuous“ kennzeichnet Durchlaufträger], [A28],
      [5], [Prestressed concrete], [Einfeldträger], [ja], [Nicht als durchlaufend codiert], [A28],
      [6], [Prestressed concrete continuous], [Durchlaufträger], [ja], [„continuous“ kennzeichnet Durchlaufträger], [A28],
      [7], [Wood or Timber], [Einfeldträger], [nein], [Keine Angabe zur Durchlaufwirkung → ungünstigster Wert (1)], [A28, A37],
      [8], [Masonry], [Einfeldträger], [nein], [Keine Angabe zur Durchlaufwirkung → ungünstigster Wert (1)], [A28, A37],
      [9], [Aluminum, Wrought Iron, or Cast Iron], [Einfeldträger], [nein], [Keine Angabe zur Durchlaufwirkung → ungünstigster Wert (1)], [A28, A37],
      [0], [Other], [Einfeldträger], [nein], [Keine Angabe zur Durchlaufwirkung → ungünstigster Wert (1)], [A28, A37],
    )
  },
  caption: [Zuordnung des Tragsystems im #gls("nbi") (`STRUCTURE_KIND_043A`) für K#sub[3] (`mappings/statik_nbi.csv`)],
) <tab:anhang-statik-nbi>

@tab:anhang-ueberfuehrung-nbi ordnet die NBI-Codes für das überquerte Hindernis den Gruppen von K#sub[6] zu.

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.4fr, 1.0fr, 2.3fr, auto),
      align: (center, left, left, left, left),
      table.header([`042B`], [Bezeichnung NBI], [K#sub[6]-Gruppe], [Begründung], [Annahme]),
      [1], [Highway, with or without pedestrian], [Verkehr], [Entspricht ASTRA „Überquert Strasse / Weg“], [A29],
      [2], [Railroad], [Verkehr], [Entspricht ASTRA „Überquert Bahnanlage“], [A29],
      [3], [Pedestrian-bicycle], [Verkehr], [Entspricht ASTRA „Überquert Strasse / Weg“], [A29],
      [4], [Highway-railroad], [Verkehr], [Kombination zweier Verkehrswege], [A29],
      [5], [Waterway], [Wasser], [Entspricht ASTRA „Überquert Gewässer“], [A29],
      [6], [Highway-waterway], [Wasser], [Kombination mit Gewässer → Hochwassergefährdung massgebend (Quelldokument S. 45)], [A29],
      [7], [Railroad-waterway], [Wasser], [Kombination mit Gewässer → Hochwassergefährdung massgebend (Quelldokument S. 45)], [A29],
      [8], [Highway-waterway-railroad], [Wasser], [Kombination mit Gewässer → Hochwassergefährdung massgebend (Quelldokument S. 45)], [A29],
      [9], [Relief for waterway], [Wasser], [Entlastungsbrücke im Abflussbereich; bei Hochwasser exponiert], [A29],
      [0], [Other], [Überquert anderes], [Bekannte Angabe ohne passende Kategorie; wie ASTRA „Überquert anderes“ (Tab. 3.25)], [A29],
      [leer], [–], [Fehlend], [Keine Angabe → ungünstigster Wert 8.7 wie Gewässer; nicht in der Datei, Ersatzwert nach @sec:fehlende-daten], [A05],
    )
  },
  caption: [Zuordnung der NBI-Überführung (`SERVICE_UND_042B`) zu K#sub[6] (`mappings/ueberfuehrung_nbi.csv`)],
) <tab:anhang-ueberfuehrung-nbi>

@tab:anhang-brueckentyp-nbi zeigt die Zuordnung der NBI-Brückentypen zu den KUBA-Gruppen im Basisfall und zu den Typen nach Tab. 3.27 in der Variante (A26); diese Typen entsprechen jenen von Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12], deshalb verweist die Spalte „Begründung“ auf diese Arbeit.

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.3fr, 0.9fr, 1.25fr, 1.95fr, auto),
      align: (center, left, left, left, left, left),
      table.header([`043B`], [Bezeichnung NBI], [Basisfall (K#sub[8])], [Variante (K#sub[8])], [Begründung], [Annahme]),
      [00], [Other], [Andere], [Andere], [Bekannter Typ ohne passende Kategorie; wie ASTRA „Spezielle Brücke“; Variante: Other bei Taricska], [A27],
      [01], [Slab], [Platte], [Vollplattenbrücke], [Plattenbrücke; Variante: Slab bei Taricska (gleicher Wert)], [A23],
      [02], [Stringer/Multi-beam or Girder], [Balken], [Balken], [Balkenbrücke; Variante: Stringer/Multi-beam bei Taricska = Balkenbrücke], [A23],
      [03], [Girder and Floorbeam System], [Balken], [Brücke mit Querträgern], [Hauptträger mit Querträgern; im KUBA-Code nur als Balken abbildbar; Variante nach Taricska], [A26],
      [04], [Tee Beam], [Plattenbalken], [Plattenbalken], [T-Träger = Plattenbalken (Tab. 3.27, Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12]); Faktor 0.5 gemäss Betreuer; K#sub[3] gilt wie bei Balken], [A32],
      [05], [Box Beam or Girders - Multiple], [Balken], [Kastenbalken], [Kastenträger sind Balken; Variante: Box Beam/Girder bei Taricska], [A26],
      [06], [Box Beam or Girders - Single or Spread], [Balken], [Kastenbalken], [Kastenträger sind Balken; Variante: Box Beam/Girder bei Taricska], [A26],
      [07], [Frame (except frame culverts)], [Rahmen], [Rahmen], [Entspricht ASTRA „Brücke mit Rahmentragwerk“], [A23],
      [08], [Orthotropic], [Balken], [Orthotrope Platte], [Dokument S. 46–47: orthotrope Platte nicht beim Brückentyp, sondern über den Baustoff Stahl erfasst; deshalb neutral als Balken; Variante nach Taricska], [A27],
      [09], [Truss - Deck], [Andere], [Fachwerk mit oben liegender Fahrbahn], [Fachwerk kommt in ASTRA nicht vor; im KUBA-Code nur als Andere abbildbar; Variante nach Taricska], [A26],
      [10], [Truss - Thru], [Andere], [Fachwerk mit unten liegender Fahrbahn], [Fachwerk kommt in ASTRA nicht vor; im KUBA-Code nur als Andere abbildbar; Variante nach Taricska], [A26],
      [11], [Arch - Deck], [Bogen], [Bogen], [Entspricht ASTRA „Brücke mit Bogentragwerk“; Variante: Arch bei Taricska], [A23],
      [12], [Arch - Thru], [Bogen], [Bogen], [Entspricht ASTRA „Brücke mit versteiftem Stabbogen“; Variante: Arch bei Taricska], [A23],
      [13], [Suspension], [Hängebrücke], [Hängebrücke], [Entspricht ASTRA „Hängebrücke“], [A23],
      [14], [Stayed Girder], [Andere], [Andere], [Entspricht ASTRA „Schrägseilbrücke“ (Andere); bei Taricska kein eigener Typ], [A23],
      [15], [Movable - Lift], [Andere], [Zugbrücke], [Bewegliche Brücke kommt in ASTRA nicht vor; im KUBA-Code nur als Andere abbildbar; Variante: Draw Bridge bei Taricska], [A26],
      [16], [Movable - Bascule], [Andere], [Zugbrücke], [Bewegliche Brücke kommt in ASTRA nicht vor; im KUBA-Code nur als Andere abbildbar; Variante: Draw Bridge bei Taricska], [A26],
      [17], [Movable - Swing], [Andere], [Zugbrücke], [Bewegliche Brücke kommt in ASTRA nicht vor; im KUBA-Code nur als Andere abbildbar; Variante: Draw Bridge bei Taricska], [A26],
      [18], [Tunnel], [Unbekannt], [Unbekannt], [Kein Brückentyp; im Datensatz ohne Durchlässe nicht vorhanden], [A27],
      [19], [Culvert (includes frame culverts)], [Unbekannt], [Unbekannt], [Im Basisfall ausgeschlossen (A12); nur in der Variante mit Durchlässen: kein KUBA-Brückentyp → Unbekannt (A07, A36)], [A12, A36],
      [20], [Mixed types], [Unbekannt], [Unbekannt], [Laut Coding Guide nur für Anschlussfelder (Item 44) zulässig; im Hauptfeld kein bestimmter Typ], [A27],
      [21], [Segmental Box Girder], [Balken], [Kastenbalken], [Kastenträger sind Balken; bei Taricska kein eigener Typ; Variante wie Box Beam], [A26],
      [22], [Channel Beam], [Balken], [Rippenplattenbrücke], [U-förmiger Fertigteilträger ist ein Balken; Variante: Channel Beam bei Taricska = Rippenplattenbrücke], [A26],
    )
  },
  caption: [Zuordnung der NBI-Brückentypen (`STRUCTURE_TYPE_043B`) zu K#sub[8] (`mappings/brueckentyp_nbi.csv`)],
) <tab:anhang-brueckentyp-nbi>

== Annahmen <sec:annahmen>

@tab:anhang-annahmen enthält alle fachlichen und technischen Annahmen der Berechnung mit ihren Kennungen (A01–A43), Begründungen, Status und Sensitivitätsvarianten gemäss `annahmen.md`.
Die Annahmen A01–A09, A16 und A17 übernehmen Festlegungen aus #gls("kuba") und gelten für beide Datensätze gleich.
Alle übrigen Annahmen wurden in dieser Arbeit getroffen, vor allem für die Übertragung auf das #gls("nbi"), für Abweichungen vom KUBA-Code und für die Sensitivitätsanalyse.

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 0.95fr, 2.15fr, 1.75fr, 1.0fr),
      align: (left, left, left, left, left),
      table.header([ID], [Bereich], [Annahme], [Begründung / Quelle], [Status / Sensitivität]),
      [A01], [Alter], [Alter = aktuelles Kalenderjahr minus Baujahr, wie in #gls("kuba"). Die Ergebnisse ändern sich deshalb von Jahr zu Jahr; das Rechenjahr wird mit den Ergebnissen gespeichert, ASTRA und #gls("nbi") werden im selben Lauf gerechnet.], [Vorgehen in #gls("kuba"); Code: `BridgeRisks.getAge()` nutzt `datetime.now().year`], [bestätigt (14.10.2026)],
      [A02], [K#sub[1] menschliche Fehler], [Normjahr aus der Belastungsnorm; fehlt es, wird das Baujahr verwendet; fehlen beide, gilt der ungünstigste Wert 9.], [Quelldokument S. 43, Tab. 3.21; Code: `BridgeRisks.`#sym.zws`getHumanErrorFactor()`], [bestätigt (14.10.2026)],
      [A03], [P#sub[f]·K#sub[4] Zustand/Alter], [Unbekannte Zustandsklasse und Zustandsklasse 9/91 → H#sub[1] = 3·10#super[−5] (ungünstigster Wert); unbekanntes, negatives oder als −1 erfasstes Baujahr → H#sub[2] = 1.019·10#super[−4] (ungünstigster Wert).], [Quelldokument S. 44, Tab. 3.23 und 3.24; Code: `BridgeRisks.`#sym.zws`__getCondition`#sym.zws`FactorH1/H2()`], [bestätigt (14.10.2026)],
      [A04], [K#sub[3] statische Bestimmtheit], [Faktor nur für Einfeld- und Gerberträger (1) und Durchlaufträger (0.014); alle anderen Typen und Brücken ohne Angabe erhalten 1.], [Quelldokument S. 43, Tab. 3.22; Code: `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [bestätigt (14.10.2026); Sensitivität: ja],
      [A05], [K#sub[6] Überführung], [Unbekannte Überführung → 8.7 (Gewässer, ungünstigster Wert). Bei ASTRA betrifft das 79 % der Brücken; so belassen.], [Quelldokument S. 45, Tab. 3.25; Code: `BridgeRisks.getOverpassFactor()`], [bestätigt (14.10.2026)],
      [A06], [K#sub[7] Spannweite], [Fallback: grösste Spannweite → Spannweite → Länge → 25 m.], [Vorgehen in #gls("kuba"); Code: `KUBA.py`, Abschnitt K#sub[7]], [bestätigt (14.10.2026)],
      [A07], [K#sub[8] Brückentyp], [Unbekannter Brückentyp → 0.4.], [Quelldokument S. 46; Code: `BridgeRisks.getBridgeTypeFactor()`], [bestätigt (14.10.2026)],
      [A08], [K#sub[9] Baustoff], [Unbekannter Baustoff oder „Andere Bauart“ → 6.67 (ungünstigster Wert).], [Vorgehen in #gls("kuba"); Code: `BridgeRisks.getMaterialFactor()`], [bestätigt (14.10.2026), für 459 ASTRA-Brücken ohne Baustoff erneut bestätigt (28.10.2026)],
      [A09], [K#sub[11] Robustheit], [K#sub[11] = 1 für ASTRA und #gls("nbi"). Grund: Robustheit ist über die Normgeneration bereits in K#sub[1] enthalten (vollständige Korrelation angenommen).], [Quelldokument S. 48, Tab. 3.29; Betreuer; Code-Kommentar in `BridgeRisks.getRobustnessFactor()`], [bestätigt (14.10.2026)],
      [A10], [K#sub[13] Erdbeben], [K#sub[13] = 1 für ASTRA und #gls("nbi"); Erdbeben gehört nicht zu den ersten Kernparametern. Die KUBA-Referenz rechnet für ASTRA mit K#sub[13] ≠ 1, was beim Regressionstest zu berücksichtigen ist.], [Entscheid Student, vom Betreuer bestätigt], [bestätigt (14.10.2026); Sensitivität: spätere Variante mit K#sub[13]],
      [A11], [Datensatz ASTRA], [Alle 4 336 ASTRA-Brücken bleiben im Basisfall und im Regressionstest, auch die 8 ohne Koordinaten (Koordinaten werden nur für K#sub[13] benötigt; KUBA überspringt solche Brücken nur wegen fehlendem Kartenmarker, rechnet mit der aktuellen Version der Geometriebibliothek aber alle 4 336). Für eine spätere Variante mit K#sub[13] ist neu zu entscheiden.], [Entscheid Student; Code: `KUBA.__load_bridge()`; Referenzrechnung: `kuba/run_kuba_referenz.py`, `results/kuba_referenz/`#sym.zws`astra_kuba_referenz_`#sym.zws`meta.json`], [entschieden (29.10.2026); Sensitivität: Variante K#sub[13]],
      [A12], [Durchlässe], [Durchlässe (`STRUCTURE_TYPE_043B == 19`, 147 782 Datensätze) werden ganz ausgeschlossen. Die Abgrenzung erfolgt im #gls("nbi") über die Kategorie, nicht über die Länge.], [ASTRA kennt keinen Typ „Durchlass“; Betreuer (16 ASTRA-Objekte heissen „Durchlass“, sind aber als Rahmen, Platte oder Gewölbe erfasst und bleiben drin)], [bestätigt (14.10.2026); Sensitivität: ja],
      [A13], [Datensatz NBI], [#gls("nbi") 2024 mit allen 54 State Codes: 50 Bundesstaaten, District of Columbia, Puerto Rico (72), Guam (66) und Virgin Islands (78). Die Territorien werden normal berücksichtigt.], [Betreuer; Rohdatei `data/raw/`#sym.zws`2024AllRecords`#sym.zws`DelimitedAllStates.txt`], [bestätigt (14.10.2026)],
      [A14], [Umfang], [Vergleich vorerst nur mit ASTRA (Schweiz), nicht mit deutschen Brücken.], [Entscheid Student], [entschieden (09.10.2026)],
      [A15], [Datensatz NBI], [Die eine Zeile mit 124 statt 123 Feldern (Zeile 542 169, Brücke `000000000021795`, Pennsylvania) wird repariert, indem die Felder 99 und 100 zu `OTHR_STATE_STRUC_NO_099` zusammengefügt werden. Die Brücke bleibt im Datensatz.], [Ursache: Komma ohne Anführungszeichen im Feldinhalt `1sDPG,2sDIB`; alle Felder davor korrekt, alle danach um eine Stelle verschoben], [entschieden (15.10.2026)],
      [A16], [Alter], [Massgebend ist nur das Baujahr; Umbau- oder Instandsetzungsjahre werden nicht berücksichtigt. #gls("kuba") liest das Datum der letzten Erhaltungsmassnahme nur für Anzeige und Grafiken ein, nicht für P#sub[c].], [Quelldokument S. 52 („Instandsetzung nicht programmtechnisch umgesetzt“); Betreuer; Code: `KUBA.py`, `BridgePlots.py`], [bestätigt (14.10.2026)],
      [A17], [Alterungsmodell], [Verwendet wird nur das Alterungsmodell aus #gls("kuba") (H#sub[2]-Tabelle), keine weiteren Varianten.], [Quelldokument S. 45, Tab. 3.24; Betreuer], [bestätigt (14.10.2026)],
      [A18], [Zustand (H#sub[1])], [NBI-Noten werden gemäss Betreuer auf ASTRA-Zustandsklassen umgerechnet: 9, 8 → 1; 7, 6 → 2; 5 → 3; 4, 3 → 4; 2, 1 → 5. Tabelle: `mappings/zustand_nbi_astra.csv`.], [Unterlagen des Betreuers (Excel „Umrechnung Zustandsklassen Schweiz-USA“, Herleitung über Sicherheitsindizes)], [bestätigt (14.10.2026); Plausibilität vom Betreuer bestätigt (28.10.2026); Sensitivität: ja],
      [A19], [Zustand (H#sub[1])], [Massgebend ist `LOWEST_RATING`, die tiefste Note aus Fahrbahn (`058`), Überbau (`059`), Unterbau (`060`) und Durchlass (`062`).], [Entspricht der dominierenden Einzelkomponente; fehlt im Basisfall nur bei 572 Brücken (686 einschliesslich Durchlässe)], [entschieden (15.10.2026); Sensitivität: ja (nur Überbau `059`)],
      [A20], [Zustand (H#sub[1])], [NBI-Note 0 („failed“, im Basisfall 774 Brücken, 799 einschliesslich Durchlässe) fehlt in der Tabelle des Betreuers und wird Klasse 5 zugeordnet; Note „N“ oder leer gilt als unbekannt → ungünstigster Wert (A03).], [Note 0 ist schlechter als 1; Vorgehen bei fehlenden Werten wie #gls("kuba")], [entschieden (15.10.2026)],
      [A21], [K#sub[1] menschliche Fehler], [Für #gls("nbi") gelten dieselben Klassengrenzen wie für ASTRA (Schweizer Normgenerationen 1967, 1973, 1979, 1985, 2003). Da das #gls("nbi") kein Normjahr enthält, wird immer das Baujahr verwendet. Variante `k1_nur_baujahr`: auch ASTRA nur mit Baujahr.], [Betreuer; bei ASTRA ist bei 3 152 Brücken ein Normjahr auslesbar, im #gls("nbi") fehlt ein entsprechendes Feld; `DESIGN_LOAD_031` ersetzt das Normjahr nicht], [bestätigt (14.10.2026); Sensitivität: ja (ASTRA nur Baujahr; andere Grenzen für #gls("nbi"))],
      [A22], [K#sub[9] Baustoff], [#gls("nbi") `043A` = 9 (Aluminium, Schmiede- oder Gusseisen; 276 Brücken ohne Durchlässe, 2 359 mit Durchlässen) wird wie Stahl behandelt (5.67, siehe A25).], [Betreuer], [bestätigt (14.10.2026)],
      [A23], [K#sub[8] Brückentyp], [NBI-Typen (`043B`) werden wo möglich nach der Bezeichnung den KUBA-Gruppen zugeordnet (z. B. Slab → Platte, Beam → Balken). Zuordnung je Code: `mappings/brueckentyp_nbi.csv`; nicht eindeutige Typen siehe A26 und A27.], [Betreuer], [bestätigt (14.10.2026), Zuordnung entschieden (27.10.2026); Sensitivität: ja],
      [A24], [Datensatz NBI], [Staat plus Brückennummer ist nicht eindeutig: Zwei Paare unterschiedlicher Brücken teilen sich die Nummer (MA `N100108PDDOTNBI`, VA `000000000001826`). Beide Brücken jedes Paars bleiben im Datensatz; Identifikation über die Zeile.], [Unterschiedliche Lage, Baujahr und Länge, also keine Doppelerfassung; Test: `tests/test_nbi_clean.py`], [bestätigt (25.10.2026)],
      [A25], [K#sub[9] Baustoff], [Stahl erhält 5.67 wie im KUBA-Code. Das Quelldokument nennt 3.67 (gesenkt, weil alte Stahlfachwerke in der Schweiz selten sind); diese Begründung trifft auf die USA nicht zu. Betrifft 156 243 NBI-Brücken (`043A` = 3/4) und 276 mit `043A` = 9.], [Quelldokument S. 48, Tab. 3.28; Betreuer (Sitzung 28.10.2026); Code: `BridgeRisks.getMaterialFactor()`], [bestätigt (28.10.2026); Sensitivität: ja (3.67)],
      [A26], [K#sub[8] Brückentyp], [Basisfall: nur die KUBA-Gruppen für gleichen Faktorsatz. Variante: alle 14 Typen aus Tab. 3.27 des Quelldokuments (entsprechen in derselben Reihenfolge Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12]); Codes `14` und `20` wie Basisfall, `21` als Kastenbalken.], [Quelldokument S. 46–47, Tab. 3.27; Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12]; Betreuer (Sitzung 28.10.2026)], [bestätigt (28.10.2026); Sensitivität: ja],
      [A27], [K#sub[8] Brückentyp], [Grenzfälle `043B` im Basisfall: `00` Other (2 908) → Andere (3); `20` Mixed types (38), `18` Tunnel und leer (26) → Unbekannt (0.4, A07); `22` Channel Beam (16 273) → Balken; `08` Orthotropic (36) → Balken (im Quelldokument über Stahl erfasst).], [Coding Guide S. 25; Quelldokument S. 46–47; Betreuer (Sitzung 28.10.2026)], [bestätigt (28.10.2026)],
      [A28], [K#sub[3] statische Bestimmtheit], [K#sub[3] gilt wie in #gls("kuba") nur für Balken und Plattenbalken (A32) nach der Basisfall-Zuordnung. Durchlaufträger sind `043A` = 2, 4, 6; alle anderen (inkl. `043A` = 7, 8, 9, 0 und durchlaufend mit `045` = 1) gelten als Einfeldträger (1); durchlaufende Platten erhalten 1. Damit erhalten 89 917 NBI-Brücken K#sub[3] = 0.014.], [Quelldokument S. 43, Tab. 3.22; Coding Guide S. 24; Betreuer (Sitzung 28.10.2026); Code: `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [bestätigt (28.10.2026); Sensitivität: ja],
      [A29], [K#sub[6] Überführung], [`042B`: 1–4 → Verkehr (5); 5–8 (Gewässer und Kombinationen) und 9 Relief for waterway (4 082) → Wasser (8.7); 0 Other (3 867) → Überquert anderes (5); leer (26) → 8.7 (A05).], [Quelldokument S. 45, Tab. 3.25 (Hochwasser dominiert); Coding Guide S. 24], [bestätigt (28.10.2026)],
      [A30], [K#sub[7] Spannweite], [Für #gls("nbi"): grösste Spannweite `048`, bei 0 die Gesamtlänge `049`, sonst 25 m. Eine Spannweite von 0 (430 Brücken) gilt wie im Quelldokument als fehlend (im ASTRA-Datensatz kommen keine Nullwerte vor).], [Quelldokument S. 46; Code: `KUBA.py`, Abschnitt K#sub[7]], [bestätigt (28.10.2026)],
      [A31], [K#sub[6] Überführung], [Hat eine ASTRA-Brücke im Blatt „Alle Bauwerke mit Zusatzinfo“ mehrere „Überquert“-Einträge (35 Brücken), ist das Gewässer massgebend: Ist einer der Einträge Fluss, Gewässer oder Kanal, gilt 8.7, sonst der erste Eintrag (24 Brücken weichen von KUBA ab: 22 Strasse/Bahn mit 5, 2 „Überquert Natur“ mit 1). Gleiche Regel wie A29.], [Betreuer (Sitzung 28.10.2026); Quelldokument S. 45 (Hochwasser dominiert); Code: `KUBA.py` `__load_bridge()`; Tests: `tests/test_astra.py`, `tests/test_factors.py`], [bestätigt (28.10.2026); Sensitivität: ja (Reihenfolge wie KUBA)],
      [A32], [K#sub[8] Brückentyp], [Tee Beam (`043B` = 04, 35 027 Brücken) bildet die eigene Gruppe Plattenbalken mit K#sub[8] = 0.5 (Tab. 3.27). Da ein T-Träger wie ein Balken trägt, gilt K#sub[3] (A28): 8 109 durchlaufende Tee Beams erhalten 0.014. Variante: ohne K#sub[3].], [Betreuer (Faktor 0.5, Sitzung 28.10.2026; eigene Gruppe mit K#sub[3] per Mail bestätigt, 29.10.2026); Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12]], [bestätigt (29.10.2026); Sensitivität: ja (ohne K#sub[3])],
      [A33], [K#sub[9] Baustoff], [NBI-Stahlbrücken mit Trägern (`043A` = 3/4, `043B` = 02, 140 450 Brücken) werden als Stahl (5.67) gerechnet, auch wenn ein Teil vermutlich als Verbundträger wirkt; das #gls("nbi") hat keine Kategorie für Verbund.], [Betreuer (Sitzung 28.10.2026)], [bestätigt (28.10.2026)],
      [A34], [Umfang], [Stützbauwerke werden weder berechnet noch einbezogen; verwendet werden nur die Brücken aus #gls("kuba"). #gls("kuba") rechnet Stützbauwerke separat (`SupportStructure*`).], [Betreuer (Sitzung 28.10.2026)], [bestätigt (28.10.2026)],
      [A35], [K#sub[1] menschliche Fehler], [KUBA-Referenz: Fehlen Normjahr und Baujahr (17 ASTRA-Brücken, davon 2 ohne Koordinaten), erhält die Brücke im KUBA-Code K#sub[1] = 0.5 statt 9 gemäss A02 (NaN statt `None`). Die Referenz rechnet wie KUBA, die neue Pipeline nach A02 mit 9.], [Entscheid Student; Code: `BridgeRisks.getHumanErrorFactor()`, `KUBA.__load_bridge()` (Abschnitt K#sub[1])], [entschieden (29.10.2026)],
      [A36], [Durchlässe], [Nur in der Variante mit Durchlässen (`mit_durchlaessen`, A12): Die 147 782 Durchlässe (`043B` = 19) erhalten den Brückentyp Unbekannt (K#sub[8] = 0.4, A07); K#sub[3] gilt nicht (kein Balken), alle übrigen Faktoren wie bei den anderen Brücken.], [Entscheid Student; Zuordnung: `mappings/brueckentyp_nbi.csv`], [entschieden (08.11.2026); Sensitivität: Variante],
      [A37], [K#sub[3] statische Bestimmtheit], [Variante `einfeld_bis_22m`: NBI-Balken ohne Angabe zur Durchlaufwirkung (`043A` = 7, 8, 9, 0) gelten bei einer Spannweite unter 22 m als Einfeldträger, ab 22 m als Durchlaufträger (115 Brücken ändern). Variante 30 m nicht gerechnet.], [Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Abschn. 3.2, 4.2]; Entscheid Student], [entschieden (08.11.2026); Sensitivität: Variante],
      [A38], [K#sub[8] Brückentyp], [Varianten `unbekannt_als_balken`, `_plattenbalken`, `_platte`: unbekannte Brückentypen (64 NBI-Brücken, ASTRA keine) erhalten statt 0.4 die Gruppe Balken (1), Plattenbalken (0.5) bzw. Platte (0.5). Bei Balken und Plattenbalken gilt K#sub[3] nach `043A` (A28).], [Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Abschn. 4.2, Var. 2–4]; Entscheid Student], [entschieden (08.11.2026); Sensitivität: Variante],
      [A39], [K#sub[1] menschliche Fehler], [Varianten `k1_grenzen_minus5` und `k1_grenzen_plus5`: Für das #gls("nbi") werden alle Klassengrenzen von K#sub[1] um 5 Jahre früher bzw. später gelegt. Reine Sensitivität für A21; das Alter (H#sub[2]) bleibt beim echten Baujahr.], [Entscheid Student], [entschieden (08.11.2026); Sensitivität: Variante],
      [A40], [Sensitivität], [Ungünstige Kombination: Zustand nur Überbau (A19), K#sub[1]-Grenzen −5 Jahre (A39), K#sub[8] nach Taricska (A26), ASTRA-K#sub[1] nur Baujahr (A21) und Stahl 3.67 (A25) gleichzeitig; zusätzlich ohne die einseitige Variante nach Taricska.], [Kritische Durchsicht der Sensitivitätsanalyse; Entscheid Student], [entschieden (09.11.2026); Sensitivität: Kombination],
      [A41], [P#sub[f]·K#sub[4] Alter (H#sub[2])], [Zweite Stufe von H#sub[2] (2.112·10#super[−6]) bis Alter 2 Jahre wie im KUBA-Code, nicht bis 3 Jahre wie in Tab. 3.24 des Quelldokuments (ursprünglich 2.5 Jahre, auf 3 gerundet). Betroffen sind nur Brücken mit Alter genau 3 Jahre.], [Quelldokument S. 44–45, Tab. 3.24; Code: `BridgeRisks.`#sym.zws`__getCondition`#sym.zws`FactorH2()`; Klassengrenzen: `mappings/klassengrenzen.csv`], [entschieden (26.11.2026)],
      [A42], [Sensitivität], [Variante ohne Strafwerte (`ohne_strafwerte`): Unbekannte Überführung (K#sub[6]), unbekannter Baustoff (K#sub[9]) und unbekannte Zustandsklasse (H#sub[1]) erhalten die häufigste bekannte Klasse desselben Datensatzes (ASTRA: Verkehr, Beton, Klasse 2; #gls("nbi"): Gewässer, Klasse 2). Zusätzlich Zerlegung nach Einzelangabe.], [Frage des Betreuers (E-Mail Dezember 2026); Entscheid Student], [entschieden (04.12.2026), vom Betreuer bestätigt (Mail Dezember 2026); Sensitivität: Variante],
      [A43], [Datensatz NBI], [Bauwerke mit `BRIDGE_LEN_IND_112` = `N` (Mindestlänge 6.1 m nach NBIS nicht erfüllt) oder ohne Angabe bleiben im Datensatz wie alle übrigen Datensätze mit Record Type 1: im Basisfall 71 mit `N` und 28 ohne Angabe (mit Durchlässen 163 und 28).], [Coding Guide S. 73; im #gls("nbi") als Brücken geführt; das Feld wird für P#sub[c] nicht benötigt], [entschieden (06.12.2026)],
    )
  },
  caption: [Annahmen der Berechnung für ASTRA und #gls("nbi") (`annahmen.md`)],
) <tab:anhang-annahmen>

== Code und Reproduktion

Folgt in der Schlussversion.

// TODO: Beschreibung des Codes und Anleitung zur Reproduktion.
// TODO: KUBA-Referenz: python kuba/setup_kuba_referenz.py, Umgebung aus kuba/requirements-kuba.txt, kuba_referenz/.venv/Scripts/python kuba/run_kuba_referenz.py (im selben Kalenderjahr wie die Vergleichsrechnung, A01); Patch kuba/a31_gewaesser_massgebend.patch wiedergeben.

== KI-Log

Folgt in der Schlussversion.

// TODO: Aus ki-log.md.

== Zusätzliche Auswertungen

=== Stabilität der Rangliste in der Sensitivitätsanalyse

// KI-Entwurf (Claude Code), vom Studenten zu überarbeiten. Zahlen: results/sensitivitaet/rangliste_stabilitaet.csv.

Wie bei Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 wird für jede Brücke der höchste Rang über alle Varianten und die Spannweite ihrer Ränge bestimmt (@fig:rangliste-stabilitaet).
Berücksichtigt sind die Varianten, die je eine Annahme ändern, ohne die Variante mit Durchlässen, weil sie andere Brücken umfasst, und ohne die Kombinationen.
Brücken mit gleicher Einsturzwahrscheinlichkeit erhalten ihren mittleren Rang.

#figure(
  image("../bilder/sensitivitaet/rangliste_stabilitaet.png", width: 100%),
  caption: [Höchster Rang jeder Brücke über alle Varianten und Spannweite ihrer Ränge; Rang 1 ist die höchste Einsturzwahrscheinlichkeit, analog @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Bild 5]],
) <fig:rangliste-stabilitaet>

Die Brücken mit den höchsten Einsturzwahrscheinlichkeiten behalten ihren Rang am besten.
Bei den 20 % der Brücken mit den höchsten Werten im Basisfall beträgt die Spannweite der Ränge im Median 2.0 % der Brückenanzahl im #gls("nbi") und 4.9 % bei ASTRA.
Im mittleren Fünftel sind es 8.8 % bzw. 14.4 %.
Für ASTRA ändern nur vier Varianten die Rangliste.
Die Streuung stammt dort vor allem aus der Variante ohne Strafwerte, die 3 567 der 4 336 Schweizer Brücken betrifft (@sec:sens-strafwerte).
Die diagonalen Bänder in der Darstellung des #gls("nbi") entstehen vermutlich durch grosse Gruppen von Brücken mit gleicher Einsturzwahrscheinlichkeit, die gemeinsam den Rang wechseln.
// TODO: Diskutieren, dass im NBI auch das unterste Fünftel stärker schwankt (Median 9.5 %) als im Paper beschrieben.
