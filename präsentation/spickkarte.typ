// Spickkarte für die Diskussion (16.12.2026), verdichtet aus diskussionsfragen.md.
// Kompilieren aus dem Projektordner:
//   typst compile --font-path typst/fonts präsentation/spickkarte.typ
// Alle Zahlen aus dem Bericht bzw. results/ (Rechenjahr 2026).

#let slate = rgb("#697D91")
#let gelb = rgb("#FAC300")
#let nbi = rgb("#2a78d6")
#let astra = rgb("#eb6834")

#set page(paper: "a4", flipped: true, margin: (x: 0.9cm, y: 0.8cm))
#set text(font: "Lucida Sans", size: 8.1pt, lang: "de", region: "ch")
// Synthesised sub- and superscripts: Lucida Sans has none of its own, and the fallback glyphs are tiny.
#set sub(typographic: false, size: 0.72em, baseline: 0.16em)
#set super(typographic: false, size: 0.72em, baseline: -0.38em)
#set par(leading: 0.42em, spacing: 0.5em)
#set list(indent: 0.2em, body-indent: 0.35em, spacing: 0.32em, marker: text(fill: slate)[›])

// Slide reference as a small yellow tag.
#let folie(n) = box(fill: gelb, inset: (x: 2.5pt, y: 1pt), radius: 2pt, text(size: 6.8pt, weight: "bold")[F#n])

// One question: keyword title, slide tags, core answer (bold) and optional details.
#let frage(titel, kern, folien: (), details) = block(breakable: false, below: 0.62em)[
  #text(fill: slate, weight: "bold")[#titel] #h(1fr) #folien.map(folie).join(h(2pt)) \
  #strong(kern)
  #details
]

#let gruppe(titel) = block(above: 0.7em, below: 0.45em, width: 100%, fill: slate, inset: (x: 4pt, y: 2.5pt), radius: 2pt,
  text(fill: white, weight: "bold", size: 8pt)[#titel])

// Header
#grid(columns: (auto, 1fr), column-gutter: 10pt, align: horizon,
  text(size: 12pt, weight: "bold")[Spickkarte Diskussion],
  text(fill: slate)[Frage wiederholen · Kernaussage zuerst · Grenzen offen nennen («nicht geprüft», «mit den Daten nicht beantwortbar») · Backup: Nummer tippen + Enter],
)
#v(2pt)

// Key numbers
#block(width: 100%, stroke: 0.6pt + slate, radius: 3pt, inset: 5pt)[
  #set text(size: 7.4pt)
  #grid(columns: 6, column-gutter: 8pt, row-gutter: 3pt,
    [*Bestand*], [#text(fill: nbi)[*NBI*] 476 122], [#text(fill: astra)[*ASTRA*] 4 336], [*Median* #text(fill: nbi)[1.46·10#super[−4]] / #text(fill: astra)[9.91·10#super[−5]] → *1.47* (VB 1.29–1.90)], [*Anteil ≥ 10#super[−3]* #text(fill: nbi)[23.3 %] / #text(fill: astra)[11.8 %] → *1.97*], [*Mittelwert* → *3.14*],
    [*Faktorbeitrag*], [K#sub[3] 1.80 · K#sub[9] 1.50], [K#sub[8] 1.10 · K#sub[1] 0.84], [*Sensitivität:* Median 1.02–3.50, Komb. 0.65/0.88], [Anteil immer > 1, *min. 1.46*], [*Absolut* 25–36× zu hoch (CH 30–46×)],
  )
]

#columns(3, gutter: 12pt)[

#gruppe[Die fünf wahrscheinlichsten Fragen]

#frage([US-Brücken gefährlicher?], [Mehr US-Brücken mit hohen Werten – wegen des Bestands, nicht wegen schlechterer gleichartiger Brücken.], folien: (13, 25))[
  - 23.3 % vs. 11.8 % ab 10#super[−3], in allen Varianten
  - gleicher Baustoff: Beton 1.26×, Stahl 1.03×
  - misst Risikomerkmale, *nicht* tatsächliche Sicherheit
]

