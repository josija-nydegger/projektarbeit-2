# Kapitelübersicht für das Gespräch mit Prof. Dr. Dirk Proske (08.12.2026)

Kompakte Gesprächsübersicht zur Projektarbeit *«Vergleich der Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken»*.
**Stand:** Vollständig (Abstract, Kapitel 1–8 und Anhang eingearbeitet).

---

## Kapitel 1: Einleitung

**Datei:** `typst/kapitel/01-einleitung.typ`

**Kernaussage:** Reine Zustandsklassen reichen für die Erhaltungsplanung grosser Netze nicht aus; die datenbankgestützte Einsturzwahrscheinlichkeit $P_\text{c}$ schliesst diese Lücke. Hauptziel der Arbeit ist der **Ländervergleich USA (NBI 2024) vs. Schweiz (ASTRA/KUBA)** mit demselben Faktorsatz.

### Auf einen Blick
- **Ausgangslage:** Fokus in Europa/USA liegt auf Erhaltung statt Neubau. CH-Nationalstrassen: ~4 500 Brücken, Wiederbeschaffungswert 95.3 Mrd. CHF (26.3 Mrd. Kunstbauten), Unterhalt ~220 Mio. CHF/Jahr (0.84 %). USA: ~67 000 Brücken *structurally deficient* (ASCE 2012), 341 Einstürze 2000–2012 (Taricska 2014), freies NBI 2024 mit **623 904 Bauwerken** inkl. Durchlässe.
- **Vorarbeiten:** SBB (~6 000 Brücken), ASTRA, Proske & Sarokhan (2026, ~35 000 Brücken, 2 benachbarte Betreiber) → zeigt Nutzen von Ländervergleichen und Notwendigkeit von Sensitivitätsanalysen.
- **Hauptfrage:** *Wie unterscheidet sich die berechnete Einsturzwahrscheinlichkeit amerikanischer Strassenbrücken und Schweizer Nationalstrassenbrücken, und worauf ist dieser Unterschied zurückzuführen?*
- **3 Teilfragen:** (1) Übertragbarkeit/Mapping NBI → Referenzprogramm & Annahmen, (2) Ländervergleich im Basisfall & treibende Faktoren, (3) Sensitivitätsanalyse & Plausibilisierung mit US-Einstürzen. *(Basisfall = Referenzfall mit gewählten Standardannahmen.)*
- **Abgrenzung Methode:** Nur $P_\text{c}$ (kein Schaden, kein AADT, kein finanzielles Risiko); vorrangig relativer Vergleich (Absolutwerte überhöht, aber zusätzlich angegeben); nur ASTRA-Alterungsmodell (A17); $K_{11}=1$ (A09), $K_{13}=1$ (A10), $K_1$ im NBI über Baujahr mit CH-Grenzen (A21); keine Stützbauwerke (A34).
- **Abgrenzung Daten:** ASTRA = 4 336 Nationalstrassenbrücken eines Betreibers (inkl. einzelner übernommener Kantons-/Gemeindebrücken) vs. NBI = gesamter öffentlicher US-Bestand aller Verwaltungsebenen (A13); Durchlässe (147 782) im Basisfall ausgeschlossen (A12), aber als Variante gerechnet; kein Deutschland-Vergleich (A14).

### Mögliche Fragen des Dozenten & Antworten
- **Frage:** *Warum vergleichen Sie Äpfel mit Birnen — ASTRA hat nur Nationalstrassen, das NBI alle öffentlichen Strassen inkl. kleiner Gemeindebrücken?*
  - **Antwort:** Das ist uns bewusst und wird bereits in der Abgrenzung (Kap. 1.3) und in der Diskussion klar benannt. Das NBI bildet den vollständigen öffentlichen Bestand ab, während auf Schweizer Seite nur die ASTRA-Daten verfügbar waren (wobei ASTRA auch einzelne ehemals kantonale/kommunale Brücken übernommen hat). Deshalb dürfen die Ergebnisse nicht als reiner Länderunterschied interpretiert werden, sondern als Vergleich dieser beiden konkret abgegrenzten Bestände. Eine Teilauswertung nur nach Autobahn-/Interstate-Brücken oder Eigentümerschaft ist ein zentraler Punkt im Ausblick.
- **Frage:** *Warum setzen Sie $K_{13}$ (Erdbeben) auf 1, obwohl das ASTRA-Referenzprogramm $K_{13}$ berechnet?*
  - **Antwort:** Beide Datensätze müssen mit genau demselben Faktorsatz gerechnet werden. Für die USA lägen ganz andere Erdbebengefährdungskarten und -normen vor als die Schweizer Erdbebenzonen, und $K_{13}$ zählt nicht zu den Kernparametern. Deshalb wird $K_{13} = 1$ gesetzt (A10) und für die Code-Verifikation eine ASTRA-Referenz ohne $K_{13}$ erzeugt.
- **Frage:** *Warum geben Sie absolute $P_\text{c}$-Werte an, wenn die Werte als überhöht gelten und bei Proske & Sarokhan (2026) nur normiert gezeigt wurden?*
  - **Antwort:** Die Normierung bei Proske & Sarokhan war zusätzlich durch die Anonymisierung/Vertraulichkeit der Betreiber motiviert, was hier nicht gilt (ASTRA und FHWA/NBI sind namentlich genannt). Wir interpretieren die Ergebnisse vorrangig als relativen Vergleich und zeigen normierte Werte, geben aber die Absolutwerte zusätzlich an — auch für die grobe Plausibilisierung mit Taricskas beobachteten US-Einstürzen.
- **Frage:** *Warum sind die 147 782 NBI-Durchlässe im Basisfall ausgeschlossen?*
  - **Antwort:** Weil ASTRA in KUBA keine vergleichbare Bauwerkskategorie «Durchlass» führt und das Verfahren keinen Faktorwert dafür definiert (A12). Um den Einfluss transparent zu machen, prüfen wir den Einbezug der Durchlässe aber explizit als Variante in der Sensitivitätsanalyse.

---

## Kapitel 2: Grundlagen

**Datei:** `typst/kapitel/02-grundlagen.typ`

**Kernaussage:** Grenzt Risiko, $P_\text{f}$, Einsturzhäufigkeit und $P_\text{c}$ ab, begründet die 13 Korrekturfaktoren aus Einsturzdatenbanken, erklärt das Zustands-/Alterungsmodell ($H_1, H_2$) und ordnet bisherige Anwendungen ein.

### Auf einen Blick
- **4 Kernbegriffe:**
  - **Risiko:** $R = P_\text{c}\cdot S$ (Erwartungswert des Schadens; unterscheidet nicht selten/gross vs. häufig/klein; hier nur $P_\text{c}$).
  - **Versagenswahrscheinlichkeit $P_\text{f}$:** Bottom-up, rechnerisch, Zukunft, $P_\text{f} = P(g(\mathbf{X})\le 0) = \Phi(-\beta) \approx 10^{-6}/\text{J.}$; gilt i. d. R. pro **einzelnem Bauelement**/Nachweis (für ganze Bauwerke/Netze zu aufwendig).
  - **Einsturzhäufigkeit:** Top-down, empirisch, Vergangenheit, über Grundgesamtheit (keine Aussage zur Einzelbrücke; in 200 Jahren um 1–2 Zehnerpotenzen gesunken).
  - **Einsturzwahrscheinlichkeit $P_\text{c}$:** Hybrid aus normgemässer $P_\text{f}$ und empirischen Korrekturfaktoren → Einzelwert pro Brücke, schnell für ganze Netze. Keine Faktorkorrelationen, da Korrelationen langsam konvergieren und kaum grosse Einsturz-Stichproben vorliegen.
