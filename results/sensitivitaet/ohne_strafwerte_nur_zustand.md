# Variante `ohne_strafwerte_nur_zustand`

Annahme: A42 (Zerlegung) (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"fehlend_haeufigste_klasse": ["zustand"]}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** Wie `ohne_strafwerte`, aber nur für den Zustand: unbekannte Zustandsklasse erhält die häufigste bekannte Klasse (Zustandsklasse 2, H1 = 1e-6). Überführung und Baustoff wie im Basisfall.
- **Basisfall:** Unbekannte Zustandsklasse → H1 = 3e-5 (A03, A20).
- **Betroffen:** ASTRA (201 Brücken ohne gültige Zustandsklasse) und NBI (572 Brücken ohne Zustandsnote).

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 201 | 9.908e-05 | 8.240e-05 | 0.832 |
| NBI | 476 122 | 572 | 1.461e-04 | 1.461e-04 | 1.000 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 1.77 | 1.45–1.95 |
| Anteil P_c ≥ 10⁻³ (NBI 23.2%, ASTRA 11.3%) | 1.97 | 2.06 | 1.91–2.25 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_ohne_strafwerte_nur_zustand.parquet`, `results/pc/nbi_ohne_strafwerte_nur_zustand.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_ohne_strafwerte_nur_zustand.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
