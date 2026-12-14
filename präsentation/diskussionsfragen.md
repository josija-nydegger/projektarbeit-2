# Diskussionsfragen mit Antworten

Vorbereitung für die 20 Minuten Diskussion am 16.12.2026.
Alle Zahlen stammen aus dem Bericht (Kapitel 5 bis 8, Anhang) bzw. aus `results/`, Rechenjahr 2026.
Die Antworten sind als Sprechvorlage gedacht: zuerst die Kernaussage in einem Satz, dann bei Bedarf die Zahl, dann die Backup-Folie.

**Tipps für die Diskussion**

- Frage kurz wiederholen oder umformulieren («Wenn ich richtig verstehe, geht es um …»), das gibt Zeit und stellt sicher, dass alle sie gehört haben.
- Mit der Kernaussage beginnen, nicht mit der Herleitung.
- Unsicherheiten offen benennen («Das habe ich nicht geprüft», «Das lässt sich mit den Daten nicht beantworten»); die Grenzen sind im Bericht dokumentiert und gehören zur Arbeit.
- Backup-Folien nur zeigen, wenn die Frage es verlangt; die Nummer direkt eintippen und mit Enter springen (PowerPoint-Bildschirmpräsentation).

**Backup-Folien:** 21 Faktortabelle · 22 Grundwert und Zustandsumrechnung · 23 K₁ und Baujahr · 24 Tornado (Varianten) · 25 drei Gipfel · 26 Grenzen · 27 Empfehlungen · 28 Rangliste · 29 fehlende Angaben und Strafwerte.

---

## Die fünf wahrscheinlichsten Fragen