- **Einsturzursachen:** Hochwasser/Kolk dominieren weltweit und in den USA (**fast 50 %** der 341 Einstürze bei Taricska 2014 → begründet $K_6$; Überflutungsflächen im NBI = «Relief for waterway», A29). Baustoff $K_9$ stark datenbankabhängig: Taricska Stahl 5.67 / Holz 6.67 / Mauerwerk 6.80 vs. IABSE (834 Einstürze) Stahl 1.50 / Mauerwerk 0.78.
- **Korrekturfaktoren:** $P_\text{c} = (P_\text{f}\cdot K_4)\cdot \prod K_i$ (13 Faktoren). **Wirksam:** Grundwert + $K_1$ (Norm/Fehler), $K_3$ (Statik), $K_6$ (Überführung), $K_7$ (Spannweite), $K_8$ (Typ), $K_9$ (Baustoff). **Fest 1:** $K_2, K_5, K_{10}, K_{12}$ (keine Basis), $K_{11}$ (in $K_1$, A09), $K_{13}$ (Erdbeben, hier 1, A10). **CH-Kalibrierung:** $K_1$ durch 10 geteilt, $K_8$ auf max. 3 (× 3/5) gesenkt.
- **Grundwert:** $0.7\cdot H_1 + 0.3\cdot H_2$ ($1.0\cdot 10^{-6}$ bis $5.2\cdot 10^{-5}$, Faktor ~50). $H_1$: $10^{-6}$ (ZK 1–2) bis $3\cdot 10^{-5}$ (ZK 5). $H_2$ (Fischer, ab Baujahr, ohne Sanierungen): $1.128\cdot 10^{-6}$ bis $1.019\cdot 10^{-4}$ (> 90 J.; Stufe 2 bis 2 J. wie Code, A41). **Alter dominiert trotz Gewicht 0.3** (> 90 J., ZK 1 = $3.1\cdot 10^{-5}$ > neu, ZK 5 = $2.1\cdot 10^{-5}$).
- **Vorarbeiten & Lücke:** SBB (~6 000), ASTRA (~4 551, hoher Bereinigungsaufwand in KUBA), Proske & Sarokhan (2026, ~35 000, 2 anonymisierte Betreiber, Faktor ~4 in hohen Klassen → Vorbild). Neu hier: erster Vergleich mit aussereuropäischem Grossbestand (> 600 000).

### Mögliche Fragen des Dozenten & Antworten
- **Frage:** *Was ist der genaue Unterschied zwischen Versagenswahrscheinlichkeit $P_\text{f}$, Einsturzhäufigkeit und Einsturzwahrscheinlichkeit $P_\text{c}$?*
  - **Antwort:** $P_\text{f}$ ist ein rechnerischer Bottom-up-Wert für einzelne Nachweise (meist pro Bauelement, z. B. $10^{-6}/\text{Jahr}$) und zukunftsgerichtet, aber für ganze Netze viel zu aufwendig und ohne menschliche Fehler. Die Einsturzhäufigkeit ist ein empirischer Top-down-Wert aus der Vergangenheit für eine ganze Grundgesamtheit — sie sagt nichts über die einzelne Brücke aus. $P_\text{c}$ kombiniert beides: Sie korrigiert eine generische $P_\text{f}$ mit empirischen Faktoren aus Einsturzstatistiken und liefert so mit vertretbarem Aufwand eine Kennzahl für jede einzelne Brücke eines grossen Bestands.
- **Frage:** *Warum werden im Grundwert $0.7 \cdot H_1 + 0.3 \cdot H_2$ trotzdem ältere Brücken stark vom Alter geprägt, obwohl der Zustand mit 0.7 gewichtet ist?*
  - **Antwort:** Weil der Wertebereich von $H_2$ viel grösser ist als jener von $H_1$: $H_2$ steigt bis $1.019 \cdot 10^{-4}$, während $H_1$ selbst bei Zustandsklasse 5 nur $3.0 \cdot 10^{-5}$ erreicht. Deshalb ist $0.3 \cdot H_2$ bei alten Brücken oft grösser als $0.7 \cdot H_1$ (z. B. > 90 Jahre in ZK 1: $3.1 \cdot 10^{-5}$ vs. neu in ZK 5: $2.1 \cdot 10^{-5}$).
- **Frage:** *Warum berücksichtigt die Formel keine Korrelationen zwischen den Faktoren (z. B. dass bestimmte Brückentypen meist aus einem bestimmten Baustoff bestehen)?*
  - **Antwort:** Korrelationen konvergieren statistisch nur sehr langsam und erfordern sehr grosse Stichproben. Da Brückeneinstürze zum Glück selten sind, reichen die vorhandenen Einsturzdatenbanken für eine robuste Schätzung der Korrelationen kaum aus; hier besteht weiterer Forschungsbedarf. Das fehlende Korrelationsmodell ist ein zentraler Grund für vereinfachte bzw. überhöhte Absolutwerte.
- **Frage:** *Sie erwähnen bei $K_9$ stark unterschiedliche Zahlen bei Taricska (Stahl 5.67) und IABSE (Stahl 1.50). Was bedeutet das für Ihre Arbeit?*
  - **Antwort:** Es zeigt, dass die Korrekturfaktoren stark von der zugrunde liegenden Einsturzdatenbank und Abgrenzung abhängen. Weil wir für ASTRA und NBI denselben ASTRA-Faktorsatz verwenden, bleibt der relative Vergleich konsistent — aber die Höhe des Unterschieds (gerade bei hohem Stahlanteil im NBI) hängt spürbar an den gewählten Faktorwerten, was wir in der Sensitivitätsanalyse und Diskussion kritisch einordnen.
- **Frage:** *Ist es nicht widersprüchlich, dass der ASTRA-Faktorsatz (z. B. $K_8$ mit Faktor $3/5$, $K_1$ durch 10 geteilt) für die Schweiz herunterkalibriert wurde und jetzt wieder auf die USA angewendet wird?*
  - **Antwort:** Für einen fairen Vergleich müssen zwingend beide Bestände mit demselben Faktorsatz gerechnet werden. Die Kalibrierung auf Schweizer Verhältnisse beeinflusst aber die Absolutwerte und dämpft z. B. den Einfluss von $K_8$ auch bei den US-Brücken (bei unskalierten US-Werten wäre der Spread noch grösser). Diesen Umstand berücksichtigen wir bei der Interpretation und Sensitivitätsprüfung.

---

## Kapitel 3: Datengrundlagen

**Datei:** `typst/kapitel/03-datengrundlagen.typ`

**Kernaussage:** Beschreibt die Rohdaten aus KUBA (ASTRA) und NBI (FHWA) und stellt beide Bestände deskriptiv gegenüber. Schon vor der $P_\text{c}$-Berechnung zeigen sich die Haupttreiber (Stahl, Einfeldträger, Zustand im NBI) und die massive Schieflage bei fehlenden Angaben (fast nur bei ASTRA).

### Auf einen Blick
- **KUBA (ASTRA, Abfrage 2024):** Excel 4.5 MB; 2 Blätter («Alle Brücken» **4 336 Zeilen**, «Alle Bauwerke» 2 250 Zeilen für «Überquert …»); 17 Typen, kein Typ «Durchlass», keine Mindestlänge (362 von 4 057 $\le 6.1\text{ m}$); 8 ohne Koordinaten.
- **NBI (FHWA 2024):** Textdatei 289 MB, 123 Spalten, 739 897 Zeilen (54 State Codes); nach Filter `RECORD_TYPE_005A == 1` → **623 904 Bauwerke**; ohne Durchlässe (147 782) → **476 122 Brücken im Basisfall** (~110× ASTRA). NBIS-Mindestöffnung > 20 ft (6.1 m; 99 Ausnahmen `N`/leer bleiben drin, A43).
- **Bestandsvergleich (NBI 476 122 vs. ASTRA 4 336):**

| Merkmal (Faktor) | NBI (USA) | ASTRA (CH) | Bedeutung für Vergleich |
|---|---|---|---|
| Baujahr ($H_2, K_1$) | Median 1978 (22 % < 1960, 37 % $\ge 1990$) | Median 1975 (78 % in 1960–1989) | Breitere Streuung, mehr sehr alte US-Brücken |
| Baustoff ($K_9$) | 64 % Beton, **33 % Stahl** | 86 % Beton, **0.6 % Stahl**, 10.6 % leer | Starker Treiber für höhere NBI-Werte |
| Brückentyp ($K_8$) | **70 % Balken**, 7 % Tee Beam, 17 % Platte, 1.3 % Rahmen | 44 % Balken, **39 % Rahmen**, ~9 % Platte | Rahmenanteil echter Bestandsunterschied |
| Spannweite ($K_7$) | Median 15.2 m (41 % $\ge 18\text{ m}$) | Median 20.5 m (55 % $\ge 18\text{ m}$) | Kaum Effekt ($K_7$ nur 0.71–0.85) |
| Zustand ($H_1$, A18) | **29 % ZK 3–5** (21 % allein Note 5 → ZK 3) | **8 % ZK 3–5**, 4.6 % leer | NBI deutlich schlechter bewertet |
| Überführung ($K_6$) | 77 % Wasser, 22 % Verkehr | 6 % Wasser, **79 % leer (= 8.7!)** → 85 % mit 8.7 | Strafwert zieht ASTRA künstlich über NBI |
| Tragsystem ($K_3$) | **59 % Einfeld**, 19 % Durchlauf | 11 % Einfeld, **33 % Durchlauf** | Grösster Treiber (Faktor 71!) |

