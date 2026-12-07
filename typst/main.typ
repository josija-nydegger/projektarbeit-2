// =============================================================================
//  Hauptdokument – hier nur Einstellungen und Reihenfolge der Kapitel.
//  Formatierung: vorlage/bfh.typ   Kapitel: kapitel/*.typ
// =============================================================================

#import "vorlage/bfh.typ": *
#import "glossar.typ": glossar-eintraege

#show: bfh-arbeit.with(
  titel: [Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken],
  autor: "Josija Nydegger",
  fusszeile: [Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken, Arbeitsversion, 07.12.2026],
  erste-seitenzahl: 2,             // Titelseite (PDF) ist Seite 1
  glossar: glossar-eintraege,
)

#abstract[
  #include "kapitel/00-abstract.typ"
]

#inhaltsverzeichnis()

// Kapitel gemäss aufbau.md
#include "kapitel/01-einleitung.typ"
#include "kapitel/02-grundlagen.typ"
#include "kapitel/03-datengrundlagen.typ"
#include "kapitel/04-methodik.typ"
#include "kapitel/05-ergebnisse.typ"
#include "kapitel/06-sensitivitaetsanalyse.typ"
#include "kapitel/07-diskussion.typ"
#include "kapitel/08-fazit-ausblick.typ"

// 9-12 Verzeichnisse (Abbildungen, Tabellen, Glossar, Literatur)

#verzeichnisse(
  literatur: read("bibliography.bib", encoding: none),
  zitierstil: "ieee",              // Vorgabe Projektarbeit 2 (Moodle: „Richtig zitieren nach IEEE“)
)

#include "kapitel/13-anhang.typ"

#selbststaendigkeitserklaerung()
