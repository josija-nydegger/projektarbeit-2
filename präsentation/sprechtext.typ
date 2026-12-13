// Sprechtext: ausformulierte Fassung der Sprechernotizen (Vortrag 16.12.2026).
// Grundlage: Sprechernotizen und Folieninhalte der pptx, Zahlen aus dem Bericht bzw. results/.
// Titel und Folienbilder kommen aus sprechkarten.json und der Folien-PDF (build_sprechkarten.py).
// Kompilieren aus dem Projektordner:
//   typst compile --font-path typst/fonts präsentation/sprechtext.typ

#let slate = rgb("#697D91")
#let gelb = rgb("#FAC300")
#let grau = rgb("#6b7682")

#let daten = json("sprechkarten.json")
#let titel-von = (:)
#for k in daten.karten { titel-von.insert(str(k.folie), k.titel) }

#set page(paper: "a4", margin: (x: 2.2cm, top: 2cm, bottom: 2cm),
  footer: context align(right, text(size: 8pt, fill: grau)[Sprechtext · Seite #counter(page).display()]))
#set text(font: "Lucida Sans", size: 10.5pt, lang: "de", region: "ch")
// Synthesised sub- and superscripts: Lucida Sans has none of its own, and the fallback glyphs are tiny.
#set sub(typographic: false, size: 0.72em, baseline: 0.16em)
#set super(typographic: false, size: 0.72em, baseline: -0.38em)
#set par(leading: 0.68em, spacing: 0.95em, justify: false)

// Notation used in the text: P_c and K_1 etc. as subscripts, 10^-3 as superscript.
#show regex("\b([PKH])_([0-9]+|[a-z])\b"): it => {
  let m = it.text.match(regex("([PKH])_(.+)"))
  [#m.captures.at(0)#sub(m.captures.at(1))]
}
#show regex("10\^-(\d+)"): it => [10#super[−#it.text.split("-").at(1)]]

// Stage direction (not spoken): grey, italic, in square brackets.
#let regie(inhalt) = text(fill: grau, style: "italic", size: 9.5pt)[\[#inhalt\]]

#let marke(inhalt, fill: luma(235), farbe: black) = box(fill: fill, inset: (x: 4pt, y: 2pt), radius: 2pt,
  text(size: 8.5pt, weight: "bold", fill: farbe, inhalt))

// One slide: number, title, time window, slide picture, then the spoken text.
#let folie(nr, zeit: "", puffer: "", text-inhalt) = block(breakable: false, above: 1.6em, below: 0.6em)[
  #block(breakable: false, below: 0.9em)[
    #grid(columns: (auto, 1fr, auto), column-gutter: 10pt, align: top,
      box(width: 12mm, height: 12mm, fill: slate, radius: 3pt,
        align(center + horizon, text(fill: white, size: 18pt, weight: "bold", str(nr)))),
      [
        #block(below: 5pt, text(size: 12pt, weight: "bold", titel-von.at(str(nr))))
        #marke[Folie #nr]
        #if zeit != "" [#marke(fill: slate, farbe: white, zeit)]
        #if puffer != "" [#marke(fill: gelb, puffer)]
      ],
      box(stroke: 0.5pt + luma(170), image(daten.folien_pdf, page: nr, width: 40mm)),
    )
  ]
  #text-inhalt
]

#text(size: 16pt, weight: "bold")[Sprechtext zum Vortrag]
#v(-4pt)
#text(fill: grau)[Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken · 16.12.2026]

#block(fill: luma(244), inset: 8pt, radius: 3pt, width: 100%)[
  #set text(size: 9pt)
  Ausformulierte Fassung der Sprechernotizen, zum Einüben gedacht – nicht zum Ablesen im Vortrag (dafür die Sprechkarten).
  Grau in eckigen Klammern: Regieanweisungen, nicht sprechen.
  Anrede mit «Sie»; bei Bedarf anpassen.
  Zahlen wie auf den Folien bzw. im Bericht.
]

