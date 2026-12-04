# Variante `ohne_strafwerte_nur_k6`

Annahme: A42 (Zerlegung) (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"fehlend_haeufigste_klasse": ["k6"]}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** Wie `ohne_strafwerte`, aber nur für die Überführung: unbekannte Überführung erhält die häufigste bekannte Klasse (ASTRA Verkehr, K_6 = 5; NBI Gewässer, unverändert). Baustoff und Zustand wie im Basisfall.
- **Basisfall:** Unbekannte Überführung → K_6 = 8.7 (A05).
- **Betroffen:** nur ASTRA (3 439 Brücken ohne „Überquert“).

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 3 439 | 9.908e-05 | 5.935e-05 | 0.599 |
| NBI | 476 122 | 0 | 1.461e-04 | 1.461e-04 | 1.000 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 2.46 | 2.13–2.72 |
| Anteil P_c ≥ 10⁻³ (NBI 23.3%, ASTRA 8.7%) | 1.97 | 2.67 | 2.43–2.95 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_ohne_strafwerte_nur_k6.parquet`, `results/pc/nbi_ohne_strafwerte_nur_k6.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_ohne_strafwerte_nur_k6.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
