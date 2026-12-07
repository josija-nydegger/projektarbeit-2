# Sensitivitätsanalyse: Übersicht

Rechenjahr 2026. Jede Variante ändert genau eine Annahme gegenüber dem Basisfall, die Kombinationen mehrere (A40). Die Varianten `ohne_strafwerte_nur_*` zerlegen die Variante ohne Strafwerte nach der fehlenden Angabe (A42).
VB: 95 %-Vertrauensbereich aus dem Bootstrap (nur statistische Unsicherheit der Daten).
Absolute Werte gelten als überhöht und sind relativ zu interpretieren (CLAUDE.md); deshalb sind die Mediane zusätzlich auf den Basisfall bzw. auf ASTRA normiert.
Einzelheiten pro Variante in den Dateien `<variante>.md`.

| Variante | Annahme | Median NBI | NBI / Basisfall | NBI geändert | Median ASTRA | ASTRA / Basisfall | ASTRA geändert | Median NBI / ASTRA (VB) | Anteil ≥ 10⁻³ NBI / ASTRA (VB) |
|---|---|---|---|---|---|---|---|---|---|
| basisfall | – | 1.461e-04 | 1.000 | 0 | 9.908e-05 | 1.000 | 0 | 1.47 (1.29–1.90) | 1.97 (1.82–2.14) |
| [zustand_nur_ueberbau](zustand_nur_ueberbau.md) | A19 | 1.426e-04 | 0.976 | 71 740 | 9.908e-05 | 1.000 | 0 | 1.44 (1.26–1.85) | 1.95 (1.79–2.12) |
| [stahl_367](stahl_367.md) | A25 | 1.280e-04 | 0.876 | 156 519 | 9.908e-05 | 1.000 | 25 | 1.29 (1.12–1.65) | 1.90 (1.75–2.07) |
| [k8_taricska](k8_taricska.md) | A26 | 1.007e-04 | 0.689 | 100 150 | 9.908e-05 | 1.000 | 0 | 1.02 (0.89–1.30) | 1.79 (1.66–1.95) |
| [teebeam_ohne_k3](teebeam_ohne_k3.md) | A32 | 2.015e-04 | 1.379 | 8 109 | 9.908e-05 | 1.000 | 0 | 2.03 (1.78–2.61) | 1.98 (1.83–2.15) |
| [k6_kuba_reihenfolge](k6_kuba_reihenfolge.md) | A31 | 1.461e-04 | 1.000 | 0 | 9.908e-05 | 1.000 | 24 | 1.47 (1.28–1.88) | 1.97 (1.82–2.14) |
| [k1_nur_baujahr](k1_nur_baujahr.md) | A21 | 1.461e-04 | 1.000 | 0 | 1.140e-04 | 1.151 | 2 089 | 1.28 (1.24–1.46) | 1.85 (1.72–2.01) |
| [k1_grenzen_minus5](k1_grenzen_minus5.md) | A39 | 1.177e-04 | 0.806 | 159 883 | 9.908e-05 | 1.000 | 0 | 1.19 (1.04–1.53) | 1.77 (1.64–1.93) |
| [k1_grenzen_plus5](k1_grenzen_plus5.md) | A39 | 2.355e-04 | 1.612 | 152 537 | 9.908e-05 | 1.000 | 0 | 2.38 (2.08–3.04) | 2.18 (2.02–2.38) |
| [einfeld_bis_22m](einfeld_bis_22m.md) | A37 | 1.461e-04 | 1.000 | 115 | 9.908e-05 | 1.000 | 0 | 1.47 (1.28–1.88) | 1.97 (1.82–2.15) |
| [unbekannt_als_balken](unbekannt_als_balken.md) | A38 | 1.461e-04 | 1.000 | 64 | 9.908e-05 | 1.000 | 0 | 1.47 (1.29–1.89) | 1.97 (1.82–2.14) |
| [unbekannt_als_plattenbalken](unbekannt_als_plattenbalken.md) | A38 | 1.461e-04 | 1.000 | 64 | 9.908e-05 | 1.000 | 0 | 1.47 (1.28–1.90) | 1.97 (1.82–2.14) |
| [unbekannt_als_platte](unbekannt_als_platte.md) | A38 | 1.461e-04 | 1.000 | 64 | 9.908e-05 | 1.000 | 0 | 1.47 (1.29–1.88) | 1.97 (1.82–2.14) |
| [mit_durchlaessen](mit_durchlaessen.md) | A12, A36 | 1.745e-04 | 1.194 | – | 9.908e-05 | 1.000 | 0 | 1.76 (1.53–2.26) | 1.58 (1.46–1.73) |
| [ohne_strafwerte](ohne_strafwerte.md) | A42 | 1.461e-04 | 1.000 | 572 | 4.180e-05 | 0.422 | 3 567 | 3.50 (2.80–3.92) | 5.57 (4.87–6.46) |
| [ohne_strafwerte_nur_k6](ohne_strafwerte_nur_k6.md) | A42 (Zerlegung) | 1.461e-04 | 1.000 | 0 | 5.935e-05 | 0.599 | 3 439 | 2.46 (2.13–2.72) | 2.67 (2.43–2.95) |
| [ohne_strafwerte_nur_k9](ohne_strafwerte_nur_k9.md) | A42 (Zerlegung) | 1.461e-04 | 1.000 | 0 | 7.336e-05 | 0.740 | 459 | 1.99 (1.60–2.33) | 3.11 (2.82–3.49) |
| [ohne_strafwerte_nur_zustand](ohne_strafwerte_nur_zustand.md) | A42 (Zerlegung) | 1.461e-04 | 1.000 | 572 | 8.240e-05 | 0.832 | 201 | 1.77 (1.45–1.95) | 2.06 (1.91–2.25) |
| [stahltraeger_als_verbund](stahltraeger_als_verbund.md) | A44 (Zusatzrechnung zu A33) | 9.397e-05 | 0.643 | 140 450 | 9.908e-05 | 1.000 | 0 | 0.95 (0.83–1.21) | 1.51 (1.39–1.65) |
| [kombiniert_unguenstig](kombiniert_unguenstig.md) | A40 (A19, A21, A25, A26, A39) | 7.462e-05 | 0.511 | 335 720 | 1.140e-04 | 1.151 | 2 114 | 0.65 (0.63–0.74) | 1.46 (1.35–1.58) |
| [kombiniert_unguenstig_ohne_taricska](kombiniert_unguenstig_ohne_taricska.md) | A40 (A19, A21, A25, A39) | 1.007e-04 | 0.689 | 286 447 | 1.140e-04 | 1.151 | 2 114 | 0.88 (0.86–1.00) | 1.58 (1.47–1.71) |
