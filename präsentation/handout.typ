// Handout zum Vortrag vom 16.12.2026 (2 Seiten A4, beidseitig drucken).
// Gestaltung nach der BFH-Vorlage (typst/vorlage/bfh.typ): Lucida Sans, Fusszeile grau-blau,
// Tabellen mit grauem Kopf. Zahlen aus dem Bericht (Kap. 5–7) bzw. results/.
// Kompilieren aus dem Projektordner (Ausgabe in abgabe/; der QR-Code führt auf die Projektseite der Website):
//   typst compile --root . --font-path typst/fonts präsentation/handout.typ abgabe/Handout_Nydegger_2026_Einsturzwahrscheinlichkeit_NBI_ASTRA.pdf

#import "@preview/cades:0.3.1": qr-code
// Link of the QR code (project page on the personal website with report and handout), kept in one place
// together with the QR picture for the closing slide.
#import "qr_abgabe.typ": link-abgabe

// Colours of the BFH template and the presentation.
#let slate = rgb("#697D91")
#let gelb = rgb("#FAC300")
#let tab-kopf = rgb("#A6A6A6")
#let tab-zelle = rgb("#E6E6E6")
#let linie = rgb("#D0D0D0")
#let c-nbi = rgb("#2a78d6")
#let c-astra = rgb("#eb6834")

#set document(title: "Handout – Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken",
  author: "Josija Nydegger")
#set page(paper: "a4", margin: (top: 14mm, bottom: 17mm, left: 18mm, right: 15mm),
  footer-descent: 7mm,
  footer: {
    set text(size: 7.5pt)
    grid(columns: (1fr, auto), column-gutter: 12pt,
      text(fill: slate)[Handout · Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken · Josija Nydegger · 16.12.2026],
      context counter(page).display("1/1", both: true))
  })
#set text(font: "Lucida Sans", size: 8.4pt, lang: "de", region: "ch")
// Synthesised sub- and superscripts: Lucida Sans has none of its own, and the fallback glyphs are tiny.
#set sub(typographic: false, size: 0.72em, baseline: 0.16em)
#set super(typographic: false, size: 0.72em, baseline: -0.38em)
#set par(leading: 0.5em, spacing: 0.75em, justify: false)
#set list(indent: 0pt, body-indent: 0.45em, spacing: 0.45em, marker: text(fill: slate)[–])
#set strong(delta: 300)

// Table style of the BFH template: grey header row, light grey cells.
#set table(stroke: 0.6pt + white, inset: (x: 4pt, y: 3pt),
  fill: (_, y) => if y == 0 { tab-kopf } else { tab-zelle })
#show table.cell.where(y: 0): set text(weight: "bold")

// Section heading: numbered, regular weight like the report headings, thin rule below.
#let abschnitt(nr, titel) = block(above: 1.0em, below: 0.55em, sticky: true, width: 100%,
  stroke: (bottom: 0.8pt + linie), inset: (bottom: 2.5pt),
  text(size: 11pt)[#box(width: 6mm, text(fill: slate, str(nr)))#titel])

#let kasten(inhalt, fill: rgb("#EEF1F4")) = block(width: 100%, fill: fill, inset: 6pt, radius: 2pt, inhalt)
#let P-c = [P#sub[c]]
#let e(x) = [10#super[#x]]

// ---------------------------------------------------------------- Seite 1

#grid(columns: (auto, 1fr), align: (left + bottom, right + bottom),
  image("bilder/bfh_logo.png", height: 13mm),
  text(size: 7.5pt, fill: slate)[
    Berner Fachhochschule · Architektur, Holz und Bau \
    BSc Bauingenieurwesen · Projektarbeit 2 \
    Handout zum Vortrag vom 16. Dezember 2026
  ])
#v(3mm)
#text(size: 15pt)[Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken]
#v(1mm)
#text(fill: slate)[Josija Nydegger · Betreuer: Prof. Dr. Dirk Proske]
#v(1mm)
#line(length: 100%, stroke: 1.5pt + gelb)