#frage([Zustand zählt kaum?], [Im Grundwert dominiert der Altersanteil.], folien: (9, 22))[
  - Kl. 3–5: 29.2 % vs. 8.5 %
  - 41–50 J.: 0.3·H#sub[2] ≈ 1.5·10#super[−5], 0.7·H#sub[1] (Kl. 1–4) nur 0.7–7·10#super[−6]
  - erst Kl. 5 gleich gross · Gewichtung laut Betreuer gewollt
]

#frage([K#sub[1] mit Baujahr statt Normjahr?], [Wichtigste Vereinfachung – am ASTRA-Bestand getestet.], folien: (23,))[
  - ASTRA (3 152 mit Normjahr): ⅔ wechseln Klasse, Median nur +15 % → Verhältnis 1.28
  - Grenzen ±5 J.: 1.19–2.38
  - Lastmodell (HS 20) ersetzt Normjahr nicht → AASHTO-Generationen (Ausblick)
]

#frage([Werte 25–36× zu hoch – was taugt's?], [Nur relativ deuten; Baustoff-Verhältnisse stimmen.], folien: (16,))[
  - Stahl/Beton beob. 5.7 ↔ K#sub[9] 5.67, Mediane 6.3
  - Beobachtung = Untergrenze (Meldelücken, kleine Brücken)
  - fehlt: K#sub[12], K#sub[2], Korrelationen; Schnittgrössen bis 2× konservativ
  - nächster Schritt: kalibrieren
]

#frage([Durchlaufträger 70× sicherer?], [Richtung begründet (Redundanz), Grösse unsicher.], folien: (21,))[
  - 0.014 = 2 Zehnerpotenzen (Schneider); Ursprung 0.1
  - Hochwasser: Pfeilersetzung → Zwang beim Durchlaufträger
  - mit 0.1 Unterschied kleiner (Durchlaufträger ASTRA 32.6 % vs. NBI 18.9 %) – *nicht gerechnet*
]

#gruppe[Verständnis]

#frage([10#super[−4] pro Jahr?], [1 von 10 000 Brücken pro Jahr (rechnerisch).])[
  - Zehnerpotenz zählt mehr als Ziffer
]

#frage([Warum Median?], [Schiefe Verteilung – wenige hohe Werte ziehen den Mittelwert.])[
  - darum alle drei: 1.47 / 3.14 / 1.97
]

#frage([Woher die Faktoren?], [Einsturzstatistiken + Literatur, ASTRA-Bericht (unveröff.).], folien: (21,))[]

#frage([Rechenzeit?], [≈ 1 s für alle US-Brücken (vektorisiert).])[
  - Aufwand lag in der Zuordnung NBI → KUBA
]

#colbreak()

#gruppe[Methode]

#frage([0.7 Zustand / 0.3 Alter?], [Festlegung der Methode, laut Betreuer gewollt.], folien: (22,))[
  - Zustandsklasse enthält mehr Einflüsse als Alter
  - vereinfachend, Zusammenhänge sehr komplex
]

#frage([Faktoren abhängig?], [Ja – wichtigste Grenze; verstärken sich im Produkt.], folien: (26,))[
  - alt ↔ Stahl/Holz ↔ statisch bestimmt ↔ alte Norm
  - überschätzt: Beton 16×, Stahl 34×, Holz/Mw. 48×
  - → Mittelwert-Unterschied wohl zu gross
  - Proske & Sarokhan: selbst als Schwäche genannt
]

#frage([K#sub[11], K#sub[13] = 1?], [K#sub[11] in K#sub[1] enthalten (A09); K#sub[13] für beide weggelassen (A10).])[
  - K#sub[13] mit NBI-Koordinaten möglich (Ausblick)
]

#frage([Umbaujahr?], [Nur Baujahr, wie Referenzprogramm (A16).])[]

#frage([Risiko / Kosten?], [Bewusst nur P#sub[c] – Folgen wären Ausblick.])[]

#frage([Code geprüft?], [Regressionstest gegen KUBA-Referenz, alle 4 336.])[
  - 17 Abweichungen: kein Norm-/Baujahr → Regel K#sub[1] = 9 statt 0.5 (A35)
  - NBI: Zuordnungen und Zählungen mit Tests
]

#gruppe[Daten und Angleichung]

#frage([Zustandsumrechnung?], [Tabelle Betreuer (A18): 9/8→1, 7/6→2, 5→3, 4/3→4, 2/1→5.], folien: (22,))[
  - nur Überbaunote: 1.47 → 1.44
  - Parameter/Wichtung je Land evtl. verschieden – nicht geprüft
]