- **Fehlende Angaben:** Fast nur bei **ASTRA** (Überführung 3 439 = 79 %, Baustoff 459 = 10.6 %, Normjahr 442 = 10.2 %, Zustand 201 = 4.6 %); im NBI fast vollständig (max. 572 bei Zustand `N`). → Strafwerte erhöhen vor allem ASTRA und **verkleinern** den Abstand USA–CH (geprüft in Variante ohne Strafwerte A42).

### Mögliche Fragen des Dozenten & Antworten
- **Frage:** *Warum ist der Anteil der Rahmenbrücken bei ASTRA so viel höher (39 % vs. 1.3 % im NBI)?*
  - **Antwort:** Zum einen handelt es sich um einen echten bautechnischen Unterschied im Bestand — in den USA werden deutlich weniger Rahmenbrücken gebaut (wie auch in der Sitzung vom 28.10. bestätigt). Zum anderen sind kleinere Rahmendurchlässe im NBI als Durchlass (`043B` = 19) codiert und im Basisfall ausgeschlossen (A12).
- **Frage:** *Bei ASTRA fehlt bei 79 % der Brücken die Angabe zur Überführung — verzerrt der Strafwert 8.7 nicht den ganzen Vergleich?*
  - **Antwort:** Ja, das ist ein zentraler Befund: Durch den Ersatzwert 8.7 rechnen 85 % der ASTRA-Brücken mit dem Gewässerfaktor (obwohl nur 6 % bekannt Gewässer überqueren), gegenüber 77 % echten Gewässerquerungen im NBI. Das zieht ASTRA künstlich nach oben und dämpft den Unterschied USA–CH. Im Basisfall behalten wir die KUBA-Regel für die Einheitlichkeit bei, quantifizieren diesen Effekt aber gezielt in der Sensitivitätsanalyse (Variante «ohne Strafwerte», A42).
- **Frage:** *Wie wirkt sich die unterschiedliche Mindestlänge (NBIS 6.1 m vs. keine Grenze bei ASTRA) auf den Vergleich aus?*
  - **Antwort:** Im ASTRA-Auszug sind 362 von 4 057 Brücken mit Längenangabe höchstens 6.1 m lang und wären im NBI in der Regel gar nicht erfasst (Vergleich nur ungefähr, da NBI die lichte Öffnung und ASTRA die Bauwerkslänge misst). Die 99 NBI-Brücken im Basisfall mit `BRIDGE_LEN_IND_112` = `N` oder leer bleiben im Datensatz (A43). Dies gehört zur ungleichen Bestandsabgrenzung, die bei der Interpretation mitgedacht werden muss.
- **Frage:** *Warum filtern Sie das NBI auf `RECORD_TYPE_005A == 1`?*
  - **Antwort:** Im NBI steht Record Type 1 für die Brücke selbst, während Record Types 2 und A–Z unterführte Verkehrswege derselben Brücke beschreiben. Ohne diesen Filter würden Brücken mit mehreren unterführten Strassen oder Bahnen mehrfach gezählt (739 897 Zeilen statt 623 904 Bauwerke).
- **Frage:** *Im NBI sind ein Drittel der Brücken aus Stahl — sind das wirklich reine Stahlbrücken oder auch Verbundbrücken?*
  - **Antwort:** Das NBI führt keine eigene Kategorie für Verbundbrücken. Deshalb laufen die 140 450 amerikanischen Stahlträgerbrücken (`043A` = 3/4, `043B` = 02) im Basisfall mit dem Stahlfaktor 5.67, obwohl ein erheblicher Teil als Verbundträger (im Referenzprogramm Faktor 1) wirken dürfte (A33). Den möglichen Einfluss dieser Vereinfachung schätzen wir in der Diskussion (Kap. 7) mit einer Zusatzrechnung ab.

---

## Kapitel 4: Methodik

**Datei:** `typst/kapitel/04-methodik.typ`

**Kernaussage:** Legt Formel, Abweichungen zwischen KUBA-Code und ASTRA-Bericht, Datenaufbereitung, NBI-Mapping und Fehlwert-Regeln fest und weist per Regressionstest nach, dass die neue vektorisierte Python-Pipeline das Referenzprogramm für alle 4 336 ASTRA-Brücken exakt reproduziert.

### Auf einen Blick
- **Formel & Hebel (Rechenjahr 2026, A01):** $P_\text{c} = (0.7\cdot H_1 + 0.3\cdot H_2)\cdot K_1\cdot K_3\cdot K_6\cdot K_7\cdot K_8\cdot K_9\cdot K_{11}\cdot K_{13}$.
  - Grösste Hebel (Max/Min): **$K_3$ (71×: 0.014–1)**, **Grundwert (50×)**, **$K_1$ (18×: 0.5–9)**, $K_6$ (8.7×), $K_8$ (7.5×: 0.4–3), $K_9$ (6.7×: 1–6.67), $K_7$ (1.2×: 0.712–0.846).
  - Berechnete $P_\text{c}$-Spanne: ASTRA $1.4\cdot 10^{-7}$ bis $4.4\cdot 10^{-2}$; NBI $3.2\cdot 10^{-8}$ bis $6.8\cdot 10^{-2}$ (theoretisch $2\cdot 10^{-9}$ bis $7\cdot 10^{-2}$).
- **5 Abweichungen Code vs. ASTRA-Bericht (Basisfall):**
  - $K_9$ Stahl → **5.67** (Code, A25; 3.67 als Variante) · $H_2$ Stufe 2 → **bis 2 J.** (Code, A41) · $K_1$ ohne Norm- & Baujahr → **9** (Bericht, A35 statt Code-Bug 0.5) · $K_7$ Spannweite 0 → **fehlend/Gesamtlänge** (Bericht, A30; 430 NBI) · $K_6$ mehrere Einträge → **Gewässer massgebend** (A31; 24 ASTRA).
- **Datenaufbereitung:** 1× einlesen, typisieren, als Parquet speichern; keine fachliche Interpretation in diesem Schritt. NBI: 1 defekte Zeile repariert (A15), 23 von 123 Spalten behalten, 2 doppelte Nummern (MA/VA) über Zeile identifiziert (A24). ASTRA: alle 4 336 inkl. 8 ohne Koordinaten (A11).
- **NBI-Mapping (`mappings/*.csv` + gemeinsame `faktoren.csv`, getestet durch `test_mappings.py`):**
  - $H_1$: `LOWEST_RATING` (A19) per Betreuer-Tabelle (A18: 9/8→1, 7/6→2, 5→3, 4/3→4, 2/1/0→5 [A20], N→unbekannt). $H_2$: nur Baujahr `027`, kein Umbaujahr `106` (A16).
  - $K_1$: Baujahr mit CH-Normgrenzen (vor 1967 = 9 → **33.4 %** der NBI-Brücken; A21).
  - $K_3$: nur Balken & Tee Beam (A32), Durchlauf aus `043A` (2/4/6) + $\ge 2$ Felder (`045`); 34 028 durchlaufende Platten → 1; 2 600 «durchlaufende» Einfeld-Balken → 1 (A28).
  - $K_6$: `042B` alle Gewässer-Kombis + «Relief for waterway» → 8.7 (A29); Verkehr/Other → 5.
  - $K_8$: 23 Codes auf 7 Gruppen + Tee Beam = Plattenbalken 0.5 (A23, A27, A32); detaillierte Taricska-Werte (Tab. 3.27, z. B. 70 645 Kastenträger 0.04 statt 1) als Variante (A26).
  - $K_9$: Beton/Spannbeton 1, Stahl/Alu/Eisen 5.67 (A22, A25), Holz/Mauerwerk/Other 6.67; kein Verbund (A33).
