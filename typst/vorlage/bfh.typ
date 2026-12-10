// =============================================================================
//  BFH-Vorlage für studentische Arbeiten (Typst)
//  Nachgebaut nach «de_Thesisvorlage_mit_Titelbild.dotx»
//
//  Diese Datei enthält nur Formatierung – hier musst du normalerweise nichts
//  ändern. Verwendung: siehe main.typ
// =============================================================================


// ------------------------------------------------------ Masse & Farben (Vorlage)

#let schrift = ("Lucida Sans", "Lucida Sans Unicode", "DejaVu Sans")
#let groesse = 9.5pt
#let zeile = 12.2pt                // Zeilenabstand «mindestens 12.2 pt»
#let durchschuss = zeile - groesse
#let absatz = 2 * zeile - groesse  // Absätze sind durch eine Leerzeile getrennt
#let nach-verzeichnis = 10pt

#let farbe-fusszeile = rgb("#697D91")
#let farbe-linie-inhalt = rgb("#D0D0D0")
#let farbe-linie-verz = rgb("#C8C8C8")
#let farbe-tab-kopf = rgb("#A6A6A6")
#let farbe-tab-zelle = rgb("#E6E6E6")


// ---------------------------------------------------------------- Zustände

// Hauptkapitel beginnen auf neuer Seite (ausser in verzeichnisse())
#let neue-seite = state("bfh-neue-seite", true)
#let glossar-daten = state("bfh-glossar", (:))
#let literatur-daten = state("bfh-literatur", none)


// ---------------------------------------------------------------- Bausteine

// Titel in der Formatvorlage «Inhaltsverzeichnis»: 14 pt, ohne Nummer
#let titel-ohne-nummer(body, abstand: 15.3pt) = {
  pagebreak(weak: true)
  show heading: it => {
    set text(size: 14pt, weight: "regular", top-edge: 0.94em)
    block(below: abstand, sticky: true, it.body)
  }
  heading(level: 1, numbering: none, outlined: false, body)
}

// Zeile mit grauer Linie darunter und rechtsbündiger Seitenzahl
#let verz-zeile(links, seite, farbe: farbe-linie-verz, oben: 0pt, unten: 1.1pt,
  abstand: 3.6pt) = block(
  width: 100%, above: 0pt, below: abstand,
  inset: (top: oben, bottom: unten),
  stroke: (bottom: 1pt + farbe),
  grid(columns: (1fr, auto), column-gutter: 8pt, links, seite),
)

#let seite-von(loc) = link(loc, numbering("1", ..counter(page).at(loc)))


// ---------------------------------------------------------------- Glossar

/// Glossarbegriff im Text verwenden: #gls("api")
#let gls(schluessel) = context {
  let daten = glossar-daten.get()
  assert(schluessel in daten,
    message: "Glossareintrag «" + schluessel + "» fehlt in glossar.typ")
  [#daten.at(schluessel).begriff#metadata(schluessel)<bfh-glossar-ref>]
}

#let glossar() = block(width: 100%, context {
  let refs = query(<bfh-glossar-ref>)
  let eintraege = glossar-daten.final().pairs()
    .sorted(key: p => lower(p.at(1).begriff))
  for (schluessel, e) in eintraege {
    let treffer = refs.filter(m => m.value == schluessel)
    let seite = if treffer.len() > 0 { seite-von(treffer.first().location()) }
    block(above: 0pt, below: durchschuss, strong(e.begriff))
    verz-zeile(e.beschreibung, seite)
  }
})


// ---------------------------------------------------------------- Literatur

// Sortierschlüssel für Autor-Jahr-Stile (z. B. APA): Nachnamen aller Autoren,
// dann Jahr. Gelesen werden nur die Felder author und date der .bib-Datei
// (eine Zeile pro Feld, wie Better BibTeX exportiert).
#let sortierung-autor-jahr(quelle) = {
  let inhalt = if type(quelle) == bytes { str(quelle) } else { "" }
  let ergebnis = (:)
  for teil in inhalt.split(regex("(?m)^@")) {
    let kopf = teil.match(regex("^[A-Za-z]+\{([^,\s]+),"))
    if kopf == none { continue }
    let autor = teil.match(regex("(?m)^\s*author = \{(.*)\},?\s*$"))
    let jahr = teil.match(regex("(?m)^\s*date = \{(\d{4})"))
    let namen = if autor == none { "" } else {
      autor.captures.at(0).split(" and ").map(n =>
        lower(n.replace("{", "").replace("}", "").split(",").at(0).trim())
      ).join(" ")
    }
    let j = if jahr == none { "9999" } else { jahr.captures.at(0) }
    ergebnis.insert(kopf.captures.at(0), namen + "  " + j)
  }
  ergebnis
}

