# Variante `k8_taricska`

Annahme: A26 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"k8_taricska": true}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** NBI-Brückentypen mit allen 14 Typen aus Tab. 3.27 des Quelldokuments (Taricska, Abb. 3-12), Spalte `k8_gruppe_variante` in `mappings/brueckentyp_nbi.csv`, z. B. Kastenbalken 0.04, Fachwerk 2.2 bzw. 3.6. K_3 folgt weiterhin den Gruppen des Basisfalls (A28).
- **Basisfall:** Nur die KUBA-Gruppen (Platte, Plattenbalken, Balken, Bogen, Rahmen, Andere, Hängebrücke, Unbekannt).
- **Betroffen:** nur NBI; die KUBA-Typen von ASTRA haben keine Entsprechung in den zusätzlichen Typen.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 0 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 100 150 | 1.461e-04 | 1.007e-04 | 0.689 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.02 | 0.89–1.30 |
| Anteil P_c ≥ 10⁻³ (NBI 21.2%, ASTRA 11.8%) | 1.97 | 1.79 | 1.66–1.95 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_k8_taricska.parquet`, `results/pc/nbi_k8_taricska.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_k8_taricska.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
