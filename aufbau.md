# Aufbau des Berichts (Entwurf)

> Untersuchungsgegenstand: **Einsturzwahrscheinlichkeit** amerikanischer Strassenbrücken (NBI) im Vergleich mit Schweizer Brücken (ASTRA). Das finanzielle Risiko (Schadenskosten) ist nicht Teil der Arbeit.

Ohne Nummer vor Kapitel 1: Management Summary, Inhaltsverzeichnis.
Die Kapitel 9 bis 15 nummeriert die Vorlage `typst/vorlage/bfh.typ` automatisch; fehlt ein Verzeichnis, rücken die folgenden Nummern nach.

1. **Einleitung**
   - Ausgangslage: alternde Brückenbestände, Erhaltung statt Neubau
   - Zielsetzung und Forschungsfragen
   - Abgrenzung (nur Einsturzwahrscheinlichkeit, Umgang mit Durchlässen, betrachtete Staaten)
2. **Grundlagen**
   - Risiko, Versagenswahrscheinlichkeit, Einsturzhäufigkeit, Einsturzwahrscheinlichkeit
   - Einsturzursachen aus Einsturzdatenbanken (Taricska, IABSE)
   - Konzept der Korrekturfaktoren (Proske et al. 2020), Übersicht K_1–K_13 ohne Zahlenwerte
   - Zustands- und Alterungsmodell in KUBA (H1, H2)
   - Bisherige Anwendungen und Vergleiche (SBB, ASTRA, Proske & Sarokhan)
3. **Datengrundlagen**
   - ASTRA/KUBA-Datenbank
   - National Bridge Inventory (Aufbau, Erfassungsumfang, Codierung, Record Types)
   - Gegenüberstellung der Bestände (Anzahl, Baujahre, Baustoffe, Typen, Zustände)
4. **Methodik**
   - Berechnungsformel und verwendeter Faktorsatz
   - Datenaufbereitung (Parquet, Bereinigung, Filter)
   - Mapping NBI → KUBA-Kategorien, Faktor für Faktor
   - Annahmen bei fehlenden Daten
   - Umsetzung in Python (Vektorisierung, Verifikation am ASTRA-Referenzergebnis)
5. **Ergebnisse**
   - Basisfall USA
   - Vergleich USA–Schweiz (Histogramme, normierte Mediane)
   - Auswertung nach Baustoff, Brückentyp und Alter
   - Unterauswahlen (Bundesstaaten, Eigentümer, Klima)
6. **Sensitivitätsanalyse**
   - Definition der Varianten
   - Ergebnisse und Robustheit der Aussagen
   - Zusammenfassung
7. **Diskussion**
   - Interpretation der Unterschiede
   - Plausibilisierung mit beobachteten Einstürzen
   - Grenzen der Methode und der Daten
   - Empfehlungen zur Datenharmonisierung
8. **Fazit und Ausblick**
   - Zusammenfassung der Kernaussagen
   - Möglicher Ausbau: Korrelationen zwischen Faktoren, Risikobetrachtung, weitere Länder (Österreich, Japan)
9. **Abbildungsverzeichnis** (automatisch, erscheint erst mit der ersten Abbildung)
10. **Tabellenverzeichnis** (automatisch)
11. **Glossar** (automatisch aus `typst/glossar.typ`)
12. **Literaturverzeichnis** (automatisch aus `typst/bibliography.bib`)
13. **Anhang**
    - Vollständige Mapping-Tabellen
    - Annahmen-Log
    - Beschreibung des Codes und Anleitung zur Reproduktion
    - KI-Log
    - Zusätzliche Auswertungen
14. **Selbständigkeitserklärung** (aus der Vorlage)
15. **KI-Hilfsmittelverzeichnis** (aus der Vorlage, zum Schluss aus `ki-log.md` befüllen)
