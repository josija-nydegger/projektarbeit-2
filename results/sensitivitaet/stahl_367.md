# Variante `stahl_367`

Annahme: A25 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"stahl_quelldokument": true}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** K_9 für Stahl = 3.67 gemäss Quelldokument (Tab. 3.28).
- **Basisfall:** K_9 für Stahl = 5.67 wie im KUBA-Code. Das Quelldokument senkt den Wert auf 3.67, weil alte Stahlfachwerke in der Schweiz selten sind; diese Begründung trifft auf die USA nicht zu.
- **Betroffen:** ASTRA (Stahlkonstruktion) und NBI (`043A` = 3, 4, 9).

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 25 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 156 519 | 1.461e-04 | 1.280e-04 | 0.876 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.29 | 1.12–1.65 |
| Anteil P_c ≥ 10⁻³ (NBI 22.3%, ASTRA 11.7%) | 1.97 | 1.90 | 1.75–2.07 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_stahl_367.parquet`, `results/pc/nbi_stahl_367.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_stahl_367.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
