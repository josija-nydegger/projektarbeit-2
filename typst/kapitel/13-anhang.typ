#import "../vorlage/bfh.typ": gls

= Anhang <sec:anhang>

== Übersicht der Faktoren <sec:faktoruebersicht>

// Quelle: mappings/faktoren.csv, mappings/klassengrenzen.csv, src/mapping.py, src/factors.py, annahmen.md.

@tab:faktoruebersicht fasst für jeden Faktor zusammen, aus welchen Angaben er bei ASTRA und im #gls("nbi") bestimmt wird, welche Klassen und Werte gelten und welcher Wert bei fehlender Angabe verwendet wird.
Die Werte gelten für den Basisfall und für beide Datensätze gleich.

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

== Mapping-Tabellen

// TODO: Vollständige Tabellen aus mappings/: faktoren.csv, zustand_nbi_astra.csv, baustoff_nbi.csv, statik_nbi.csv, ueberfuehrung_nbi.csv, brueckentyp_nbi.csv (mit Variante K_8).

== Annahmen <sec:annahmen>

// TODO: Annahmen aus annahmen.md.

== Code und Reproduktion

// TODO: Beschreibung des Codes und Anleitung zur Reproduktion.
// TODO: KUBA-Referenz: python kuba/setup_kuba_referenz.py, Umgebung aus kuba/requirements-kuba.txt, kuba_referenz/.venv/Scripts/python kuba/run_kuba_referenz.py (im selben Kalenderjahr wie die Vergleichsrechnung, A01); Patch kuba/a31_gewaesser_massgebend.patch wiedergeben.

== KI-Log

// TODO: Aus ki-log.md.

== Zusätzliche Auswertungen

=== Stabilität der Rangliste in der Sensitivitätsanalyse

// KI-Entwurf (Claude Code), vom Studenten zu überarbeiten. Zahlen: results/sensitivitaet/rangliste_stabilitaet.csv.

Wie bei #cite(<proskeVergleichEinsturzwahrscheinlichkeitBruecken2026>, form: "prose") wird für jede Brücke der höchste Rang über alle Varianten und die Spannweite ihrer Ränge bestimmt (@fig:rangliste-stabilitaet).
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