- **Fehlende Daten:** (1) Ersatzangabe (Baujahr, Gesamtlänge), (2) Ersatzwert = meist Strafwert (Ausnahmen: $K_8$ unbekannt = **0.4** [günstigster, 64 NBI, Variante A38], $K_7 = 25\text{ m}$), (3) Nicht definiert ($K_3 = 1$ bei 56 % ASTRA / 22 % NBI).
- **Pipeline & Regressionstest:** `map` → `factors` → `compute_pc` → `export`; nur `map` unterscheidet ASTRA/NBI (ab 8 Standardspalten identischer Code); vektorisiert (**~1 s** für 476 122 NBI-Brücken). **Regressionstest** gegen KUBA-Referenz (mit A31, ohne $K_{13}$): alle **4 336 Brücken** auf $\le 10^{-12}$ identisch, einzige Ausnahme die 17 Brücken nach A35 ($K_1 = 9$ statt 0.5, $P_\text{c}$ exakt 18×, Median-Einfluss < 0.1 %).

### Mögliche Fragen des Dozenten & Antworten
- **Frage:** *Warum haben Sie im Basisfall bei Stahl 5.67 (Code) statt 3.67 (ASTRA-Bericht) gewählt?*
  - **Antwort:** Erstens muss der Basisfall mit dem Referenzprogramm übereinstimmen, damit die Verifikation greift (A25). Zweitens begründet der ASTRA-Bericht die Absenkung auf 3.67 damit, dass der höhere Wert aus alten Stahlfachwerkbrücken stammt, die in der Schweiz selten sind — diese Begründung trifft auf die USA gerade nicht zu. 3.67 wird aber als eigene Sensitivitätsvariante geprüft.
- **Frage:** *Was genau ist der Fehler A35 bei den 17 ASTRA-Brücken ohne Norm- und Baujahr?*
  - **Antwort:** Laut ASTRA-Bericht sollte bei fehlendem Norm- und Baujahr der Strafwert $K_1 = 9$ greifen (A02). Im Referenzprogramm wird ein fehlendes Baujahr aber nicht als fehlend erkannt, sodass keine Jahresgrenze zutrifft und fälschlich der günstigste Wert 0.5 vergeben wird. Unsere Pipeline setzt die dokumentierte Regel (9) um; im Regressionstest wird diese Abweichung gezielt für genau diese 17 Brücken geprüft (Einfluss auf den ASTRA-Median < 0.1 %).
- **Frage:** *Wie stellen Sie technisch sicher, dass fehlende Werte nicht versehentlich als Faktor 1 in das Produkt eingehen?*
  - **Antwort:** Fehlende Angaben bleiben nach dem Mapping bewusst leer und erhalten erst in den Faktorfunktionen ihre definierten Ersatzwerte. Vor der Produktbildung prüft eine Kontrolle im Code, dass ausschliesslich $K_3$ leer sein darf — und zwar nur für Nicht-Balken/Nicht-Plattenbalken — sonst bricht das Programm mit Fehler ab.
- **Frage:** *Warum gilt $K_3$ für Tee Beams (Plattenbalken), aber nicht für durchlaufende Platten (34 028 NBI-Brücken)?*
  - **Antwort:** Ein Plattenbalken (T-Träger) trägt statisch wie ein Balken und wurde nach Rücksprache mit Ihnen bei $K_8$ als Plattenbalken (0.5) mit aktivem $K_3$ eingeordnet (A32; Variante ohne $K_3$ in Kap. 6). Plattenbrücken erhalten bei ASTRA im Referenzprogramm kein $K_3$, deshalb müssen auch die 34 028 durchlaufenden NBI-Platten konsistent mit 1 gerechnet werden.
- **Frage:** *Warum nutzen Sie im Basisfall nicht direkt die feineren Taricska-Werte aus Tab. 3.27 (z. B. Kastenbalken 0.04)?*
  - **Antwort:** Weil KUBA diese feine Querschnittsunterscheidung bei Balkenbrücken nicht kennt (Kastenbalken laufen bei ASTRA unter «Balken» = 1). Würde man die feineren Werte nur auf das NBI anwenden, würde das NBI einseitig günstiger gerechnet (v. a. die 70 645 Kastenträger mit Faktor 0.04 statt 1). Deshalb bleiben sie eine Sensitivitätsvariante (A26).
- **Frage:** *Was beweist der Regressionstest — und wo liegen seine Grenzen?*
  - **Antwort:** Er beweist zweifelsfrei, dass unser vektorisierter Rechenkern die Methode des Referenzprogramms auf Maschinengenauigkeit ($10^{-12}$) exakt nachbildet — und da das NBI ab dem Mapping exakt dieselben Funktionen durchläuft, ist der Rechenkern auch für die US-Daten verifiziert. Nicht bewiesen ist dadurch die fachliche Eindeutigkeit des NBI-Mappings selbst; diese wird über Mapping-Tests und die Sensitivitätsanalyse abgesichert.

---

## Kapitel 5: Ergebnisse

**Datei:** `typst/kapitel/05-ergebnisse.typ`

**Kernaussage:** Im Basisfall liegt $P_\text{c}$ der amerikanischen Brücken je nach Kennwert **1.47- bis 3.14-mal höher** als bei ASTRA, vor allem im Bereich hoher Werte ($\ge 10^{-3}/\text{Jahr}$). Ursache ist weniger ein genereller Niveauunterschied gleicher Bauweisen, sondern die **Bestandszusammensetzung** — insbesondere alte, statisch bestimmte Stahl- und Holzbrücken im NBI.

### Auf einen Blick
- **Basisfall-Kennwerte (476 122 NBI vs. 4 336 ASTRA, Rechenjahr 2026):**

| Kennwert | NBI (USA) | ASTRA (CH) | NBI / ASTRA (95 %-VB) |
|---|---|---|---|
| Median | $1.46\cdot 10^{-4}$ | $9.91\cdot 10^{-5}$ | **1.47** (1.29–1.90) |
| Mittelwert | $1.96\cdot 10^{-3}$ | $6.25\cdot 10^{-4}$ | **3.14** (2.82–3.47) |
| Geometrisches Mittel | $1.64\cdot 10^{-4}$ | $7.83\cdot 10^{-5}$ | **2.09** |
| Anteil $P_\text{c} \ge 10^{-3}$ | **23.3 %** | **11.8 %** | **1.97** (1.82–2.14) |

- **Schiefe & Unsicherheit:** Beide Verteilungen sind extrem rechtsschief (Variationskoeffizient 2.65 NBI vs. 3.45 ASTRA; Mittelwert > 10× Median im NBI). Statistische Unsicherheit des Vergleichs stammt wegen der grossen US-Stichprobe fast ganz aus den 4 336 ASTRA-Brücken; Normal- und Bootstrap-VB des Mittelwerts stimmen gut überein.
- **Faktorzerlegung (Verhältnis geom. Mittel; Produkt = 2.09):**
  - **Treiber USA > CH:** **$K_3$ Statik (1.80)** [Durchlauf 18.9 % vs. 32.6 %], **$K_9$ Baustoff (1.50)** [Stahl 32.9 % vs. 0.6 %], **$K_8$ Typ (1.10)** [Platte/Plattenbalken/Rahmen 26.0 % vs. 47.3 %].
  - **Neutral:** $K_7$ (1.00), $K_{11}/K_{13}$ (1.00).
  - **Günstiger für USA (< 1):** **$K_6$ Überführung (0.96)** [85.3 % ASTRA mit 8.7 wegen 79 % fehlend], **Grundwert $P_\text{f}\cdot K_4$ (0.88)** [trotz schlechterem Zustand $H_1=1.19\times$ wegen jüngerem Alter $H_2=0.88\times$, Median 48 vs. 51 J.], **$K_1$ (0.84)** [35.1 % ASTRA via Normjahr in 1967–1972].