// Bei IEEE ist die Liste die Typst-Bibliografie selbst (Nummer, Vollbeleg),
// damit jedes Zitat im Text genau auf seinen Eintrag springt. Bei
// Autor-Jahr-Stilen wie in der Vorlage: Kurzbeleg fett, Vollbeleg kursiv,
// Seite der ersten Zitierung. Reihenfolge: bei IEEE (nummeriert) die erste Zitierung im
// Text, bei Autor-Jahr-Stilen wie APA alphabetisch nach Autoren und Jahr;
// gleiche Autoren und gleiches Jahr bleiben in der Reihenfolge der Zitierung
// (passend zu den Buchstaben a, b, die Typst vergibt).
#let literaturverzeichnis(quelle, stil) = if stil == "ieee" {
  // IEEE: the visible list is Typst's own bibliography, so that every
  // citation in the text jumps to its own entry (a self-built list would lose
  // these link targets). Typst lays the entries out as a grid with the number
  // [n] in column 0 and the full entry in column 1. The number links back to
  // the first citation in the text.
  show bibliography: it => {
    // Typst takes the row gap of the bibliography from the paragraph spacing.
    set par(spacing: 6pt)
    // Smaller gap between the number [n] and the entry than Typst's default
    // column gap (moves the entry column to the left).
    show grid.cell: c => if c.x == 1 { pad(left: -0.25em, c.body) } else { c }
    it
  }
  bibliography(quelle, style: stil, title: none)
} else {
  block(width: 100%, context {
    let zitate = query(cite)
    let schluessel = ()
    for z in zitate { if z.key not in schluessel { schluessel.push(z.key) } }
    if stil != "ieee" {
      let sortierung = sortierung-autor-jahr(quelle)
      schluessel = schluessel.sorted(key: k => sortierung.at(str(k), default: "~"))
    }
    for k in schluessel {
      let loc = zitate.find(z => z.key == k).location()
      block(above: 0pt, below: durchschuss, strong(cite(k)))
      verz-zeile(text(style: "italic", cite(k, form: "full")), seite-von(loc))
    }
  })
  // Die Standard-Bibliografie liefert nur die Daten. Sie wird unsichtbar und
  // ohne Platzbedarf hier gesetzt, damit die Links der Zitate im Text auf
  // diese Seite springen (mit show bibliography: none zeigten sie auf Seite 1).
  block(height: 0pt, above: 0pt, below: 0pt, clip: true,
    hide(bibliography(quelle, style: stil, title: none)))
}


// =============================================================================
//  Öffentliche Funktionen für main.typ
// =============================================================================

/// Kennung einer Annahme in der Annahmentabelle im Anhang: #annahme("A01")
/// Setzt das Sprungziel, auf das die Kennungen im Text verlinken.
#let annahme(id) = [#metadata(id)#label("annahme-" + id)#id]

/// Abstract (ohne Nummer, nicht im Inhaltsverzeichnis)
#let abstract(body) = {
  titel-ohne-nummer[Abstract]
  body
}

/// Inhaltsverzeichnis
#let inhaltsverzeichnis() = {
  titel-ohne-nummer(abstand: 25pt)[Inhaltsverzeichnis]
  outline(title: none, depth: 5)
}

/// Anhang: lange Tabellen dürfen über mehrere Seiten laufen
/// (die Kopfzeile wird auf jeder Seite wiederholt).
/// Verwendung am Anfang des Anhangs: #show: anhang
#let anhang(body) = {
  show figure.where(kind: table): set block(breakable: true)
  body
}

/// Kurze Tabelle im Anhang trotzdem auf einer Seite halten.
/// Verwendung: #ohne-umbruch[#figure(...)]
#let ohne-umbruch(body) = {
  show figure: set block(breakable: false)
  body
}

/// Abbildungs-, Tabellenverzeichnis, Glossar und Literaturverzeichnis –
/// wie in der Vorlage als nummerierte Kapitel gemeinsam auf einer Seite.
/// Leere Verzeichnisse werden automatisch weggelassen.
#let verzeichnisse(literatur: none, zitierstil: "apa") = {
  pagebreak(weak: true)
  neue-seite.update(false)
  context {
    let hat-abb = query(figure.where(kind: image)).len() > 0
    let hat-tab = query(figure.where(kind: table)).len() > 0
    let hat-gls = glossar-daten.final().len() > 0
    if hat-abb {
      heading(level: 1)[Abbildungsverzeichnis]
      outline(title: none, target: figure.where(kind: image))
      v(nach-verzeichnis)
    }
    if hat-tab {
      heading(level: 1)[Tabellenverzeichnis]
      outline(title: none, target: figure.where(kind: table))
      v(nach-verzeichnis)
    }
    if hat-gls {
      heading(level: 1)[Glossar]
      glossar()
      v(nach-verzeichnis)
    }
  }
  if literatur != none {
    heading(level: 1)[Literaturverzeichnis]
    literaturverzeichnis(literatur, zitierstil)
  }
  neue-seite.update(true)
}

