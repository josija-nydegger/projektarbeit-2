# Variante `kombiniert_unguenstig`

Annahme: A40 (A19, A21, A25, A26, A39) (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"zustand_nur_ueberbau": true, "stahl_quelldokument": true, "k8_taricska": true, "k1_nur_baujahr": true, "k1_verschiebung_nbi": -5}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** Kombination aller Varianten, die das Verhältnis Median NBI / Median ASTRA einzeln senken: NBI-Zustand nur Überbau, K_1-Grenzen für das NBI 5 Jahre früher, NBI-Brückentypen nach Taricska, ASTRA-K_1 nur aus dem Baujahr, Stahl 3.67. Ungünstigster Fall für die Aussage, dass die amerikanischen Brücken höher liegen.
- **Basisfall:** Alle Annahmen wie im Basisfall.
- **Betroffen:** NBI und ASTRA.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 2 114 | 9.908e-05 | 1.140e-04 | 1.151 |
| NBI | 476 122 | 335 720 | 1.461e-04 | 7.462e-05 | 0.511 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 0.65 | 0.63–0.74 |
| Anteil P_c ≥ 10⁻³ (NBI 18.1%, ASTRA 12.5%) | 1.97 | 1.46 | 1.35–1.58 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_kombiniert_unguenstig.parquet`, `results/pc/nbi_kombiniert_unguenstig.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_kombiniert_unguenstig.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