#kasten(fill: rgb("#FFF6D6"))[
  #text(weight: "bold")[Auf einen Blick]
  #v(1pt)
  #set list(marker: text(fill: slate, weight: "bold")[›])
  - In den USA haben doppelt so viele Brücken eine hohe Einsturzwahrscheinlichkeit wie bei den Schweizer Nationalstrassen: 23.3 % gegenüber 11.8 % mit #P-c ≥ #e("−3") pro Jahr.
  - Die Ursache ist der Bestand: In den USA gibt es viel mehr alte, statisch bestimmte Stahl- und Holzbrücken. Bei gleichem Baustoff sind die Werte ähnlich.
  - Der Anteil hoher Werte ist in allen geprüften Varianten in den USA höher; der genaue Faktor hängt aber von Annahmen ab. Die Absolutwerte sind rund 30-mal zu hoch und nur relativ zu deuten.
]

#abschnitt(1)[Ausgangslage und Fragestellung]
Brückenbetreiber haben begrenzte Mittel und müssen im Erhaltungsmanagement entscheiden, welche Brücken sie zuerst prüfen, instand setzen oder ersetzen.
Allein die Kunstbauten der Schweizer Nationalstrassen haben einen Wiederbeschaffungswert von rund 26.3 Mrd. Franken; in den USA war 2012 laut ASCE etwa jede neunte Brücke strukturell mangelhaft.
Von anderen Betreibern lernen kann nur, wer die Bestände mit derselben Kennzahl vergleicht.
Diese Arbeit verwendet dafür die Einsturzwahrscheinlichkeit #P-c, die Wahrscheinlichkeit, dass eine Brücke innerhalb eines Jahres einstürzt.

*Hauptfrage:* Wie unterscheidet sich die Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken – und warum?

