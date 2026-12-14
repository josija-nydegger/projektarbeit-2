// Sprechkarten zum Üben und für den Vortrag (16.12.2026).
// Inhalt: Sprechernotizen der pptx, ausgelesen von build_sprechkarten.py nach sprechkarten.json.
// Neu bauen (aus dem Projektordner):
//   präsentation/.venv/bin/python präsentation/build_sprechkarten.py
// Druck: A4 quer, 100 % (nicht «an Seite anpassen»), einseitig; vier A6-Karten pro Blatt,
// entlang der gestrichelten Linien schneiden.

#let slate = rgb("#697D91")
#let gelb = rgb("#FAC300")
#let grau = rgb("#8a96a3")

#let daten = json("sprechkarten.json")
#let karten = daten.karten

#set page(paper: "a4", flipped: true, margin: 0pt,
  // Cut lines through the middle of the sheet (the four cards meet there).
  background: {
    let linie = (paint: luma(150), thickness: 0.4pt, dash: "dashed")
    place(line(start: (50%, 0%), end: (50%, 100%), stroke: linie))
    place(line(start: (0%, 50%), end: (100%, 50%), stroke: linie))
  })
#set text(font: "Lucida Sans", size: 10pt, lang: "de", region: "ch")
// Synthesised sub- and superscripts: Lucida Sans has none of its own, and the fallback glyphs are tiny.
#set sub(typographic: false, size: 0.72em, baseline: 0.16em)
#set super(typographic: false, size: 0.72em, baseline: -0.38em)
#set par(leading: 0.5em, spacing: 0.6em)
#set list(indent: 0pt, body-indent: 0.4em, spacing: 0.55em, marker: text(fill: slate, weight: "bold")[›])

// The notes are plain text: format symbols such as P_c, K_1 and 10^-3 for reading.
#show regex("\b([PKH])_([0-9]+|[a-z])\b"): it => {
  let m = it.text.match(regex("([PKH])_(.+)"))
  [#m.captures.at(0)#sub(m.captures.at(1))]
}
#show regex("10\^-(\d+)"): it => [10#super[−#it.text.split("-").at(1)]]
// Sentences to say word for word are in «...»: set them in italics.
#show regex("«[^»]+»"): it => emph(it)

// Small tag (time window, buffer note).
#let marke(inhalt, fill: luma(235), farbe: black) = box(fill: fill, inset: (x: 4pt, y: 2pt), radius: 2pt,
  text(size: 8.5pt, weight: "bold", fill: farbe, inhalt))

// One A6 card (landscape). Width and height are a quarter of the A4 sheet.
#let karte(nummer: none, titel: "", zeit: "", puffer: "", folie: none, weiter: none, inhalt) = box(
  width: 148.5mm, height: 105mm, inset: (x: 9mm, top: 8mm, bottom: 7mm), clip: true)[
  #grid(columns: (auto, 1fr, auto), column-gutter: 9pt, align: top,
    // Card number, big, to keep the order when practising.
    box(width: 13mm, height: 13mm, fill: slate, radius: 3pt,
      align(center + horizon, text(fill: white, size: 20pt, weight: "bold", str(nummer)))),
    [
      #block(below: 5pt, text(size: 11.5pt, weight: "bold", titel))
      #if folie != none [#marke[Folie #folie]]
      #if zeit != "" [#marke(fill: slate, farbe: white)[#zeit]]
      #if puffer != "" [#marke(fill: gelb, puffer)]
    ],
    if folie != none {
      box(stroke: 0.5pt + luma(170), image(daten.folien_pdf, page: folie, width: 40mm))
    },
  )
  #v(6pt)
  #inhalt
  // Transition to the next card at the bottom.
  #if weiter != none {
    place(bottom + left, text(size: 8.5pt, fill: grau)[→ weiter: #weiter])
  }
]

// Passages between ⟦ and ⟧ are italic in the notes: they can be left out
// (not in the 15-minute speaking script). Grey and italic on the card.
#let weglassbar(inhalt) = text(fill: grau, style: "italic", inhalt)
#let notiz-zeile(z) = {
  let teile = z.split("⟦")
  let ergebnis = [#teile.at(0)]
  for teil in teile.slice(1) {
    let (optional, rest) = teil.split("⟧")
    ergebnis += [#weglassbar(optional)#rest]
  }
  ergebnis
}

#let alle = ()

// One card per spoken slide.
#for (i, k) in karten.enumerate() {
  let naechste = karten.at(i + 1, default: none)
  let weiter = if naechste != none [Folie #naechste.folie · #naechste.titel] else [Diskussion]
  alle.push(karte(nummer: k.folie, titel: k.titel, zeit: k.zeit, puffer: k.puffer,
    folie: k.folie, weiter: weiter, {
    // Long notes get a slightly smaller font so that they stay above the transition line.
    let laenge = k.zeilen.map(z => z.len()).sum()
    set text(size: if laenge > 650 { 9pt } else { 10pt })
    list(..k.zeilen.map(notiz-zeile))
  }))
}

// Overview of the time plan, to check the pace while practising.
#alle.push(karte(nummer: "Z", titel: "Zeitplan (15 Minuten)")[
  #set text(size: 8pt)
  #set par(leading: 0.4em)
  #let zeile(k) = (
    text(weight: "bold", str(k.folie)),
    if k.zeit != "" { k.zeit } else { text(fill: grau)[Puffer] },
    k.titel,
  )
  #let haelfte = calc.ceil(karten.len() / 2)
  #grid(columns: (1fr, 1fr), column-gutter: 7mm,
    ..range(2).map(i => grid(columns: (6mm, 20mm, 1fr), row-gutter: 5pt,
      ..karten.slice(i * haelfte, calc.min((i + 1) * haelfte, karten.len())).map(zeile).flatten())))
])

// Backup slides for the discussion: jump there by typing the number and pressing Enter.
#alle.push(karte(nummer: "B", titel: "Backup-Folien für die Diskussion")[
  Folie direkt anspringen: *Nummer tippen + Enter* (zurück zur Diskussionsfolie: *18 + Enter*).
  #v(4pt)
  #for b in daten.backup [
    #box(width: 8mm, text(weight: "bold", str(b.folie)))#b.titel \
  ]
  #v(8pt)
  Auf den Karten: #weglassbar[grau kursiv] = darf weggelassen werden (nicht im 15-Minuten-Sprechtext).
])

// Four cards per sheet, without gaps, so that the cut lines lie between them.
#grid(columns: 2, rows: 105mm, gutter: 0pt, ..alle)