#folie(1, zeit: "0:00–0:20")[
  Guten Tag zusammen.
  Mein Name ist Josija Nydegger, und ich stelle Ihnen heute meine Projektarbeit vor.

  Das Bild zeigt die Visletto-Brücke im Maggiatal, die beim Hochwasser 2024 eingestürzt ist.
  Auch in der Schweiz stürzen also Brücken ein.
  Mich hat interessiert: Wie wahrscheinlich ist ein solcher Einsturz – und wie stehen die Schweizer Brücken im Vergleich zu den amerikanischen da?
]

#folie(2, zeit: "0:20–1:00")[
  Bevor ich anfange, eine kurze Umfrage mit Handzeichen:
  Wo ist die Einsturzwahrscheinlichkeit der Strassenbrücken höher?
  Wer glaubt, bei den amerikanischen Brücken? #regie[Hände zählen]
  Und wer glaubt, bei den Schweizer Brücken? #regie[Hände zählen]

  #regie[Ergebnis kurz kommentieren, z. B.:] Danke – die Mehrheit tippt also auf die USA.
  Merken Sie sich Ihre Antwort; ich löse die Umfrage bei den Ergebnissen und am Schluss auf.

  Doch zuerst: Warum interessiert diese Frage einen Brückenbetreiber überhaupt?
]

#folie(3, zeit: "1:00–2:15")[
  Jeder Brückenbetreiber hat begrenzte Mittel.
  Im Erhaltungsmanagement muss er deshalb entscheiden, welche Brücken er zuerst prüft, instand setzt oder ersetzt.
  Und es geht um viel: Allein die Kunstbauten der Schweizer Nationalstrassen haben einen Wiederbeschaffungswert von rund 26.3 Milliarden Franken.
  In den USA war 2012 laut dem amerikanischen Ingenieurverband ASCE etwa jede neunte Brücke strukturell mangelhaft.
  Eine naheliegende Idee ist, von anderen Betreibern zu lernen: Wo stehen unsere Brücken im Vergleich zu anderen?
  Dafür braucht es aber für beide Bestände dieselbe Kennzahl.
  In meiner Arbeit ist das die Einsturzwahrscheinlichkeit, abgekürzt P#sub[c].
  Sie gibt an, wie wahrscheinlich es ist, dass eine Brücke innerhalb eines Jahres einstürzt.

  Verglichen habe ich zwei sehr unterschiedlich grosse Bestände:
  rund 476 000 Strassenbrücken aus dem amerikanischen National Bridge Inventory, kurz NBI, ohne Durchlässe –
  und 4 336 Brücken der Schweizer Nationalstrassen aus der Datenbank KUBA des Bundesamts für Strassen ASTRA.
  Die USA haben also rund 110-mal mehr Brücken.
  Wichtig ist dabei: Die beiden Bestände sind unterschiedlich abgegrenzt.
  Bei ASTRA sind es nur die Nationalstrassen eines einzelnen Betreibers, im NBI das ganze öffentliche Strassennetz – dafür erst ab einer Länge von 6.1 Metern.
  In welche Richtung das den Vergleich verschiebt, ist offen.

  Meine Hauptfrage lautet: Wie unterscheidet sich die Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken – und warum?
  Ich gehe dazu in vier Teilen vor: zuerst die Methode, dann die beiden Bestände, dann die Ergebnisse und zum Schluss, wie belastbar diese Ergebnisse sind.
]

#folie(4, zeit: "2:15–3:15")[
  Wie berechnet man eine Einsturzwahrscheinlichkeit für fast eine halbe Million Brücken?
  Jede Brücke statisch nachzurechnen, ist nicht möglich.
  Die Methode von Proske und Mitautoren aus dem Jahr 2020, die auch im ASTRA-Bericht verwendet wird, geht deshalb einen anderen Weg:
  Sie braucht nur Merkmale, die ohnehin in der Datenbank des Betreibers stehen.

  Zuerst wird aus dem Zustand und dem Alter der Brücke ein Grundwert bestimmt.
  Dieser Grundwert wird dann mit Korrekturfaktoren multipliziert, die aus Einsturzstatistiken abgeleitet sind.
  Ein Faktor grösser als 1 heisst ungünstiger, ein Faktor kleiner als 1 günstiger.
  Ein Durchlaufträger zum Beispiel hat den Faktor 0.014 und ist damit sehr günstig.
  Eine Stahlbrücke hat den Faktor 5.67, und Brücken aus der Zeit vor 1967 erhalten für menschliche Fehler den Höchstwert 9.
  Die Faktoren für Robustheit und Erdbeben setze ich in dieser Arbeit auf 1.

  Die Werte sind sehr klein, deshalb schreibe ich sie als Zehnerpotenzen: 10^-4 heisst 1 zu 10 000 pro Jahr.

  Und ein Punkt ist wichtig für später: Fehlt in der Datenbank eine Angabe, gilt der ungünstigste Wert.
  Das nenne ich Strafwert.
]

