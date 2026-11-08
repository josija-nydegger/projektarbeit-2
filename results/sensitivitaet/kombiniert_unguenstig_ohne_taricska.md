# Variante `kombiniert_unguenstig_ohne_taricska`

Annahme: A40 (A19, A21, A25, A39) (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"zustand_nur_ueberbau": true, "stahl_quelldokument": true, "k1_nur_baujahr": true, "k1_verschiebung_nbi": -5}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** Wie `kombiniert_unguenstig`, aber ohne die Brückentypen nach Taricska, weil diese Variante nur die NBI-Typen ändert und damit den gleichen Faktorsatz für beide Datensätze verletzt (A26).
- **Basisfall:** Alle Annahmen wie im Basisfall.
- **Betroffen:** NBI und ASTRA.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 2 114 | 9.908e-05 | 1.140e-04 | 1.151 |
| NBI | 476 122 | 286 447 | 1.461e-04 | 1.007e-04 | 0.689 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 0.88 | 0.86–1.00 |
| Anteil P_c ≥ 10⁻³ (NBI 19.7%, ASTRA 12.5%) | 1.97 | 1.58 | 1.47–1.71 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_kombiniert_unguenstig_ohne_taricska.parquet`, `results/pc/nbi_kombiniert_unguenstig_ohne_taricska.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_kombiniert_unguenstig_ohne_taricska.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
