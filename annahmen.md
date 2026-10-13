# Annahmen

Alle Annahmen der Berechnung mit fortlaufender ID.
Im Code und im Bericht wird auf die ID verwiesen (z. B. `A05`).
IDs werden nie neu vergeben; überholte Annahmen erhalten den Status „ersetzt durch Axx".

Status:
- **KUBA**: aus dem Referenzcode übernommen (`reference/kuba/BridgeRisks.py`, `KUBA.py`), für NBI noch zu bestätigen
- **offen**: Entscheid ausstehend (Betreuer oder Student)
- **entschieden**: Entscheid des Studenten (mit Datum), Bestätigung durch Betreuer noch möglich
- **bestätigt**: mit Betreuer abgesprochen
- **ersetzt durch Axx**: nicht mehr gültig

| ID | Bereich | Annahme | Begründung / Quelle | Status | Sensitivität |
|---|---|---|---|---|---|
| A01 | Alter | Das Alter wird als Bezugsjahr minus Baujahr berechnet. KUBA verwendet das aktuelle Kalenderjahr; für Reproduzierbarkeit wird ein festes Bezugsjahr benötigt. | `BridgeRisks.getAge()` nutzt `datetime.now().year` | offen (welches Bezugsjahr?) | – |
| A02 | K_1 menschliche Fehler | Normjahr aus der Belastungsnorm; fehlt es, wird das Baujahr verwendet; fehlen beide, gilt der ungünstigste Wert 9. | `BridgeRisks.getHumanErrorFactor()` | KUBA | – |
| A03 | P_f·K_4 Zustand/Alter | Unbekannte Zustandsklasse → H1 = 3e-5 (ungünstigster Wert); unbekanntes oder negatives Alter → H2 = 1.019e-4 (ungünstigster Wert). | `BridgeRisks.__getConditionFactorH1/H2()` | KUBA | – |
| A04 | K_3 statische Bestimmtheit | Faktor nur für Einfeld- und Gerberträger (1) und Durchlaufträger (0.014); alle anderen Typen erhalten keinen Faktor (= 1). | `BridgeRisks.getStaticalDeterminacyFactor()` | KUBA | – |
| A05 | K_6 Überführung | Unbekannte Überführung → 8.7 (Gewässer, ungünstigster Wert). | `BridgeRisks.getOverpassFactor()` | KUBA | – |
| A06 | K_7 Spannweite | Fallback: grösste Spannweite → Spannweite → Länge → 25 m. | `KUBA.py`, Abschnitt K_7 | KUBA | – |
| A07 | K_8 Brückentyp | Unbekannter Brückentyp → 0.4. | `BridgeRisks.getBridgeTypeFactor()` | KUBA | – |
| A08 | K_9 Baustoff | Unbekannter Baustoff oder „Andere Bauart" → 6.67 (ungünstigster Wert). | `BridgeRisks.getMaterialFactor()` | KUBA | – |
| A09 | K_11 Robustheit | K_11 = 1 für alle Brücken. | Code-Kommentar „changed after meeting of 2024-07-22" in `BridgeRisks.getRobustnessFactor()` | KUBA | – |
| A10 | K_13 Erdbeben | K_13 = 1 für NBI und ASTRA; Erdbeben gehört nicht zu den ersten Kernparametern. Die KUBA-Referenz rechnet für ASTRA mit K_13 ≠ 1 (Erdbebenzonen, Erdbebenüberprüfung, Schiefe), was beim Regressionstest zu berücksichtigen ist. | Entscheid Student; KUBA-Logik in `BridgeRisks.getEarthQuakeZoneFactor()` | entschieden (2026-10-09) | ja (spätere Variante mit K_13) |
| A11 | Datensatz ASTRA | KUBA überspringt Brücken mit leerer Geometrie (laut Kommentar: fehlende Koordinaten). Ob `NaN`-Koordinaten tatsächlich als leer erkannt werden, ist beim Regressionstest zu prüfen. | `KUBA.__load_bridge()` (`point.is_empty`) | KUBA | – |
| A12 | Datensatz NBI | Umgang mit Durchlässen (`STRUCTURE_TYPE_043B == 19`): ausschliessen oder separat auswerten. Im NBI 2024 sind es 147 782 von 623 903 Datensätzen mit Record Type 1. | Der ASTRA-Datensatz enthält 17 Brückentypen, keiner heisst „Durchlass" (`notebooks/astra_rohdaten_sichtung.py`); das spricht für Ausschliessen | offen | ja |
| A13 | Datensatz NBI | Verwendet wird das NBI 2024 mit allen Staaten (`data/raw/2024AllRecordsDelimitedAllStates.txt`). Die Datei enthält 54 State Codes: 50 Bundesstaaten, District of Columbia sowie Puerto Rico (72), Guam (66) und Virgin Islands (78). Ob die drei Territorien in der Auswertung bleiben, ist offen. | Entscheid Student; Datei geprüft am 2026-10-09 | entschieden (2026-10-09), Territorien offen | – |
| A14 | Umfang | Vergleich vorerst nur mit ASTRA (Schweiz), nicht mit deutschen Brücken. | Entscheid Student | entschieden (2026-10-09) | – |
| A15 | Datensatz NBI | Die eine Zeile mit 124 statt 123 Feldern (Zeile 542 169, Brücke `000000000021795`, Pennsylvania) wird repariert, indem die Felder 99 und 100 zu `OTHR_STATE_STRUC_NO_099` zusammengefügt werden. Die Brücke bleibt im Datensatz. | Ursache: Komma ohne Anführungszeichen im Feldinhalt `1sDPG,2sDIB`; alle Felder davor sind korrekt, alle danach um eine Stelle verschoben | offen (Vorschlag) | – |