#folie(5, zeit: "3:15–4:00", puffer: "Puffer: bei Zeitnot nur kurz zeigen")[
  Damit die Faktoren greifbar werden, ein Rechenbeispiel mit zwei realen Brücken aus den Datensätzen.

  Oben eine typische Schweizer Autobahnüberführung: Beton, Durchlaufträger, Baujahr 1994.
  Sie kommt auf einen sehr kleinen Wert von 7.3 mal 10^-7 pro Jahr.
  Unten eine alte amerikanische Stahlbrücke über einen Fluss, ein Einfeldträger aus dem Jahr 1958.
  Sie kommt auf 8.7 mal 10^-3.

  Spannend ist: Der Grundwert aus Zustand und Alter unterscheidet sich nur etwa um den Faktor 2.
  Den Unterschied machen die Korrekturfaktoren, vor allem Tragsystem, Baujahr und Baustoff.
  Am Ende liegen die beiden Brücken rund um den Faktor 11 818 auseinander.

  #regie[Bei Zeitnot nur: «Zwei reale Brücken, gleiche Methode – am Ende liegen sie rund 11 818-mal auseinander, und das fast nur wegen der Korrekturfaktoren.»]
]

#folie(6, zeit: "4:00–5:00")[
  Nun zum Hauptproblem meiner Arbeit: Das amerikanische NBI beschreibt Brücken anders als die Schweizer Datenbank KUBA.
  Ich musste deshalb jedes Merkmal einer Schweizer Kategorie zuordnen.
  Zwei Beispiele: Der Baustoff-Code 3, «Steel», wird zu Stahl und erhält damit den Faktor 5.67.
  Der Brückentyp «Tee Beam» wird zum Plattenbalken.
  Die Codes stammen aus dem Coding Guide der amerikanischen Strassenbehörde FHWA.

  Auch der Zustand ist anders erfasst: In den USA gibt es Noten von 0 bis 9, in der Schweiz Zustandsklassen von 1 bis 5.
  Für die Umrechnung habe ich eine Tabelle meines Betreuers verwendet.

  Die wichtigste Vereinfachung betrifft den Faktor für menschliche Fehler: Das NBI kennt kein Normjahr.
  Ich habe deshalb die Schweizer Normgenerationen mit dem Baujahr verwendet.

  Umgesetzt habe ich alles in einer eigenen Python-Auswertung.
  Zur Kontrolle liefert sie für die ASTRA-Daten dieselben Werte wie das Referenzprogramm – bis auf 17 Brücken ohne Jahresangabe.
  Und die ganzen USA rechnet sie in rund einer Sekunde.
]

#folie(7, zeit: "5:00–5:45")[
  Ab hier geht es um die Frage: Wie unterscheiden sich die beiden Bestände?

  Zuerst das Baujahr.
  In den USA gibt es Brücken aus allen Jahrzehnten, darunter sehr viele alte: Ein Drittel, genau 33 Prozent, ist vor 1967 gebaut.
  Die Schweizer Nationalstrassen sind dagegen vor allem zwischen 1960 und 1980 entstanden; hier sind nur 17 Prozent älter.
  Für diese alten Brücken gilt der Höchstwert für menschliche Fehler, also der Faktor 9.

  Im Median – das ist die mittlere Brücke, wenn man alle nach dem Alter sortiert – sind beide Bestände etwa gleich alt:
  die amerikanischen Brücken 48 Jahre, die Schweizer sogar 51 Jahre.
  Der Unterschied liegt also bei den ganz alten Brücken.
]

