#import "../vorlage/bfh.typ": gls

= Sensitivitätsanalyse <sec:sensitivitaet>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: results/sensitivitaet/kennwerte.csv, uebersicht.md, rangliste_stabilitaet.csv und <variante>.md
// (python -m src.berechnung --alle-varianten, python -m src.sensitivitaet, python -m src.plot_sensitivitaet), Rechenjahr 2026.

== Definition der Varianten

Mit der Sensitivitätsanalyse wird geprüft, wie stark die Ergebnisse von den Annahmen abhängen, die für die Angleichung der beiden Datensätze nötig waren.
Jede Variante ändert genau eine Annahme gegenüber dem Basisfall, alle anderen bleiben gleich (@tab:varianten).
Das Vorgehen folgt dem Vergleich von #cite(<proskeVergleichEinsturzwahrscheinlichkeitBruecken2026>, form: "prose")\; drei Varianten übernehmen deren Regeln für unbekannte Tragsysteme und Brückentypen.

#figure(
  table(
    columns: (1.3fr, auto, 2.4fr, auto),
    table.header([Variante], [Annahme], [Änderung gegenüber dem Basisfall], [betrifft]),
    [Zustand nur Überbau], [A19], [Zustand nur aus der Überbaunote `059` statt aus der tiefsten Note aller Bauteile], [#gls("nbi")],
    [Stahl 3.67], [A25], [K#sub[9] für Stahl 3.67 gemäss Quelldokument statt 5.67 gemäss KUBA-Code], [beide],
    [K#sub[8] nach Taricska], [A26], [alle 14 Brückentypen aus Tab. 3.27 des Quelldokuments statt der KUBA-Gruppen], [#gls("nbi")],
    [Tee Beam ohne K#sub[3]], [A32], [Tee Beams erhalten kein K#sub[3]], [#gls("nbi")],
    [K#sub[6] KUBA-Reihenfolge], [A31], [bei mehreren „Überquert“-Einträgen der erste Eintrag statt des Gewässers], [ASTRA],
    [K#sub[1] nur Baujahr], [A21], [K#sub[1] nur aus dem Baujahr, ohne Normjahr], [ASTRA],
    [K#sub[1]-Grenzen −5 und +5 Jahre], [A39], [alle Klassengrenzen von K#sub[1] fünf Jahre früher bzw. später], [#gls("nbi")],
    [Einfeldträger bis 22 m], [A37], [Balken ohne Angabe zur Durchlaufwirkung ab 22 m Spannweite als Durchlaufträger], [#gls("nbi")],
    [Unbekannt als Balken, Plattenbalken, Platte], [A38], [unbekannte Brückentypen mit K#sub[8] = 1 bzw. 0.5 statt 0.4], [#gls("nbi")],
    [mit Durchlässen], [A12, A36], [die 147 782 Durchlässe eingeschlossen, Brückentyp unbekannt], [#gls("nbi")],
    [ohne Strafwerte], [A42], [fehlende Überführung, fehlender Baustoff und fehlende Zustandsklasse erhalten die häufigste bekannte Klasse statt des ungünstigsten Werts], [beide],
    [Kombination ungünstig], [A40], [Zustand nur Überbau, K#sub[1]-Grenzen −5 Jahre, K#sub[8] nach Taricska, K#sub[1] nur Baujahr, Stahl 3.67 gleichzeitig], [beide],
    [Kombination ohne Taricska], [A40], [wie Kombination ungünstig, ohne K#sub[8] nach Taricska], [beide],
  ),
  caption: [Varianten der Sensitivitätsanalyse; jede Variante ändert eine Annahme gegenüber dem Basisfall, die Kombinationen mehrere],
) <tab:varianten>

Die Varianten mit den K#sub[1]-Grenzen und mit unbekannten Brückentypen bestehen aus zwei bzw. drei Rechnungen, insgesamt sind es 14 Varianten.
Die Regel des unbekannten Tragsystems wird nur mit 22 m gerechnet, nicht zusätzlich mit 30 m wie bei #cite(<proskeVergleichEinsturzwahrscheinlichkeitBruecken2026>, form: "prose").
// TODO: Begründung, warum nur 22 m und nicht zusätzlich 30 m in eigenen Worten (Entscheid Student, A37).

Die beiden Kombinationen fassen alle Varianten zusammen, die das Verhältnis der Mediane einzeln senken.
Sie bilden den ungünstigsten Fall für die Aussage, dass die amerikanischen Brücken höhere Einsturzwahrscheinlichkeiten haben als die Schweizer Brücken.
Die Variante ohne Strafwerte erhöht das Verhältnis und ist deshalb in keiner Kombination enthalten.

Die Variante K#sub[8] nach Taricska ist einseitig.
Sie ändert nur die Brückentypen des #gls("nbi"), weil sich die KUBA-Typen von ASTRA den zusätzlichen Typen aus Tab. 3.27 des Quelldokuments nicht zuordnen lassen.
So erhalten amerikanische Kastenträger K#sub[8] = 0.04, während Schweizer Hohlkastenbrücken, die in KUBA nicht als eigener Typ erfasst sind und vermutlich zu den Balkenbrücken gehören, weiterhin K#sub[8] = 1 erhalten.
Damit gilt für die beiden Datensätze nicht mehr derselbe Faktorsatz.
Das Verhältnis zwischen #gls("nbi") und ASTRA ist in dieser Variante deshalb nach unten verzerrt und nicht als Annäherung der beiden Länder zu lesen.
Aus diesem Grund wird die ungünstige Kombination zusätzlich ohne diese Variante gerechnet.
// TODO: Text ergänzen/anpassen (Student); prüfen, ob sich ASTRA-Typen den Typen aus Tab. 3.27 zuordnen liessen.

Die Variante ohne Strafwerte prüft die Regel für fehlende Angaben.
Im Basisfall erhalten Brücken ohne Angabe wie in KUBA meist den ungünstigsten Wert, im Folgenden Strafwert genannt (@sec:fehlende-daten).
Diese Strafwerte treffen fast nur den ASTRA-Datensatz (@tab:fehlende-angaben): Bei 79 % der Schweizer Brücken fehlt die Überführung, bei 10.6 % der Baustoff und bei 4.6 % eine gültige Zustandsklasse.
In der Variante erhalten diese Brücken stattdessen die häufigste bekannte Klasse desselben Datensatzes.
Bei ASTRA sind das die Überführung eines Verkehrswegs (K#sub[6] = 5 statt 8.7), Beton (K#sub[9] = 1 statt 6.67) und die Zustandsklasse 2.
Im #gls("nbi") ändert die Variante nur die 572 Brücken ohne Zustandsnote, weil dort Gewässer die häufigste Überführung sind und die 26 Brücken ohne Angabe damit unverändert bleiben.
Fehlende Baujahre und Spannweiten bleiben wie im Basisfall, ebenso unbekannte Brückentypen, für die bereits eigene Varianten gerechnet werden.
Die häufigste Klasse ist ein einfacher Ersatzwert und nicht die wahrscheinlichste Angabe für die einzelne Brücke.
Die Variante zeigt deshalb vor allem, wie stark die Strafwerte das Ergebnis prägen.
Zusätzlich wird sie in drei Rechnungen zerlegt, die jeweils nur eine der drei Angaben ersetzen; diese Rechnungen zählen nicht als eigene Varianten.
// TODO: Ersatzregel (häufigste Klasse) vom Betreuer bestätigen lassen (A42).

== Ergebnisse und Robustheit der Aussagen

=== Verteilung der Einsturzwahrscheinlichkeit

@fig:histogramme-differenz zeigt, wie sich der Anteil der Brücken pro Klasse gegenüber dem Basisfall ändert.
Dargestellt sind nur die Varianten mit einer Änderung von mindestens 0.5 Prozentpunkten in einer Klasse.
Die Regel für unbekannte Tragsysteme, die Varianten für unbekannte Brückentypen und die K#sub[6]-Reihenfolge bei ASTRA ändern die Verteilung weniger und sind nicht dargestellt.
Die Brückentypen nach Taricska verschieben die amerikanischen Brücken am deutlichsten in tiefere Klassen; in den Kombinationen kommt die Verschiebung der Schweizer Brücken durch K#sub[1] nur Baujahr in höhere Klassen dazu.
Ohne Strafwerte verschieben sich die Schweizer Brücken deutlich in tiefere Klassen, der Anteil ab 10#super[−3] pro Jahr sinkt von 11.8 % auf 4.2 %.
// TODO: Verteilung des Basisfalls (histogramm_basisfall) in Kap. 5 zeigen und hier darauf verweisen.

#figure(
  image("../bilder/sensitivitaet/histogramme_differenz.png", width: 100%),
  caption: [Änderung des Anteils der Brücken pro Klasse der Einsturzwahrscheinlichkeit gegenüber dem Basisfall, NBI und ASTRA, nur Varianten mit sichtbarer Änderung],
) <fig:histogramme-differenz>

=== Normierte Mediane

Im Basisfall beträgt der Median der Einsturzwahrscheinlichkeit 1.46·10#super[−4] pro Jahr für die amerikanischen und 9.91·10#super[−5] pro Jahr für die Schweizer Brücken.
Der Median des #gls("nbi") ist damit 1.47-mal so hoch wie jener von ASTRA.
@fig:verhaeltnis-tornado zeigt, wie sich dieses Verhältnis in den Varianten ändert.
Die Darstellung als Tornado-Plot lehnt sich an @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Bild 1] an; die Achse ist logarithmisch, damit eine Halbierung und eine Verdoppelung gleich lang sind.

#figure(
  image("../bilder/sensitivitaet/verhaeltnis_tornado.png", width: 100%),
  caption: [Median NBI bezogen auf Median ASTRA pro Variante, ausgehend vom Basisfall (1.47), mit 95 %-Vertrauensbereichen (Striche, grau hinterlegt für den Basisfall); Varianten ohne Einfluss auf den Median sind weggelassen; analog @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[Tab. 2]],
) <fig:verhaeltnis-tornado>

Die Vertrauensbereiche stammen aus einem Bootstrap mit 2 000 Wiederholungen und zeigen nur die statistische Unsicherheit der Daten, nicht die Unsicherheit der Methode.
Im Basisfall reicht der Bereich von 1.29 bis 1.90.
Er ist breit, weil die Einsturzwahrscheinlichkeiten der Schweizer Brücken nur wenige verschiedene Werte annehmen, die rund um den Median weit auseinanderliegen.

Einzeln ändert der Verzicht auf die Strafwerte das Verhältnis am stärksten (3.50), gefolgt von den K#sub[1]-Grenzen (1.19 bzw. 2.38), den Brückentypen nach Taricska (1.02) und dem Verzicht auf K#sub[3] bei Tee Beams (2.03).
Bei ASTRA ändern zwei Varianten den Median merklich.
Mit K#sub[1] nur Baujahr steigt er um den Faktor 1.15, das Verhältnis sinkt dadurch auf 1.28.
Ohne Strafwerte sinkt er auf das 0.42-fache, das Verhältnis steigt dadurch auf 3.50 (@sec:sens-strafwerte).
Die Regel für unbekannte Tragsysteme (115 Brücken), die Varianten für unbekannte Brückentypen (64 Brücken) und die K#sub[6]-Reihenfolge bei ASTRA (24 Brücken) ändern den Median nicht.
In allen einzelnen Varianten bleibt der Median des #gls("nbi") über jenem von ASTRA; nur bei den Brückentypen nach Taricska schliesst der Vertrauensbereich den Wert 1 ein (0.89 bis 1.30).

In den Kombinationen kehrt sich das Verhältnis der Mediane um.
Mit allen ungünstigen Annahmen gleichzeitig beträgt es 0.65 (0.63 bis 0.74), ohne die einseitige Variante nach Taricska 0.88 (0.86 bis 1.00).
Die Aussage, dass der Median der amerikanischen Brücken höher liegt, hängt also von den Annahmen ab.

Robuster ist der Anteil der Brücken mit hoher Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr, in dem sich die beiden Datensätze am deutlichsten unterscheiden (@tab:anteil-hoch).
Im Basisfall liegen 23.3 % der amerikanischen und 11.8 % der Schweizer Brücken in diesem Bereich, also 1.97-mal so viele.
In allen Varianten und auch in beiden Kombinationen bleibt dieses Verhältnis über 1, mindestens 1.46, und auch die Vertrauensbereiche liegen überall über 1.

#figure(
  table(
    columns: (1.6fr, auto, auto, 1fr, 1fr),
    align: (left, right, right, right, right),
    table.header([Variante], [Anteil ab 10#super[−3] NBI], [ASTRA], [Anteil NBI / ASTRA (95 %-VB)], [Median NBI / ASTRA (95 %-VB)]),
    [Basisfall], [23.3 %], [11.8 %], [1.97 (1.82–2.14)], [1.47 (1.29–1.90)],
    [Zustand nur Überbau], [23.0 %], [11.8 %], [1.95 (1.79–2.12)], [1.44 (1.26–1.85)],
    [Stahl 3.67], [22.3 %], [11.7 %], [1.90 (1.75–2.07)], [1.29 (1.12–1.65)],
    [K#sub[8] nach Taricska], [21.2 %], [11.8 %], [1.79 (1.66–1.95)], [1.02 (0.89–1.30)],
    [Tee Beam ohne K#sub[3]], [23.3 %], [11.8 %], [1.98 (1.83–2.15)], [2.03 (1.78–2.61)],
    [K#sub[1] nur Baujahr], [23.3 %], [12.5 %], [1.85 (1.72–2.01)], [1.28 (1.24–1.46)],
    [K#sub[1]-Grenzen −5 Jahre], [20.9 %], [11.8 %], [1.77 (1.64–1.93)], [1.19 (1.04–1.53)],
    [K#sub[1]-Grenzen +5 Jahre], [25.8 %], [11.8 %], [2.18 (2.02–2.38)], [2.38 (2.08–3.04)],
    [mit Durchlässen], [18.6 %], [11.8 %], [1.58 (1.46–1.73)], [1.76 (1.53–2.26)],
    [ohne Strafwerte], [23.2 %], [4.2 %], [5.57 (4.87–6.46)], [3.50 (2.80–3.92)],
    [Kombination ungünstig], [18.1 %], [12.5 %], [1.46 (1.35–1.58)], [0.65 (0.63–0.74)],
    [Kombination ohne Taricska], [19.7 %], [12.5 %], [1.58 (1.47–1.71)], [0.88 (0.86–1.00)],
  ),
  caption: [Anteil der Brücken mit einer Einsturzwahrscheinlichkeit ab 10#super[−3] pro Jahr und Verhältnisse NBI / ASTRA mit 95 %-Vertrauensbereichen (VB); Varianten ohne Einfluss auf Median und Anteil sind weggelassen],
) <tab:anteil-hoch>

// TODO: Mit den Werten von Proske & Sarokhan (2026), Tab. 2 vergleichen (dort 2.66 im Basisfall, Varianten 0.12 bis 5.17) und dort ebenfalls auf die höchsten Klassen verweisen (Faktor ca. 4).
// Hinweis: Weitere Abbildungen in results/sensitivitaet/abbildungen/ (histogramme_varianten, median_normiert, median_tornado_nbi), z. B. für den Anhang.

=== Einfluss der Strafwerte für fehlende Angaben <sec:sens-strafwerte>

Ohne Strafwerte sinkt der Median der Schweizer Brücken von 9.91·10#super[−5] auf 4.18·10#super[−5] pro Jahr, also auf das 0.42-fache.
Der Median der amerikanischen Brücken bleibt bei 1.46·10#super[−4] pro Jahr, weil im #gls("nbi") kaum Angaben fehlen.
Das Verhältnis der Mediane steigt dadurch von 1.47 auf 3.50 (2.80 bis 3.92), jenes der Anteile ab 10#super[−3] pro Jahr von 1.97 auf 5.57 (4.87 bis 6.46).
Die Vertrauensbereiche der Variante und des Basisfalls überschneiden sich nicht.

@tab:zerlegung-strafwerte zeigt, welche fehlende Angabe wie stark wirkt.
Den grössten Einfluss auf den Median hat die Überführung, die bei den meisten Schweizer Brücken fehlt; ohne diesen Strafwert allein sinkt der Median von ASTRA auf das 0.60-fache.
Beim Anteil ab 10#super[−3] pro Jahr wirkt dagegen der Baustoff stärker, obwohl er nur bei 459 Brücken fehlt.
Mit dem Strafwert 6.67 liegen viele dieser Brücken im obersten Bereich, ohne ihn sinkt der Anteil von 11.8 % auf 7.5 %.
Der fehlende Zustand wirkt am wenigsten, er betrifft auch nur 201 Brücken.
Die drei Einzelwirkungen ergeben zusammen nicht genau die Wirkung der gesamten Variante, weil der Median von der ganzen Verteilung abhängt.

#figure(
  table(
    columns: (1.5fr, 0.9fr, 0.9fr, 0.9fr, 1.2fr, 1.2fr),
    align: (left, right, right, right, right, right),
    table.header([Ersetzte Angabe], [ASTRA geändert], [Median ASTRA / Basisfall], [Anteil ab 10#super[−3] ASTRA], [Median NBI / ASTRA (95 %-VB)], [Anteil NBI / ASTRA (95 %-VB)]),
    [keine (Basisfall)], [–], [1.00], [11.8 %], [1.47 (1.29–1.90)], [1.97 (1.82–2.14)],
    [nur Überführung (K#sub[6])], [3 439], [0.60], [8.7 %], [2.46 (2.13–2.72)], [2.67 (2.43–2.95)],
    [nur Baustoff (K#sub[9])], [459], [0.74], [7.5 %], [1.99 (1.60–2.33)], [3.11 (2.82–3.49)],
    [nur Zustand (H1)], [201], [0.83], [11.3 %], [1.77 (1.45–1.95)], [2.06 (1.91–2.25)],
    [alle drei], [3 567], [0.42], [4.2 %], [3.50 (2.80–3.92)], [5.57 (4.87–6.46)],
  ),
  caption: [Zerlegung der Variante ohne Strafwerte nach der ersetzten Angabe; „ASTRA geändert“: Anzahl Schweizer Brücken mit anderem P#sub[c]\; im #gls("nbi") ändert sich der Median in keiner der Rechnungen (Anteil ab 10#super[−3] 23.3 % bzw. 23.2 %)],
) <tab:zerlegung-strafwerte>

Der Basisfall ist damit für die Aussage, dass die amerikanischen Brücken höhere Einsturzwahrscheinlichkeiten haben, vorsichtig.
Die Strafwerte erhöhen fast nur die Werte der Schweizer Brücken und verkleinern so den Unterschied zwischen den beiden Ländern.
Gleichzeitig zeigt die Variante, wie stark die Ergebnisse von der Vollständigkeit der Daten abhängen.
Der Vergleich der beiden Bestände ist deshalb zum Teil auch ein Vergleich der Datenqualität.
// TODO: Prüfen bzw. mit dem Betreuer klären, was die ASTRA-Brücken ohne „Überquert“-Eintrag tatsächlich überqueren; davon hängt ab, ob 8.7 oder 5 näher an der Wirklichkeit liegt.

=== Stabilität der Rangliste

Die Stabilität der Rangliste über alle Varianten ist im Anhang ausgewertet (@fig:rangliste-stabilitaet).
Die Brücken mit den höchsten Einsturzwahrscheinlichkeiten behalten ihren Rang am besten.
// TODO: Entscheiden, ob die Rangliste für den Ländervergleich überhaupt nötig ist (im Paper für die Erhaltungsplanung eines Betreibers gedacht).
