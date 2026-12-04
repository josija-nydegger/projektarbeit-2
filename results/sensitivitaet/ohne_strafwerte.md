# Variante `ohne_strafwerte`

Annahme: A42 (siehe `annahmen.md`).
Schalter in `src/varianten.py`: `{"fehlend_haeufigste_klasse": ["k6", "k9", "zustand"]}`.
Alle anderen Annahmen wie im Basisfall.

## Änderung gegenüber dem Basisfall

- **Variante:** Keine Strafwerte für fehlende Angaben: Unbekannte Überführung (K_6), unbekannter Baustoff (K_9) und unbekannte Zustandsklasse (H1; ASTRA leer, 9, 91; NBI Note N oder leer) erhalten die häufigste bekannte Klasse desselben Datensatzes. ASTRA: Verkehr (K_6 = 5), Beton (K_9 = 1), Zustandsklasse 2; NBI: Gewässer (K_6 = 8.7, also unverändert), Zustandsklasse 2. Fehlendes Baujahr (H2, K_1), fehlende Spannweite (25 m, A06) und unbekannter Brückentyp (A38) bleiben wie im Basisfall; „Andere Bauart“ bzw. `043A` = 0 gilt als bekannte Angabe und bleibt bei 6.67.
- **Basisfall:** Fehlende Angaben erhalten wie in KUBA den ungünstigsten Wert: K_6 = 8.7 (A05), K_9 = 6.67 (A08), H1 = 3e-5 (A03, A20).
- **Betroffen:** vor allem ASTRA (3 439 Brücken ohne „Überquert“, 459 ohne Baustoff, 201 ohne gültige Zustandsklasse); im NBI nur die 572 Brücken ohne Zustandsnote.

## Ergebnis (Rechenjahr 2026)

| Datensatz | Brücken | davon mit anderem P_c | Median P_c Basisfall | Median P_c Variante | Median Variante / Basisfall |
|---|---|---|---|---|---|
| ASTRA | 4 336 | 3 567 | 9.908e-05 | 4.180e-05 | 0.422 |
| NBI | 476 122 | 572 | 1.461e-04 | 1.461e-04 | 1.000 |

| Vergleich NBI / ASTRA | Basisfall | Variante | 95 %-Vertrauensbereich Variante |
|---|---|---|---|
| Median | 1.47 | 3.50 | 2.80–3.92 |
| Anteil P_c ≥ 10⁻³ (NBI 23.2%, ASTRA 4.2%) | 1.97 | 5.57 | 4.87–6.46 |

## Dateien

- Ergebnisse pro Brücke: `results/pc/astra_ohne_strafwerte.parquet`, `results/pc/nbi_ohne_strafwerte.parquet` (alle Faktoren und P_c)
- Metadaten: `results/pc/meta_ohne_strafwerte.json`
- Kennwerte und Histogrammklassen aller Varianten: `results/sensitivitaet/kennwerte.csv`, `results/sensitivitaet/histogramm.csv`
- Neu erzeugen: `python -m src.berechnung --alle-varianten`, danach `python -m src.sensitivitaet`