#folie(8, zeit: "5:45–6:45")[
  Zwei weitere Merkmale erklären später den grössten Teil des Unterschieds.

  Erstens der Baustoff: In den USA ist rund ein Drittel der Brücken aus Stahl, in der Schweiz sind es fast nur Betonbrücken.
  Stahl hat den Faktor 5.67, Beton den Faktor 1.
  Bei 11 Prozent der ASTRA-Brücken fehlt allerdings die Angabe zum Baustoff; diese erhalten den Strafwert 6.67.

  Zweitens das Tragsystem: Durchlaufträger sind statisch unbestimmt.
  Fällt ein Teil aus, können sich die Lasten umlagern.
  Deshalb sind sie mit dem Faktor 0.014 sehr günstig.
  In der Schweiz ist ein Drittel der Brücken ein Durchlaufträger, in den USA nur ein Fünftel; dafür gibt es dort viele Einfeldträger.
  Die Kategorie «kein Balken» umfasst Platten, Rahmen, Bögen und Ähnliches – dort gilt dieser Faktor nicht.
]

#folie(9, puffer: "Puffer – bei Zeitnot weglassen")[
  Beim Zustand schneiden die amerikanischen Brücken deutlich schlechter ab:
  29 Prozent liegen in den Zustandsklassen 3 bis 5, in der Schweiz nur 8.5 Prozent.

  Trotzdem hat das kaum Einfluss auf die Einsturzwahrscheinlichkeit.
  Der Zustand wirkt nur über den Grundwert.
  Dort ist er zwar mit 70 Prozent gewichtet, aber die Werte aus dem Alter sind so viel grösser, dass der Altersanteil meist überwiegt.
  Das ist eine vereinfachende Festlegung der Methode, die mit meinem Betreuer so abgesprochen ist.
  Wie stark der Zustand eigentlich zählen müsste, wäre eine Frage für weitere Arbeiten.
]

#folie(10, zeit: "6:45–7:15")[
  Jetzt zu den Ergebnissen.
  Zuerst kurz, wie man die Abbildung liest:
  Auf der x-Achse ist die Einsturzwahrscheinlichkeit in Zehnerpotenzen aufgetragen – 10^-5 heisst 1 zu 100 000 pro Jahr.
  Auf der y-Achse steht der Anteil der Brücken.
  Blau sind die USA, orange die Schweiz.
  Beide Verteilungen liegen grösstenteils zwischen 10^-6 und 10^-3.

  Was fällt Ihnen auf? #regie[kurz wirken lassen, dann nächste Folie]
]

#folie(11, zeit: "7:15–8:00")[
  Schauen wir auf den gelben Bereich rechts:
  Ab 10^-3 pro Jahr spreche ich von einer hohen Einsturzwahrscheinlichkeit.
  In diesem Bereich liegen 23.3 Prozent der amerikanischen, aber nur 11.8 Prozent der Schweizer Brücken – also rund doppelt so viele.

  Beim Median ist der Unterschied viel kleiner: Die mittlere US-Brücke liegt nur 1.47-mal so hoch wie die mittlere Schweizer Brücke.
  Der Unterschied steckt also vor allem bei den hohen Werten.
  Der Median beschreibt dabei die typische Brücke.
  Für die erwartete Zahl der Einstürze zählt dagegen der Mittelwert – und der ist in den USA 3.14-mal so hoch, weil wenige sehr hohe Werte ihn nach oben ziehen.

  Damit ist der erste Teil der Umfrage aufgelöst: Wer auf die USA getippt hat, liegt richtig.
  Die spannendere Frage ist aber: Warum?
]

