# Variante `unbekannt_als_plattenbalken`

Annahme: A38 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"unbekannter_typ_als": "Plattenbalken"}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** Unbekannte Brückentypen (K_8-Gruppe Unbekannt oder ohne Angabe; im NBI `043B` = 18, 20 oder leer) gelten als Plattenbalken (K_8 = 0.5); damit gilt auch K_3 nach `043A` (A28, A32). Nach Proske & Sarokhan (2026), Variante 3.
- **Basisfall:** Unbekannter Brückentyp → K_8 = 0.4 (A07), kein K_3.
- **Betroffen:** nur NBI; ASTRA hat keine Brücke mit unbekanntem Typ.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 0 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 64 | 1.461e-04 | 1.461e-04 | 1.000 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.47 | 1.28–1.90 |
| Anteil P_c ≥ 10⁻³ (NBI 23.3%, ASTRA 11.8%) | 1.97 | 1.97 | 1.82–2.14 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_unbekannt_als_plattenbalken.parquet`, `results/pc/nbi_unbekannt_als_plattenbalken.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_unbekannt_als_plattenbalken.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
