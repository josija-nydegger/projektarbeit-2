// Glossar: Schlüssel -> (begriff, beschreibung)
// Im Text verwenden mit #gls("schluessel"). Das Glossar wird alphabetisch
// sortiert und zeigt die Seite der ersten Verwendung.
#let glossar-eintraege = (
  astra: (begriff: "ASTRA", beschreibung: [Bundesamt für Strassen, Schweiz]),
  kuba: (begriff: "KUBA", beschreibung: [Kunstbauten und Tunnel, Datenbank des ASTRA mit den Brücken, Tunnel und Stützbauwerken der Nationalstrassen]),
  referenzprogramm: (begriff: "Referenzprogramm", beschreibung: [Im ASTRA-Projekt entwickeltes Python-Programm (`BridgeRisks.py`), das aus den Daten der Datenbank KUBA die Einsturzwahrscheinlichkeit der ASTRA-Brücken berechnet; Quelle der Faktorwerte und des Referenzergebnisses dieser Arbeit]),
  fhwa: (begriff: "FHWA", beschreibung: [Federal Highway Administration, US-Bundesbehörde für Strassen]),
  nbi: (begriff: "NBI", beschreibung: [National Bridge Inventory, Brückendatenbank der FHWA]),
)
