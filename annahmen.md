# Annahmen

Alle Annahmen der Berechnung mit fortlaufender ID.
Im Code und im Bericht wird auf die ID verwiesen (z. B. `A05`).
IDs werden nie neu vergeben; überholte Annahmen erhalten den Status „ersetzt durch Axx".

Quellen:
- KUBA-Code: `reference/kuba/BridgeRisks.py`, `reference/kuba/KUBA.py`
- Quelldokument: `reference/kuba/ASTRA-Bericht.pdf` (Proske & Standtke, Entwurf ASTRA-Dokumentation 82025, unveröffentlicht), Seitenzahlen gemäss PDF
- Sitzung mit dem Betreuer vom 14.10.2026: `meetings/2026-10-14.md`

Status:
- **KUBA**: aus dem Referenzcode übernommen, für NBI noch zu bestätigen
- **offen**: Entscheid ausstehend (Betreuer oder Student)
- **entschieden**: Entscheid des Studenten (mit Datum), Bestätigung durch Betreuer noch möglich
- **bestätigt**: mit Betreuer abgesprochen (mit Datum)
- **ersetzt durch Axx**: nicht mehr gültig

## Vorgehen aus KUBA (gilt für ASTRA und NBI)

| ID | Bereich | Annahme | Begründung / Quelle | Status | Sensitivität |
|---|---|---|---|---|---|
| A01 | Alter | Alter = aktuelles Kalenderjahr minus Baujahr, wie in KUBA. Die Ergebnisse ändern sich deshalb von Jahr zu Jahr; das Rechenjahr wird mit den Ergebnissen gespeichert, ASTRA und NBI werden im selben Lauf gerechnet. | `BridgeRisks.getAge()` nutzt `datetime.now().year` | bestätigt (2026-10-14) | – |
| A02 | K_1 menschliche Fehler | Normjahr aus der Belastungsnorm; fehlt es, wird das Baujahr verwendet; fehlen beide, gilt der ungünstigste Wert 9. | `BridgeRisks.getHumanErrorFactor()`; Quelldokument S. 43, Tab. 3.21 | bestätigt (2026-10-14) | – |
| A03 | P_f·K_4 Zustand/Alter | Unbekannte Zustandsklasse und Zustandsklasse 9/91 → H1 = 3e-5 (ungünstigster Wert); unbekanntes, negatives oder als −1 erfasstes Baujahr → H2 = 1.019e-4 (ungünstigster Wert). | `BridgeRisks.__getConditionFactorH1/H2()`; Quelldokument S. 44, Tab. 3.23 und 3.24 | bestätigt (2026-10-14) | – |
| A04 | K_3 statische Bestimmtheit | Faktor nur für Einfeld- und Gerberträger (1) und Durchlaufträger (0.014); alle anderen Typen und Brücken ohne Angabe erhalten 1. | `BridgeRisks.getStaticalDeterminacyFactor()`; Quelldokument S. 43, Tab. 3.22 | bestätigt (2026-10-14) | ja |
| A05 | K_6 Überführung | Unbekannte Überführung → 8.7 (Gewässer, ungünstigster Wert). Bei ASTRA betrifft das 79 % der Brücken; so belassen. | `BridgeRisks.getOverpassFactor()`; Quelldokument S. 45, Tab. 3.25 | bestätigt (2026-10-14) | – |
| A06 | K_7 Spannweite | Fallback: grösste Spannweite → Spannweite → Länge → 25 m. | `KUBA.py`, Abschnitt K_7 | bestätigt (2026-10-14) | – |
| A07 | K_8 Brückentyp | Unbekannter Brückentyp → 0.4. | `BridgeRisks.getBridgeTypeFactor()` | bestätigt (2026-10-14) | – |
| A08 | K_9 Baustoff | Unbekannter Baustoff oder „Andere Bauart" → 6.67 (ungünstigster Wert). | `BridgeRisks.getMaterialFactor()` | bestätigt (2026-10-14) | – |
| A09 | K_11 Robustheit | K_11 = 1 für ASTRA und NBI. Grund: Robustheit ist über die Normgeneration bereits in K_1 enthalten (vollständige Korrelation angenommen). | Code-Kommentar in `BridgeRisks.getRobustnessFactor()`; Quelldokument S. 48, Tab. 3.29; Betreuer | bestätigt (2026-10-14) | – |
| A10 | K_13 Erdbeben | K_13 = 1 für ASTRA und NBI; Erdbeben gehört nicht zu den ersten Kernparametern. Die KUBA-Referenz rechnet für ASTRA mit K_13 ≠ 1, was beim Regressionstest zu berücksichtigen ist. | Entscheid Student, vom Betreuer bestätigt | bestätigt (2026-10-14) | ja (spätere Variante mit K_13) |
| A11 | Datensatz ASTRA | KUBA überspringt Brücken mit leerer Geometrie (laut Kommentar: fehlende Koordinaten, 8 Brücken). Ob `NaN`-Koordinaten tatsächlich als leer erkannt werden, ist beim Regressionstest zu prüfen. | `KUBA.__load_bridge()` (`point.is_empty`) | KUBA | – |
| A16 | Alter | Massgebend ist nur das Baujahr; Umbau- oder Instandsetzungsjahre werden nicht berücksichtigt. KUBA liest das Datum der letzten Erhaltungsmassnahme nur für Anzeige und Grafiken ein, nicht für P_c. | `KUBA.py` Z. 835–847, `BridgePlots.py`; Quelldokument S. 52 („Instandsetzung nicht programmtechnisch umgesetzt"); Betreuer | bestätigt (2026-10-14) | – |
| A17 | Alterungsmodell | Verwendet wird nur das Alterungsmodell aus KUBA (H2-Tabelle), keine weiteren Varianten. | Quelldokument S. 45, Tab. 3.24; Betreuer | bestätigt (2026-10-14) | – |

## NBI-spezifisch

| ID | Bereich | Annahme | Begründung / Quelle | Status | Sensitivität |
|---|---|---|---|---|---|
| A12 | Durchlässe | Durchlässe (`STRUCTURE_TYPE_043B == 19`, 147 782 Datensätze) werden ganz ausgeschlossen. Die Abgrenzung erfolgt im NBI über die Kategorie, nicht über die Länge. | ASTRA kennt keinen Typ „Durchlass"; Betreuer. Hinweis: 16 ASTRA-Objekte heissen „Durchlass", sind aber als Rahmen, Platte oder Gewölbe erfasst und bleiben drin | bestätigt (2026-10-14) | ja |
| A13 | Datensatz NBI | NBI 2024 mit allen 54 State Codes: 50 Bundesstaaten, District of Columbia, Puerto Rico (72), Guam (66) und Virgin Islands (78). Die Territorien werden normal berücksichtigt. | `data/raw/2024AllRecordsDelimitedAllStates.txt`; Betreuer | bestätigt (2026-10-14) | – |
| A14 | Umfang | Vergleich vorerst nur mit ASTRA (Schweiz), nicht mit deutschen Brücken. | Entscheid Student | entschieden (2026-10-09) | – |
| A15 | Datensatz NBI | Die eine Zeile mit 124 statt 123 Feldern (Zeile 542 169, Brücke `000000000021795`, Pennsylvania) wird repariert, indem die Felder 99 und 100 zu `OTHR_STATE_STRUC_NO_099` zusammengefügt werden. Die Brücke bleibt im Datensatz. | Ursache: Komma ohne Anführungszeichen im Feldinhalt `1sDPG,2sDIB`; alle Felder davor sind korrekt, alle danach um eine Stelle verschoben. Reparatur nach dem Einlesen kurz prüfen | entschieden (2026-10-15) | – |
| A24 | Datensatz NBI | Staat plus Brückennummer ist nicht eindeutig: Zwei Paare unterschiedlicher Brücken teilen sich die Nummer (Massachusetts `N100108PDDOTNBI`, Virginia `000000000001826`). Beide Brücken jedes Paars bleiben im Datensatz; Brücken werden über die Zeile identifiziert, nicht über die Nummer. | Unterschiedliche Lage, Baujahr und Länge, also keine Doppelerfassung; `tests/test_nbi_clean.py` | bestätigt (2026-10-25) | – |
| A18 | Zustand (H1) | NBI-Noten werden gemäss Betreuer auf ASTRA-Zustandsklassen umgerechnet: 9, 8 → 1; 7, 6 → 2; 5 → 3; 4, 3 → 4; 2, 1 → 5. Tabelle: `mappings/zustand_nbi_astra.csv`. | Excel „Umrechnung Zustandsklassen Schweiz-USA" (Betreuer, über Sicherheitsindizes nach Hajdin et al. 2018, Flanigan et al. 2020, Davis-McDaniel 2011) | bestätigt (2026-10-14) | ja |
| A19 | Zustand (H1) | Massgebend ist `LOWEST_RATING`, die tiefste Note aus Fahrbahn (`058`), Überbau (`059`), Unterbau (`060`) und Durchlass (`062`). | Entspricht der dominierenden Einzelkomponente; fehlt nur bei 686 Brücken | entschieden (2026-10-15) | ja (nur Überbau `059`) |
| A20 | Zustand (H1) | NBI-Note 0 („failed", 799 Brücken) fehlt in der Tabelle des Betreuers und wird Klasse 5 zugeordnet; Note „N" oder leer gilt als unbekannt → ungünstigster Wert (A03). | Note 0 ist schlechter als 1; Vorgehen bei fehlenden Werten wie KUBA | entschieden (2026-10-15) | – |
| A21 | K_1 menschliche Fehler | Für NBI gelten dieselben Klassengrenzen wie für ASTRA (Schweizer Normgenerationen 1967, 1973, 1979, 1985, 2003). Da das NBI kein Normjahr enthält, wird immer das Baujahr verwendet. Diese Vereinfachung ist im Bericht zu dokumentieren und zu diskutieren. | Betreuer; bei ASTRA ist für 90 % der Brücken eine Belastungsnorm erfasst, im NBI gibt es kein entsprechendes Feld | bestätigt (2026-10-14) | ja |
| A22 | K_9 Baustoff | NBI `043A` = 9 (Aluminium, Schmiede- oder Gusseisen, 2 359 Brücken) wird wie Stahl behandelt (5.67, siehe A25). | Betreuer | bestätigt (2026-10-14) | – |
| A23 | K_8 Brückentyp | NBI-Typen (`043B`) werden wo möglich nach der Bezeichnung den KUBA-Gruppen zugeordnet (z. B. Slab → Platte, Beam → Balken). Zuordnung je Code: `mappings/brueckentyp_nbi.csv`; nicht eindeutige Typen siehe A26 und A27. | Betreuer | bestätigt (2026-10-14), Zuordnung je Code entschieden (2026-10-27) | ja |
| A25 | K_9 Baustoff | Stahl erhält im Basisfall 5.67 wie im KUBA-Code. Das Quelldokument nennt 3.67 (gesenkt, weil alte Stahlfachwerke in der Schweiz selten sind); diese Begründung trifft auf die USA nicht zu. 3.67 wird als Variante gerechnet. Betrifft 156 243 NBI-Brücken (`043A` = 3/4) und 2 359 mit `043A` = 9. | `BridgeRisks.getMaterialFactor()` gibt 5.67 zurück; Quelldokument S. 48, Tab. 3.28; Regressionstest braucht den Code-Wert | entschieden (2026-10-27), mit Betreuer zu klären | ja (3.67) |
| A26 | K_8 Brückentyp | Basisfall: nur die KUBA-Gruppen (Platte, Balken, Bogen, Rahmen, Andere, Hängebrücke, Unbekannt), damit ASTRA und NBI denselben Faktorsatz haben. Variante: Für US-Typen, die in Tab. 3.27 eigene Werte haben, aber im KUBA-Code fehlen, gelten diese Werte (Kastenbalken 0.04, Brücke mit Querträgern 0.04, Rippenplatte 1.2, Fachwerk 2.2/3.6, Zugbrücke 1.0, orthotrope Platte 3.21). Spalte `k8_gruppe_variante` in `mappings/brueckentyp_nbi.csv`. Tee Beam (`04`, 35 027 Brücken) ist unsicher: Basisfall Balken, Variante Rippenplatte. | Quelldokument S. 46–47, Tab. 3.27; Kastenträger (70 645 Brücken) unterscheiden sich zwischen den Varianten um den Faktor 25 | entschieden (2026-10-27), mit Betreuer zu klären | ja |
| A27 | K_8 Brückentyp | Grenzfälle `043B`: `00` Other (2 908) → Andere (3), weil der Typ bekannt ist; `20` Mixed types (38, laut Coding Guide nur für Anschlussfelder zulässig), `18` Tunnel und leere Angabe (26) → Unbekannt (0.4, A07); `22` Channel Beam (16 273) → Balken; `08` Orthotropic (36) → Balken, weil das Quelldokument die orthotrope Platte über den Baustoff Stahl erfasst. | Coding Guide S. 25; Quelldokument S. 46–47 | entschieden (2026-10-27) | – |
| A28 | K_3 statische Bestimmtheit | K_3 gilt wie in KUBA nur für Brücken der K_8-Gruppe Balken (Basisfall-Zuordnung, auch in der Variante K_8). Durchlaufträger sind die Codes `043A` = 2, 4, 6 („continuous“), alle anderen gelten als Einfeldträger (1); Gerberträger sind im NBI nicht erkennbar, haben aber denselben Faktor. Ist ein Durchlaufträger mit nur einem Feld erfasst (`045` = 1, 3 163 Brücken), gilt er als Einfeldträger (ungünstigster Wert). Durchlaufende Platten erhalten wie ASTRA-Plattenbrücken 1. | Quelldokument S. 43, Tab. 3.22; `BridgeRisks.getStaticalDeterminacyFactor()`; Coding Guide S. 24 | entschieden (2026-10-27) | ja |
| A29 | K_6 Überführung | `042B`: 1–4 (Strasse, Bahn, Fuss/Velo, Kombination) → Verkehr (5); 5–8 (Gewässer und alle Kombinationen mit Gewässer) und 9 Relief for waterway (4 082) → Wasser (8.7); 0 Other (3 867) → „Überquert anderes“ (5); leer (26) → 8.7 (A05). Tabelle: `mappings/ueberfuehrung_nbi.csv`. | Quelldokument S. 45, Tab. 3.25 (Hochwasser dominiert die Einstürze); Coding Guide S. 24 | entschieden (2026-10-27) | – |
| A30 | K_7 Spannweite | Für NBI: grösste Spannweite `048`, bei 0 die Gesamtlänge `049`, sonst 25 m. Eine Spannweite von 0 (430 Brücken) gilt wie im Quelldokument als fehlend; der KUBA-Code prüft nur auf leere Werte. Für den Regressionstest ist zu prüfen, ob ASTRA Spannweiten von 0 enthält. | Quelldokument S. 46; `KUBA.py` Abschnitt K_7 | entschieden (2026-10-27) | – |
