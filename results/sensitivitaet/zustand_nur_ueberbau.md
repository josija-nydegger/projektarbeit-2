# Variante `zustand_nur_ueberbau`

Annahme: A19 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"zustand_nur_ueberbau": true}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** NBI-Zustand nur aus der Überbaunote `SUPERSTRUCTURE_COND_059`. Die Umrechnung der Noten in ASTRA-Zustandsklassen bleibt gleich (A18, A20); Note N gilt weiterhin als unbekannt (ungünstigster Wert, A03).
- **Basisfall:** Massgebend ist `LOWEST_RATING`, die tiefste Note aus Fahrbahn (`058`), Überbau (`059`), Unterbau (`060`) und Durchlass (`062`).
- **Betroffen:** nur NBI; ASTRA hat eine Zustandsklasse pro Brücke.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 0 | 9.908e-05 | 9.908e-05 | 1.000 |
| NBI | 476 122 | 71 740 | 1.461e-04 | 1.426e-04 | 0.976 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.44 | 1.26–1.85 |
| Anteil P_c ≥ 10⁻³ (NBI 23.0%, ASTRA 11.8%) | 1.97 | 1.95 | 1.79–2.12 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_zustand_nur_ueberbau.parquet`, `results/pc/nbi_zustand_nur_ueberbau.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_zustand_nur_ueberbau.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
