# Variante `k1_grenzen_plus5`

Annahme: A39 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"k1_verschiebung_nbi": 5}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** NBI: alle Klassengrenzen von K_1 fünf Jahre später (1972, 1978, 1984, 1990, 2008). Reine Sensitivität; eine Quelle für amerikanische Normgenerationen liegt nicht vor.
- **Basisfall:** Schweizer Normgenerationen 1967, 1973, 1979, 1985, 2003 mit dem Baujahr (A21).
- **Betroffen:** nur NBI.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 0 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 152 537 | 1.461e-04 | 2.355e-04 | 1.612 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 2.38 | 2.08–3.04 |
| Anteil P_c ≥ 10⁻³ (NBI 25.8%, ASTRA 11.8%) | 1.97 | 2.18 | 2.02–2.38 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_k1_grenzen_plus5.parquet`, `results/pc/nbi_k1_grenzen_plus5.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_k1_grenzen_plus5.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