- **Nach Baustoff:** Gleiche Materialien liegen nahe beieinander — **Beton 1.26×**, **Stahl 1.03×** → Gesamtunterschied kommt aus dem hohen US-Stahlanteil (33 % vs. 0.6 %). ASTRA «ohne Angabe» (10.6 %) liegt wegen Strafwert 6.67 auf Stahl-Niveau ($5.3\cdot 10^{-4}$).
- **Nach Brückentyp:** **Balken 10.3×** höher im NBI ($1.2\cdot 10^{-4}$ vs. $1.1\cdot 10^{-5}$), weil 3/4 der ASTRA-Balken Durchlaufträger sind (NBI ~1/4). Umgekehrt CH höher bei **Platten (0.77×)** und **Rahmen (0.36×)**. «Andere» (16.9×) inhaltlich kaum vergleichbar.
- **Mehrgipfligkeit ($\eta^2$ auf $\log P_\text{c}$):** 3 Gruppen aus **$K_3$** und **$K_1$** erklären **65 % (NBI)** bzw. **71 % (ASTRA)** der Varianz (NBI: $K_1$ 49 % > $K_3$ 34 %; ASTRA: $K_3$ 59 % > $K_1$ 26 %):
  - Durchlaufträger: NBI/ASTRA = **0.73** (NBI tiefer!) · Übrige ab 1973: **1.19** · **Übrige vor 1973 ($K_1 \ge 6$): 2.85** (58.6 % vs. 26.1 % $\ge 10^{-3}$; darin im NBI 80.8 % vor 1967 und 42.5 % Nicht-Beton vs. 40.4 % / 12.8 % bei ASTRA).

### Mögliche Fragen des Dozenten & Antworten
- **Frage:** *Warum verwenden Sie für die Faktorzerlegung das geometrische Mittel und nicht Median oder arithmetischen Mittelwert?*
  - **Antwort:** Weil $P_\text{c}$ ein Produkt der Einzelfaktoren ist: Nur beim geometrischen Mittel entspricht das Produkt aller einzelnen Faktorverhältnisse exakt dem Gesamtverhältnis (2.09). Mediane einzelner Faktoren fallen zudem wegen weniger Stufenwerte oft zusammen, und beim arithmetischen Mittel gilt die Multiplikativität nicht.
- **Frage:** *Die US-Brücken haben einen viel schlechteren Zustand (29 % vs. 8.5 % in ZK 3–5), trotzdem ist der Grundwert $P_\text{f}\cdot K_4$ im NBI günstiger (0.88×). Wie erklären Sie das?*
  - **Antwort:** Der Zustandsanteil $H_1$ ist im NBI tatsächlich 1.19-mal so hoch. Weil aber der Altersanteil $H_2$ deutlich grössere Zahlenwerte erreicht als $H_1$, prägt das Alter den Grundwert stärker. Da die amerikanischen Brücken im Median etwas jünger sind (48 vs. 51 Jahre; 37 % ab 1990), liegt $H_2$ beim 0.88-Fachen und überwiegt den schlechteren Zustand.
- **Frage:** *Warum sind die Schweizer Mediane bei Platten (0.77×) und Rahmen (0.36×) höher als die amerikanischen?*
  - **Antwort:** Bei Platten und Rahmen gilt $K_3 = 1$, sodass der grosse Durchlaufträger-Vorteil der ASTRA-Balken dort wegfällt. Gleichzeitig drücken bei ASTRA die häufigen Strafwerte (v. a. 79 % fehlende Überführung mit $K_6 = 8.7$) sowie der hohe Anteil in $K_1 = 6$ (Normjahr 1967–1972) den Median nach oben, während im NBI viele neuere Bauwerke ab 1990 stehen *(im Bericht noch als offenes Prüf-TODO vermerkt)*.
- **Frage:** *Der NBI-Mittelwert ist über zehnmal so hoch wie der Median — welche Kennzahl ist für den Vergleich massgebend?*
  - **Antwort:** Beide haben eine unterschiedliche Aussage: Wegen der stark rechtsschiefen Verteilung (Variationskoeffizient 2.65 bzw. 3.45) beschreibt der **Median** die typische Brücke am besten, während wenige sehr hohe Werte den **Mittelwert** stark nach oben ziehen. Der Mittelwert ist hingegen entscheidend, wenn man die erwartete Gesamtzahl der Einstürze pro Jahr abschätzt (Plausibilisierung in Kap. 7.2).
- **Frage:** *Wenn Beton (1.26×) und Stahl (1.03×) einzeln fast gleichauf liegen, wo entsteht dann der Länderunterschied?*
  - **Antwort:** Fast vollständig durch die **Bestandszusammensetzung** und die **älteste Gruppe**: Im NBI gibt es viel mehr Stahlbrücken (33 % vs. 0.6 %) und viel weniger Durchlaufträger (19 % vs. 33 %). In den drei Gipfelgruppen liegen Durchlaufträger im NBI sogar tiefer (0.73×) und neuere Brücken ab 1973 nur leicht höher (1.19×) — der eigentliche Abstand (2.85×) entsteht bei den alten, statisch bestimmten Brücken vor 1973.

---

## Kapitel 6: Sensitivitätsanalyse

**Datei:** `typst/kapitel/06-sensitivitaetsanalyse.typ`

**Kernaussage:** Über 14 Einzelvarianten und 2 ungünstige Kombinationen bleibt der höhere US-Anteil bei hohen Einsturzwahrscheinlichkeiten ($\ge 10^{-3}$) **durchgehend robust** ($\ge 1.46\times$), während das **Median-Verhältnis** empfindlich reagiert (1.02–3.50 einzeln; Umkehr auf 0.65 bzw. 0.88 in Kombinationen). Der Wegfall der **Strafwerte** zeigt zudem, dass der Basisfall für «USA > Schweiz» **vorsichtig** ist (Verhältnis steigt auf 3.50 / 5.57).

### Auf einen Blick
- **Vorgehen (analog Proske & Sarokhan 2026):** 14 Einzelvarianten (je 1 Annahme variiert) + 2 ungünstige Kombinationen (A40); bewertet über **Median NBI/ASTRA** und **Anteil $\ge 10^{-3}$ NBI/ASTRA** (je mit 95 %-Bootstrap-VB, 2 000 Ziehungen).
- **Zentrale Varianten im Überblick:**

| Variante (Annahme) | Anteil $\ge 10^{-3}$ NBI/ASTRA | Median NBI/ASTRA (95 %-VB) | Kernbefund |
|---|---|---|---|
| **Basisfall** | **1.97** (1.82–2.14) | **1.47** (1.29–1.90) | Vorsichtig wegen ASTRA-Strafwerten |
| **ohne Strafwerte** (A42) | **5.57** (4.87–6.46) | **3.50** (2.80–3.92) | Grösster Einzeleffekt (ASTRA-Median ×0.42, Anteil 4.2 %) |
| $K_1$-Grenzen +5 / −5 J. (A39) | 2.18 / 1.77 | **2.38** / **1.19** | Starker Hebel auf NBI-Median |
| Tee Beam ohne $K_3$ (A32) | 1.98 | **2.03** (1.78–2.61) | Nur 1.7 % (8 109 Brücken), aber NBI-Median ×1.38 |
| mit Durchlässen (A12/A36) | 1.58 | 1.76 | +147 782 Durchlässe senken NBI-Anteil $\ge 10^{-3}$ (18.6 %) |
| $K_1$ nur Baujahr ASTRA (A21) | 1.85 | 1.28 | 2 089 ASTRA-Brücken ändern sich (ASTRA-Median ×1.15) |
| Stahl 3.67 (A25) | 1.90 | 1.29 | 156 519 NBI vs. 25 ASTRA betroffen |
| Zustand nur Überbau (A19) | 1.95 | 1.44 | 71 740 NBI betroffen, geringer Effekt |
| $K_8$ nach Taricska (A26) | 1.79 | **1.02** (0.89–1.30) | **Einseitig!** (Kastenträger 0.04 nur im NBI) |
| **Kombi ohne Taricska** (A40) | **1.58** (1.47–1.71) | **0.88** (0.86–1.00) | Median kippt, Anteil $\ge 10^{-3}$ bleibt klar > 1 |
| **Kombi ungünstig** (A40) | **1.46** (1.35–1.58) | **0.65** (0.63–0.74) | Alle 5 senkenden Varianten zusammen |