#folie(12, zeit: "8:00–9:00")[
  Um das zu beantworten, habe ich für jeden Faktor berechnet, wie viel ungünstiger er im Mittel bei den amerikanischen Brücken ist.
  Weil die Faktoren miteinander multipliziert werden, verwende ich dafür das geometrische Mittel.

  Den grössten Beitrag liefert das Tragsystem mit 1.80: In den USA sind nur 19 Prozent der Brücken Durchlaufträger, in der Schweiz 33 Prozent.
  An zweiter Stelle folgt der Baustoff mit 1.50, wegen der vielen Stahlbrücken – 33 Prozent in den USA, 1 Prozent in der Schweiz.

  Interessant ist die Gegenrichtung: Zustand und Alter sowie der Faktor für menschliche Fehler sind für die USA sogar günstiger.
  In der Schweiz fallen nämlich viele Brücken über ihr Normjahr in die Klasse 1967 bis 1972.

  Multipliziert man alle Faktoren, ergibt sich ein Unterschied von 2.09.
]

#folie(13, zeit: "9:00–9:45")[
  Das führt zur Kernaussage meiner Arbeit:
  Vergleicht man nur Betonbrücken oder nur Stahlbrücken miteinander, liegen die beiden Länder nahe beieinander.
  Bei Beton liegt der Median der USA 1.26-mal so hoch wie in der Schweiz, bei Stahl fast gleich hoch.

  Der Gesamtunterschied entsteht also nicht, weil gleichartige US-Brücken schlechter abschneiden,
  sondern weil die USA viel mehr alte, statisch bestimmte Stahl- und Holzbrücken haben.
  Der Unterschied liegt in der Zusammensetzung der Bestände.
  Teilt man die Brücken in Gruppen, wird das noch deutlicher: Bei den Durchlaufträgern liegen die USA sogar etwas tiefer als die Schweiz.
  Bei den alten Brücken ohne Durchlaufwirkung, also vor 1973, erreichen dagegen 58.6 Prozent der US-Brücken eine hohe Einsturzwahrscheinlichkeit, in der Schweiz 26.1 Prozent.

  Eine Einschränkung muss ich dazu sagen: Bei ASTRA gibt es nur 25 Stahl- und 27 Holz- oder Mauerwerksbrücken.
  Für diese Gruppen beruhen die Schweizer Werte also auf wenigen Brücken.
]

#folie(14, zeit: "9:45–10:30")[
  Die USA sind allerdings nicht einheitlich.
  Auf dieser Karte zeigt die Farbe, wie der Median eines Bundesstaats im Verhältnis zum Schweizer Median liegt:
  Grau heisst etwa gleich wie die Schweiz, rot höher und blau tiefer.

  Am höchsten liegen Staaten im Nordosten mit alten Brücken, zum Beispiel Massachusetts, New Jersey und Vermont.
  Jüngere Staaten im Westen und Süden liegen ähnlich wie die Schweiz; 14 von 54 Staaten und Gebieten liegen sogar darunter.
  Allgemein gilt: Je älter der Bestand, desto höher der Wert.
  Die 14 Staaten unter dem Schweizer Median umfassen immerhin 38 Prozent aller US-Brücken.
  Neben dem Alter hängt der Wert auch mit dem Anteil an Stahlbrücken zusammen.

  Die genauen Ursachen pro Staat habe ich nicht vertieft untersucht; das wäre ein Thema für eine weitere Arbeit.
]

#folie(15, zeit: "10:30–11:30")[
  Im vierten Teil geht es darum, wie belastbar diese Ergebnisse sind.
  Viele Schritte meiner Arbeit beruhen auf Annahmen.
  Deshalb habe ich in einer Sensitivitätsanalyse jede Annahme einzeln verändert – insgesamt 14 Varianten – und zusätzlich zwei ungünstige Kombinationen gerechnet.
  Jeder Punkt ist eine Variante, gelb ist der Basisfall.

  Oben sehen Sie den Anteil der Brücken ab 10^-3:
  Er liegt in allen Varianten rechts von 1, in den USA also immer höher, mindestens 1.46-mal.
  Diese Aussage ist robust.

  Unten das Median-Verhältnis: Es schwankt zwischen 0.65 und 3.50 und kehrt sich in den Kombinationen sogar um.
  Den grössten Einfluss haben die Strafwerte für fehlende Angaben, die fast nur ASTRA betreffen,
  die Grenzen beim Faktor für menschliche Fehler und die Zuordnung der Brückentypen.
  Nicht geprüft habe ich Korrelationen zwischen den Faktoren.
]

