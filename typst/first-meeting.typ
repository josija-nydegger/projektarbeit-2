#import "@preview/lilaq:0.6.0" as lq
#import "@preview/wrap-it:0.1.1": wrap-content
#import "@preview/meander:0.4.1"
#import "@preview/zebraw:0.6.1": *
#show: zebraw

  // Eigene Funktion mit deinem Standard-Abstand
  #let my-placed(pos, img, ..args) = meander.placed(
    pos, 
    boundary: meander.contour.margin(0.5cm), 
    img,
    ..args
  )

  
#set page( numbering: "1")
#set text(font: "New Computer Modern", lang: "de", region: "ch")
#show raw: set text(font: "courier prime", size: 10pt)
#set smartquote(quotes: "“”")

#set heading(numbering: "1.")
#show heading: it => {
  it
  if it.level == 1 {
    v(1.5em)
  } else {
    v(0.5em)
  }
}
#set par(justify: true)

//GLEICHUNGEN NUMMERIEREN
#set math.equation(numbering: "1")

// GRAFIKEN
#import "@preview/cetz:0.4.2"

//PLOTS
#import "@preview/lilaq:0.6.0" as lq

//EINHEITEN
#import "@preview/unify:0.7.1": num,qty,numrange,qtyrange

//QR-CODES
//import "@preview/rustycure:0.2.0": qr-code
//#import "@preview/tiaoma:0.3.0"
//#import "@preview/codetastic:0.2.2": ean13, qrcode
#import "@preview/cades:0.3.1": qr-code

// TABELLEN
  // 1. Standard-Gitterlinien entfernen und Abstände anpassen
  #set table(
    stroke: none,
    align: left + horizon,
    inset: (x: 0.5em, y: 0.7em) // Etwas mehr Platz in den Zellen
  )
  
  // 2. Dicke Linien oben (toprule) und unten (bottomrule)
  #show table: it => block(
    stroke: (top: 1.2pt, bottom: 1.2pt),
    it
  )
  
  // 3. Dünne Linie unter der Kopfzeile (midrule)
  // Wir geben gezielt allen Zellen der ersten Zeile (y: 0) einen unteren Rahmen
  #set table(stroke: (_, y) => if y == 0 { (bottom: 0.8pt)} )
  #show table.cell.where(y: 0):set text(weight: "bold")

// --- ENDE DER EINSTELLUNGEN ---


/*
// BEISPIEL-TABELLE
#figure(
  table(
    columns: 3,
    table.header[Knoten][Normalkraft $bold(N)$][Querkraft $V$],
    [A], [150 kN], [45 kN],
    [B], [-50 kN], [20 kN],
    [C], [0 kN], [-65 kN],
    [D], [test], [-]
  ),
  caption: [Training regimen for Marathon],
)
*/

#align(center)[
#title[ERSTE BESPRECHUNG]
#v(1em)
Josija Nydegger\
Projektarbeit 2\
Preparation - #datetime.today().display()\
josija.nydegger\@student.bfh.ch
]
#v(3em)

//INHALTSVERZEICHNIS
#outline(depth: 2)

= Vorgehen, grober Plan

+ Einarbeitung, Recherche
+ Methode verstehen
+ Python sichten und nachvollziehen, allenfalls anpassen
+ Daten sichten (Struktur, Umfang, Qualität)
+ Berechnung (Risikobewertung)
+ Interpretation
+ allenfalls Vergleich mit CH, DE


= Erwartungen

Welche Erwartungen haben Sie an mich?

Erwartungen an Betreuer:

- regelmässige Treffen
- ehrliches Feedback
- Unterstützung bei Fragen

= Fragen Erstes Meeting

- wie oft treffen wir uns? Vor Ort? Per Teams?

- inwiefern kann/soll das Python angepasst werden? Nur entsprechendes Matching oder auch vertiefter?

- Wie und in welchem Format erhalte ich die Datenbank? -> CSV, Excel, SQL, JSON, parquet?

- Gibt es Auflagen bezüglich der Vertraulichkeit? GitHub, KI, Speicherort?

- Welche Kennzahlen und Darstellungen wereden erwartet?

- Vergleich mit CH, DE nice to have oder schon zu Beginn klares Ziel?

- Formale Vorgaben (bfh Template nötig oder ok per *Typst* nachbilden oder "Paper-Design" à la Arxiv)?

- Welche Meilensteine und Termine gibt es?

- Was bedeutet Publikation für mich?

- Arbeit als Bachelorthesis weiterführen?

- Schriftliche Vereinbarung zu Beginn?

- wie erfolgt Projektausgabe?


