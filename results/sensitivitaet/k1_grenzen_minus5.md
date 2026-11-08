# Variante `k1_grenzen_minus5`

Annahme: A39 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"k1_verschiebung_nbi": -5}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** NBI: alle Klassengrenzen von K_1 fünf Jahre früher (1962, 1968, 1974, 1980, 1998). Reine Sensitivität; eine Quelle für amerikanische Normgenerationen liegt nicht vor.
- **Basisfall:** Schweizer Normgenerationen 1967, 1973, 1979, 1985, 2003 mit dem Baujahr (A21).
- **Betroffen:** nur NBI.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 0 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 159 883 | 1.461e-04 | 1.177e-04 | 0.806 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.19 | 1.04–1.53 |
| Anteil P_c ≥ 10⁻³ (NBI 20.9%, ASTRA 11.8%) | 1.97 | 1.77 | 1.64–1.93 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_k1_grenzen_minus5.parquet`, `results/pc/nbi_k1_grenzen_minus5.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_k1_grenzen_minus5.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
