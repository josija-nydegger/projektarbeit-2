# Variante `ohne_strafwerte_nur_k9`

Annahme: A42 (Zerlegung) (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"fehlend_haeufigste_klasse": ["k9"]}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** Wie `ohne_strafwerte`, aber nur für den Baustoff: unbekannter Baustoff erhält die häufigste bekannte Klasse (Beton, K_9 = 1). Überführung und Zustand wie im Basisfall.
- **Basisfall:** Unbekannter Baustoff → K_9 = 6.67 (A08).
- **Betroffen:** nur ASTRA (459 Brücken ohne Baustoff); im NBI fehlt der Baustoff nie.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 459 | 9.908e-05 | 7.336e-05 | 0.740 |
| NBI | 476 122 | 0 | 1.461e-04 | 1.461e-04 | 1.000 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.99 | 1.60–2.33 |
| Anteil P_c ≥ 10⁻³ (NBI 23.3%, ASTRA 7.5%) | 1.97 | 3.11 | 2.82–3.49 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_ohne_strafwerte_nur_k9.parquet`, `results/pc/nbi_ohne_strafwerte_nur_k9.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_ohne_strafwerte_nur_k9.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
