# Variante `mit_durchlaessen`

Annahme: A12, A36 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"mit_durchlaessen": true}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** NBI mit den Durchlässen (`043B` = 19, `data/processed/nbi_2024_alle.parquet`). Ihr Brückentyp gilt als unbekannt (K_8 = 0.4, A36); K_3 gilt nicht (kein Balken); alle übrigen Faktoren wie bei den anderen Brücken.
- **Basisfall:** Durchlässe sind ausgeschlossen (A12), weil ASTRA keinen Typ „Durchlass“ kennt.
- **Betroffen:** nur NBI; die Variante hat mehr Brücken, deshalb wird die Anzahl geänderter Brücken nicht angegeben.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 0 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 623 904 | – | 1.461e-04 | 1.745e-04 | 1.194 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.76 | 1.53–2.26 |
| Anteil P_c ≥ 10⁻³ (NBI 18.6%, ASTRA 11.8%) | 1.97 | 1.58 | 1.46–1.73 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_mit_durchlaessen.parquet`, `results/pc/nbi_mit_durchlaessen.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_mit_durchlaessen.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