#folie(16, zeit: "11:30–12:30")[
  Bleibt die Frage, ob die Zahlen absolut stimmen.
  Dazu habe ich die berechneten Werte mit den beobachteten Einstürzen in den USA zwischen 2000 und 2012 verglichen, nach Taricska 2014.
  Die Methode ergibt rund 25- bis 36-mal mehr Einstürze, als beobachtet wurden; Stahl- und Holzbrücken werden dabei stärker überschätzt als Betonbrücken.
  Konkret ergibt die Rechnung 933 Einstürze pro Jahr, beobachtet wurden 26.
  Die Verhältnisse zwischen den Baustoffen stimmen aber: Beobachtet stürzen Stahlbrücken 5.7-mal so häufig ein wie Betonbrücken, und die berechneten Mediane liegen 6.3-mal auseinander.

  Für die Schweiz zeigen Proske und Gasparini 2026: Seit 2000 stürzt im Mittel mehr als eine Brücke pro Jahr ein, bei rund 55 000 Brücken.
  Das sind rund 2 mal 10^-5 pro Jahr.
  Der ASTRA-Mittelwert liegt 30- bis 46-mal höher.
  Die meisten dieser Einstürze betreffen Brücken im ländlichen Raum, nur selten Autobahnbrücken.

  Die beobachteten Zahlen sind eher zu tief, weil kleine Brücken kaum gemeldet werden.
  Trotzdem ist die Folgerung klar: Die Methode eignet sich nur für relative Vergleiche – so halten es auch die Autoren der Methode fest.
]

#folie(17, zeit: "12:30–14:00")[
  Damit komme ich zum Fazit und zurück zur Umfrage vom Anfang.
  Die Mehrheit hatte recht – aber nicht, weil amerikanische Brücken desselben Typs schlechter sind, sondern weil der Bestand anders zusammengesetzt ist.

  Drei Punkte möchte ich festhalten.
  Erstens: In den USA gibt es deutlich mehr Brücken mit hoher Einsturzwahrscheinlichkeit, 23 gegenüber 12 Prozent ab 10^-3 pro Jahr.
  Diese Aussage hält in allen geprüften Varianten.
  Zweitens: Die Ursache ist der Bestand, also die vielen alten, statisch bestimmten Stahl- und Holzbrücken.
  Bei gleichem Baustoff sind die Werte ähnlich.
  Drittens: Die Ergebnisse dürfen nur relativ gedeutet werden, weil die Absolutwerte rund 30-mal zu hoch sind.
  Nicht geprüft sind dabei Korrelationen zwischen den Faktoren.

  Was heisst das für das Erhaltungsmanagement?
  Ein Vergleich zwischen Betreibern ist möglich.
  Die Unterschiede liegen im Bestand, und die Datenqualität bestimmt, wie genau der Vergleich ist.
  Deshalb lohnt es sich, die Datenbanken anzugleichen: Das NBI sollte das Normjahr erfassen, und bei ASTRA sollten Überführung und Baustoff vollständig erfasst sein.

  Als nächste Schritte sehe ich, die Methode an beobachtete Einstürze zu kalibrieren und für den Faktor menschliche Fehler amerikanische Normgenerationen zu verwenden.
]

#folie(18, zeit: "14:00–15:00")[
  Vielen Dank für Ihre Aufmerksamkeit.
  Ich freue mich jetzt auf Ihre Fragen und auf die Diskussion.

  #regie[Falls niemand fragt:] Ich gebe gerne eine Frage in die Runde:
  Sollte man die Methode an die beobachteten Einsturzhäufigkeiten kalibrieren – und was würde sich dann am Vergleich ändern?

  #regie[Backup-Folien 21–28 hinter den Quellen: Faktortabelle, Zustand, K#sub[1], Sensitivität, Gipfel, Grenzen, Empfehlungen, Rangliste – Nummer tippen + Enter.]
]
