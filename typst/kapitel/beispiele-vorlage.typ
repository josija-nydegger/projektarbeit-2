// =============================================================================
//  Beispiele der Vorlage – wird NICHT in main.typ eingebunden.
//  Dient nur als Nachschlagewerk für die Formatierung.
//  Zum Ansehen vorübergehend in main.typ einbinden:
//  #include "kapitel/beispiele-vorlage.typ"
// =============================================================================

#import "../vorlage/bfh.typ": gls

= Beispiele der Vorlage

== Listen

+ Nummerierung
+ Nummerierung
  + Nummerierung
+ Nummerierung

- Aufzählung
- Aufzählung
  - Aufzählung
- Aufzählung

== Zitat und Fussnoten

#quote(attribution: [Max Muster])[Ipiet as expe idias iliquat ioribus ma poritatibus voluptiis simusam, quam aut qui to ereped quibus mod etum et vent.]

Ibusci#footnote[Corerum quatia endebitatiae earum ipietur.] aut laudisitis#footnote[Et ut aut isti repuditis qui ium.] et as dolupta spienimi.

== Überschriften

=== Überschrift 3
==== Überschrift 4
===== Überschrift 5

== Glossar

Eine #gls("api") ist …

== Abbildung und Tabelle

// Bildpfade sind relativ zu DIESER Datei
#figure(
  image("../bilder/testbild.jpg", width: 55.5mm),
  caption: [Et ut aut isti repuditis qui ium],
) <fig:testbild>

Wie @fig:testbild zeigt, … Die Werte stehen in @tab:werte.

#figure(
  table(
    columns: (1fr, 1fr, 1fr, 1fr),
    table.header(table.cell(colspan: 4)[Tabellenkopf]),
    [w], [x], [y], [z],
    [1], [1000], [12.5 %], [12.5 %],
    [2], [1000], [12.5 %], [12.5 %],
  ),
  caption: [Et ut aut isti repuditis qui ium],
) <tab:werte>