/// Selbständigkeitserklärung (Text aus der Vorlage)
#let selbststaendigkeitserklaerung() = [
  = Selbständigkeitserklärung

Durch meine Unterschrift erkläre ich, dass

  -	ich das Reglement zur wissenschaftlichen Integrität an der Berner Fachhochschule kenne, ich die vorliegende Arbeit in Übereinstimmung mit diesen Grundsätzen erstellt habe und mir die Konsequenzen bei dessen Nichtbeachtung bekannt sind,
  -	ich diese Arbeit persönlich und selbständig erstellt habe und sämtliche Inhalte, die nicht von mir stammen, als Zitat gekennzeichnet und mit dem genauen Hinweis auf ihre Herkunft versehen habe (auch KI-generierte Textstellen oder Abbildungen),
  -	ich bei der Erstellung dieser Arbeit durchgehend steuernd gearbeitet habe und allfällige von einer künstlichen Intelligenz erzeugte Inhalte nicht unreflektiert übernommen habe,
  -	ich allfällige verwendete KI-Werkzeuge inkl. Angaben zu deren Verwendung im Hilfsmittelverzeichnis aufgeführt habe (ein leeres Hilfsmittelverzeichnis bedeutet, dass ich keine solche Werkzeuge verwendet habe).


  #v(zeile)
  Ort, Datum: Lyss, 10.12.2026

  #v(zeile)
  Unterschrift:

  = KI-Hilfsmittelverzeichnis <sec:ki-hilfsmittel>

  // Zusammenfassung von ki-log.md (Stand 10.12.2026); Einzelheiten pro Einsatz in ki-log.md.

  Die fachlichen Entscheide dieser Arbeit, also Abgrenzung, Zuordnungen, Annahmen und Varianten, habe ich selbst getroffen, zum Teil in Absprache mit dem Betreuer.
  Sie sind mit Kennung und Begründung in @sec:annahmen festgehalten.
  Auf dieser Grundlage habe ich die KI-Werkzeuge als ausführende Hilfsmittel eingesetzt: Ich habe die einzelnen Arbeitsschritte vorgegeben und die Ergebnisse geprüft.

  Code, Tests und Abbildungen hat überwiegend Claude Code nach meinen Vorgaben erstellt.
  Den Code habe ich durchgesehen, und die Ergebnisse sind mit automatischen Tests und dem Regressionstest gegen das Referenzprogramm abgesichert.

  Auch beim Text habe ich durchgehend gesteuert.
  Gliederung und Aufbau der Kapitel habe ich festgelegt oder aus Vorschlägen ausgewählt, und ich habe vorgegeben, welche Aussagen, Annahmen und Quellen in die Abschnitte gehören.
  Die Entwürfe der KI-Werkzeuge habe ich in mehreren Runden kommentiert, Vorschläge übernommen oder verworfen und Formulierungen selbst angepasst.
  Begriffe wie «Referenzprogramm» und «Basisfall» sowie die Darstellung der Ergebnisse habe ich bestimmt.
  Für den Inhalt des Berichts trage ich die Verantwortung.

  Fachliche Aussagen stützen sich ausschliesslich auf die Annahmen, die zitierten Quellen und die berechneten Ergebnisse, nicht auf Wissen der KI-Werkzeuge.
  Die Quellen habe ich selbst in Zotero geführt; Quellen, welche die KI-Werkzeuge zusätzlich vorgeschlagen haben, habe ich am Original geprüft und erst danach aufgenommen.
  Jeder Einsatz ist mit Datum, Werkzeug, Zweck, Änderung und Prüfung in der Datei `ki-log.md` protokolliert (@sec:ki-log).

  // Keep each row on one page; the table itself may continue on the next page.
  #set table.cell(breakable: false)
  #table(
    columns: (1fr, 2fr, 1.2fr),
    table.header([Hilfsmittel], [Verwendungszweck], [Betroffene Stellen der Arbeit]),
    [Claude Opus 5.5 (claude.ai)], [Einarbeitung: Erklärung des Papers von Proske und Sarokhan und des Referenzprogramms; erster Arbeitsplan und Gliederung], [Planung und Gliederung; kein Text im Bericht],
    [Claude Code (Opus 5.5)], [Python-Berechnung nach den festgelegten Annahmen: Einlesen, Bereinigen, Zuordnen, Faktoren, Einsturzwahrscheinlichkeit, Varianten; Referenzrechnung lauffähig machen; automatische Tests und Regressionstest], [Code und Zuordnungstabellen; alle Ergebnisse in Kap. 3 bis 7; @sec:code-reproduktion],
    [Claude Code (Opus 5.5)], [Auswertungen und Abbildungen: Datensichtung, Sensitivitätsanalyse, Faktorvergleich, Auswertung nach Baustoff, Brückentyp und Gipfeln der Verteilung, Plausibilisierung, Zusatzauswertungen zu statischer Bestimmtheit, Kolk und Verbundträgern, Karte nach Bundesstaat], [Abbildungen und Ergebnistabellen in Kap. 3 bis 7 und im Anhang],
    [Claude Code (Opus 5.5)], [Textentwürfe nach meinen inhaltlichen Vorgaben (Gliederung, Aussagen, Annahmen, Quellen), von mir in mehreren Runden kommentiert und überarbeitet; Einarbeitung des Feedbacks des Betreuers nach meinen Vorgaben], [Abstract, Kap. 2 bis 8, Anhang],
    [Antigravity (Gemini 4 Neon)], [Erster Entwurf der Einleitung; sprachliche Überarbeitung und Straffung der Kapitel; kleinere Korrekturen], [Kap. 1; sprachlich Abstract und Kap. 1 bis 8],
    [Claude Code (Opus 5.5)], [Kontrolle: Zahlen im Text gegen die Ergebnisse, Zitate und Seitenzahlen gegen die Originalquellen, Durchsicht der Überarbeitung durch Antigravity], [ganzer Bericht],
    [Claude Code (Opus 5.5)], [Vorschläge für ergänzende Quellen über eine Websuche oder aus den Literaturlisten anderer Arbeiten, von mir geprüft und in Zotero erfasst], [Risikobegriff in Kap. 2; Einsturzstatistiken in Kap. 7.2; Bemessungslast im NBI in Kap. 7.3],
    [Claude Code (Opus 5.5, einmal Sonnet 5)], [Typst-Vorlage und Formatierung: Verzeichnisse, Glossar, Verlinkungen, Zitierstil, einheitliche Schreibweisen], [Formatierung des ganzen Berichts],
    [Claude Code (Opus 5.5), Antigravity (Gemini 4 Neon)], [Projektorganisation: Aufgabenliste, Sitzungsnotizen, Mailentwürfe an den Betreuer, Anleitung zur Reproduktion, Vorbereitung des öffentlichen Repositorys, Zusammenstellen des Abgabe-PDF], [nicht Teil des Berichts],
  )
]