- **Ohne messbare Wirkung:** 22-m-Regel (115 NBI, A37 → daher keine 30-m-Variante), unbekannte Brückentypen (64 NBI, A38), $K_6$-Reihenfolge ASTRA (24 ASTRA, A31).
- **Zerlegung «ohne Strafwerte» (A42; ASTRA-Ersatz = Verkehr 5 / Beton 1 / ZK 2):**
  - Nur Überführung (3 439 ASTRA) treibt v. a. den **Median** (ASTRA ×0.60 → NBI/ASTRA **2.46**).
  - Nur Baustoff (459 ASTRA) treibt v. a. den **Anteil $\ge 10^{-3}$** (11.8 % → 7.5 % → NBI/ASTRA **3.11**).
  - Nur Zustand (201 ASTRA) wirkt am schwächsten (ASTRA-Median ×0.83 → **1.77**).
- **Warum der Median springt:** Mehrgipflige, diskrete Verteilung mit Lücke am Median (NBI: 50. → 51. Perzentil springt von $1.46\cdot 10^{-4}$ auf $\sim 2.0\cdot 10^{-4}$; ASTRA hat insgesamt nur **807 verschiedene $P_\text{c}$-Werte**).
- **Vergleich Proske & Sarokhan (2026):** Gleiches Muster (dort Median 2.66, hohe Klassen Faktor ~4 und stabil, Median empfindlich; höchste Ränge in Rangliste am stabilsten — Details im Anhang).

### Mögliche Fragen des Dozenten & Antworten
- **Frage:** *Wie kann der Wegfall von $K_3$ bei nur 1.7 % der NBI-Brücken (8 109 Tee Beams) den NBI-Median um 38 % verschieben (1.47 → 2.03)?*
  - **Antwort:** Wegen der mehrgipfligen Verteilung mit diskreten Faktorstufen liegen die Werte genau im Bereich des Medians weit auseinander: Im NBI macht allein der Schritt vom 50. zum 51. Perzentil einen Sprung von $1.46\cdot 10^{-4}$ auf rund $2.0\cdot 10^{-4}$. Wandern 1.7 % der Brücken über den Median hinweg, springt dieser über diese Stufe.
- **Frage:** *In beiden ungünstigen Kombinationen kippt das Median-Verhältnis unter 1 (0.65 bzw. 0.88) — ist Ihre Hauptaussage damit widerlegt?*
  - **Antwort:** Nein, aber sie muss präzise formuliert werden: Die Aussage allein über den **Median** ist gegenüber gleichzeitigen ungünstigen Annahmen nicht robust. Die eigentliche Kernaussage im **Bereich hoher Einsturzwahrscheinlichkeiten ($\ge 10^{-3}$)** bleibt dagegen in jeder Einzelvariante und beiden Kombinationen stabil über 1 (mindestens 1.46×, VB 1.35–1.58). Zudem behalten die Kombinationen die ASTRA-Strafwerte bei — ohne sie steigt das Median-Verhältnis auf 3.50.
- **Frage:** *Warum stufen Sie die Variante «$K_8$ nach Taricska» (Median 1.02) als einseitig ein?*
  - **Antwort:** Weil KUBA bei Balkenbrücken nicht nach Querschnitten unterscheidet — Schweizer Hohlkastenbrücken sind als «Balken» ($K_8 = 1$) erfasst. In der Taricska-Variante erhalten aber 70 645 amerikanische Kastenträger $K_8 = 0.04$, während die Schweizer Pendants bei 1 bleiben. Damit gilt nicht mehr derselbe Faktorsatz für beide Länder, und der Vergleich wird künstlich nach unten verzerrt.
- **Frage:** *Wie rechtfertigen Sie in der Variante «ohne Strafwerte» (A42), dass fehlende ASTRA-Angaben einfach die häufigste bekannte Klasse erhalten (z. B. Überführung = Verkehr)?*
  - **Antwort:** Die häufigste Klasse soll ausdrücklich nicht die wahre Eigenschaft jeder Einzelbrücke schätzen — was die 3 439 ASTRA-Brücken tatsächlich überqueren, wissen wir aus den Daten nicht. Die Variante bildet vielmehr den Gegenpol zu den extrem konservativen Strafwerten des Basisfalls und zeigt, wie stark die unterschiedliche Datenqualität den Vergleich beeinflusst (Ersatzregel am 05.12. bestätigt).
- **Frage:** *Warum haben Sie auf die 30-m-Variante aus Proske & Sarokhan (2026) verzichtet?*
  - **Antwort:** Weil jede Brücke ab 30 m auch ab 22 m als Durchlaufträger gilt — die 30-m-Regel verändert also nur eine Teilmenge der 22-m-Regel (A37). Da schon bei 22 m nur 115 NBI-Brücken wechseln und weder Median noch Anteil $\ge 10^{-3}$ sich ändern, hätte 30 m erst recht keinen Effekt.
- **Frage:** *Warum steigt beim Einschluss der Durchlässe der Median (1.47 → 1.76), während der Anteil ab $10^{-3}$ sinkt (23.3 % → 18.6 %)?*
  - **Antwort:** Durchlässe erhalten unbekannten Typ ($K_8 = 0.4$, A36) und kein $K_3$ (= 1), überqueren aber fast alle ein Gewässer ($K_6 = 8.7$). Dadurch landen sie mehrheitlich im mittleren bis oberen Mittelfeld — oberhalb des bisherigen NBI-Medians ($1.46\cdot 10^{-4}$, was den Median auf $1.75\cdot 10^{-4}$ anhebt), aber meist unterhalb von $10^{-3}$ (was den Anteil im obersten Bereich von 23.3 % auf 18.6 % verdünnt).

---

## Kapitel 7: Diskussion

**Datei:** `typst/kapitel/07-diskussion.typ`

**Kernaussage:** Ordnet die Ergebnisse tragwerkstechnisch ein (Bestandszusammensetzung + Beispiel I-35W), plausibilisiert die Absolutwerte an beobachteten Einstürzen (USA 25–36×, CH ~30× überhöht), diskutiert die zentralen Grenzen ($K_3$, Verbundträger $K_9$, Kolk/Bruchkritik, $K_1$, Korrelationen, fehlende Faktoren) und leitet 7 Empfehlungen zur Datenharmonisierung ab.

### Auf einen Blick
- **Interpretation (Kap. 7.1):**
  - Abstand entsteht nicht durch schlechtere gleichartige Brücken, sondern durch **alte, statisch bestimmte Stahl- und Holzbrücken** im NBI (vor 1973, fehlendes $K_3$, hohes $K_1$/$K_9$). Auch in CH haben Holzbrücken höhere $P_\text{c}$, bei ASTRA aber nur 11 von 4 336 (Nationalstrassen!).
  - **Zustand vs. Alter:** Bei 41–50 J. ist $0.3\cdot H_2 \approx 1.5\cdot 10^{-5}$, während $0.7\cdot H_1$ (ZK 1–4) nur $0.7\cdot 10^{-6}$ bis $7\cdot 10^{-6}$ erreicht → erst in ZK 5 auf gleicher Höhe (Gewichtung laut Betreuer so gewollt).
  - **Praxisbeispiel I-35W (Minneapolis, 2007):** 1967 eröffnet, Stahlfachwerk über Mississippi, Einsturz durch zu dünne Knotenbleche unter Unterhaltslast → bündelt genau $K_6$ (Wasser), $K_9$ (Stahl), $K_8$ (Fachwerk/Andere), hohes $K_1$ (Bemessungsfehler) und fehlende Redundanz ($K_3$).
- **Plausibilisierung (Kap. 7.2):**
  - **USA (Taricska 2000–2012):** 341 Einstürze = 26/Jahr → beobachtet $5.5\cdot 10^{-5}$ (auf 476 122) bis $7.7\cdot 10^{-5}$ (auf ~340 000). Berechneter Mittelwert $1.96\cdot 10^{-3}$ (= **933 erwartete Einstürze/Jahr**) → **25- bis 36-mal zu hoch**.
  - **CH:** Beobachtet ~1 von 50 000 Brücken/Jahr ($\approx 2\cdot 10^{-5}$; persönliche Mitteilung / Proske & Gasparini 2027), ASTRA-Bericht schätzt $10^{-5}$ bis $10^{-4}$ → ASTRA-Mittelwert $6.25\cdot 10^{-4}$ liegt **~30-mal darüber** (gleiche Grössenordnung wie USA!).
  - **Baustoffe (USA):** Beobachtet Stahl/Beton = **5.7×** (Median berechnet 6.3×, aber Mittelwert 12×!). Überschätzung nach Material: **Beton 16×, Stahl 34×, Holz/Mauerwerk 48×** → Produkt unkorrelierter Faktoren verstärkt alte Stahl-/Holzbrücken überproportional (Mittelwert-Verhältnis 3.14 wohl zu hoch).
  - **Einschränkung:** Starkes **Underreporting** (kleine ländliche Brücken ab 6.1 m kaum in Medien → beobachtet = Untergrenze, reale Überschätzung wohl kleiner); andererseits enthält Taricska auch Teil-/Baueinstürze.
