# KUBA: Übersicht der Teile

Welche Teile des KUBA-Codes (`reference/kuba/`) für diese Arbeit verwendet werden, wo sie in der neuen Pipeline (`src/`) umgesetzt sind und welche Teile nicht benötigt werden.
Der Originalcode in `reference/` bleibt unverändert (nur lesen, nicht in Git).
Die Referenzrechnung läuft in einer Kopie (`kuba_referenz/`, erstellt mit `kuba/setup_kuba_referenz.py`); einzige Codeänderung ist der Patch `kuba/a31_gewaesser_massgebend.patch` (A31).

Status:

- **P_c**: wird für die Einsturzwahrscheinlichkeit verwendet und ist in `src/` neu umgesetzt
- **Referenz**: läuft nur in der KUBA-Referenzrechnung mit, wird in `src/` nicht benötigt
- **Variante**: nicht im Basisfall, allenfalls für eine spätere Variante
- **nicht verwendet**: nicht Teil der Arbeit; in der Referenzrechnung abgeschaltet oder durch einen leeren Platzhalter ersetzt (`kuba/run_kuba_referenz.py`)

## Dateien

| Datei | Inhalt | Status | Grund | In der Referenzrechnung |
|---|---|---|---|---|
| `BridgeRisks.py` | Faktorfunktionen der Brücken (K_1 bis K_13, H1, H2) | P_c (K_13: Variante) | Kern der Methode | unverändert |
| `KUBA.py` | Einlesen der Daten, Schleife über alle Brücken, Aufruf der Faktoren, Anzeige | P_c (nur Teile, siehe unten) | Einlesen und Zuordnung der Spalten | unverändert bis auf Patch A31; Stützbauwerke abgeschaltet |
| `Labels.py` | Spaltennamen der Excel-Dateien (mit geschützten Leerzeichen `\xa0`) | P_c | Spaltennamen für `src/astra_clean.py` | unverändert |
| `BridgeDamageParameters.py` | Schadenskosten der Brücken (Ersatz, Opfer, Fahrzeuge, Ausfall) | nicht verwendet | nur Einsturzwahrscheinlichkeit, kein finanzielles Risiko | läuft mit, Ergebnis wird nicht gespeichert |
| `SupportStructureRisks.py` | Faktoren der Stützbauwerke | nicht verwendet | Stützbauwerke ausgeschlossen (A34) | abgeschaltet |
| `SupportStructureDamageParameters.py` | Schadenskosten der Stützbauwerke | nicht verwendet | A34; kein finanzielles Risiko | abgeschaltet |
| `InteractiveMap.py` | Karten mit Markern, Erdbeben- und Niederschlagszonen | nicht verwendet | Anzeige; Karten in dieser Arbeit nur aggregiert (Phase 8) | Platzhalter |
| `InteractiveBridgesTable.py` | interaktive Tabelle der Brücken | nicht verwendet | Anzeige | Platzhalter, der die Werte jeder Brücke aufzeichnet (Grundlage der Referenz) |
| `InteractiveSupportStructuresTable.py` | interaktive Tabelle der Stützbauwerke | nicht verwendet | Anzeige; A34 | Platzhalter |
| `BridgePlots.py` | Grafiken der Brücken | nicht verwendet | Anzeige; eigene Grafiken in `src/` | Platzhalter, der das Alter aufzeichnet |
| `SupportStructurePlots.py` | Grafiken der Stützbauwerke | nicht verwendet | Anzeige; A34 | Platzhalter |
| `ProgressBar.py` | Fortschrittsbalken im Notebook | nicht verwendet | keine Progressbars im Rechenkern (CLAUDE.md) | Platzhalter |
| `KUBA.ipynb` | Notebook, das KUBA startet | nicht verwendet | ersetzt durch `kuba/run_kuba_referenz.py` | – |

## Daten (`reference/kuba/data/`)

| Datei / Ordner | Inhalt | Status | Grund |
|---|---|---|---|
| `Bauwerksdaten aus KUBA.xlsx`, Blatt „Alle Brücken mit Zusatzinfos" | Brücken mit Typ, Bauart, Baujahr, Zustand, Normtext, Spannweiten | P_c | Kopie in `data/raw/`, gelesen von `src/astra_load.py` |
| dieselbe Datei, Blatt „Alle Bauwerke mit Zusatzinfo" | Funktion „Überquert …" (K_6), Schiefe | P_c (Schiefe: Variante) | K_6 über `src/astra_clean.py` (A05, A31); Schiefe nur für K_13 |
| dieselbe Datei, Blatt „Bauwerke mitErdbebenüberprüfung" | erfüllte Erdbebenüberprüfung | Variante | nur für K_13 (A10) |
| dieselbe Datei, Blatt „BW letzte Erhaltungsmassnahme" | Datum der letzten Erhaltungsmassnahme | nicht verwendet | nur Anzeige; Alter nur aus dem Baujahr (A16) |
| `Abfrage alle Infrastrukturobj Zusatzinfos inkl Nutzung.xlsx` | Stützbauwerke | nicht verwendet | A34 |
| `Bulletin_2023_de.xlsx`, `verkehrsdaten/` | Verkehrsmengen (DTV) und Strassennetz | nicht verwendet | keine Verkehrsdaten, kein finanzielles Risiko |
| `erdbebenzonen/`, `earthquakezones.json` | Erdbebenzonen SIA 261 und Zwischenspeicher der Zone pro Brücke | Variante | K_13 = 1 im Basisfall (A10); in der Referenz neu bestimmt (A11) |
| `niederschlag/`, `precipitationzones.json` | Niederschlagszonen | nicht verwendet | nur für Stützbauwerke (A34) |

