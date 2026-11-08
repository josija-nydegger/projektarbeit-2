# Variante `k6_kuba_reihenfolge`

Annahme: A31 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"k6_kuba_reihenfolge": true}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** ASTRA-Brücken mit mehreren „Überquert“-Einträgen erhalten den ersten Eintrag in der Reihenfolge des Tabellenblatts, wie im KUBA-Code.
- **Basisfall:** Ist einer der Einträge ein Gewässer (Fluss, Gewässer, Kanal), ist dieses massgebend (K_6 = 8.7), weil Hochwasser die Einstürze dominiert.
- **Betroffen:** nur ASTRA; im NBI gibt es pro Brücke einen Code `042B`.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 24 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 0 | 1.461e-04 | 1.461e-04 | 1.000 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.47 | 1.28–1.88 |
| Anteil P_c ≥ 10⁻³ (NBI 23.3%, ASTRA 11.8%) | 1.97 | 1.97 | 1.82–2.14 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_k6_kuba_reihenfolge.parquet`, `results/pc/nbi_k6_kuba_reihenfolge.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_k6_kuba_reihenfolge.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
