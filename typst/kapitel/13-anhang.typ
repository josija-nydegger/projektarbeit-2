#import "../vorlage/bfh.typ": gls, anhang, ohne-umbruch, annahme

#show: anhang

= Anhang <sec:anhang>

== Übersicht der Faktoren <sec:faktoruebersicht>

// Quelle: mappings/faktoren.csv, mappings/klassengrenzen.csv, src/mapping.py, src/factors.py, annahmen.md.

@tab:faktoruebersicht fasst für jeden Faktor zusammen, aus welchen Angaben er bei ASTRA und im #gls("nbi") bestimmt wird, welche Klassen und Werte gelten und welcher Wert bei fehlender Angabe verwendet wird.
Die Werte gelten für den Basisfall und für beide Datensätze gleich.
In allen Tabellen des Anhangs bezeichnet «ASTRA-Bericht» den unveröffentlichten Entwurf von Proske und Standtke @proskeASTRABericht und «Coding Guide» den Recording and Coding Guide der #gls("fhwa") @federalhighwayadministrationRecordingCodingGuide1995.

#figure(
  table(
    columns: (1.05fr, 1.1fr, 1.3fr, 1.75fr, 1fr, 1fr),
    table.header([Faktor], [ASTRA], [#gls("nbi")], [Klassen und Werte], [Fehlend], [Annahme]),
    [$H_1$ (Zustand)], [Zustands-?klasse], [`LOWEST_RATING`, umgerechnet in ASTRA-Klassen], [Klasse 1–2: 1·10#super[−6]\; 3: 3·10#super[−6]\; 4: 1·10#super[−5]\; 5: 3·10#super[−5]], [3·10#super[−5] (auch Klasse 9/91, Note N)], [A03, A18–A20],
    [$H_2$ (Alter)], [Baujahr], [`YEAR_BUILT_027`], [Alter = Rechenjahr − Baujahr; 14 Klassen von 1.128·10#super[−6] (≤ 1 Jahr) bis 1.019·10#super[−4] (> 90 Jahre)], [1.019·10#super[−4] (auch Baujahr −1 oder in der Zukunft)], [A01, A03, A16, A17],
    [$P_"f" dot K_4$], [–], [–], [$0.7 dot H_1 + 0.3 dot H_2$], [–], [–],
    [$K_1$ (menschliche Fehler)], [Jahr der Belastungs-?norm, sonst Baujahr], [`YEAR_BUILT_027` (kein Normjahr)], [vor 1967: 9; 1967–1972: 6; 1973–1978: 4; 1979–1984: 2; 1985–2002: 1; ab 2003: 0.5], [9], [A02, A21, A35],
    [$K_3$ (statische Bestimmtheit)], [Typ-Code (Einfeld-, Durchlauf-, Gerberträger)], [`043A` (continuous) und `045`, nur Balken und Plattenbalken], [Einfeld- und Gerberträger: 1; Durchlaufträger: 0.014; andere Typen: nicht definiert (1)], [1], [A04, A28, A32],
    [$K_6$ (Überführung)], [Funktion «Überquert …»], [`042B`], [Verkehr: 5; Wasser: 8.7; Überquert anderes: 5; Natur, Leitungen: 1], [8.7], [A05, A29, A31],
    [$K_7$ (statische Berechnung)], [grösste Spannweite, Spannweite, Länge], [`048`, `049`], [$0.7 + 5 dot H_3$; $H_3$: unter 6 m: 0.0023; 6–12 m: 0.0047; 12–18 m: 0.0291; ab 18 m: 0.0238], [25 m ($K_7 = 0.819$)], [A06, A30],
    [$K_8$ (Brückentyp)], [Typ-Code], [`043B`], [Platte: 0.5; Plattenbalken: 0.5; Balken: 1; Bogen: 2; Rahmen: 0.5; Andere: 3; Hängebrücke: 3], [0.4], [A07, A23, A26, A27, A32],
    [$K_9$ (Baustoff)], [Bauart-Code], [`043A`], [Beton: 1; Stahl: 5.67; Holz/Mauerwerk: 6.67; Verbund: 1; Sonstiges: 6.67], [6.67], [A08, A22, A25, A33],
    [$K_11$ (Robustheit)], [–], [–], [1 (in $K_1$ enthalten)], [–], [A09],
    [$K_13$ (Erdbeben)], [–], [–], [1], [–], [A10],
  ),
  caption: [Übersicht der Faktoren: Eingangsangaben, Klassen und Werte im Basisfall, Wert bei fehlender Angabe],
) <tab:faktoruebersicht>

Die Klassengrenzen und Faktorwerte sind im Code nicht fest eingetragen, sondern werden aus den Tabellen `mappings/klassengrenzen.csv` und `mappings/faktoren.csv` gelesen.
Die Varianten der Sensitivitätsanalyse ändern nur die Zuordnung zu den Gruppen, zum Beispiel Stahl mit 3.67 statt 5.67 (A25) oder die Brückentypen nach Tab. 3.27 des ASTRA-Berichts (A26).

== Mapping-Tabellen <sec:mapping-tabellen>

Die folgenden Tabellen geben den vollständigen Inhalt der gemeinsamen Faktortabelle sowie der NBI-Zuordnungstabellen aus dem Ordner `mappings/` wieder (`faktoren.csv`, `zustand_nbi_astra.csv`, `baustoff_nbi.csv`, `statik_nbi.csv`, `ueberfuehrung_nbi.csv` und `brueckentyp_nbi.csv`).
Die entsprechenden Zuordnungstabellen für die ASTRA-Codes (`baustoff_astra.csv`, `brueckentyp_astra.csv`, `ueberfuehrung_astra.csv`, `statik_astra.csv`) sowie die Klassengrenzen (`klassengrenzen.csv`) sind ebenfalls im Ordner `mappings/` abgelegt.
Die Zeilen für fehlende Angaben (Zustandsnote «N», leere Überführung) stehen nicht in den Dateien, sondern folgen aus den Ersatzwerten nach @sec:fehlende-daten; sie sind in den Tabellen zur Vollständigkeit ergänzt.

@tab:anhang-faktoren enthält alle Gruppen mit ihrem Faktorwert, der Quelle und einer Bemerkung, einschliesslich der Gruppen, die nur in Sensitivitätsvarianten verwendet werden.
Zwei Gruppen von $K_8$ beruhen auf derselben Zeile des ASTRA-Berichts.
In Tab. 3.27 ist die ASTRA-Plattenbrücke unter dem Brückentyp «Plattenbalken» mit 0.5 aufgeführt @proskeASTRABericht[S. 47].
In dieser Arbeit heisst diese Gruppe wie im Referenzprogramm «Platte».
Die amerikanischen Tee Beams sind Plattenbalken im eigentlichen Sinn und bilden deshalb eine eigene Gruppe «Plattenbalken» mit demselben Wert 0.5, für die aber wie bei Balken $K_3$ gilt (A32).
Die NBI-Plattenbrücken (Slab) gehören im Basisfall zur Gruppe «Platte» und in der Variante nach Tab. 3.27 zur Gruppe «Vollplattenbrücke», die ebenfalls den Wert 0.5 hat (A26).

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.3fr, auto, 1.6fr, 1.9fr),
      align: (left, left, right, left, left),
      table.header([Faktor], [Gruppe], [Wert], [Quelle], [Bemerkung]),
      [$K_3$], [Einfeldträger], [1], [ASTRA-Bericht Tab. 3.22; `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [Gilt nur für Balken und Plattenbalken (A04, A28, A32)],
      [$K_3$], [Gerberträger], [1], [ASTRA-Bericht Tab. 3.22; `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [Im #gls("nbi") nicht von Einfeldträger unterscheidbar; gleicher Wert],
      [$K_3$], [Durchlaufträger], [0.014], [ASTRA-Bericht Tab. 3.22; `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [Gilt nur für Balken und Plattenbalken (A04, A28, A32)],
      [$K_6$], [Verkehr], [5], [ASTRA-Bericht Tab. 3.25; `BridgeRisks.getOverpassFactor()`], [ASTRA: Überquert Bahnanlage, Strasse / Weg, Verkehrsweg, anderes Infrastrukturobjekt, übrige Infrastruktur],
      [$K_6$], [Wasser], [8.7], [ASTRA-Bericht Tab. 3.25; `BridgeRisks.getOverpassFactor()`], [ASTRA: Überquert Fluss, Gewässer, Kanal],
      [$K_6$], [Überquert anderes], [5], [ASTRA-Bericht Tab. 3.25; `BridgeRisks.getOverpassFactor()`], [Im ASTRA-Bericht als «Unbekannt» bezeichnet; bekannte Angabe ohne passende Kategorie],
      [$K_6$], [Natur/Leitungen], [1], [ASTRA-Bericht Tab. 3.25; `BridgeRisks.getOverpassFactor()`], [ASTRA: Überquert Natur, Leitungen; im #gls("nbi") keine Entsprechung],
      [$K_6$], [Fehlend], [8.7], [ASTRA-Bericht S. 45; `BridgeRisks.getOverpassFactor()`], [Keine Angabe → ungünstigster Wert (A05)],
      [$K_8$], [Platte], [0.5], [ASTRA-Bericht Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Plattenbrücke; in Tab. 3.27 unter dem Brückentyp «Plattenbalken» aufgeführt],
      [$K_8$], [Plattenbalken], [0.5], [ASTRA-Bericht Tab. 3.27 (Zeile Plattenbalken = Tee Beam bei Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12])], [Nur #gls("nbi") Tee Beam (A32); gleiche Zeile und gleicher Wert wie Platte, aber $K_3$ gilt],
      [$K_8$], [Balken], [1], [ASTRA-Bericht Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Brücke mit Einfeld-, Durchlauf-, Gerberträger],
      [$K_8$], [Bogen], [2], [ASTRA-Bericht Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Bogentragwerk, Stabbogen, Viadukt, Gewölbe, Rahmen-/Bogenbrücken],
      [$K_8$], [Rahmen], [0.5], [ASTRA-Bericht Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Rahmentragwerk, Sprengwerk],
      [$K_8$], [Andere], [3], [ASTRA-Bericht Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [ASTRA: Wanne, Schrägseil, Brückenanlage, Spannband, Spezielle Brücke],
      [$K_8$], [Hängebrücke], [3], [ASTRA-Bericht Tab. 3.27; `BridgeRisks.getBridgeTypeFactor()`], [],
      [$K_8$], [Unbekannt], [0.4], [ASTRA-Bericht S. 46; `BridgeRisks.getBridgeTypeFactor()`], [Kein oder nicht zuordenbarer Typ (A07)],
      [$K_8$], [Vollplattenbrücke], [0.5], [ASTRA-Bericht Tab. 3.27], [Nur Variante $K_8$ (A26); nicht im Referenzprogramm],
      [$K_8$], [Rippenplattenbrücke], [1.2], [ASTRA-Bericht Tab. 3.27], [Nur Variante $K_8$ (A26); nicht im Referenzprogramm],
      [$K_8$], [Brücke mit Querträgern], [0.04], [ASTRA-Bericht Tab. 3.27], [Nur Variante $K_8$ (A26); nicht im Referenzprogramm],
      [$K_8$], [Kastenbalken], [0.04], [ASTRA-Bericht Tab. 3.27], [Nur Variante $K_8$ (A26); nicht im Referenzprogramm],
      [$K_8$], [Orthotrope Platte], [3.21], [ASTRA-Bericht Tab. 3.27], [Nur Variante $K_8$ (A26); nicht im Referenzprogramm],
      [$K_8$], [Fachwerk mit oben liegender Fahrbahn], [2.2], [ASTRA-Bericht Tab. 3.27], [Nur Variante $K_8$ (A26); nicht im Referenzprogramm],
      [$K_8$], [Fachwerk mit unten liegender Fahrbahn], [3.6], [ASTRA-Bericht Tab. 3.27], [Nur Variante $K_8$ (A26); nicht im Referenzprogramm],
      [$K_8$], [Zugbrücke], [1], [ASTRA-Bericht Tab. 3.27], [Nur Variante $K_8$ (A26); nicht im Referenzprogramm],
      [$K_9$], [Beton], [1], [ASTRA-Bericht Tab. 3.28; `BridgeRisks.getMaterialFactor()`], [Inkl. Stahlbeton und Spannbeton],
      [$K_9$], [Stahl], [5.67], [`BridgeRisks.getMaterialFactor()`], [ASTRA-Bericht Tab. 3.28 nennt 3.67; Basisfall wie Referenzprogramm (A25)],
      [$K_9$], [Holz/Mauerwerk], [6.67], [ASTRA-Bericht Tab. 3.28; `BridgeRisks.getMaterialFactor()`], [],
      [$K_9$], [Verbund], [1], [ASTRA-Bericht Tab. 3.28; `BridgeRisks.getMaterialFactor()`], [Im #gls("nbi") keine eigene Kategorie],
      [$K_9$], [Sonstiges], [6.67], [ASTRA-Bericht Tab. 3.28; `BridgeRisks.getMaterialFactor()`], [Inkl. fehlender Angabe (A08)],
      [$K_9$], [Stahl (ASTRA-Bericht)], [3.67], [ASTRA-Bericht Tab. 3.28], [Nur Variante Stahl 3.67 (A25); nicht im Referenzprogramm],
    )
  },
  caption: [Vollständige Faktortabelle für ASTRA und #gls("nbi") (`mappings/faktoren.csv`)],
) <tab:anhang-faktoren>

@tab:anhang-zustand zeigt die Umrechnung der NBI-Zustandsnoten in die fünf ASTRA-Zustandsklassen, aus denen $H_1$ bestimmt wird.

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
      [N], [unbekannt, $H_1$ = 3·10#super[−5]],
    )
  },
  caption: [Umrechnung der NBI-Zustandsnoten in ASTRA-Zustandsklassen (`mappings/zustand_nbi_astra.csv`); Noten 9 bis 1 nach Unterlagen des Betreuers (A18), Note 0 in dieser Arbeit ergänzt (A20), Note «N» als unbekannt mit dem ungünstigsten Wert (A03, A20, nicht in der Datei)],
) <tab:anhang-zustand>
]

@tab:anhang-baustoff-nbi ordnet die Baustoffcodes des #gls("nbi") den Baustoffgruppen von $K_9$ zu.

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.3fr, 1.0fr, 2.3fr, auto),
      align: (center, left, left, left, left),
      table.header([`043A`], [Bezeichnung NBI], [$K_9$-Gruppe], [Begründung], [Annahme]),
      [1], [Concrete], [Beton], [Gleiche Bauart wie ASTRA «Betonkonstruktion»/«Stahlbetonkonstruktion»], [],
      [2], [Concrete continuous], [Beton], [Wie Code 1; Durchlaufwirkung geht nur in $K_3$ ein], [A28],
      [3], [Steel], [Stahl], [Gleiche Bauart wie ASTRA «Stahlkonstruktion»; Verbundträger sind im #gls("nbi") nicht getrennt erfasst und fallen hierunter], [A25, A33],
      [4], [Steel continuous], [Stahl], [Wie Code 3; Durchlaufwirkung geht nur in $K_3$ ein], [A25, A33],
      [5], [Prestressed concrete], [Beton], [Spannbeton ist im Referenzprogramm Beton (ASTRA-Bauart «Spannbetonkonstruktion» mit Code 1125); vorgespannter Beton im #gls("nbi") inkl. nachträglich vorgespannt], [],
      [6], [Prestressed concrete continuous], [Beton], [Wie Code 5; Durchlaufwirkung geht nur in $K_3$ ein], [],
      [7], [Wood or Timber], [Holz/Mauerwerk], [Gleiche Bauart wie ASTRA «Holzkonstruktion»], [],
      [8], [Masonry], [Holz/Mauerwerk], [Gleiche Bauart wie ASTRA «Mauerwerk»], [],
      [9], [Aluminum, Wrought Iron, or Cast Iron], [Stahl], [Metallbauweise; gemäss Betreuer wie Stahl], [A22],
      [0], [Other], [Sonstiges], [Entspricht ASTRA «Andere Bauart»], [A08],
    )
  },
  caption: [Zuordnung der NBI-Baustoffe (`STRUCTURE_KIND_043A`) zu $K_9$ (`mappings/baustoff_nbi.csv`)],
) <tab:anhang-baustoff-nbi>

@tab:anhang-statik-nbi zeigt, wie aus demselben Code das Tragsystem für $K_3$ abgeleitet wird.
$K_3$ gilt nur für Balken und Plattenbalken, und als durchlaufend codierte Brücken mit nur einem Feld (`MAIN_UNIT_SPANS_045` = 1) gelten als Einfeldträger (A28).

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.2fr, 1.0fr, auto, 2.1fr, auto),
      align: (center, left, left, center, left, left),
      table.header([`043A`], [Bezeichnung NBI], [Tragsystem], [Durchlauf-\ wirkung\ erfasst], [Begründung], [Annahme]),
      [1], [Concrete], [Einfeldträger], [ja], [Nicht als durchlaufend codiert; Gerberträger sind im #gls("nbi") nicht getrennt erfasst und haben denselben Faktor], [A28],
      [2], [Concrete continuous], [Durchlaufträger], [ja], [«continuous» kennzeichnet Durchlaufträger], [A28],
      [3], [Steel], [Einfeldträger], [ja], [Nicht als durchlaufend codiert], [A28],
      [4], [Steel continuous], [Durchlaufträger], [ja], [«continuous» kennzeichnet Durchlaufträger], [A28],
      [5], [Prestressed concrete], [Einfeldträger], [ja], [Nicht als durchlaufend codiert], [A28],
      [6], [Prestressed concrete continuous], [Durchlaufträger], [ja], [«continuous» kennzeichnet Durchlaufträger], [A28],
      [7], [Wood or Timber], [Einfeldträger], [nein], [Keine Angabe zur Durchlaufwirkung → ungünstigster Wert (1)], [A28, A37],
      [8], [Masonry], [Einfeldträger], [nein], [Keine Angabe zur Durchlaufwirkung → ungünstigster Wert (1)], [A28, A37],
      [9], [Aluminum, Wrought Iron, or Cast Iron], [Einfeldträger], [nein], [Keine Angabe zur Durchlaufwirkung → ungünstigster Wert (1)], [A28, A37],
      [0], [Other], [Einfeldträger], [nein], [Keine Angabe zur Durchlaufwirkung → ungünstigster Wert (1)], [A28, A37],
    )
  },
  caption: [Zuordnung des Tragsystems im #gls("nbi") (`STRUCTURE_KIND_043A`) für $K_3$ (`mappings/statik_nbi.csv`)],
) <tab:anhang-statik-nbi>

@tab:anhang-ueberfuehrung-nbi ordnet die NBI-Codes für das überquerte Hindernis den Gruppen von $K_6$ zu.

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.4fr, 1.0fr, 2.3fr, auto),
      align: (center, left, left, left, left),
      table.header([`042B`], [Bezeichnung NBI], [$K_6$-Gruppe], [Begründung], [Annahme]),
      [1], [Highway, with or without pedestrian], [Verkehr], [Entspricht ASTRA «Überquert Strasse / Weg»], [A29],
      [2], [Railroad], [Verkehr], [Entspricht ASTRA «Überquert Bahnanlage»], [A29],
      [3], [Pedestrian-bicycle], [Verkehr], [Entspricht ASTRA «Überquert Strasse / Weg»], [A29],
      [4], [Highway-railroad], [Verkehr], [Kombination zweier Verkehrswege], [A29],
      [5], [Waterway], [Wasser], [Entspricht ASTRA «Überquert Gewässer»], [A29],
      [6], [Highway-waterway], [Wasser], [Kombination mit Gewässer → Hochwassergefährdung massgebend (ASTRA-Bericht S. 45)], [A29],
      [7], [Railroad-waterway], [Wasser], [Kombination mit Gewässer → Hochwassergefährdung massgebend (ASTRA-Bericht S. 45)], [A29],
      [8], [Highway-waterway-railroad], [Wasser], [Kombination mit Gewässer → Hochwassergefährdung massgebend (ASTRA-Bericht S. 45)], [A29],
      [9], [Relief for waterway], [Wasser], [Entlastungsbrücke im Abflussbereich; bei Hochwasser exponiert], [A29],
      [0], [Other], [Überquert anderes], [Bekannte Angabe ohne passende Kategorie; wie ASTRA «Überquert anderes» (Tab. 3.25)], [A29],
      [leer], [–], [Fehlend], [Keine Angabe → ungünstigster Wert 8.7 wie Gewässer; nicht in der Datei, Ersatzwert nach @sec:fehlende-daten], [A05],
    )
  },
  caption: [Zuordnung der NBI-Überführung (`SERVICE_UND_042B`) zu $K_6$ (`mappings/ueberfuehrung_nbi.csv`)],
) <tab:anhang-ueberfuehrung-nbi>

@tab:anhang-brueckentyp-nbi zeigt die Zuordnung der NBI-Brückentypen zu den Gruppen des Referenzprogramms im Basisfall und zu den Typen nach Tab. 3.27 in der Variante (A26); diese Typen entsprechen jenen von Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12], deshalb verweist die Spalte «Begründung» auf diese Arbeit.

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 1.3fr, 0.9fr, 1.25fr, 1.95fr, auto),
      align: (center, left, left, left, left, left),
      table.header([`043B`], [Bezeichnung NBI], [Basisfall ($K_8$)], [Variante ($K_8$)], [Begründung], [Annahme]),
      [00], [Other], [Andere], [Andere], [Bekannter Typ ohne passende Kategorie; wie ASTRA «Spezielle Brücke»; Variante: Other bei Taricska], [A27],
      [01], [Slab], [Platte], [Vollplattenbrücke], [Plattenbrücke; Variante: Slab bei Taricska (gleicher Wert)], [A23],
      [02], [Stringer/Multi-beam or Girder], [Balken], [Balken], [Balkenbrücke; Variante: Stringer/Multi-beam bei Taricska = Balkenbrücke], [A23],
      [03], [Girder and Floorbeam System], [Balken], [Brücke mit Querträgern], [Hauptträger mit Querträgern; im Referenzprogramm nur als Balken abbildbar; Variante nach Taricska], [A26],
      [04], [Tee Beam], [Plattenbalken], [Plattenbalken], [T-Träger = Plattenbalken (Tab. 3.27, Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12]); Faktor 0.5 gemäss Betreuer; $K_3$ gilt wie bei Balken], [A32],
      [05], [Box Beam or Girders - Multiple], [Balken], [Kastenbalken], [Kastenträger sind Balken; Variante: Box Beam/Girder bei Taricska], [A26],
      [06], [Box Beam or Girders - Single or Spread], [Balken], [Kastenbalken], [Kastenträger sind Balken; Variante: Box Beam/Girder bei Taricska], [A26],
      [07], [Frame (except frame culverts)], [Rahmen], [Rahmen], [Entspricht ASTRA «Brücke mit Rahmentragwerk»], [A23],
      [08], [Orthotropic], [Balken], [Orthotrope Platte], [ASTRA-Bericht S. 46–47: orthotrope Platte nicht beim Brückentyp, sondern über den Baustoff Stahl erfasst; deshalb neutral als Balken; Variante nach Taricska], [A27],
      [09], [Truss - Deck], [Andere], [Fachwerk mit oben liegender Fahrbahn], [Fachwerk kommt in ASTRA nicht vor; im Referenzprogramm nur als Andere abbildbar; Variante nach Taricska], [A26],
      [10], [Truss - Thru], [Andere], [Fachwerk mit unten liegender Fahrbahn], [Fachwerk kommt in ASTRA nicht vor; im Referenzprogramm nur als Andere abbildbar; Variante nach Taricska], [A26],
      [11], [Arch - Deck], [Bogen], [Bogen], [Entspricht ASTRA «Brücke mit Bogentragwerk»; Variante: Arch bei Taricska], [A23],
      [12], [Arch - Thru], [Bogen], [Bogen], [Entspricht ASTRA «Brücke mit versteiftem Stabbogen»; Variante: Arch bei Taricska], [A23],
      [13], [Suspension], [Hängebrücke], [Hängebrücke], [Entspricht ASTRA «Hängebrücke»], [A23],
      [14], [Stayed Girder], [Andere], [Andere], [Entspricht ASTRA «Schrägseilbrücke» (Andere); bei Taricska kein eigener Typ], [A23],
      [15], [Movable - Lift], [Andere], [Zugbrücke], [Bewegliche Brücke kommt in ASTRA nicht vor; im Referenzprogramm nur als Andere abbildbar; Variante: Draw Bridge bei Taricska], [A26],
      [16], [Movable - Bascule], [Andere], [Zugbrücke], [Bewegliche Brücke kommt in ASTRA nicht vor; im Referenzprogramm nur als Andere abbildbar; Variante: Draw Bridge bei Taricska], [A26],
      [17], [Movable - Swing], [Andere], [Zugbrücke], [Bewegliche Brücke kommt in ASTRA nicht vor; im Referenzprogramm nur als Andere abbildbar; Variante: Draw Bridge bei Taricska], [A26],
      [18], [Tunnel], [Unbekannt], [Unbekannt], [Kein Brückentyp; im Datensatz ohne Durchlässe nicht vorhanden], [A27],
      [19], [Culvert (includes frame culverts)], [Unbekannt], [Unbekannt], [Im Basisfall ausgeschlossen (A12); nur in der Variante mit Durchlässen: kein Brückentyp des Referenzprogramms → Unbekannt (A07, A36)], [A12, A36],
      [20], [Mixed types], [Unbekannt], [Unbekannt], [Laut Coding Guide nur für Anschlussfelder (Item 44) zulässig; im Hauptfeld kein bestimmter Typ], [A27],
      [21], [Segmental Box Girder], [Balken], [Kastenbalken], [Kastenträger sind Balken; bei Taricska kein eigener Typ; Variante wie Box Beam], [A26],
      [22], [Channel Beam], [Balken], [Rippenplattenbrücke], [U-förmiger Fertigteilträger ist ein Balken; Variante: Channel Beam bei Taricska = Rippenplattenbrücke], [A26],
    )
  },
  caption: [Zuordnung der NBI-Brückentypen (`STRUCTURE_TYPE_043B`) zu $K_8$ (`mappings/brueckentyp_nbi.csv`)],
) <tab:anhang-brueckentyp-nbi>

== Annahmen <sec:annahmen>

@tab:anhang-annahmen enthält alle fachlichen und technischen Annahmen der Berechnung mit ihren Kennungen (A01–A44), Begründungen, Status und Sensitivitätsvarianten gemäss `annahmen.md`.
Die Annahmen A01–A09, A16 und A17 übernehmen Festlegungen aus dem Referenzprogramm und gelten für beide Datensätze gleich.
Alle übrigen Annahmen wurden in dieser Arbeit getroffen, vor allem für die Übertragung auf das #gls("nbi"), für Abweichungen vom Referenzprogramm und für die Sensitivitätsanalyse.

#figure(
  {
    set text(size: 8pt)
    table(
      columns: (auto, 0.95fr, 2.15fr, 1.75fr, 1.0fr),
      align: (left, left, left, left, left),
      table.header([ID], [Bereich], [Annahme], [Begründung / Quelle], [Status / Sensitivität]),
      annahme("A01"), [Alter], [Alter = aktuelles Kalenderjahr minus Baujahr, wie im Referenzprogramm. Die Ergebnisse ändern sich deshalb von Jahr zu Jahr; das Rechenjahr wird mit den Ergebnissen gespeichert, ASTRA und #gls("nbi") werden im selben Lauf gerechnet.], [Vorgehen im Referenzprogramm; Code: `BridgeRisks.getAge()` nutzt `datetime.now().year`], [bestätigt (14.10.2026)],
      annahme("A02"), [$K_1$ menschliche Fehler], [Normjahr aus der Belastungsnorm; fehlt es, wird das Baujahr verwendet; fehlen beide, gilt der ungünstigste Wert 9.], [ASTRA-Bericht S. 43, Tab. 3.21; Code: `BridgeRisks.`#sym.zws`getHumanErrorFactor()`], [bestätigt (14.10.2026)],
      annahme("A03"), [$P_"f" dot K_4$ Zustand/Alter], [Unbekannte Zustandsklasse und Zustandsklasse 9/91 → $H_1$ = 3·10#super[−5] (ungünstigster Wert); unbekanntes, negatives oder als −1 erfasstes Baujahr → $H_2$ = 1.019·10#super[−4] (ungünstigster Wert).], [ASTRA-Bericht S. 44, Tab. 3.23 und 3.24; Code: `BridgeRisks.`#sym.zws`__getCondition`#sym.zws`FactorH1/H2()`], [bestätigt (14.10.2026)],
      annahme("A04"), [$K_3$ statische Bestimmtheit], [Faktor nur für Einfeld- und Gerberträger (1) und Durchlaufträger (0.014); alle anderen Typen und Brücken ohne Angabe erhalten 1.], [ASTRA-Bericht S. 43, Tab. 3.22; Code: `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [bestätigt (14.10.2026); Sensitivität: ja],
      annahme("A05"), [$K_6$ Überführung], [Unbekannte Überführung → 8.7 (Gewässer, ungünstigster Wert). Bei ASTRA betrifft das 79 % der Brücken; so belassen.], [ASTRA-Bericht S. 45, Tab. 3.25; Code: `BridgeRisks.getOverpassFactor()`], [bestätigt (14.10.2026)],
      annahme("A06"), [$K_7$ Spannweite], [Fallback: grösste Spannweite → Spannweite → Länge → 25 m.], [Vorgehen im Referenzprogramm; Code: `KUBA.py`, Abschnitt $K_7$], [bestätigt (14.10.2026)],
      annahme("A07"), [$K_8$ Brückentyp], [Unbekannter Brückentyp → 0.4.], [ASTRA-Bericht S. 46; Code: `BridgeRisks.getBridgeTypeFactor()`], [bestätigt (14.10.2026)],
      annahme("A08"), [$K_9$ Baustoff], [Unbekannter Baustoff oder «Andere Bauart» → 6.67 (ungünstigster Wert).], [Vorgehen im Referenzprogramm; Code: `BridgeRisks.getMaterialFactor()`], [bestätigt (14.10.2026), für 459 ASTRA-Brücken ohne Baustoff erneut bestätigt (28.10.2026)],
      annahme("A09"), [$K_11$ Robustheit], [$K_11 = 1$ für ASTRA und #gls("nbi"). Grund: Robustheit ist über die Normgeneration bereits in $K_1$ enthalten (vollständige Korrelation angenommen).], [ASTRA-Bericht S. 48, Tab. 3.29; Betreuer; Code-Kommentar in `BridgeRisks.getRobustnessFactor()`], [bestätigt (14.10.2026)],
      annahme("A10"), [$K_13$ Erdbeben], [$K_13 = 1$ für ASTRA und #gls("nbi"); Erdbeben gehört nicht zu den ersten Kernparametern. Die Referenzrechnung rechnet für ASTRA mit $K_13$ ≠ 1, was beim Regressionstest zu berücksichtigen ist.], [Entscheid Student, vom Betreuer bestätigt], [bestätigt (14.10.2026); Sensitivität: spätere Variante mit $K_13$],
      annahme("A11"), [Datensatz ASTRA], [Alle 4~336 ASTRA-Brücken bleiben im Basisfall und im Regressionstest, auch die 8 ohne Koordinaten (Koordinaten werden nur für $K_13$ benötigt; das Referenzprogramm überspringt solche Brücken nur wegen fehlendem Kartenmarker, rechnet mit der aktuellen Version der Geometriebibliothek aber alle 4~336). Für eine spätere Variante mit $K_13$ ist neu zu entscheiden.], [Entscheid Student; Code: `KUBA.__load_bridge()`; Referenzrechnung: `kuba/run_kuba_referenz.py`, `results/kuba_referenz/`#sym.zws`astra_kuba_referenz_`#sym.zws`meta.json`], [entschieden (29.10.2026); Sensitivität: Variante $K_13$],
      annahme("A12"), [Durchlässe], [Durchlässe (`STRUCTURE_TYPE_043B == 19`, 147~782 Datensätze) werden ganz ausgeschlossen. Die Abgrenzung erfolgt im #gls("nbi") über die Kategorie, nicht über die Länge.], [ASTRA kennt keinen Typ «Durchlass»; Betreuer (16 ASTRA-Objekte heissen «Durchlass», sind aber als Rahmen, Platte oder Gewölbe erfasst und bleiben drin)], [bestätigt (14.10.2026); Sensitivität: ja],
      annahme("A13"), [Datensatz NBI], [#gls("nbi") 2024 mit allen 54 State Codes: 50 Bundesstaaten, District of Columbia, Puerto Rico (72), Guam (66) und Virgin Islands (78). Die Territorien werden normal berücksichtigt.], [Betreuer; Rohdatei `data/raw/`#sym.zws`2024AllRecords`#sym.zws`DelimitedAllStates.txt`], [bestätigt (14.10.2026)],
      annahme("A14"), [Umfang], [Vergleich vorerst nur mit ASTRA (Schweiz), nicht mit deutschen Brücken.], [Entscheid Student], [entschieden (09.10.2026)],
      annahme("A15"), [Datensatz NBI], [Die eine Zeile mit 124 statt 123 Feldern (Zeile 542~169, Brücke `000000000021795`, Pennsylvania) wird repariert, indem die Felder 99 und 100 zu `OTHR_STATE_STRUC_NO_099` zusammengefügt werden. Die Brücke bleibt im Datensatz.], [Ursache: Komma ohne Anführungszeichen im Feldinhalt `1sDPG,2sDIB`; alle Felder davor korrekt, alle danach um eine Stelle verschoben], [entschieden (15.10.2026)],
      annahme("A16"), [Alter], [Massgebend ist nur das Baujahr; Umbau- oder Instandsetzungsjahre werden nicht berücksichtigt. Das Referenzprogramm liest das Datum der letzten Erhaltungsmassnahme nur für Anzeige und Grafiken ein, nicht für $P_"c"$.], [ASTRA-Bericht S. 52 («Instandsetzung nicht programmtechnisch umgesetzt»); Betreuer; Code: `KUBA.py`, `BridgePlots.py`], [bestätigt (14.10.2026)],
      annahme("A17"), [Alterungsmodell], [Verwendet wird nur das Alterungsmodell aus dem Referenzprogramm ($H_2$-Tabelle), keine weiteren Varianten.], [ASTRA-Bericht S. 45, Tab. 3.24; Betreuer], [bestätigt (14.10.2026)],
      annahme("A18"), [Zustand ($H_1$)], [NBI-Noten werden gemäss Betreuer auf ASTRA-Zustandsklassen umgerechnet: 9, 8 → 1; 7, 6 → 2; 5 → 3; 4, 3 → 4; 2, 1 → 5. Tabelle: `mappings/zustand_nbi_astra.csv`.], [Unterlagen des Betreuers (Excel «Umrechnung Zustandsklassen Schweiz-USA», Herleitung über Sicherheitsindizes)], [bestätigt (14.10.2026); Plausibilität vom Betreuer bestätigt (28.10.2026); Sensitivität: ja],
      annahme("A19"), [Zustand ($H_1$)], [Massgebend ist `LOWEST_RATING`, die tiefste Note aus Fahrbahn (`058`), Überbau (`059`), Unterbau (`060`) und Durchlass (`062`).], [Entspricht der dominierenden Einzelkomponente; fehlt im Basisfall nur bei 572 Brücken (686 einschliesslich Durchlässe)], [entschieden (15.10.2026); Sensitivität: ja (nur Überbau `059`)],
      annahme("A20"), [Zustand ($H_1$)], [NBI-Note 0 («failed», im Basisfall 774 Brücken, 799 einschliesslich Durchlässe) fehlt in der Tabelle des Betreuers und wird Klasse 5 zugeordnet; Note «N» oder leer gilt als unbekannt → ungünstigster Wert (A03).], [Note 0 ist schlechter als 1; Vorgehen bei fehlenden Werten wie im Referenzprogramm], [entschieden (15.10.2026)],
      annahme("A21"), [$K_1$ menschliche Fehler], [Für #gls("nbi") gelten dieselben Klassengrenzen wie für ASTRA (Schweizer Normgenerationen 1967, 1973, 1979, 1985, 2003). Da das #gls("nbi") kein Normjahr enthält, wird immer das Baujahr verwendet. Variante `k1_nur_baujahr`: auch ASTRA nur mit Baujahr.], [Betreuer; bei ASTRA ist bei 3~152 Brücken ein Normjahr auslesbar, im #gls("nbi") fehlt ein entsprechendes Feld; `DESIGN_LOAD_031` ersetzt das Normjahr nicht], [bestätigt (14.10.2026); Sensitivität: ja (ASTRA nur Baujahr; andere Grenzen für #gls("nbi"))],
      annahme("A22"), [$K_9$ Baustoff], [#gls("nbi") `043A` = 9 (Aluminium, Schmiede- oder Gusseisen; 276 Brücken ohne Durchlässe, 2~359 mit Durchlässen) wird wie Stahl behandelt (5.67, siehe A25).], [Betreuer], [bestätigt (14.10.2026)],
      annahme("A23"), [$K_8$ Brückentyp], [NBI-Typen (`043B`) werden wo möglich nach der Bezeichnung den Gruppen des Referenzprogramms zugeordnet (z. B. Slab → Platte, Beam → Balken). Zuordnung je Code: `mappings/brueckentyp_nbi.csv`; nicht eindeutige Typen siehe A26 und A27.], [Betreuer], [bestätigt (14.10.2026), Zuordnung entschieden (27.10.2026); Sensitivität: ja],
      annahme("A24"), [Datensatz NBI], [Staat plus Brückennummer ist nicht eindeutig: Zwei Paare unterschiedlicher Brücken teilen sich die Nummer (MA `N100108PDDOTNBI`, VA `000000000001826`). Beide Brücken jedes Paars bleiben im Datensatz; Identifikation über die Zeile.], [Unterschiedliche Lage, Baujahr und Länge, also keine Doppelerfassung; Test: `tests/test_nbi_clean.py`], [bestätigt (25.10.2026)],
      annahme("A25"), [$K_9$ Baustoff], [Stahl erhält 5.67 wie im Referenzprogramm. Der ASTRA-Bericht nennt 3.67 (gesenkt, weil alte Stahlfachwerke in der Schweiz selten sind); diese Begründung trifft auf die USA nicht zu. Betrifft 156~243 NBI-Brücken (`043A` = 3/4) und 276 mit `043A` = 9.], [ASTRA-Bericht S. 48, Tab. 3.28; Betreuer (Sitzung 28.10.2026); Code: `BridgeRisks.getMaterialFactor()`], [bestätigt (28.10.2026); Sensitivität: ja (3.67)],
      annahme("A26"), [$K_8$ Brückentyp], [Basisfall: nur die Gruppen des Referenzprogramms für gleichen Faktorsatz. Variante: alle 14 Typen aus Tab. 3.27 des ASTRA-Berichts (entsprechen in derselben Reihenfolge Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12]); Codes `14` und `20` wie Basisfall, `21` als Kastenbalken.], [ASTRA-Bericht S. 46–47, Tab. 3.27; Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12]; Betreuer (Sitzung 28.10.2026)], [bestätigt (28.10.2026); Sensitivität: ja],
      annahme("A27"), [$K_8$ Brückentyp], [Grenzfälle `043B` im Basisfall: `00` Other (2~908) → Andere (3); `20` Mixed types (38), `18` Tunnel und leer (26) → Unbekannt (0.4, A07); `22` Channel Beam (16~273) → Balken; `08` Orthotropic (36) → Balken (im ASTRA-Bericht über Stahl erfasst).], [Coding Guide S. 25; ASTRA-Bericht S. 46–47; Betreuer (Sitzung 28.10.2026)], [bestätigt (28.10.2026)],
      annahme("A28"), [$K_3$ statische Bestimmtheit], [$K_3$ gilt wie im Referenzprogramm nur für Balken und Plattenbalken (A32) nach der Basisfall-Zuordnung. Durchlaufträger sind `043A` = 2, 4, 6; alle anderen (inkl. `043A` = 7, 8, 9, 0 und durchlaufend mit `045` = 1) gelten als Einfeldträger (1); durchlaufende Platten erhalten 1. Damit erhalten 89~917 NBI-Brücken $K_3 = 0.014$.], [ASTRA-Bericht S. 43, Tab. 3.22; Coding Guide S. 24; Betreuer (Sitzung 28.10.2026); Code: `BridgeRisks.`#sym.zws`getStaticalDeterminacy`#sym.zws`Factor()`], [bestätigt (28.10.2026); Sensitivität: ja],
      annahme("A29"), [$K_6$ Überführung], [`042B`: 1–4 → Verkehr (5); 5–8 (Gewässer und Kombinationen) und 9 Relief for waterway (4~082) → Wasser (8.7); 0 Other (3~867) → Überquert anderes (5); leer (26) → 8.7 (A05).], [ASTRA-Bericht S. 45, Tab. 3.25 (Hochwasser dominiert); Coding Guide S. 24], [bestätigt (28.10.2026)],
      annahme("A30"), [$K_7$ Spannweite], [Für #gls("nbi"): grösste Spannweite `048`, bei 0 die Gesamtlänge `049`, sonst 25 m. Eine Spannweite von 0 (430 Brücken) gilt wie im ASTRA-Bericht als fehlend (im ASTRA-Datensatz kommen keine Nullwerte vor).], [ASTRA-Bericht S. 46; Code: `KUBA.py`, Abschnitt $K_7$], [bestätigt (28.10.2026)],
      annahme("A31"), [$K_6$ Überführung], [Hat eine ASTRA-Brücke im Blatt «Alle Bauwerke mit Zusatzinfo» mehrere «Überquert»-Einträge (35 Brücken), ist das Gewässer massgebend: Ist einer der Einträge Fluss, Gewässer oder Kanal, gilt 8.7, sonst der erste Eintrag (24 Brücken weichen vom Referenzprogramm ab: 22 Strasse/Bahn mit 5, 2 «Überquert Natur» mit 1). Gleiche Regel wie A29.], [Betreuer (Sitzung 28.10.2026); ASTRA-Bericht S. 45 (Hochwasser dominiert); Code: `KUBA.py` `__load_bridge()`; Tests: `tests/test_astra.py`, `tests/test_factors.py`], [bestätigt (28.10.2026); Sensitivität: ja (Reihenfolge wie Referenzprogramm)],
      annahme("A32"), [$K_8$ Brückentyp], [Tee Beam (`043B` = 04, 35~027 Brücken) bildet die eigene Gruppe Plattenbalken mit $K_8 = 0.5$ (Tab. 3.27). Da ein T-Träger wie ein Balken trägt, gilt $K_3$ (A28): 8~109 durchlaufende Tee Beams erhalten 0.014. Variante: ohne $K_3$.], [Betreuer (Faktor 0.5, Sitzung 28.10.2026; eigene Gruppe mit $K_3$ per Mail bestätigt, 29.10.2026); Taricska @taricskaCivilEngineeringGraduate[Abb. 3-12]], [bestätigt (29.10.2026); Sensitivität: ja (ohne $K_3$)],
      annahme("A33"), [$K_9$ Baustoff], [NBI-Stahlbrücken mit Trägern (`043A` = 3/4, `043B` = 02, 140~450 Brücken) werden als Stahl (5.67) gerechnet, auch wenn ein Teil vermutlich als Verbundträger wirkt; das #gls("nbi") hat keine Kategorie für Verbund.], [Betreuer (Sitzung 28.10.2026)], [bestätigt (28.10.2026)],
      annahme("A34"), [Umfang], [Stützbauwerke werden weder berechnet noch einbezogen; verwendet werden nur die Brücken aus der Datenbank #gls("kuba"). Das Referenzprogramm rechnet Stützbauwerke separat (`SupportStructure*`).], [Betreuer (Sitzung 28.10.2026)], [bestätigt (28.10.2026)],
      annahme("A35"), [$K_1$ menschliche Fehler], [Referenzrechnung: Fehlen Normjahr und Baujahr (17 ASTRA-Brücken, davon 2 ohne Koordinaten), erhält die Brücke im Referenzprogramm $K_1 = 0.5$ statt 9 gemäss A02 (NaN statt `None`). Die Referenzrechnung rechnet wie das Referenzprogramm, die neue Pipeline nach A02 mit 9.], [Entscheid Student; Code: `BridgeRisks.getHumanErrorFactor()`, `KUBA.__load_bridge()` (Abschnitt $K_1$)], [entschieden (29.10.2026)],
      annahme("A36"), [Durchlässe], [Nur in der Variante mit Durchlässen (`mit_durchlaessen`, A12): Die 147~782 Durchlässe (`043B` = 19) erhalten den Brückentyp Unbekannt ($K_8 = 0.4$, A07); $K_3$ gilt nicht (kein Balken), alle übrigen Faktoren wie bei den anderen Brücken.], [Entscheid Student; Zuordnung: `mappings/brueckentyp_nbi.csv`], [entschieden (08.11.2026); Sensitivität: Variante],
      annahme("A37"), [$K_3$ statische Bestimmtheit], [Variante `einfeld_bis_22m`: NBI-Balken ohne Angabe zur Durchlaufwirkung (`043A` = 7, 8, 9, 0) gelten bei einer Spannweite unter 22 m als Einfeldträger, ab 22 m als Durchlaufträger (115 Brücken ändern). Variante 30 m nicht gerechnet.], [Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Abschn. 3.2, 4.2]; Entscheid Student], [entschieden (08.11.2026); Sensitivität: Variante],
      annahme("A38"), [$K_8$ Brückentyp], [Varianten `unbekannt_als_balken`, `_plattenbalken`, `_platte`: unbekannte Brückentypen (64 NBI-Brücken, ASTRA keine) erhalten statt 0.4 die Gruppe Balken (1), Plattenbalken (0.5) bzw. Platte (0.5). Bei Balken und Plattenbalken gilt $K_3$ nach `043A` (A28).], [Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Abschn. 4.2, Var. 2–4]; Entscheid Student], [entschieden (08.11.2026); Sensitivität: Variante],
      annahme("A39"), [$K_1$ menschliche Fehler], [Varianten `k1_grenzen_minus5` und `k1_grenzen_plus5`: Für das #gls("nbi") werden alle Klassengrenzen von $K_1$ um 5 Jahre früher bzw. später gelegt. Reine Sensitivität für A21; das Alter ($H_2$) bleibt beim echten Baujahr.], [Entscheid Student], [entschieden (08.11.2026); Sensitivität: Variante],
      annahme("A40"), [Sensitivität], [Ungünstige Kombination: Zustand nur Überbau (A19), $K_1$-Grenzen −5 Jahre (A39), $K_8$ nach Taricska (A26), ASTRA-$K_1$ nur Baujahr (A21) und Stahl 3.67 (A25) gleichzeitig; zusätzlich ohne die einseitige Variante nach Taricska.], [Kritische Durchsicht der Sensitivitätsanalyse; Entscheid Student], [entschieden (09.11.2026); Sensitivität: Kombination],
      annahme("A41"), [$P_"f" dot K_4$ Alter ($H_2$)], [Zweite Stufe von $H_2$ (2.112·10#super[−6]) bis Alter 2 Jahre wie im Referenzprogramm, nicht bis 3 Jahre wie in Tab. 3.24 des ASTRA-Berichts (ursprünglich 2.5 Jahre, auf 3 gerundet). Betroffen sind nur Brücken mit Alter genau 3 Jahre.], [ASTRA-Bericht S. 44–45, Tab. 3.24; Code: `BridgeRisks.`#sym.zws`__getCondition`#sym.zws`FactorH2()`; Klassengrenzen: `mappings/klassengrenzen.csv`], [entschieden (26.11.2026)],
      annahme("A42"), [Sensitivität], [Variante ohne Strafwerte (`ohne_strafwerte`): Unbekannte Überführung ($K_6$), unbekannter Baustoff ($K_9$) und unbekannte Zustandsklasse ($H_1$) erhalten die häufigste bekannte Klasse desselben Datensatzes (ASTRA: Verkehr, Beton, Klasse 2; #gls("nbi"): Gewässer, Klasse 2). Zusätzlich Zerlegung nach Einzelangabe.], [Frage des Betreuers (E-Mail Dezember 2026); Entscheid Student], [entschieden (04.12.2026), vom Betreuer bestätigt (Mail 05.12.2026); Sensitivität: Variante],
      annahme("A43"), [Datensatz NBI], [Bauwerke mit `BRIDGE_LEN_IND_112` = `N` (Mindestlänge 6.1 m nach #gls("nbis") nicht erfüllt) oder ohne Angabe bleiben im Datensatz wie alle übrigen Datensätze mit Record Type 1: im Basisfall 71 mit `N` und 28 ohne Angabe (mit Durchlässen 163 und 28).], [Coding Guide S. 73; im #gls("nbi") als Brücken geführt; das Feld wird für $P_"c"$ nicht benötigt], [entschieden (06.12.2026)],
      annahme("A44"), [Sensitivität (Zusatzrechnung)], [Obere Grenze zu A33: Alle NBI-Stahlträgerbrücken (`043A` = 3/4, `043B` = 02, 140~450 Brücken) gelten als Verbund ($K_9 = 1$) statt als Stahl (5.67); nicht Teil der Varianten-Abbildungen und der Kombinationen (A40).], [Taricska S. 35, 37–38; ASTRA-Bericht Tab. 3.28; @sec:verbund-diskussion], [entschieden (07.12.2026)],
    )
  },
  caption: [Annahmen der Berechnung für ASTRA und #gls("nbi") (`annahmen.md`)],
) <tab:anhang-annahmen>

== Code und Reproduktion <sec:code-reproduktion>

// Aus Kap. 4 verschoben (2026-12-06 und 2026-12-07), Text weitgehend unverändert.
// Zahlen: Ausgabe von python -m src.prepare_nbi und prepare_astra, notebooks/nbi_rohdaten_sichtung.py;
// results/laufzeit/laufzeit.csv und laufzeit_meta.json (gemessen 2026-10-29); Tests: python -m pytest tests (2026-12-08);
// Referenz: results/kuba_referenz/astra_kuba_referenz_meta.json und Prüfung der Referenz (ki-log.md, 2026-10-29).

Dieser Abschnitt beschreibt die Skripte, die gespeicherten Dateien, die Rechenzeit, die Referenzrechnung mit dem Referenzprogramm und die automatischen Tests.
Der fachliche Ablauf ist in @sec:methodik[Kapitel] beschrieben.
Der Code liegt im Ordner `src/`; alle Skripte werden als Python-Module aus dem Projektordner gestartet.

=== Datenaufbereitung <sec:aufbereitung-technik>

Die fachlichen Schritte der Aufbereitung sind in @sec:aufbereitung beschrieben.
Hier folgen die technischen Einzelheiten.

*Einlesen des NBI.*
Alle Felder werden zunächst als Text eingelesen, damit führende Nullen erhalten bleiben, etwa im State Code `01` für Alabama oder im Brückentyp `02`.
Eine einzige Zeile der Rohdatei, die zur Brücke `000000000021795` in Pennsylvania gehört, weist 124 statt 123 Felder auf.
Ursache ist ein Komma ohne Anführungszeichen im Freitextfeld `OTHR_STATE_STRUC_NO_099` (Inhalt `1sDPG,2sDIB`).
Dieses Komma wird als Trennzeichen gelesen und verschiebt alle folgenden Felder um eine Stelle.
Die Zeile wird beim Einlesen repariert, indem die beiden Teile des Felds wieder zusammengefügt werden; die Brücke bleibt damit im Datensatz (A15).
Tritt eine weitere fehlerhafte Zeile auf, bricht das Einlesen mit einer Fehlermeldung ab, damit neue Fehler in späteren Versionen der Rohdatei nicht unbemerkt bleiben.

*Bereinigung des NBI.*
Von den 123 Spalten werden die 23 Spalten in @tab:nbi-spalten behalten.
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
Die Koordinaten `LAT_016` und `LONG_017` sind im #gls("nbi") als Grad, Minuten und Sekunden ohne Trennzeichen erfasst @federalhighwayadministrationRecordingCodingGuide1995 und bleiben ohne Umrechnung in Dezimalgrad als Text gespeichert.

*Aufbereitung der ASTRA-Daten.*
Die Excel-Datei wird ebenfalls vollständig als Text eingelesen.
Da die Spaltennamen geschützte Leerzeichen enthalten, erhalten die 15 benötigten Spalten einfache Namen, etwa `baujahr` statt «Baujahr» oder `groesste_spannweite_m` statt «Grösste Spannweite [m]».
Geschützte Leerzeichen in den Werten werden durch normale Leerzeichen ersetzt.
Das Referenzprogramm überspringt Brücken ohne Koordinaten, weil sich für sie kein Punkt auf der Karte setzen lässt; in dieser Arbeit bleiben sie im Datensatz (A11).
Bei Brücken mit mehreren «Überquert»-Einträgen bleiben alle Einträge gespeichert, damit die ursprüngliche Reihenfolge des Referenzprogramms als Variante gerechnet werden kann (A31).

*Skripte und Dateien.*
Die Aufbereitung des #gls("nbi") ist in drei Python-Skripte aufgeteilt, die nacheinander ausgeführt werden (@tab:nbi-skripte).
Gestartet wird sie mit dem Befehl `python -m src.prepare_nbi` im Projektordner.

#figure(
  table(
    columns: (auto, auto, 1fr),
    table.header([Skript], [Schritt], [Aufgabe]),
    [`src/nbi_load.py`], [Einlesen], [Rohdatei vollständig als Text einlesen und die fehlerhafte Zeile reparieren],
    [`src/nbi_clean.py`], [Bereinigen], [Brücken filtern, benötigte Spalten auswählen, Datentypen setzen, Durchlässe ausschliessen],
    [`src/prepare_nbi.py`], [Speichern], [Beide Schritte ausführen und das Ergebnis als Parquet-Dateien speichern],
  ),
  caption: [Skripte der NBI-Datenaufbereitung],
) <tab:nbi-skripte>

Die ASTRA-Daten werden nach demselben Muster aufbereitet: einlesen (`src/astra_load.py`), bereinigen (`src/astra_clean.py`) und als Parquet speichern (`src/prepare_astra.py`).
Gestartet wird sie mit dem Befehl `python -m src.prepare_astra`.

Das Ergebnis wird im Format Parquet gespeichert, das Datentypen erhält und schnell geladen werden kann.
@tab:nbi-parquet vergleicht die beiden NBI-Dateien mit der Rohdatei.

#figure(
  table(
    columns: (1fr, auto, auto, auto),
    table.header([Datei], [Brücken], [Grösse], [Ladezeit]),
    [Rohdatei `2024AllRecordsDelimitedAllStates.txt`], [–], [289 MB], [24 s],
    [`nbi_2024_alle.parquet` (mit Durchlässen)], [623~904], [16.9 MB], [< 0.2 s],
    [`nbi_2024.parquet` (Basisfall)], [476~122], [13.0 MB], [< 0.2 s],
  ),
  caption: [Gespeicherte Dateien in `data/processed/` im Vergleich zur Rohdatei],
) <tab:nbi-parquet>

Die Ladezeit sinkt damit um mehr als das Hundertfache.
Spätere Schritte laden zudem nur die Spalten, die sie benötigen.

Die gespeicherte ASTRA-Datei ist 0.39 MB gross, die Excel-Datei 4.5 MB.

=== Berechnung

@tab:pipeline zeigt die Schritte der Berechnung und die zugehörigen Dateien.
Gestartet wird die Berechnung mit `python -m src.berechnung`, für alle Varianten mit dem Zusatz `--alle-varianten`.

#figure(
  table(
    columns: (auto, auto, 1fr),
    table.header([Schritt], [Datei], [Aufgabe]),
    [Aufbereitung], [`src/prepare_nbi.py`, `src/prepare_astra.py`], [Rohdaten einlesen, bereinigen und als Parquet speichern (@sec:aufbereitung)],
    [Zuordnung (map)], [`src/mapping.py`], [Codes beider Datensätze in eine gemeinsame Tabelle mit Gruppen des Referenzprogramms, Jahren, Zustandsklasse und Spannweite überführen],
    [Faktoren (factors)], [`src/factors.py`], [eine Funktion pro Faktor mit Klassengrenzen, Gruppenwerten und Ersatzwerten],
    [Berechnung (compute_pc)], [`src/compute_pc.py`], [Alter, alle Faktoren und $P_"c"$ für jede Brücke berechnen],
    [Speichern (export)], [`src/berechnung.py`], [Ergebnisse pro Datensatz und Variante als Parquet speichern, zusammen mit dem Rechenjahr],
  ),
  caption: [Schritte der Berechnung und zugehörige Dateien],
) <tab:pipeline>

Das Ergebnis ist pro Datensatz und Variante eine Parquet-Datei in `results/pc/` mit einer Zeile pro Brücke, allen Eingangswerten, allen Faktoren und $P_"c"$.
Eine zusätzliche Datei hält das Rechenjahr und die Mediane fest (A01).
Abbildungen und weitere Auswertungen entstehen in eigenen Skripten, die diese Ergebnisse lesen; die Berechnung selbst enthält keine Karten oder Grafiken.

*Berechnung ganzer Spalten.*
Das Referenzprogramm ruft die Faktorfunktionen für jede Brücke einzeln auf.
Die neue Berechnung wendet jede Regel dagegen auf eine ganze Spalte gleichzeitig an, ähnlich wie eine Formel in einer Tabellenkalkulation, die für alle Zeilen auf einmal gilt.
Ein Faktor mit Klassengrenzen, etwa $K_1$, wird für alle Brücken mit einem einzigen Vergleich gegen die Liste der Grenzen bestimmt.
Ein Faktor nach Gruppen, etwa $K_9$, wird aus einer Nachschlagetabelle Gruppe → Wert gelesen.
Jede Faktorfunktion erhält eine Spalte, gibt eine Spalte zurück und lässt sich daher einzeln prüfen.

*Faktorwerte und Varianten.*
Die Faktorwerte stehen in `mappings/faktoren.csv` und die Klassengrenzen von $K_1$, $H_1$, $H_2$ und $H_3$ in `mappings/klassengrenzen.csv`, jeweils mit Quellenangabe.
Die Varianten der Sensitivitätsanalyse sind in `src/varianten.py` als Schalter festgelegt.
Für die Variante mit Stahl 3.67 (A25) zeigen die Stahlbrücken zum Beispiel auf eine eigene Gruppe «Stahl (ASTRA-Bericht)», deren Wert in `faktoren.csv` steht.
Einzig die Variante mit Durchlässen lädt einen anderen Datenbestand (A36).
Automatische Tests prüfen, dass die Varianten nur die Faktoren verändern, die sie betreffen sollen.

=== Rechenzeit

@tab:laufzeit zeigt die gemessene Rechenzeit.
Gemessen wurde mit dem Skript `src/laufzeit.py` als Median aus fünf Wiederholungen auf einem Windows-Rechner mit acht logischen Prozessorkernen.

#figure(
  table(
    columns: (1fr, auto, auto),
    align: (left, right, right),
    table.header([Schritt], [Brücken], [Rechenzeit]),
    [NBI-Rohdaten einlesen (einmalig)], [739~897], [24 s],
    [ASTRA-Excel-Datei einlesen (einmalig)], [4~336], [1.8 s],
    [ASTRA: Zuordnung, Faktoren und $P_"c"$], [4~336], [0.07 s],
    [NBI: Zuordnung, Faktoren und $P_"c"$], [476~122], [0.9 s],
    [Basisfall und die vier damals umgesetzten Varianten für beide Datensätze, mit Speichern und Vergleich mit dem Referenzprogramm], [480~458], [7.6 s],
  ),
  caption: [Rechenzeit der Berechnung, Median aus fünf Wiederholungen; Messung vom 29.10.2026 mit den damals umgesetzten Varianten Stahl 3.67, $K_8$ nach Taricska, $K_6$-Reihenfolge und Tee Beam ohne $K_3$ (`results/laufzeit/laufzeit.csv`)],
) <tab:laufzeit>

Die Berechnung aller Faktoren und der Einsturzwahrscheinlichkeit dauert damit rund 2 µs pro NBI-Brücke.
Am längsten dauert das einmalige Einlesen der Textdatei des #gls("nbi").
Die Rechenzeit des Referenzprogramms wurde nicht gemessen, weil das Referenzergebnis dabei hätte neu erzeugt werden müssen; ein direkter Vergleich ist deshalb nicht möglich.

=== Umgebung des Referenzprogramms <sec:kuba-umgebung>

Das Referenzprogramm ist als Jupyter-Notebook für die Anzeige geschrieben und rechnet jede Brücke einzeln.
Die Ergebnisse erscheinen direkt auf einer Karte, in einer Tabelle und in Grafiken, werden aber nicht gespeichert.
Für die Referenz (@sec:kuba-referenz) wird das Referenzprogramm deshalb mit einem eigenen Steuerskript in einer separaten Python-Umgebung ausgeführt.
Stützbauwerke werden dabei nicht gerechnet (A34), und Schadenskosten sowie Verkehrsdaten werden nicht gespeichert.
Gespeichert werden sowohl das Originalergebnis mit $K_13$ als auch das Produkt aller übrigen Faktoren ohne $K_13$, zusammen mit dem Rechenjahr (A01, A10).
Die Referenzrechnung besteht aus den Dateien in @tab:kuba-referenz-dateien.
Zuerst legt `python kuba/setup_kuba_referenz.py` die Kopie des Referenzprogramms an und wendet den Patch an.
Danach wird `kuba/run_kuba_referenz.py` mit dem Python der separaten Umgebung ausgeführt, im selben Kalenderjahr wie die Vergleichsrechnung (A01).

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Datei], [Aufgabe]),
    [`kuba/setup_kuba_referenz.py`], [Kopie des Referenzprogramms und der Daten im Ordner `kuba_referenz/` anlegen; das Original bleibt unverändert],
    [`kuba/a31_gewaesser_massgebend.patch`], [einzige Änderung am Referenzprogramm: Gewässer massgebend bei $K_6$ (A31)],
    [`kuba/run_kuba_referenz.py`], [Referenzprogramm ohne Karten und Grafiken ausführen und alle Faktoren pro Brücke speichern],
    [`kuba/requirements-kuba.txt`], [Python-Pakete der separaten Umgebung für das Referenzprogramm],
  ),
  caption: [Dateien der Referenzrechnung],
) <tab:kuba-referenz-dateien>

Das Referenzprogramm läuft in einer eigenen Python-Umgebung, getrennt von der Umgebung dieser Arbeit.
Die Pakete für Karten, interaktive Tabellen und Grafiken werden nicht installiert; das Steuerskript ersetzt diese Teile durch leere Platzhalter.
Der Platzhalter der Brückentabelle zeichnet dabei alle Werte auf, die das Referenzprogramm für jede Brücke berechnet.

Die einzige Änderung am Referenzprogramm ist der Patch für die Regel A31:

```diff
diff --git a/KUBA.py b/KUBA.py
index f9d9ccf..40ae705 100644
--- a/KUBA.py
+++ b/KUBA.py
@@ -693,7 +693,17 @@ class KUBA:
         if building.empty:
             functionText = None
         else:
-            functionText = building[Labels.FUNCTION_LABEL].iat[0]
+            # Patch A31 (Projektarbeit, Sitzung 28.10.2026): if a bridge has
+            # several "Überquert" entries, a water crossing is decisive,
+            # because floods dominate bridge collapses. Otherwise the first
+            # entry is used as before.
+            functions = building[Labels.FUNCTION_LABEL]
+            water = functions[functions.str.replace(u'\xa0', u' ').isin(
+                ['Überquert Fluss', 'Überquert Gewässer', 'Überquert Kanal'])]
+            if water.empty:
+                functionText = functions.iat[0]
+            else:
+                functionText = water.iat[0]
         overpassFactor = BridgeRisks.getOverpassFactor(functionText)
         if functionText is None:
             functionText = _('unknown')
```

Bei der Ausführung zeigten sich zwei technische Unterschiede zur ursprünglichen Umgebung des Referenzprogramms:

- Das Referenzprogramm speichert die Erdbebenzone jeder Brücke in einer Zwischendatei, deren Schlüssel die Koordinaten als Text sind.
  Mit einer neueren Version der Koordinatenumrechnung unterscheiden sich die letzten Nachkommastellen, sodass die Schlüssel nicht mehr passen.
  Das Referenzprogramm bestimmt die Zonen deshalb mit seinem eigenen Code neu; für alle 4~212 Koordinaten der ursprünglichen Zwischendatei ergibt sich dieselbe Zone.
- Das Referenzprogramm soll Brücken ohne Koordinaten überspringen.
  In der aktuellen Version der Geometriebibliothek gilt ein Punkt ohne Koordinaten aber nicht mehr als leer, deshalb rechnet das Referenzprogramm hier alle 4~336 Brücken.
  In der ursprünglichen Umgebung wurden die 8 Brücken ohne Koordinaten übersprungen.
  Da sie in dieser Arbeit ohnehin berücksichtigt werden (A11), ist das Referenzergebnis für alle Brücken vorhanden.

Die Referenz selbst wurde auf drei Punkte geprüft:

- Alle 4~336 Brücken sind berechnet.
- Die massgebende Funktion für $K_6$ stimmt für alle Brücken mit der eigenen Aufbereitung der ASTRA-Daten überein.
- Das Produkt der Faktoren ohne $K_13$, multipliziert mit $K_13$, ergibt exakt die Einsturzwahrscheinlichkeit des Referenzprogramms.

Beim Vergleich mit der neuen Berechnung (@sec:regressionstest) wird die Liste der Abweichungen bei jeder Berechnung des Basisfalls neu geschrieben (`results/regression/astra_abweichungen.csv`).

=== Automatische Tests <sec:tests>

Die Berechnung wird mit automatischen Tests im Ordner `tests/` geprüft, die mit dem Befehl `python -m pytest tests` ausgeführt werden.
Die 107 Tests in 13 Dateien prüfen die Aufbereitung, die Zuordnungstabellen, die Faktorfunktionen mit Beispielwerten an den Klassengrenzen, die Varianten, den Vergleich mit dem Referenzprogramm und die Auswertungen.
Beim letzten Lauf am 8.12.2026 waren alle Tests bestanden.

@tab:nbi-tests listet die Tests der NBI-Datenaufbereitung und was sie sicherstellen; alle 19 Tests sind bestanden.

#figure(
  table(
    columns: (auto, 1fr),
    table.header([Testdatei], [Geprüft wird]),
    [`test_nbi_load.py`], [
      Alle 739~897 Zeilen und 123 Spalten werden gelesen.\
      Alle Werte sind Text, kein Feld fehlt, führende Nullen bleiben erhalten.\
      Genau eine Zeile wird repariert und hat danach 123 Felder.\
      Die reparierte Zeile stimmt Feld für Feld mit der Rohzeile überein (A15).
    ],
    [`test_nbi_clean.py`], [
      Es bleiben nur die 623~904 Brücken mit Record Type 1.\
      Alle Spalten, auf die sich Annahmen und Sitzungsnotizen beziehen, sind vorhanden.\
      Jede Spalte hat den vorgesehenen Datentyp.\
      Ein Wert fehlt nach der Umwandlung nur dort, wo das Rohfeld leer war.\
      Alle 54 State Codes einschliesslich der Territorien sind enthalten (A13).\
      Zustandsnoten enthalten nur 0–9 und N.\
      Die reparierte Brücke ist enthalten.\
      Die zwei Paare mit gleicher Brückennummer sind bekannt (A24).\
      Nach dem Ausschluss der Durchlässe bleiben 476~122 Brücken (A12).
    ],
    [`test_nbi_parquet.py`], [
      Speichern und Laden verändert weder Werte noch Datentypen.\
      Die Dateien in `data/processed/` entsprechen dem aktuellen Stand der Skripte.\
      Einzelne Spalten lassen sich gezielt laden.
    ],
  ),
  caption: [Automatische Tests der NBI-Datenaufbereitung],
) <tab:nbi-tests>

Die Kontrollwerte der Tests, etwa die Zahl der Zeilen und Durchlässe, wurden vorab unabhängig mit einem eigenen Auszählskript ermittelt (`notebooks/nbi_rohdaten_sichtung.py`).

Die Aufbereitung der ASTRA-Daten wird mit `tests/test_astra.py` geprüft.
Die Tests stellen sicher, dass alle 4~336 Brücken erhalten bleiben, beim Umwandeln kein Wert verloren geht, die Zahlen mit einem direkten Einlesen der Excel-Datei übereinstimmen und die Funktion nur bei den 24 Brücken mit Gewässer vom Vorgehen des Referenzprogramms abweicht.

Der Vergleich mit dem Referenzergebnis des Referenzprogramms (@sec:regressionstest) ist ebenfalls Teil der Tests.
Dass der Vergleich eine Abweichung auch tatsächlich erkennt, wurde mit einem absichtlich verfälschten Wert geprüft.

== KI-Log <sec:ki-log>

Alle Einsätze von KI-Werkzeugen sind in der Datei `ki-log.md` protokolliert, die zusammen mit dem Code im Repository der Arbeit liegt (#link("https://github.com/josija-nydegger/projektarbeit-2")[github.com/josija-nydegger/projektarbeit-2]).
Jeder der rund 100 Einträge nennt Datum, Werkzeug, Zweck, die übernommenen oder veränderten Inhalte und die Art der Prüfung.
Wegen seines Umfangs ist das Protokoll nicht im Bericht abgedruckt; eine Zusammenfassung steht im KI-Hilfsmittelverzeichnis (@sec:ki-hilfsmittel).

== Zusätzliche Auswertungen

=== Stabilität der Rangliste in der Sensitivitätsanalyse

// KI-Entwurf (Claude Code), vom Studenten zu überarbeiten. Zahlen: results/sensitivitaet/rangliste_stabilitaet.csv.

Wie bei Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 wird für jede Brücke der höchste Rang über alle Varianten und die Spannweite ihrer Ränge bestimmt (@fig:rangliste-stabilitaet).
Berücksichtigt sind die Varianten, die je eine Annahme ändern, ohne die Variante mit Durchlässen, weil sie andere Brücken umfasst, und ohne die Kombinationen.
Brücken mit gleicher Einsturzwahrscheinlichkeit erhalten ihren mittleren Rang.

#figure(
  image("../bilder/sensitivitaet/rangliste_stabilitaet.svg", width: 100%),
  caption: [Höchster Rang jeder Brücke über alle Varianten und Spannweite ihrer Ränge; Rang 1 ist die höchste Einsturzwahrscheinlichkeit, analog @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Bild 5]],
) <fig:rangliste-stabilitaet>

Die Brücken mit den höchsten Einsturzwahrscheinlichkeiten behalten ihren Rang am besten.
Bei den 20 % der Brücken mit den höchsten Werten im Basisfall beträgt die Spannweite der Ränge im Median 2.0 % der Brückenanzahl im #gls("nbi") und 4.9 % bei ASTRA.
Im mittleren Fünftel sind es 8.8 % bzw. 14.4 %.
Für ASTRA ändern nur vier Varianten die Rangliste.
Die Streuung stammt dort vor allem aus der Variante ohne Strafwerte, die 3~567 der 4~336 Schweizer Brücken betrifft (@sec:sens-strafwerte).
Darin unterscheidet sich die Auswertung von jener bei Proske und Sarokhan, die die Eingangsgrössen zehnmal zufällig variierten (@proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 155]; D. Proske, persönliche Mitteilung, 08.12.2026).
Hier besteht die Rangliste dagegen aus wenigen Varianten, die jeweils eine Annahme für ganze Gruppen von Brücken ändern.
Die diagonalen Bänder in der Darstellung des #gls("nbi") entstehen vermutlich dadurch, dass solche Gruppen von Brücken mit gleicher Einsturzwahrscheinlichkeit gemeinsam den Rang wechseln.

Anders als bei Proske und Sarokhan, bei denen auch die sehr niedrigen Platzierungen stabil bleiben @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 155], schwankt im #gls("nbi") auch das unterste Fünftel deutlich.
Die Spannweite der Ränge beträgt dort im Median 9.5 % der Brückenanzahl und damit etwas mehr als im mittleren Fünftel (8.8 %).
Ursache ist vor allem die Variante mit den Brückentypen nach Taricska (A26), in der die 75~511 Kastenbalkenbrücken (16 % des #gls("nbi")) mit $K_8 = 0.04$ statt 1 eingehen.
Diese Brücken stammen aus allen Fünfteln und fallen in dieser Variante ans Ende der Rangliste, sodass die übrigen Brücken des untersten Fünftels entsprechend weit nach oben rücken.
Bei ASTRA liegt der Median im untersten Fünftel mit 9.4 % ebenfalls über jenem des vierten Fünftels (6.8 %); hier verschiebt vor allem die Variante mit $K_1$ allein aus dem Baujahr (A21) die Brücken zwischen den Klassen.
Auch diese Abweichung vom Paper geht damit auf Varianten zurück, die ganze Gruppen von Brücken gleichzeitig verschieben.
Für die Praxis ist sie von geringer Bedeutung, weil vor allem die hohen Ränge interessieren @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 155–156].

=== Einsturzwahrscheinlichkeit nach Bundesstaat <sec:bundesstaaten>

// KI-Entwurf (Claude Code), vom Studenten zu überarbeiten. Zahlen: results/auswertung_bundesstaaten/bundesstaaten.csv und kennwerte.json (Rechenjahr 2026), Skript src/auswertung_bundesstaaten.py.

Als erste räumliche Auswertung zeigt @fig:karte-bundesstaaten den Median der Einsturzwahrscheinlichkeit im Basisfall für jeden Bundesstaat, bezogen auf den Median der ASTRA-Brücken ($9.9 dot 10^(-5)$ pro Jahr).
Die Zuordnung erfolgt allein über den Staatscode `STATE_CODE_001`; Koordinaten der einzelnen Brücken werden dafür nicht benötigt.
Dargestellt ist das Verhältnis statt des Absolutwerts, weil die absoluten Einsturzwahrscheinlichkeiten überhöht sind und die Karte wie der übrige Bericht als relativer Vergleich zu lesen ist.
Die Absolutwerte stehen zusammen mit Mittelwert, geometrischem Mittel und Anteil ab $10^(-3)$ für alle Staaten in der Ergebnistabelle `bundesstaaten.csv`.

#figure(
  image("../bilder/auswertung/karte_bundesstaaten.svg", width: 100%),
  caption: [Median der Einsturzwahrscheinlichkeit pro Bundesstaat im Verhältnis zum Median der ASTRA-Brücken (Basisfall, #gls("nbi") 2024); Alaska, Hawaii und Puerto Rico in eigenem Massstab, Guam (2.0) und die Virgin Islands (0.55) nicht dargestellt; Umrisse der Bundesstaaten nach @u.s.censusbureaugeographydivision2024CartographicBoundary2025],
) <fig:karte-bundesstaaten>

Die Mediane der 54 Bundesstaaten und Territorien liegen zwischen dem 0.25-Fachen (Nevada) und dem 15.8-Fachen (District of Columbia, 250 Brücken) des Schweizer Medians.
Für den Gesamtbestand des #gls("nbi") beträgt das Verhältnis 1.47 (@tab:kennwerte-pc).
14 Staaten und Territorien liegen unter dem Median von ASTRA; sie umfassen 38 % der amerikanischen Brücken.
Ebenfalls 14 liegen in der mittleren Klasse von 0.8 bis 1.25 und damit etwa gleichauf mit der Schweiz.
In 19 Staaten ist der Median mindestens viermal so hoch wie bei ASTRA.
Diese Staaten liegen vor allem im Nordosten, etwa Massachusetts, New Jersey und Vermont (je 9.3), Connecticut (8.9), Rhode Island (8.9) und New York (8.4).
Weitere sind Michigan, Nebraska, North Dakota und Montana im Norden sowie Alaska und Hawaii.
Weil die Faktoren nur wenige diskrete Werte annehmen, haben mehrere Staaten genau denselben Median, zum Beispiel die drei Staaten mit dem Verhältnis 9.3.

Die Unterschiede zwischen den Staaten folgen weitgehend den Faktoren, die schon den Unterschied zwischen #gls("nbi") und ASTRA erklären.
Über die Staaten gerechnet beträgt die Rangkorrelation des Medians mit dem medianen Alter der Brücken 0.74, mit dem Anteil der Brücken vor 1973 ($K_1 >= 6$) 0.70 und mit dem Stahlanteil 0.59.
Mit dem Anteil der Durchlaufträger ist sie negativ (−0.36).
So sind die Brücken in Massachusetts im Median 66 Jahre alt, 69 % stammen aus der Zeit vor 1973 und 59 % sind aus Stahl; in Nevada sind es 35 Jahre, 28 % und 20 %.
Die Rangkorrelationen beschreiben nur den Zusammenhang über die Staaten und gewichten jeden Staat gleich, unabhängig von der Anzahl seiner Brücken; sie sind keine eigene Ursachenanalyse.
Eine vertiefte Auswertung, etwa mit angeglichener Alters- und Baustoffverteilung oder nach Klimazone, bleibt dem Ausblick vorbehalten (@sec:ausblick).
