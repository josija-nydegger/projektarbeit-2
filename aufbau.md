# Aufbau des Berichts (Entwurf)

> Untersuchungsgegenstand: **Einsturzwahrscheinlichkeit** amerikanischer Strassenbrücken (NBI) im Vergleich mit Schweizer Brücken (ASTRA). Das finanzielle Risiko (Schadenskosten) ist nicht Teil der Arbeit.

1. **Einleitung**
   - Ausgangslage: alternde Brückenbestände, Erhaltung statt Neubau
   - Zielsetzung und Forschungsfragen
   - Abgrenzung (nur Einsturzwahrscheinlichkeit, Umgang mit Durchlässen, betrachtete Staaten)
2. **Grundlagen**
   - Versagenswahrscheinlichkeit, Einsturzhäufigkeit, Einsturzwahrscheinlichkeit
   - Konzept der Korrekturfaktoren (Proske et al. 2020)
   - Alterungsmodelle
   - Bisherige Anwendungen und Vergleiche (SBB, ASTRA, Proske & Sarokhan, China)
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
   - Einfluss der Alterungsmodelle
   - Unterauswahlen (Bundesstaaten, Eigentümer, Klima)
6. **Sensitivitätsanalyse**
   - Definition der Varianten
   - Ergebnisse und Robustheit der Aussagen
7. **Diskussion**
   - Interpretation der Unterschiede
   - Plausibilisierung mit beobachteten Einstürzen
   - Grenzen der Methode und der Daten
   - Empfehlungen zur Datenharmonisierung
8. **Fazit und Ausblick**
   - Zusammenfassung der Kernaussagen
   - Möglicher Ausbau: Korrelationen zwischen Faktoren, Risikobetrachtung, weitere Länder (Österreich, Japan)
9. **Verzeichnisse**
   - Literatur, Abbildungen, Tabellen, Abkürzungen
10. **Anhang**
    - Vollständige Mapping-Tabellen
    - Annahmen-Log
    - Beschreibung des Codes und Anleitung zur Reproduktion
    - KI-Log
    - Zusätzliche Auswertungen