## Faktorfunktionen in `BridgeRisks.py`

| KUBA-Funktion | Faktor | Status | Neu in `src/` | Werte |
|---|---|---|---|---|
| `getNormYear()` | Normjahr für K_1 | P_c | `mapping.norm_year()` | – |
| `getHumanErrorFactor()` | K_1 | P_c | `factors.k1()` | `klassengrenzen.csv`; fehlendes Norm- und Baujahr → 9 statt 0.5 (A02, A35) |
| `getStaticalDeterminacyFactor()` | K_3 | P_c | `mapping` (Tragsystem) + `factors.k3()` | `statik_astra.csv`, `faktoren.csv` |
| `getAge()` | Alter für H2 | P_c | `factors.alter()` | Rechenjahr wie KUBA (A01) |
| `getConditionFactor()`, `__getConditionFactorH1()`, `__getConditionFactorH2()` | P_f·K_4 | P_c | `factors.h1()`, `factors.h2()`, `factors.pf_k4()` | `klassengrenzen.csv` |
| `getOverpassFactor()` | K_6 | P_c | `mapping` (Gruppe) + `factors.k6()` | `ueberfuehrung_astra.csv`, `faktoren.csv` |
| `getSpan()` | Spannweite für K_7 | P_c | `mapping.first_valid_span()`, `factors.spannweite_k7()` | Fallback A06, 0 als fehlend (A30) |
| `getStaticCalculationFactor()` | K_7 | P_c | `factors.k7()` | `klassengrenzen.csv` (H3) |
| `getBridgeTypeFactor()` | K_8 | P_c | `mapping` (Gruppe) + `factors.k8()` | `brueckentyp_astra.csv`, `faktoren.csv` |
| `getMaterialCode()`, `getMaterialFactor()` | K_9 | P_c | `mapping` (Gruppe) + `factors.k9()` | `baustoff_astra.csv`, `faktoren.csv` |
| `getRobustnessFactor()` | K_11 | P_c (immer 1) | `factors.k11()` | A09 |
| `getEarthQuakeZoneFactor()`, `__getCollapseProbabilityIncreasingFactor()`, `__getEHF()`, `__getEarthQuakeFactorH4()` | K_13 | Variante | Platzhalter `factors.k13()` = 1 | A10; für eine Variante mit `gpd.sjoin` neu umzusetzen |

## Abschnitte in `KUBA.py`

| Abschnitt | Inhalt | Status | Bemerkung |
|---|---|---|---|
| `__init__()`: Einlesen der Excel-Blätter | Brücken, Bauwerke, Erdbebenüberprüfung, Erhaltung, Stützbauwerke, Verkehr | P_c (nur Brücken und Bauwerke) | neu in `src/astra_load.py` und `src/astra_clean.py`, einmal als Parquet gespeichert |
| `__init__()`: Zonen, Karten, Tabellen, Grafiken, Widgets | Geodaten und Anzeigeobjekte | nicht verwendet (Zonen: Variante) | – |
| `loadBridges()` | Schleife über alle Brücken, danach Anzeige | P_c (nur die Schleife) | ersetzt durch vektorisierte Pipeline `src/berechnung.py` |
| `__load_bridge()`: K_1, K_3, P_f·K_4, K_6, K_7, K_8, K_9, K_11 | Faktoren einer Brücke | P_c | neu in `src/mapping.py` und `src/factors.py`; Abfragen in der Bauwerkstabelle pro Brücke ersetzt durch einmaligen `merge` |
| `__load_bridge()`: K_13 | Erdbebenzone, Schiefe, Erdbebenüberprüfung | Variante | A10 |
| `__load_bridge()`: Produkt der Faktoren | P_c mit K_13 | P_c (ohne K_13) | `src/compute_pc.py` |
| `__load_bridge()`: Erhaltung, Verkehr, Schadenskosten, Risiko | Anzeige und finanzielles Risiko | nicht verwendet | A16; kein finanzielles Risiko |
| `__load_bridge()`: Popup, Tabelle, Grafiken | Anzeige | nicht verwendet | in der Referenz über die aufzeichnenden Platzhalter ausgelesen |
| `load_support_structures()`, `__load_support_structure()` | Stützbauwerke | nicht verwendet | A34; in der Referenz abgeschaltet |
| `__get_traffic_data()` | Verkehrsmenge pro Achse | nicht verwendet | keine Verkehrsdaten |
| `__update_*_progress_bar*()`, `updateReadout()` | Fortschrittsanzeige | nicht verwendet | – |
