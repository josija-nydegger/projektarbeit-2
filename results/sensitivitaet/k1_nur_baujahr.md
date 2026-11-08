# Variante `k1_nur_baujahr`

Annahme: A21 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"k1_nur_baujahr": true}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** ASTRA: K_1 nur aus dem Baujahr, das Normjahr wird nicht verwendet. Damit gilt für beide Datensätze dieselbe Regel.
- **Basisfall:** ASTRA: Jahr der Belastungsnorm, ersatzweise Baujahr (A02). NBI: immer Baujahr, weil kein Normjahr erfasst ist.
- **Betroffen:** nur ASTRA.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 2 089 | 9.908e-05 | 1.140e-04 | 1.151 |
| NBI | 476 122 | 0 | 1.461e-04 | 1.461e-04 | 1.000 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.28 | 1.24–1.46 |
| Anteil P_c ≥ 10⁻³ (NBI 23.3%, ASTRA 12.5%) | 1.97 | 1.85 | 1.72–2.01 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_k1_nur_baujahr.parquet`, `results/pc/nbi_k1_nur_baujahr.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_k1_nur_baujahr.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