#frage([Bestände vergleichbar?], [Eingeschränkt: 1 Betreiber (Nationalstrassen) vs. alle öffentlichen Brücken.])[
  - Richtung offen: Nationalstrassen meist besser · NBI ohne < 6.1 m (362 ASTRA)
  - kleiner CH-Bestand → breiter VB
]

#frage([Durchlässe?], [ASTRA hat keinen Typ Durchlass (A12).])[
  - mit 147 782 Durchlässen: Median 1.76, Anteil 1.58
]

#frage([Fehlende Angaben ASTRA?], [Strafwert = ungünstigster Wert, trifft fast nur ASTRA.], folien: (29, 24))[
  - fehlt: Überführung 79 %, Baustoff 10.6 %, Zustand 4.6 %
  - ohne Strafwerte: ASTRA-Median 0.42× → Verhältnis *3.50*
  - Basisfall vorsichtig; teils Vergleich der Datenqualität
]

#colbreak()

#gruppe[Daten (Fortsetzung)]

#frage([Verbundbrücken als Stahl?], [NBI kennt kein Verbund (A33); K#sub[9] aus denselben NBI-Daten → konsistent.])[
  - 140 450 Stahlträgerbrücken
  - obere Grenze alle Verbund: Median 0.95, Anteil weiter 1.51
]

#frage([Stahl 5.67 statt 3.67?], [3.67 wegen seltener CH-Fachwerke – passt nicht auf USA (A25).])[
  - Variante 3.67: 1.29
]

#gruppe[Ergebnis]

#frage([Wo entsteht der Unterschied?], [Bei alten Brücken ohne Durchlaufwirkung (vor 1973).], folien: (25,))[
  - Median 2.85× · 58.6 % vs. 26.1 % ab 10#super[−3]
  - Durchlaufträger 0.73× · neuere übrige 1.19×
]

#frage([Warum mehrere Gipfel?], [Sprünge von K#sub[3] (≈ 2 Zehnerpot.) und K#sub[1] (≈ 1 Zehnerpot.).], folien: (25,))[
  - 3 Gruppen erklären 65 % (NBI) / 71 % (ASTRA)
]

#frage([Bundesstaaten?], [Folgen denselben Merkmalen – keine Ursachenanalyse.], folien: (14,))[
  - 0.25× (Nevada) bis 15.8× (DC, 250 Brücken)
  - Rangkorr.: Alter 0.74, vor 1973 0.70, Stahl 0.59
  - MA 66 J./59 % Stahl · NV 35 J./20 %
  - Klima u. a. nicht untersucht
]

#frage([I-35W Minneapolis 2007?], [Typische Kombination: Gewässer, Stahl, Fachwerk, hohes K#sub[1].])[
  - Knotenbleche zu dünn = menschlicher Fehler (K#sub[1]), keine Redundanz
  - Wert der Brücke selbst *nicht ausgewertet*
]

#gruppe[Robustheit und Ausblick]

#frage([Schweiz plausibilisiert?], [Proske & Gasparini: ab 1910 ≈ 1.1–1.2·10#super[−5]/J. → 30–46× zu hoch.])[
  - meist ländliche Brücken, kaum Autobahn
]

#frage([Vertrauensbereich?], [Bootstrap 2 000×, nur Statistik – nicht Methode/Annahmen.])[]

#frage([vs. Proske & Sarokhan?], [Dort 2.66 / ≈ 4×, hier 1.47 / 1.97 – gleiches Muster.])[
  - Unterschied in hohen Klassen stabil, Median empfindlich
]

#frage([Was lernen Betreiber?], [Daten angleichen.], folien: (17, 27))[
  - NBI fast lückenlos, ASTRA: Überführung + Baustoff
  - NBI: Feld für Bemessungsnorm fehlt
  - Praxis: Ergänzung zur Zustandsbewertung, Ranking oben stabil #folie(28)
]

#frage([Nächste Schritte?], [Korrelationen + Kalibrierung.])[
  - K#sub[1] nach AASHTO · K#sub[3] = 0.1 · Kolk (113), bruchkrit. (92A)
  - Teilbestände, Deutschland (A14)
]
]
