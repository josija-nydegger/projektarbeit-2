# Variante `teebeam_ohne_k3`

Annahme: A32 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"teebeam_ohne_k3": true}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** Tee Beams (`043B` = 04, Gruppe Plattenbalken) erhalten kein K_3 (nicht definiert, zählt als 1).
- **Basisfall:** Tee Beams tragen statisch wie Balken und erhalten K_3: Einfeldträger 1, Durchlaufträger 0.014.
- **Betroffen:** nur NBI.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 0 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 8 109 | 1.461e-04 | 2.015e-04 | 1.379 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 2.03 | 1.78–2.61 |
| Anteil P_c ≥ 10⁻³ (NBI 23.3%, ASTRA 11.8%) | 1.97 | 1.98 | 1.83–2.15 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_teebeam_ohne_k3.parquet`, `results/pc/nbi_teebeam_ohne_k3.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_teebeam_ohne_k3.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
