# Annahmen

Alle Annahmen der Berechnung mit fortlaufender ID.
Im Code und im Bericht wird auf die ID verwiesen (z. B. `A05`).
IDs werden nie neu vergeben; überholte Annahmen erhalten den Status „ersetzt durch Axx".

Status:
- **KUBA**: aus dem Referenzcode übernommen (`reference/kuba/BridgeRisks.py`, `KUBA.py`), für NBI noch zu bestätigen
- **offen**: Entscheid ausstehend (Betreuer oder Student)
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
| A10 | K_13 Erdbeben | Schweiz: Brücken ausserhalb einer Erdbebenzone werden Zone Z2 zugeordnet. USA: Vorgehen offen (USGS-Gefährdungskarte nachbauen oder K_13 = 1 für beide Datensätze). | `BridgeRisks.__getCollapseProbabilityIncreasingFactor()` | offen | ja |
| A11 | Datensatz ASTRA | KUBA überspringt Brücken mit leerer Geometrie (laut Kommentar: fehlende Koordinaten). Ob `NaN`-Koordinaten tatsächlich als leer erkannt werden, ist beim Regressionstest zu prüfen. | `KUBA.__load_bridge()` (`point.is_empty`) | KUBA | – |
| A12 | Datensatz NBI | Umgang mit Durchlässen (`STRUCTURE_TYPE_043B == 19`): ausschliessen oder separat auswerten. | Abhängig davon, ob der ASTRA-Datensatz Durchlässe enthält | offen | ja |