/// Hauptfunktion: #show: bfh-arbeit.with(...)
#let bfh-arbeit(
  titel: [Titel der Arbeit],
  autor: "Autor*in",
  fusszeile: [Titel der Arbeit, Version, Datum],  // max. 1 Zeile
  erste-seitenzahl: 2,     // Titelseite (PDF) ist Seite 1
  glossar: (:),
  body,
) = {
  set document(title: titel, author: autor)

  // ---------------------------------------------------------- Seite
  set page(
    paper: "a4",
    margin: (top: 87.9pt, left: 71.75pt, right: 50.2pt, bottom: 50pt),
    footer-descent: 17pt,
    footer: {
      set text(size: 8pt)
      set par(leading: 0pt)
      grid(columns: (1fr, auto), column-gutter: 12pt,
        text(fill: farbe-fusszeile, fusszeile),
        context counter(page).display("1"))
    },
  )
  if erste-seitenzahl != none { counter(page).update(erste-seitenzahl) }
  glossar-daten.update(glossar)

  // ---------------------------------------------------------- Text
  set text(font: schrift, size: groesse, lang: "de", region: "CH",
    top-edge: 0.8em, bottom-edge: -0.2em)
  set par(leading: durchschuss, spacing: absatz, justify: false)
  set block(spacing: absatz)
  set strong(delta: 300)

  // ---------------------------------------------------------- Überschriften
  set heading(numbering: "1.1.1.1.1")

  show heading.where(level: 1): it => {
    context if neue-seite.get() { pagebreak(weak: true) }
    set text(size: 14pt, weight: "regular", top-edge: 0.94em)
    set par(leading: 16.8pt - 14pt * 1.14)
    block(above: 18.6pt, below: 15.3pt, sticky: true, {
      if it.numbering != none {
        let nummer = counter(heading).display(it.numbering)
        let spalte = if measure(nummer).width + 3pt > 17pt { 28.35pt } else { 17pt }
        grid(columns: (spalte, 1fr), nummer, it.body)
      } else { it.body }
    })
  }

  show heading.where(level: 2): it => {
    set text(size: groesse, weight: "bold")
    block(above: 20.7pt, below: 8.7pt, sticky: true, {
      if it.numbering != none [#counter(heading).display(it.numbering) ]
      it.body
    })
  }

  show heading.where(level: 3).or(heading.where(level: 4)).or(heading.where(level: 5)): it => {
    set text(size: groesse, weight: "bold")
    block(above: 20.7pt, below: durchschuss, sticky: true, {
      if it.numbering != none [#counter(heading).display(it.numbering) ]
      it.body
    })
  }

  // ---------------------------------------------------------- Listen
  set list(marker: box(width: 14.2pt, align(left)[–]), indent: 0pt,
    body-indent: 0pt, spacing: durchschuss)
  set enum(full: true, indent: 0pt, number-align: start + top, body-indent: 0pt,
    spacing: durchschuss,
    numbering: (..n) => {
      let n = n.pos()
      if n.len() == 1 { box(width: 17pt)[#n.first().] }
      else { box[#n.map(str).join(".")#h(0.35em)] }
    })

  // ---------------------------------------------------------- Zitat
  set quote(block: true)
  show quote.where(block: true): it => {
    v(absatz, weak: true)
    block(above: 0pt, below: 0pt, inset: (x: 11.35pt), {
      emph[«#it.body»]
      if it.attribution != none [ #emph(it.attribution)]
    })
    v(absatz, weak: true)
  }

  // ---------------------------------------------------------- Fussnoten
  set footnote.entry(separator: none, clearance: 14pt, gap: 1.25pt, indent: 0pt)
  show footnote.entry: it => {
    set text(size: 8pt)
    set par(leading: 1.25pt)
    let nr = numbering(it.note.numbering, ..counter(footnote).at(it.note.location()))
    grid(columns: (11.35pt, 1fr), link(it.note.location(), super(nr)), it.note.body)
  }

  // ---------------------------------------------------------- Abbildungen & Tabellen
  // Abgesetzte Gleichungen nummeriert, im Text als „Gleichung (1)“ referenzierbar
  set math.equation(numbering: "(1)", supplement: [Gleichung])
  set figure(gap: 10pt)
  set figure.caption(position: bottom, separator: [: ])
  show figure.where(kind: table): set figure(supplement: [Tabelle])
  show figure.where(kind: image): set figure(supplement: [Abbildung])
  show figure: set align(left)
  show figure: set block(above: zeile, below: 14.7pt)
  show figure.caption: set text(size: 8pt)
  show figure.caption: set align(left)

  // ---------------------------------------------------------- Annahmen
  // Every assumption ID in the text (A plus two digits, e.g. A18) links to its
  // row in the assumption table in the appendix (set there with annahme()).
  // IDs without such a row stay plain text, so the report still compiles.
  show regex("\\bA\\d{2}\\b"): it => context {
    let ziel = label("annahme-" + it.text)
    if query(ziel).len() > 0 { link(ziel, it) } else { it }
  }

  set table(
    fill: (_, y) => if y == 0 { farbe-tab-kopf } else { farbe-tab-zelle },
    stroke: (_, y) => if y == 0 { (bottom: 1pt + white) } else { 1pt + white },
    inset: (x: 4.25pt, y: 3.75pt),
    align: left,
  )
  show table.cell.where(y: 0): set text(weight: "bold")

  // ---------------------------------------------------------- Inhaltsverzeichnisse
  let einzug = (0pt, 17pt, 28.35pt, 39.7pt, 51.05pt)
  show outline.entry: it => {
    let el = it.element
    let seite = link(el.location(), it.page())
    if el.func() == heading {
      let nummer = if el.numbering != none {
        numbering(el.numbering, ..counter(heading).at(el.location()))
      }
      let links = if it.level == 1 {
        grid(columns: (17pt, 1fr), nummer, it.body())
      } else {
        pad(left: einzug.at(it.level - 1, default: 51.05pt), [#nummer #it.body()])
      }
      verz-zeile(link(el.location(), links), seite,
        farbe: farbe-linie-inhalt, oben: 1.5pt, unten: 3pt, abstand: 0pt)
    } else {
      verz-zeile(link(el.location(), [#it.prefix(): #it.body()]), seite)
    }
  }

  body
}
