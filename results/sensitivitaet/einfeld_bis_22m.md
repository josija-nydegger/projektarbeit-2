# Variante `einfeld_bis_22m`

Annahme: A37 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"einfeld_bis_spannweite_m": 22.0}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** NBI-Balken ohne Angabe zur Durchlaufwirkung (`043A` = 7 Holz, 8 Mauerwerk, 9 Eisen/Aluminium, 0 Andere): Spannweite unter 22 m → Einfeldträger (K_3 = 1), ab 22 m → Durchlaufträger (K_3 = 0.014). Ohne Spannweite bleibt es beim Einfeldträger. Regel aus Proske & Sarokhan (2026), dort im Basisfall; die Variante mit 30 m wird nicht gerechnet (Entscheid Student).
- **Basisfall:** Ohne Angabe zur Durchlaufwirkung gilt immer Einfeldträger (ungünstigster Wert, A28).
- **Betroffen:** nur NBI; bei ASTRA ist das Tragsystem jedes Balkens im Typ-Code erfasst.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 0 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 115 | 1.461e-04 | 1.461e-04 | 1.000 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.47 | 1.28–1.88 |
| Anteil P_c ≥ 10⁻³ (NBI 23.2%, ASTRA 11.8%) | 1.97 | 1.97 | 1.82–2.15 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_einfeld_bis_22m.parquet`, `results/pc/nbi_einfeld_bis_22m.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_einfeld_bis_22m.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