#grid(columns: (1fr, 1fr), column-gutter: 4mm,
  kasten(fill: c-nbi.lighten(85%))[#text(size: 16pt, fill: c-nbi)[476 122] #h(3pt) Strassenbrücken USA \ #text(size: 7.5pt)[National Bridge Inventory (NBI) 2024: ganzes öffentliches Netz, Brücken ab 6.1 m, ohne Durchlässe]],
  kasten(fill: c-astra.lighten(85%))[#text(size: 16pt, fill: c-astra)[4 336] #h(3pt) Nationalstrassenbrücken Schweiz \ #text(size: 7.5pt)[Bundesamt für Strassen (ASTRA), Datenbank KUBA: nur Nationalstrassen]],
)

#abschnitt(2)[Methode in Kürze]
Statt jede Brücke statisch nachzurechnen, schätzt die Methode nach Proske et al. (2020) und dem ASTRA-Bericht #P-c allein aus Merkmalen, die in der Datenbank des Betreibers stehen:
#align(center, block(above: 0.7em, below: 0.7em,
  [#P-c = (0.7 · H#sub[1]\(Zustandsklasse) + 0.3 · H#sub[2]\(Alter)) × K#sub[1] · K#sub[3] · K#sub[6] · K#sub[7] · K#sub[8] · K#sub[9]]))
Der Grundwert aus Zustand und Alter wird mit Korrekturfaktoren aus Einsturzstatistiken multipliziert: Ein Faktor über 1 ist ungünstig, unter 1 günstig.
Fehlt eine Angabe, gilt der ungünstigste Wert (Strafwert).
USA und Schweiz werden mit demselben Faktorsatz und derselben Auswertung gerechnet.

#v(2pt)
#text(size: 7.9pt, table(columns: (auto, auto, 1fr), align: left,
  table.header([Faktor], [Merkmal], [Werte im Basisfall]),
  [Grundwert], [Zustand, Alter], [0.7 · H#sub[1]\(Zustandsklasse) + 0.3 · H#sub[2]\(Alter), Bereich #e("−6") bis 5·#e("−5")],
  [K#sub[1]], [Normjahr (NBI: Baujahr)], [vor 1967: 9 · bis 1972: 6 · bis 1978: 4 · bis 1984: 2 · bis 2002: 1 · ab 2003: 0.5],
  [K#sub[3]], [Tragsystem (nur Balken)], [Durchlaufträger 0.014 · Einfeld-/Gerberträger 1],
  [K#sub[6]], [Überführung], [Wasser 8.7 · Verkehr 5 · Natur/Leitungen 1 · fehlend 8.7],
  [K#sub[7]], [Spannweite], [0.71 bis 0.85],
  [K#sub[8]], [Brückentyp], [Platte, Plattenbalken, Rahmen 0.5 · Balken 1 · Bogen 2 · Andere, Hängebrücke 3 · unbekannt 0.4],
  [K#sub[9]], [Baustoff], [Beton, Verbund 1 · Stahl 5.67 · Holz, Mauerwerk, Sonstiges 6.67],
  [K#sub[11], K#sub[13]], [Robustheit, Erdbeben], [1 (Robustheit in K#sub[1] enthalten; Erdbeben nicht betrachtet)],
))

#abschnitt(3)[Übertragung auf die amerikanischen Daten]
- Jedes NBI-Merkmal wird einer Schweizer Kategorie zugeordnet (Codes nach dem FHWA Coding Guide), z. B. Baustoff «Steel» → Stahl, Brückentyp «Tee Beam» → Plattenbalken.
- Die US-Zustandsnoten 0–9 werden in die Schweizer Zustandsklassen 1–5 umgerechnet (Umrechnung des Betreuers).
- *Wichtigste Vereinfachung:* Das NBI kennt kein Normjahr; K#sub[1] wird deshalb mit den Schweizer Normgenerationen und dem Baujahr bestimmt.
- Kontrolle: Für die ASTRA-Daten liefert die eigene Python-Auswertung dieselben Werte wie das Referenzprogramm (bis auf 17 Brücken ohne Jahresangabe).

#kasten[
  #text(weight: "bold")[Begriffe]
  #v(1pt)
  #set text(size: 8pt)
  #grid(columns: (1fr, 1fr), column-gutter: 5mm, row-gutter: 0.55em,
    [*Einsturzwahrscheinlichkeit #P-c:* Wahrscheinlichkeit eines Einsturzes innerhalb eines Jahres.],
    [*Zehnerpotenz:* #e("−4") pro Jahr = 1 zu 10 000 pro Jahr.],
    [*Median / Mittelwert:* Der Median ist die typische Brücke (alle nach #P-c sortiert); der Mittelwert bestimmt die erwartete Zahl der Einstürze.],
    [*Durchlaufträger:* Balken über mehrere Felder, statisch unbestimmt – Lasten können sich umlagern.],
  )
]

// ---------------------------------------------------------------- Seite 2
#pagebreak()

#abschnitt(4)[Ergebnisse]
#table(columns: (1fr, 1fr, 1fr, 1fr), align: (left, right, right, right),
  table.header([Kennwert (#P-c pro Jahr)], [USA (NBI)], [Schweiz (ASTRA)], [Verhältnis USA/Schweiz]),
  [Median], [1.46·#e("−4")], [9.91·#e("−5")], [1.47],
  [Mittelwert], [1.96·#e("−3")], [6.25·#e("−4")], [3.14],
  [Anteil Brücken mit #P-c ≥ #e("−3")], [23.3 %], [11.8 %], [1.97],
)
#v(3pt)
#grid(columns: (110mm, 1fr), column-gutter: 5mm, align: top,
  [
    #image("../results/praesentation/histogramm_basisfall_2.svg", width: 100%)
    #v(-2pt)
    #text(size: 7.5pt, fill: slate)[Verteilung der Einsturzwahrscheinlichkeit; gelb: hohe Werte ab #e("−3") pro Jahr.]
  ],
  [
    #v(4mm)
    *Was zeigt sich?* Beide Verteilungen liegen grösstenteils zwischen #e("−6") und #e("−3") pro Jahr.
    Der Median ist in den USA nur 1.47-mal so hoch, ab #e("−3") pro Jahr liegen aber doppelt so viele Brücken.
    Der Unterschied steckt also vor allem bei den hohen Werten.
  ],
)

#grid(columns: (110mm, 1fr), column-gutter: 5mm, align: top,
  [
    #image("../results/praesentation/faktorbeitrag.svg", width: 100%)
    #v(-2pt)
    #text(size: 7.5pt, fill: slate)[Wie viel ungünstiger jeder Faktor in den USA ist (geometrisches Mittel); zusammen 2.09.]
  ],
  [
    *Warum?* Den grössten Beitrag liefern das Tragsystem (1.80) und der Baustoff (1.50): Durchlaufträger USA 19 %, Schweiz 33 %; Stahl USA 33 %, Schweiz 1 %.
    Zustand, Alter und K#sub[1] sind für die USA sogar günstiger.

    *Gleicher Baustoff:* Bei Beton liegt der Median der USA 1.26-mal, bei Stahl 1.03-mal so hoch wie in der Schweiz.
    Der grosse Abstand liegt bei alten Brücken ohne Durchlaufwirkung (vor 1973): 58.6 % gegenüber 26.1 % ab #e("−3").
  ],
)

#grid(columns: (54mm, 1fr), column-gutter: 5mm, align: horizon,
  [
    #image("../results/auswertung_bundesstaaten/abbildungen/karte_bundesstaaten.svg", width: 100%)
  ],
  [
    *Bundesstaaten:* Die USA sind nicht einheitlich.
    Die Karte zeigt den Median jedes Staats im Verhältnis zum ASTRA-Median (rot höher, blau tiefer).
    Am höchsten liegt der Nordosten mit alten Brücken; 14 von 54 Staaten und Gebieten mit 38 % der US-Brücken liegen unter dem ASTRA-Median.
    Je älter der Bestand und je höher der Stahlanteil, desto höher der Wert (Rangkorrelation 0.74 bzw. 0.59).
  ],
)

#abschnitt(5)[Wie belastbar sind die Ergebnisse?]
#grid(columns: (1fr, 1fr), column-gutter: 5mm,
  [
    *Sensitivitätsanalyse:* jede Annahme einzeln verändert (14 Varianten), dazu zwei ungünstige Kombinationen.
    - Anteil ≥ #e("−3"): in allen Varianten in den USA höher (mindestens 1.46-mal) – robust.
    - Median-Verhältnis: 0.65 bis 3.50, abhängig vor allem von Strafwerten, K#sub[1]-Grenzen und Brückentypen.
    - Nicht geprüft: Korrelationen zwischen den Faktoren.
  ],
  [
    *Plausibilisierung:* Gegenüber beobachteten US-Einstürzen 2000–2012 (Taricska 2014) ergibt die Methode rund 25- bis 36-mal zu viele Einstürze (933 statt 26 pro Jahr); der ASTRA-Mittelwert liegt 30- bis 46-mal über den beobachteten Schweizer Einstürzen (Proske & Gasparini 2026).
    Die Verhältnisse stimmen aber: Stahl- gegenüber Betonbrücken beobachtet 5.7, berechnete Mediane 6.3.
    Die Methode eignet sich deshalb nur für relative Vergleiche.
  ],
)

#abschnitt(6)[Folgerungen und Ausblick]
- *Für das Erhaltungsmanagement:* Ein Vergleich zwischen Betreibern ist möglich; die Unterschiede liegen im Bestand, und die Datenqualität bestimmt, wie genau der Vergleich ist.
- *Datenbanken angleichen:* im NBI das Normjahr erfassen, bei ASTRA Überführung und Baustoff vollständig erfassen.
- *Ausblick:* Methode an beobachteten Einstürzen kalibrieren; für K#sub[1] amerikanische Normgenerationen verwenden.

#v(1fr)
#grid(columns: (1fr, auto), column-gutter: 6mm, align: bottom,
  [
    #text(weight: "bold")[Quellen]
    #set text(size: 6.8pt)
    #set par(leading: 0.35em, spacing: 0.35em)

    Proske, D.; Hostettler, S.; Friedl, H. (2020): Korrekturfaktoren der Einsturzwahrscheinlichkeit von Brücken. Beton- und Stahlbetonbau 115(2), 128–135.

    Proske, D.; Sarokhan, S. (2026): Vergleich der Einsturzwahrscheinlichkeit der Brücken zweier Infrastrukturbetreiber. Beton- und Stahlbetonbau 121(2), 151–158.

    Proske, D.; Standtke, R. (2025): ASTRA-Bericht 82025. Unveröffentlichter Entwurf, BFH/ASTRA.

    Proske, D.; Gasparini, I. (2026): Entwicklung der Brückeneinsturzhäufigkeit in der Schweiz. Beton- und Stahlbetonbau (im Druck).

    Taricska, M. R. (2014): An analysis of recent bridge failures in the United States (2000–2012). Master's thesis, The Ohio State University.

    Daten: FHWA National Bridge Inventory 2024; ASTRA, Auszug aus der Datenbank KUBA; Kartengrundlage: U.S. Census Bureau 2024. Alle Diagramme: eigene Darstellung.
  ],
  align(center)[
    #qr-code(link-abgabe, width: 27mm)
    #v(-2pt)
    #text(size: 7pt)[Bericht und Handout \ #link(link-abgabe)[josija-nydegger.ch/ \ projektarbeit]]
  ],
)
