# Variante `stahltraeger_als_verbund`

Annahme: A44 (Zusatzrechnung zu A33) (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"stahltraeger_als_verbund": true}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** NBI-Stahlbrücken mit Trägern (`043A` = 3/4, `043B` = 02) gelten als Verbund (K_9 = 1) statt als Stahl (5.67). Obere Grenze, weil nur ein Teil davon tatsächlich als Verbundträger wirkt; nicht Teil der Kombinationen.
- **Basisfall:** Stahlträgerbrücken werden als Stahl gerechnet (K_9 = 5.67, A25, A33).
- **Betroffen:** nur NBI (Stahlträgerbrücken); ASTRA unverändert.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 0 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 140 450 | 1.461e-04 | 9.397e-05 | 0.643 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 0.95 | 0.83–1.21 |
| Anteil P_c ≥ 10⁻³ (NBI 17.9%, ASTRA 11.8%) | 1.97 | 1.51 | 1.39–1.65 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_stahltraeger_als_verbund.parquet`, `results/pc/nbi_stahltraeger_als_verbund.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_stahltraeger_als_verbund.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