- **Zentrale Grenzen & Vertiefungen (Kap. 7.3):**
  - **Daten & Methode:** Ungleiche Bestandsabgrenzung (Wirkungsrichtung offen: Autobahnen besserer Zustand, aber NBI ohne Brücken < 6.1 m); ASTRA-Strafwerte; **fehlende Korrelationen** zwischen Faktoren; nicht berücksichtigte entlastende Faktoren ($K_{12}$ Gebrauchstauglichkeit, $K_2$ Grenzzustandskorrelation, Schnittgrössen-Konservativität bis Faktor 2).
  - **Statische Bestimmtheit $K_3$ (Kap. 7.3.4):** Tragwerkstechnisch klar (Einfeld = kinematisch bei 1 Versagen; Durchlauf = Redundanz/Momentenumlagerung/Fliessgelenke; Gerber = statisch bestimmt + Schwachstelle Gelenk; Rahmen meist statisch unbestimmt, aber $K_3=1$!). **Unsicherheit:** Faktor **0.014 vs. 0.1** (bei Kolk/Pfeilerausfall hilft Durchlaufwirkung kaum, eher Zwangsschnittgrössen); ausserdem sind von 211 463 US-Mehrfeld-Balken nur 42.5 % als durchlaufend codiert (Spannbeton 33.3 %, Stahl 61.9 % → unklare Codierung von nachträglich verbundenen Fertigteilträgern).
  - **Stahlträger als Verbundträger $K_9$ (Kap. 7.3.5, Zusatzrechnung A44):** Wenn alle 140 450 US-Stahlträger als Verbund ($K_9=1$) gelten (obere Grenze), sinkt Median NBI/ASTRA von 1.47 auf **0.95** (0.83–1.21), aber **Anteil $\ge 10^{-3}$ bleibt bei 1.51×** (17.9 % vs. 11.8 %). Für Basisfall spricht: Taricskas Faktor 5.67 wurde selbst aus NBI-Stahl inkl. Verbund hergeleitet!
  - **NBI-Zusatzfelder (Kap. 7.3.6):** Item 113 kolkkritisch (5.2 % = 19 043 Gewässerbrücken; 23 995 unbekannt `U`) → Median bereits **~4× höher** ($8.9\cdot 10^{-4}$ vs. $2.1\cdot 10^{-4}$). Item 92A bruchkritisch (3.5 % = 16 666 Brücken, davon 16 223 Stahl) → Median bereits **~15× höher** ($7.1\cdot 10^{-3}$ vs. $4.6\cdot 10^{-4}$). Methode bildet diese Risiken indirekt schon stark ab.
  - **Menschliche Fehler $K_1$ (Kap. 7.3.7, A21):** Test an 3 152 ASTRA-Brücken mit Normjahr: Baujahr liegt im Median **7 Jahre nach Normjahr** (705 Brücken davor → vermutlich Nachrechnung/Verstärkung); mit nur Baujahr wechseln **~2/3 die Klasse**, ASTRA-Median steigt um **+15 %** (Verhältnis 1.47 → 1.28). `DESIGN_LOAD_031` ersetzt Normjahr nicht (HS 20 in allen Altersklassen ~25–28 %; nur Code A fast nur neu: 44 % bei $K_1=0.5$).
- **7 Empfehlungen zur Datenharmonisierung (Kap. 7.4):** (1) ASTRA-Überführung vollständig erfassen, (2) ASTRA-Baustoff ergänzen, (3) NBI-Bemessungsnorm/-ausgabe erfassen, (4) Tragsystem & Querschnitt trennen, (5) Durchlaufwirkung für alle Baustoffe im NBI, (6) «unbekannt» vs. «nicht zutreffend» trennen, (7) Zuordnungen offenlegen & Gegenrechnung in beide Richtungen.

### Mögliche Fragen des Dozenten & Antworten
- **Frage:** *Warum überschätzt die Methode Stahlbrücken (34×) und Holz/Mauerwerk (48×) viel stärker als Betonbrücken (16×)?*
  - **Antwort:** Weil die Methode die Korrekturfaktoren als statistisch unabhängig multipliziert. In der Realität korrelieren die Merkmale aber stark: Alte Stahl- und Holzbrücken sind überdurchschnittlich oft vor 1967 gebaut ($K_1 = 9$) und statisch bestimmt ($K_3 = 1$). Im Produkt verstärken sich diese Effekte gegenseitig. Da solche Brücken im NBI viel häufiger sind, dürfte das Mittelwert-Verhältnis (3.14) den realen Unterschied überschätzen.
- **Frage:** *Sie berechnen eine Überschätzung von 25- bis 36-fach (USA) bzw. ~30-fach (Schweiz) — ist die Methode damit nicht unbrauchbar?*
  - **Antwort:** Für absolute Vorhersagen ja, deshalb interpretieren wir konsequent relativ. Gleichzeitig zeigen zwei Befunde, dass die Methode fachlich sinnvoll arbeitet: Erstens liegt die Überschätzung in beiden Ländern in derselben Grössenordnung (~30×) und dürfte wegen Underreporting kleiner ländlicher Einstürze real etwas geringer sein; zweitens bildet die Methode relative Unterschiede gut ab — sowohl zwischen Baustoffen (Median Stahl/Beton 6.3× vs. beobachtet 5.7×) als auch bei den unabhängigen NBI-Risikoindikatoren (kolkkritische Brücken 4×, bruchkritische Stahlbrücken 15× höher eingestuft).
- **Frage:** *Ist der Faktor $K_3 = 0.014$ für Durchlaufträger bei Hochwasser überhaupt gerechtfertigt?*
  - **Antwort:** Genau das kritisieren wir in Kap. 7.3.4: Bei Verkehrslasten bietet der Durchlaufträger durch plastische Momentenumlagerung echte Systemreserven. Bei Hochwasser und Kolk (fast 50 % der Einstürze) erzeugt eine Pfeilersetzung im Durchlaufträger aber Zwangsschnittgrössen, und bei vollständigem Pfeilerausfall reicht auch die Durchlaufwirkung meist nicht. Der ASTRA-Bericht selbst diskutiert deshalb den Faktor 0.1 statt 0.014 — damit wäre der Durchlauf-Vorteil siebenmal kleiner und der Abstand NBI/ASTRA deutlich geringer.
- **Frage:** *Wenn alle US-Stahlträger Verbundträger wären (A44), fällt der Median auf 0.95 — warum haben Sie das nicht im Basisfall oder in den Kombinationen?*
  - **Antwort:** Erstens ist A44 eine extreme Obergrenze (nicht alle Stahlträger sind Verbundträger), und selbst dort bleibt der Anteil $\ge 10^{-3}$ bei 1.51×. Zweitens — und das ist entscheidend — wurde der Faktor $K_9 = 5.67$ von Taricska selbst aus dem NBI-Stahlbestand *inklusive* der Verbundträger hergeleitet. Den Stahlträgern nachträglich den Verbundfaktor 1 zu geben, würde also der Herleitung des Faktors widersprechen.
- **Frage:** *Könnte man im NBI nicht `DESIGN_LOAD_031` als Ersatz für das fehlende Normjahr ($K_1$) nutzen?*
  - **Antwort:** Wir haben das geprüft: Das häufigste Lastmodell HS 20 (Code 5) kommt in allen Altersklassen fast gleich oft vor (28 % bei $K_1=9$, 25 % bei $K_1=0.5$). Nur Code A (im Coding Guide 1995 nicht beschrieben) tritt fast nur bei neueren Brücken auf (44 % bei $K_1=0.5$). `DESIGN_LOAD_031` trennt also keine Normgenerationen. Fachlich sauberer wären künftig eigene Klassengrenzen entlang der AASHTO-Normengeschichte.

