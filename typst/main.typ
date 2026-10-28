// =============================================================================
//  Hauptdokument – hier nur Einstellungen und Reihenfolge der Kapitel.
//  Formatierung: vorlage/bfh.typ   Kapitel: kapitel/*.typ
// =============================================================================

#import "vorlage/bfh.typ": *
#import "glossar.typ": glossar-eintraege

#show: bfh-arbeit.with(
  titel: [Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken],
  autor: "Vorname Nachname",
  fusszeile: [Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken, Version 1.0, 22.09.2026],
  erste-seitenzahl: 2,             // Titelseite (PDF) ist Seite 1
  glossar: glossar-eintraege,
)

#management-summary[
  #include "kapitel/00-management-summary.typ"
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
  zitierstil: "apa",               // z. B. "ieee", "harvard-cite-them-right"
)

#include "kapitel/13-anhang.typ"

#selbststaendigkeitserklaerung()