1. Sind amerikanische Brücken jetzt gefährlicher? → [D1](#d1)
2. Warum spielt der schlechtere Zustand der US-Brücken kaum eine Rolle? → [D3](#d3)
3. Wie gut ist die Vereinfachung bei K₁ (Baujahr statt Normjahr)? → [C1](#c1)
4. Wenn die Werte 25- bis 36-mal zu hoch sind, was taugt die Methode? → [E2](#e2)
5. Ist ein Durchlaufträger wirklich 70-mal sicherer als ein Einfeldträger? → [B3](#b3)

---

## A Verständnisfragen (eher aus dem Publikum)

### A1 Was bedeutet eine Einsturzwahrscheinlichkeit von 10⁻⁴ pro Jahr?

- Von 10 000 Brücken mit diesem Wert würde man rechnerisch eine Brücke pro Jahr erwarten, die einstürzt.
- Die Zehnerpotenz ist die wichtigere Information als die Ziffer davor: 10⁻³ ist zehnmal höher als 10⁻⁴.
- Wichtig: Die absoluten Werte der Methode sind zu hoch (siehe E1), deshalb vergleiche ich vor allem relativ.

### A2 Warum vergleicht man Median und nicht einfach den Mittelwert?

- Die Verteilung ist sehr schief: wenige Brücken mit sehr hohen Werten ziehen den Mittelwert stark nach oben.
- Der Median ist die «mittlere Brücke» und reagiert kaum auf diese Extremwerte.
- Darum habe ich beide angegeben: Median 1.47-mal, Mittelwert 3.14-mal, Anteil ab 10⁻³ 1.97-mal so hoch im NBI.

### A3 Woher stammen die Faktoren?

- Aus Einsturzstatistiken und Literatur, zusammengestellt im ASTRA-Bericht von Proske und Standtke (unveröffentlicht) und umgesetzt im Programm für die Datenbank KUBA.
- Beispiel Baustoff: Stahlbrücken stürzen in den USA bezogen auf den Bestand rund 5.7-mal so häufig ein wie Betonbrücken (Taricska); daraus ergibt sich K₉ = 5.67.
- → Folie 21 (Faktortabelle).

### A4 Was sind NBI, ASTRA und KUBA?

- NBI: National Bridge Inventory der FHWA, die öffentliche Datenbank aller US-Strassenbrücken ab 6.1 m lichter Öffnung, frei zugänglich.
- ASTRA: Bundesamt für Strassen, Betreiber der Schweizer Nationalstrassen.
- KUBA: die Datenbank des ASTRA für Kunstbauten und Tunnel, aus der die 4 336 Brücken stammen.

### A5 Wie lange dauert die Berechnung für eine halbe Million Brücken?

- Die eigentliche Berechnung aller US-Brücken dauert rund eine Sekunde, weil der Code spaltenweise (vektorisiert) rechnet statt Brücke für Brücke.
- Viel aufwendiger war die Zuordnung der US-Daten zu den Schweizer Kategorien.

---

## B Fragen zur Methode

### B1 Warum wird der Grundwert zu 70 % aus dem Zustand und zu 30 % aus dem Alter gebildet?

- Die Gewichtung stammt aus der Methode und ist laut Betreuer so gewollt.
- Begründung: In die Zustandsklasse gehen wesentlich mehr Einflüsse ein als ins Alter.
- Es ist eine vereinfachende Festlegung, weil die Zusammenhänge zwischen Zustand, Tragsicherheit und Einsturz sehr komplex sind.
- → Folie 22, Bericht Abschnitt Interpretation (Kap. 7.1).

### B2 Die Faktoren werden einfach multipliziert. Sind sie nicht voneinander abhängig?

- Ja, das ist eine der wichtigsten Grenzen: Alte Brücken sind häufiger aus Stahl oder Holz, öfter statisch bestimmt und nach älteren Normen bemessen.
- Treffen mehrere ungünstige Faktoren zusammen, verstärken sie sich im Produkt.
- Die Plausibilisierung deutet darauf hin: Stahl wird 34-fach, Holz/Mauerwerk 48-fach, Beton nur 16-fach überschätzt.
- Weil das NBI mehr solche Brücken hat, ist der Unterschied beim Mittelwert und in den hohen Klassen wahrscheinlich zu gross.
- Proske und Sarokhan nennen das selbst als Schwäche und schlagen vor, Korrelationen künftig einzubeziehen.
- → Folie 26.

### B3 Ist ein Durchlaufträger wirklich 70-mal sicherer als ein Einfeldträger (K₃ = 0.014)?

- Die Richtung ist tragwerkstechnisch gut begründet: Ein Durchlaufträger ist statisch unbestimmt und kann Schnittgrössen umlagern, ein Einfeldträger hat keinen zweiten Lastpfad.
- Die Grösse ist unsicher: Der ASTRA-Bericht stützt 0.014 auf zwei Zehnerpotenzen nach Schneider et al.; die ursprüngliche Fassung der Methode verwendete nur eine Zehnerpotenz (0.1).
- Bei Hochwasser, der Hauptursache, hilft die Durchlaufwirkung nicht unbedingt: Setzt sich ein unterspülter Pfeiler, entstehen beim Durchlaufträger sogar Zwängungen.
- Mit 0.1 würde der Unterschied zwischen USA und Schweiz kleiner, weil ASTRA mehr Durchlaufträger hat (32.6 % gegenüber 18.9 %). Diese Variante habe ich nicht gerechnet; sie wäre eine sinnvolle Ergänzung.
- → Bericht Abschnitt K₃ (Kap. 7.3).

### B4 Warum K₁₁ (Robustheit) und K₁₃ (Erdbeben) gleich 1?

- K₁₁: Die Robustheit ist laut Methode bereits im Faktor K₁ für menschliche Fehler enthalten (A09).
- K₁₃: Für beide Datensätze nicht berücksichtigt (A10), damit der Faktorsatz gleich bleibt. Mit den NBI-Koordinaten liesse sich eine Variante rechnen (Ausblick).

### B5 Warum wird nicht das Umbau- oder Instandsetzungsjahr verwendet?

- Das Referenzprogramm verwendet nur das Baujahr; Instandsetzungen sind dort nicht programmtechnisch umgesetzt (A16).
- Damit beide Länder gleich behandelt werden, gilt das auch für das NBI.

### B6 Werden Folgen (Verkehr, Kosten) berücksichtigt, also das Risiko?

- Nein, die Arbeit untersucht bewusst nur die Einsturzwahrscheinlichkeit.
- Für ein Risiko bräuchte es zusätzlich Verkehrsmengen, Umleitungen und Schadenskosten; das ist im Ausblick genannt.

---

## C Fragen zu Daten und Angleichung

### C1 Das NBI hat kein Normjahr. Wie gut ist die Vereinfachung mit dem Baujahr (K₁)?

- Zwei Vereinfachungen: Baujahr statt Normjahr und Schweizer Normgenerationen für die USA (A21).
- Die erste habe ich am ASTRA-Bestand getestet, wo für 3 152 Brücken ein Normjahr vorliegt: Rund zwei Drittel wechseln die Klasse, der Median steigt aber nur um rund 15 %. Das Verhältnis NBI/ASTRA sinkt dann von 1.47 auf 1.28.
- Die zweite lässt sich nicht direkt prüfen. Verschiebt man die Grenzen um ±5 Jahre, liegt das Verhältnis der Mediane zwischen 1.19 und 2.38; K₁ gehört damit zu den einflussreichsten Annahmen.
- Die Bemessungslast im NBI (z. B. HS 20) trennt keine Normgenerationen und kann das Normjahr nicht ersetzen.
- Besser wären Grenzen nach den amerikanischen AASHTO-Normausgaben (Ausblick).
- → Folie 23.

### C2 Wie wurden die US-Zustandsnoten in Schweizer Zustandsklassen umgerechnet?

- Über eine Umrechnungstabelle des Betreuers (A18): Noten 9/8 → Klasse 1, 7/6 → 2, 5 → 3, 4/3 → 4, 2/1 → 5.
- Es ist eine Annahme, und die Länder bewerten möglicherweise unterschiedliche Parameter mit unterschiedlicher Wichtung.
- Weil der Zustand den Grundwert wenig beeinflusst, wirkt sich das kaum aus: Nur mit der Überbaunote ändert sich das Verhältnis von 1.47 auf 1.44.
- → Folie 22.

### C3 Sind 4 336 Nationalstrassenbrücken und 476 122 US-Brücken überhaupt vergleichbar?

- Nur eingeschränkt: Schweiz = Netz eines Betreibers (Nationalstrassen), USA = alle öffentlichen Strassenbrücken aller Verwaltungsebenen.
- Die Richtung des Effekts ist offen: Autobahnbrücken sind meist in besserem Zustand als kommunale Brücken, umgekehrt schliesst das NBI kleine Brücken unter 6.1 m aus, die bei ASTRA enthalten sind (362 Brücken).
- Darum spreche ich immer von «Schweizer Nationalstrassenbrücken», nicht vom ganzen Schweizer Bestand.
- Der kleine Schweizer Bestand bestimmt fast die ganze statistische Unsicherheit (Vertrauensbereich des Median-Verhältnisses 1.29–1.90).

### C4 Warum wurden die Durchlässe ausgeschlossen?

- ASTRA führt keinen Bauwerkstyp Durchlass (A12), mit Durchlässen wären die Bestände noch weniger vergleichbar.
- Als Variante gerechnet (147 782 Durchlässe): Median-Verhältnis 1.76, Anteil-Verhältnis 1.58; die Richtung der Aussage bleibt.

### C5 Bei ASTRA fehlen viele Angaben. Wie wurde das behandelt?

- Wie im Referenzprogramm erhalten fehlende Angaben den ungünstigsten Wert (Strafwert).
- Betroffen ist fast nur ASTRA: bei 79 % fehlt die Überführung, bei 10.6 % der Baustoff, bei 4.6 % die Zustandsklasse.
- Ohne Strafwerte sinkt der ASTRA-Median auf das 0.42-Fache, und das Verhältnis steigt von 1.47 auf 3.50.
- Der Basisfall ist also vorsichtig, und der Vergleich ist zum Teil auch ein Vergleich der Datenqualität.
- → Folie 29 (fehlende Angaben und Wirkung der Strafwerte), Folie 24 (alle Varianten).

### C6 Viele US-Stahlbrücken sind doch Verbundbrücken. Warum Faktor 5.67 statt 1?

- Das NBI kennt keine Kategorie Verbund; die 140 450 Stahlträgerbrücken gelten als Stahl (A33).
- Der Faktor 5.67 wurde aus denselben NBI-Daten hergeleitet (Taricska), in denen Verbundbrücken ebenfalls als Stahl zählen; das ist also konsistent.
- Als obere Grenze gerechnet (alle Stahlträger als Verbund): Median-Verhältnis 0.95, Anteil ab 10⁻³ aber weiterhin 1.51-mal so hoch.

### C7 Warum Stahl mit 5.67 und nicht mit 3.67 wie im ASTRA-Bericht?

- Der ASTRA-Bericht senkt den Wert, weil alte Stahlfachwerke in der Schweiz selten sind; diese Begründung passt nicht auf die USA.
- Das Referenzprogramm verwendet 5.67, darum auch der Basisfall (A25). Variante mit 3.67: Verhältnis 1.29 statt 1.47.

### C8 Wurde der eigene Code überprüft?

- Ja, mit einem Regressionstest gegen das Referenzergebnis des KUBA-Programms für alle 4 336 ASTRA-Brücken.
- Alle Faktoren und P_c stimmen überein, ausser bei 17 Brücken ohne Norm- und Baujahr: Dort vergibt das Referenzprogramm den günstigsten Wert, mein Code folgt der dokumentierten Regel mit dem ungünstigsten (A35).
- Für das NBI gibt es keine Referenz; dort habe ich Zuordnungen und Zählungen mit Tests geprüft.

---

## D Fragen zu Ergebnis und Interpretation

### D1 Sind amerikanische Brücken jetzt gefährlicher als Schweizer?

- Vorsichtig formuliert: Im NBI hat ein grösserer Anteil der Brücken eine hohe berechnete Einsturzwahrscheinlichkeit (23.3 % gegenüber 11.8 % ab 10⁻³ pro Jahr), und das bleibt in allen Varianten so.
- Der Grund ist die Zusammensetzung des Bestands: mehr alte, statisch bestimmte Stahl- und Holzbrücken. Gleiche Baustoffe liegen nahe beieinander (Beton 1.26-mal, Stahl 1.03-mal).
- Die Methode misst keine tatsächliche Sicherheit, sondern zeigt, wie sich bekannte Risikomerkmale auf die Bestände verteilen.
- → Folie 13 bzw. 25.

### D2 Wo genau entsteht der Unterschied?

- Bei den älteren Brücken ohne Durchlaufwirkung (vor 1973): Median 2.85-mal so hoch, 58.6 % gegenüber 26.1 % ab 10⁻³.
- Bei den Durchlaufträgern liegt das NBI sogar tiefer (0.73), bei den neueren übrigen Brücken nur wenig höher (1.19).
- → Folie 25 (drei Gipfel).

### D3 Die US-Brücken sind in viel schlechterem Zustand. Warum spielt das kaum eine Rolle?

- 29.2 % der US-Brücken liegen in den Zustandsklassen 3 bis 5, bei ASTRA 8.5 %.
- Im Grundwert ist aber der Altersanteil meist viel grösser als der Zustandsanteil: Bei 41–50 Jahren beträgt 0.3 · H₂ rund 1.5 · 10⁻⁵, der Zustandsanteil 0.7 · H₁ in den Klassen 1 bis 4 nur 0.7 · 10⁻⁶ bis 7 · 10⁻⁶.
- Erst in Zustandsklasse 5 sind beide Anteile ähnlich gross.
- Das ist eine wichtige Einschränkung der Methode; die Gewichtung von Zustand und Alter zu prüfen, steht im Ausblick.
- → Folie 9 und 22.

### D4 Warum ist die Verteilung so «zackig» mit mehreren Gipfeln?

- Weil zwei Faktoren grosse Sprünge machen: K₃ (Durchlaufträger fast zwei Zehnerpotenzen tiefer) und K₁ (vor 1973 etwa eine Zehnerpotenz höher).
- Diese drei Gruppen erklären 65 % (NBI) bzw. 71 % (ASTRA) der Streuung des Logarithmus von P_c.
- Proske und Sarokhan fanden ebenfalls mehrere Gipfel.
- → Folie 25.

### D5 Warum sind die Unterschiede zwischen den Bundesstaaten so gross?

- Die Mediane reichen vom 0.25-Fachen (Nevada) bis zum 15.8-Fachen (District of Columbia, nur 250 Brücken) des ASTRA-Medians.
- Sie folgen weitgehend denselben Merkmalen: Rangkorrelation mit dem medianen Alter 0.74, mit dem Anteil vor 1973 0.70, mit dem Stahlanteil 0.59.
- Beispiel Massachusetts: Brücken im Median 66 Jahre alt, 59 % Stahl; Nevada: 35 Jahre, 20 % Stahl.
- Das ist nur ein Zusammenhang über die Staaten, keine Ursachenanalyse; weitere Einflüsse wie das Klima wurden nicht untersucht (Ausblick).
- → Folie 14.

### D6 Der Fall I-35W in Minneapolis 2007: Hätte die Methode das erkannt?

- Die Methode bewertet keine einzelne Brücke im Detail, aber bei einer solchen Brücke treffen mehrere ungünstige Merkmale zusammen: Gewässer (K₆), Stahl (K₉), Fachwerk (K₈) und eine hohe K₁-Klasse.
- Ursache waren zu dünn bemessene Knotenbleche, also genau ein menschlicher Fehler, wie ihn K₁ abbilden soll, und fehlende Redundanz.
- Ob diese Brücke im NBI 2024 noch enthalten ist bzw. welchen Wert sie hätte, habe ich nicht ausgewertet.

---

## E Fragen zu Robustheit und Plausibilität

### E1 Wie stark hängen die Ergebnisse von den Annahmen ab?

- Robust: Der Anteil ab 10⁻³ ist im NBI in allen 14 Einzelvarianten und beiden Kombinationen höher (mindestens 1.46-mal, Basisfall 1.97).
- Nicht robust: Das Median-Verhältnis reicht von 1.02 bis 3.50 und kehrt sich in den ungünstigen Kombinationen um (0.65 bzw. 0.88).
- Grösster Einfluss: Strafwerte für fehlende Angaben, K₁-Grenzen, Brückentypen nach Taricska.
- → Folie 15 und 24.

### E2 Die Werte sind 25- bis 36-mal zu hoch. Was taugt die Methode dann?

- Die Überschätzung bestätigt die Einschätzung der Autoren; die Methode ist für relative Vergleiche gedacht.
- Die Unterschiede zwischen den Baustoffen gibt sie in der richtigen Grössenordnung wieder: beobachtet Stahl/Beton 5.7, berechnete Mediane 6.3.
- Die beobachteten Einstürze sind eher zu tief, weil nicht alle Bundesstaaten melden und kleine Brücken kaum in den Medien erscheinen; die echte Überschätzung dürfte also kleiner sein.
- Gründe für zu hohe Werte: K₁₂ (Gebrauchstauglichkeit) und K₂ (Korrelation der Grenzzustände) sind nicht berücksichtigt, Konservativitäten in den Schnittgrössen bis Faktor 2, und die unabhängige Multiplikation.
- Der nächste Schritt wäre eine Kalibrierung an beobachteten Einsturzhäufigkeiten (Ausblick).
- → Folie 16.

### E3 Wie wurde die Überschätzung für die Schweiz bestimmt?

- Mit Proske und Gasparini (2026): 124 Einstürze 1852–2025, rund 55 000 Brücken, ab 1910 etwa 1.1–1.2 · 10⁻⁵ pro Jahr.
- Der berechnete ASTRA-Mittelwert (6.25 · 10⁻⁴) liegt rund 30- bis 46-mal darüber, also in derselben Grössenordnung wie in den USA.
- Einschränkung: Die beobachteten Einstürze betreffen vor allem ländliche Brücken, nicht die Nationalstrassen.

### E4 Was sagt der Vertrauensbereich aus?

- Er stammt aus einem Bootstrap mit 2 000 Wiederholungen und erfasst nur die statistische Unsicherheit wegen der begrenzten Brückenzahl.
- Die Unsicherheit der Methode und der Annahmen ist darin nicht enthalten; die prüft die Sensitivitätsanalyse.

### E5 Wie unterscheiden sich die Ergebnisse von Proske und Sarokhan (2026)?

- Dort Median-Verhältnis 2.66 im Basisfall und rund viermal höhere Anteile in den höchsten Klassen; hier kleiner (1.47 bzw. 1.97).
- Gleiches Grundmuster: Der Unterschied liegt in den hohen Klassen und bleibt dort stabil, der Median reagiert empfindlich.
- Direkter Vergleich nur eingeschränkt möglich, weil dort nur ein Betreiber angeglichen wurde.

---

## F Fragen zu Praxis und Ausblick

### F1 Was kann das ASTRA von den USA lernen (und umgekehrt)?

- Datenseitig: Das NBI ist fast lückenlos ausgefüllt; bei ASTRA fehlen vor allem Überführung und Baustoff, und genau diese Strafwerte prägen das Schweizer Ergebnis.
- Umgekehrt fehlt dem NBI ein Feld für die Bemessungsnorm, das die wichtigste Vereinfachung dieser Arbeit überflüssig machen würde.
- Für die Erhaltung: Die hohen Werte konzentrieren sich auf alte, statisch bestimmte Stahl- und Holzbrücken. Das ist eine Einordnung, keine Empfehlung aus dem Bericht; die Empfehlungen dort betreffen die Daten.
- → Folie 17 und 27 (sieben Empfehlungen).

### F2 Kann ein Betreiber die Methode praktisch einsetzen?

- Ja, sie braucht nur Merkmale, die meist schon in der Datenbank stehen, und rechnet auch grosse Netze in Sekunden.
- Sinnvoll ist sie als Ergänzung zur Zustandsbewertung, um Brücken zu priorisieren, nicht als Ersatz für Inspektion und Nachrechnung.
- Die Ränge der Brücken mit den höchsten Werten sind über alle Varianten am stabilsten (Folie 28).

### F3 Was würden Sie als Nächstes untersuchen?

- Korrelationen zwischen den Faktoren berücksichtigen und die Methode an beobachteten Einstürzen kalibrieren.
- K₁-Grenzen nach amerikanischen Normgenerationen (AASHTO).
- Variante K₃ = 0.1; Kolkgefährdung (Item 113) und bruchkritische Bauteile (Item 92A) zur Verfeinerung im NBI.
- Teilbestände (Eigentümer, Klimazone), Vergleich mit deutschen Strassenbrücken gemäss Themeneingabe.

### F4 Warum wurde der Vergleich mit Deutschland aus der Themeneingabe nicht gemacht?

- Der Schwerpunkt wurde auf den Vergleich NBI–ASTRA gelegt (A14); Deutschland ist im Ausblick als naheliegende Erweiterung genannt.
- Die Zuordnungstabellen und die Pipeline lassen sich dafür direkt weiterverwenden.