---

## Kapitel 8: Fazit und Ausblick

**Datei:** `typst/kapitel/08-fazit-ausblick.typ`

**Kernaussage:** Beantwortet systematisch die drei Teilfragen und abschliessend die Hauptfrage und skizziert fünf konkrete Weiterentwicklungspfade (Methodenkalibrierung/Korrelationen, US-Normgenerationen, Datenqualität/Gegenrechnung, vertiefte Teilauswertungen, Risiko & weitere Länder).

### Auf einen Blick
- **Antworten auf die Forschungsfragen (Kap. 8.1):**
  1. *Übertragbarkeit:* Vollständig umsetzbar über explizite Zuordnungstabellen und Annahmen (wichtigste Vereinfachung: $K_1$ über Baujahr mit CH-Grenzen, A21); Python-Rechenkern vektorisiert (~1 s für 476 122 Brücken), an KUBA bis auf die 17 A35-Brücken exakt verifiziert.
  2. *Ländervergleich & Ursachen:* NBI im Basisfall 1.47× beim Median, 3.14× beim Mittelwert, 1.97× beim Anteil $\ge 10^{-3}$ (23.3 % vs. 11.8 %); Treiber sind $K_3$ und $K_9$ (alte, statisch bestimmte Stahl- und Holzbrücken), kaum der Zustand (Altersdominanz im Grundwert).
  3. *Robustheit & Plausibilität:* Anteil $\ge 10^{-3}$ durchgehend robust ($\ge 1.46\times$, ohne Korrelationsprüfung), Median empfindlich (1.02–3.50, kippt in Kombinationen); Basisfall wegen ASTRA-Strafwerten vorsichtig; Absolutwerte 25–36× zu hoch, relative Materialunterschiede plausibel.
  - **Hauptfrage-Fazit:** Im NBI weist ein robust grösserer Anteil der Brücken hohe $P_\text{c}$ auf als bei ASTRA — geprägt durch die Bestandszusammensetzung, abhängig von Datenqualität und Annahmen, und als Verteilung bekannter Risikomerkmale (nicht als absolute Sicherheitsmessung) zu verstehen.
- **5 Ausblick-Blöcke (Kap. 8.2):**
  1. *Methode:* Faktorkorrelationen einbeziehen; Gewichtung Zustand/Alter prüfen; **Kalibrierung an beobachtete Einsturzhäufigkeiten** (~25–36× USA, ~30× CH — setzt vollständige Einsturzerfassung voraus); NBI-Items 113 & 92A für $K_6$/$K_3$ nutzen.
  2. *US-Normgenerationen:* $K_1$-Grenzen aus AASHTO-Normengeschichte herleiten.
  3. *Daten & Kontrollrechnung:* ASTRA-Lücken schliessen, Abgrenzungseffekte & Inspektionsvorschriften prüfen, umgekehrte Kontrollrechnung (CH → NBI-Schema).
  4. *Vertiefte Auswertungen:* Bundesstaaten, Eigentümer (z. B. nur Interstate/State vs. kommunal), Klimazonen, angeglichene Altersverteilung, Karten über Koordinaten, Variante mit Erdbeben $K_{13}$.
  5. *Risiko & weitere Länder:* Schadensseite (AADT, Umleitungen, Kosten) ergänzen; Ausdehnung auf Deutschland (A14), Österreich oder Japan.

### Mögliche Fragen des Dozenten & Antworten
- **Frage:** *Wenn Sie die Arbeit noch einmal starten oder um ein Semester verlängern könnten — was wären Ihre Top-2-Prioritäten?*
  - **Antwort:** Erstens eine **Teilauswertung nach Eigentümerschaft / Strassenklasse im NBI** (nur Autobahn-/Interstate-Brücken vs. ASTRA-Nationalstrassen), um die ungleiche Bestandsabgrenzung zu bereinigen, kombiniert mit den fehlenden ASTRA-Überführungsdaten. Zweitens die **methodische Sensitivität bei $K_3$ (0.1 statt 0.014) und US-AASHTO-Normgenerationen für $K_1$**, weil genau diese beiden Faktoren die grössten Hebel und Unsicherheiten darstellen.
- **Frage:** *Was bräuchte es für die im Ausblick genannte Kalibrierung der Absolutwerte auf beobachtete Einsturzhäufigkeiten?*
  - **Antwort:** Erstens eine möglichst vollständige, systematische Einsturzerfassung (ohne starkes Underreporting kleiner ländlicher Brücken), damit die Referenzgrösse belastbar ist. Zweitens müsste man klären, wie viel der ~30-fachen Überschätzung auf fehlende Korrelationen und bisher unberücksichtigte entlastende Einflüsse ($K_{12}$, $K_2$, Schnittgrössen-Konservativität) zurückgeht, statt die Werte nur pauschal zu skalieren.

---

## Abstract & Anhang (Kurzüberblick)

**Dateien:** `typst/kapitel/00-abstract.typ` · `typst/kapitel/13-anhang.typ`

- **Abstract (~1 Seite, Deutsch):** Fasst Ausgangslage, Pipeline/Verifikation, Basisfall-Kennzahlen (1.47× Median, 23.3 % vs. 11.8 % $\ge 10^{-3}$), Ursache (alte, statisch bestimmte Stahl-/Holzbrücken), Robustheit (Anteil $\ge 10^{-3}$ robust, Median empfindlich, Korrelationen nicht geprüft), Plausibilisierung und Empfehlungen konsistent zusammen.
- **Anhang (Kap. 13):**
  - **13.1 Faktorenübersicht (`tab:faktoruebersicht`):** Alle Faktoren, Eingänge ASTRA/NBI, Klassenwerte, Fehlwertregeln, Annahmen.
  - **13.2 Mapping-Tabellen:** Kompletter Abdruck von `faktoren.csv` und aller NBI-Zuordnungstabellen (`zustand`, `baustoff`, `statik`, `ueberfuehrung`, `brueckentyp`).
  - **13.3 Annahmen (`tab:anhang-annahmen`):** Alle **44 Annahmen (A01–A44)** mit Quelle, Status und im Text direkt anklickbar verlinkt.
  - **13.4 Code & Reproduktion:** Datenaufbereitung (23 NBI-Spalten, Parquet 13 MB / < 0.2 s statt 289 MB / 24 s), Pipeline-Schritte, **Laufzeit** (~0.9 s für 476 122 NBI-Brücken ≈ **2 µs/Brücke**), KUBA-Referenzumgebung inkl. Patch A31 (einzige Code-Änderung) und **107 automatische Tests in 13 Dateien** (alle bestanden am 08.12.2026).
  - **13.5 KI-Log:** Platzhalter («Folgt in der Schlussversion.» — wird aus `ki-log.md` befüllt).
  - **13.6 Ranglistenstabilität:** Höchste 20 % der $P_\text{c}$-Ränge am stabilsten (Median-Spannweite 2.0 % NBI, 4.9 % ASTRA; mittleres Fünftel 8.8 % bzw. 14.4 %; bei ASTRA ändern nur 4 Varianten die Rangliste, dominiert von «ohne Strafwerte»).

---

## Offene Punkte / mögliche Kurzfragen an Prof. Proske heute
*(Direkt aus offenen TODOs im Bericht — ideal zum kurzen Abklären vor der Abgabe am 11.12.2026)*
1. **Zitate / Quellen nachführen:** Proske & Gasparini (2027) für Schweizer Einsturzhäufigkeit (Kap. 7.2) und Quelle für Konservativität der Schnittgrössen bis Faktor 2 (Kap. 7.3.3).
2. **Ranglistenstabilität im Anhang:** Soll sie im Bericht bleiben (im Paper eher für Einzelbetreiber-Priorisierung) oder als Zusatz drinbleiben?
3. **Formalia:** Reicht das deutsche Abstract (~1 Seite) gemäss BFH-Vorlage, oder ist zusätzlich ein englisches Abstract verlangt?
4. **KI-Log / Schlussversion:** Bestätigung, dass die Zusammenfassung aus `ki-log.md` im KI-Hilfsmittelverzeichnis (`bfh.typ`) und Anhang 13.5 passt.
