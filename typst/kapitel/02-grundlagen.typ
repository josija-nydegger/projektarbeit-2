#import "../vorlage/bfh.typ": gls

// KI-Entwurf (Claude Code, Opus 5.5), vom Studenten zu überarbeiten und zu ergänzen.
// Quellen: ASTRA-Bericht 82025 (@proskeASTRABericht, gedruckte Seitenzahlen),
// Proske et al. (2020), Proske & Sarokhan (2026), Proske et al. (2022, 2025),
// Taricska (2014), Güner et al. (2023), Proske et al. (2023).
// Abbildung: `python -m src.plot_grundwert` (Werte aus mappings/klassengrenzen.csv).

= Grundlagen <sec:grundlagen>

Dieses Kapitel führt die Begriffe und das Rechenkonzept ein, auf denen die Arbeit aufbaut.
Zunächst werden Risiko, Versagenswahrscheinlichkeit, Einsturzhäufigkeit und Einsturzwahrscheinlichkeit abgegrenzt, gefolgt von den wichtigsten Einsturzursachen aus Einsturzdatenbanken.
Anschliessend werden das Konzept der Korrekturfaktoren, das Zustands- und Alterungsmodell des ASTRA-Berichts sowie bisherige Anwendungen des Verfahrens vorgestellt.
Die konkreten Zahlenwerte der Faktoren und ihre Zuordnung zu den Daten folgen erst in der Methodik (@sec:methodik[Kapitel]).

== Risiko, Versagenswahrscheinlichkeit und Einsturzhäufigkeit <sec:begriffe>

=== Risikobegriff

Für den Begriff Risiko finden sich in der Literatur zahlreiche Definitionen, die meist auf ein bestimmtes Fachgebiet zugeschnitten sind @proskeKatalogRisikenRisiken2022[S. 5].
Gemeinsam ist den meisten, dass Risiko als Kombination aus der Häufigkeit oder Wahrscheinlichkeit eines Ereignisses und dem Umfang seiner negativen Konsequenzen verstanden wird @proskeKatalogRisikenRisiken2022[S. 41, 53] @proskeASTRABericht[S. 16].
Kaplan und Garrick fassen dies in drei Fragen: Was kann geschehen, wie wahrscheinlich ist es, und welche Folgen hat es, wenn es eintritt @kaplanQuantitativeDefinitionRisk1981[Abschn. 3.1]?
Für die Brücken des #gls("astra") wird das Risiko als Produkt aus der Einsturzwahrscheinlichkeit und den Schadensfolgen eines Einsturzes berechnet @proskeASTRABericht[S. 42]:

$ R = P_"c" dot S $ <eq:risiko>

Dabei bezeichnet $R$ das jährliche Risiko, $P_"c"$ die jährliche Einsturzwahrscheinlichkeit und $S$ die Schadensfolgen, etwa Wiederbeschaffungskosten, Betriebsausfall und Personenschäden.
Das Produkt entspricht dem Erwartungswert des Schadens @kaplanQuantitativeDefinitionRisk1981[Abschn. 3.3].
Kaplan und Garrick weisen darauf hin, dass ein solcher Einzelwert ein seltenes Ereignis mit grossem Schaden nicht von einem häufigen Ereignis mit kleinem Schaden unterscheidet, wenn beide dasselbe Produkt ergeben @kaplanQuantitativeDefinitionRisk1981[Abschn. 3.3].
Diese Arbeit betrachtet ausschliesslich den ersten Faktor in @eq:risiko, nicht aber die Schadensseite (@sec:einleitung[Kapitel]).

=== Versagenswahrscheinlichkeit

Die Sicherheit von Tragwerken wird in der probabilistischen Bemessung über die Versagenswahrscheinlichkeit $P_"f"$ oder ein gleichwertiges Ersatzmass, den Sicherheitsindex $beta$, beschrieben @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 129].
Die Eingangsgrössen wie Einwirkungen und Widerstände werden dabei als Zufallsvariablen $bold(X)$ mit einer gemeinsamen Wahrscheinlichkeitsdichte $f_bold(X)$ aufgefasst.
Eine Grenzzustandsfunktion $g(bold(X))$ teilt diese Dichte in einen sicheren und einen versagenden Bereich @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 129].
Im einfachsten Fall ist dies die Differenz aus Widerstand $R_"W"$ und Einwirkung $E$, also $g = R_"W" - E$.
Die Versagenswahrscheinlichkeit ist die Wahrscheinlichkeit, dass $g$ null oder negativ wird:

$ P_"f" = P(g(bold(X)) <= 0) = integral_(g(bold(x)) <= 0) f_bold(X) (bold(x)) dif bold(x) $ <eq:pf>

Versagenswahrscheinlichkeit und Sicherheitsindex hängen über die Standardnormalverteilung $Phi$ zusammen @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 129]:

$ P_"f" = Phi(-beta) $ <eq:beta>

Aufgrund der gesetzlichen Anforderungen sind im Bauwesen sehr kleine Versagenswahrscheinlichkeiten üblich, zum Beispiel 10#super[−6] pro Jahr und Nachweis im Grenzzustand der Tragfähigkeit @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 129].
Die Versagenswahrscheinlichkeit ist damit ein rechnerischer Wert, der auf einzelne Nachweise ausgerichtet ist @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
Sie bezieht sich in der Regel auf ein einzelnes Bauelement; die Versagenswahrscheinlichkeit eines ganzen Bauwerks lässt sich zwar ebenfalls berechnen, ist aber sehr aufwendig, weil die einzelnen Nachweise und Bauteile miteinander verknüpft werden müssen (D. Proske, persönliche Mitteilung, 07.12.2026).
Für eine Berechnung nach @eq:pf werden hochspezifische Angaben zu jedem Bauteil, zu den Schnittgrössen und zu den Nachweisgleichungen benötigt.
Für einen ganzen Brückenbestand ist dies nicht oder nur mit aussergewöhnlich grossem Aufwand umsetzbar @proskeASTRABericht[S. 18].

=== Einsturzhäufigkeit

Die Einsturzhäufigkeit ist dagegen ein empirischer Wert, der aus beobachteten Einstürzen einer Grundgesamtheit von Bauwerken bestimmt wird, etwa aller Brücken eines Landes @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
In der Literatur wird ein Zusammenhang zwischen berechneten Versagenswahrscheinlichkeiten und beobachteten Einsturzhäufigkeiten oft verneint @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 128].
Ein verbreitetes Argument ist, dass beobachtete Einsturzhäufigkeiten grösser sein müssen, weil die Berechnung menschliche Fehler und andere Einflüsse nicht abbildet @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 128].
Zudem schwanken die jährlichen Einsturzhäufigkeiten stark, weil grossflächige aussergewöhnliche Einwirkungen wie Überschwemmungen in einem einzigen Jahr Hunderte von Brücken zerstören können @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 128].
Langfristig ist die Einsturzhäufigkeit von Brücken in den letzten 200 Jahren um ein bis zwei Zehnerpotenzen gesunken @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 151].
Auch Modellunsicherheitsfaktoren, wie sie der probabilistische Modelcode vorsieht, können die Lücke zwischen Rechnung und Beobachtung nicht schliessen @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 130].
@tab:pf-einsturzhaeufigkeit fasst die Unterschiede der beiden Grössen zusammen.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: left,
    table.header([Eigenschaft], [Versagenswahrscheinlichkeit], [Einsturzhäufigkeit]),
    [Modell], [Bottom-up], [Top-down],
    [Umfang], [Einzelbauwerk], [Grundgesamtheit eines Typs, z. B. alle Brücken],
    [Zeitbezug], [Prognose (Zukunft)], [Vergangenheit],
    [Unsicherheiten], [vereinfachtes und unvollständiges Rechenmodell], [unvollständige Datenbasis, unter Umständen noch keine massgebende Einwirkung (beschränkte Beobachtungsdauer)],
    [Mögliche Korrekturen], [experimentelle Untersuchungen, Beobachtungen], [Erweiterung der Grundgesamtheit (z. B. Daten anderer Länder), längerer Beobachtungszeitraum],
  ),
  caption: [Eigenschaften von Versagenswahrscheinlichkeit und Einsturzhäufigkeit nach Proske et al. @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020],
) <tab:pf-einsturzhaeufigkeit>

=== Einsturzwahrscheinlichkeit

Die Einsturzwahrscheinlichkeit führt die beiden Grössen zusammen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
Ausgangspunkt ist eine normgemässe, rechnerische Versagenswahrscheinlichkeit, die mit Korrekturfaktoren an die beobachtete Einsturzhäufigkeit angepasst wird.
Faktoren grösser als 1 erhöhen dabei die Wahrscheinlichkeit, Faktoren kleiner als 1 verringern sie @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 130].
Grundlage ist die Annahme, dass die statistische Auswertung der Einstürze aller Brücken Rückschlüsse auf einzelne Brücken erlaubt @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 130].

Der wesentliche Vorteil des Verfahrens liegt darin, dass sich die Einsturzwahrscheinlichkeit wie die Versagenswahrscheinlichkeit für jede einzelne Brücke angeben lässt.
Zugleich lässt sie sich wie die Einsturzhäufigkeit mit vertretbarem Aufwand für Bestände von Tausenden oder Zehntausenden Brücken berechnen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 153].
Die Einsturzhäufigkeit allein ist dagegen nur ein Parameter der Grundgesamtheit und erlaubt keine Aussage über einzelne Brücken @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 153].
Nachteilig sind die Vereinfachungen bei den Korrekturfaktoren, insbesondere dass Korrelationen zwischen Faktoren wie Brückentyp und Baustoff bisher nicht berücksichtigt werden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 153].
Dies liegt unter anderem daran, dass die Korrelation ein statistischer Parameter ist, der nur sehr langsam konvergiert und für eine robuste Schätzung viele Stichproben benötigt (D. Proske, persönliche Mitteilung, 07.12.2026).
Solche Stichprobenumfänge liegen jedoch nicht oder kaum vor, sodass Korrelationen zwischen den Faktoren nur grob geschätzt werden könnten und hierzu weitere Forschung notwendig ist (D. Proske, persönliche Mitteilung, 07.12.2026).

In den Quellen wird die Einsturzwahrscheinlichkeit unterschiedlich bezeichnet, etwa als $E_"f"$, $E_"CB"$ oder $F_"c"$.
In dieser Arbeit wird einheitlich $P_"c"$ für die jährliche Einsturzwahrscheinlichkeit verwendet.

== Einsturzursachen aus Einsturzdatenbanken <sec:einsturzursachen>

Zur Ableitung der Korrekturfaktoren werden aus Einsturzdatenbanken die dominierenden Parameter bestimmt, etwa Lage oder Baustoff der Brücke.
Diese Einflüsse werden über statistische Auswertungen, Verfahren der künstlichen Intelligenz oder Literaturangaben als Faktoren quantifiziert @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
Weil in der Schweiz trotz hoher Brückendichte nur wenige Brücken eingestürzt sind, stützen sich die Faktoren des ASTRA-Berichts überwiegend auf amerikanische Daten @proskeASTRABericht[S. 42].

Weltweit sind Hochwasser und die damit verbundenen fluvialen Prozesse wie Kolk und Murgänge die Hauptursache von Brückeneinstürzen @gunerAIMLassistedAnalysis2023[S. 1].
Für die USA bestätigt dies Taricska @taricskaCivilEngineeringGraduate anhand von 341 Voll- und Teileinstürzen zwischen 2000 und 2012.
Kolk und Hochwasser waren je für sich häufiger als jede andere Einzelursache und machten zusammen fast 50 % aller Einstürze aus @taricskaCivilEngineeringGraduate[S. 27–28].
Weitere erfasste Ursachen sind unter anderem Überlast, Anprall, Bauzustand, mangelnder Unterhalt, Brand und Erdbeben @taricskaCivilEngineeringGraduate[S. 27].
Da ein Hochwasser nur Brücken an oder über Gewässern treffen kann, spielt die Art des überquerten Hindernisses eine wesentliche Rolle für die Einsturzwahrscheinlichkeit @proskeASTRABericht[S. 45].
Dies ist die Begründung für den Faktor der Überführung ($K_6$), der Gewässerquerungen am stärksten gewichtet.
Schwierig einzuordnen sind dabei Überflutungsflächen, also Brücken, die ein Gewässer nur im Hochwasserfall überqueren (D. Proske, persönliche Mitteilung, 07.12.2026).
Im #gls("nbi") sind solche Entlastungsbrücken als «Relief for waterway» erfasst und werden in dieser Arbeit wie Gewässerquerungen behandelt (A29, @sec:mapping).

Ebenso zeigen frühere statistische Auswertungen, dass Betonbrücken deutlich seltener einstürzen als Brücken aus Stahl oder Holz @gunerAIMLassistedAnalysis2023[S. 1].
Taricska bezog die Einstürze der Jahre 2000 bis 2012 auf den Bestand im #gls("nbi") und erhielt je Baustoff einen Anteil eingestürzter Brücken von 0.030 % für Beton, 0.170 % für Stahl, 0.200 % für Holz und 0.204 % für Mauerwerk @taricskaCivilEngineeringGraduate[S. 37–38].
Normiert auf Betonbrücken entspricht dies dem 5.67-Fachen der Einsturzhäufigkeit von Betonbrücken für Stahl- und Verbundbrücken, dem 6.67-Fachen für Holzbrücken und dem 6.80-Fachen für Mauerwerksbrücken @gunerAIMLassistedAnalysis2023[S. 2].
Die Werte für Stahl und Holz entsprechen den Baustofffaktoren ($K_9$) im Referenzprogramm.
Andere Datenbanken zeigen zwar dieselbe Tendenz, aber teils deutlich andere Verhältnisse.
Die Datenbank der International Association for Bridge and Structural Engineering (#gls("iabse")) umfasst 834 Einstürze zwischen 1966 und 2020.
Dort liegt das Verhältnis für Stahl- und Verbundbrücken nur bei 1.50 und für Mauerwerk bei 0.78 @gunerAIMLassistedAnalysis2023[S. 1–2] @proskeKIMLgestuetzteAuswertung2023[S. 77].
Die naheliegende Erklärung, dass das hohe Eigengewicht Betonbrücken bei Hochwasser und Anprall robuster macht, konnte mit einer KI-gestützten Auswertung dieser Datenbank nicht bestätigt werden @gunerAIMLassistedAnalysis2023[S. 1].
Die Faktoren sind deshalb als statistisch begründete, aber mit Unsicherheiten behaftete Grössen zu verstehen.

== Konzept der Korrekturfaktoren <sec:korrekturfaktoren>

Das Konzept der Korrekturfaktoren wurde von Proske et al. @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020 eingeführt.
Es korrigiert die Ausgangsversagenswahrscheinlichkeit einer einzelnen Brücke mit Faktoren, um vereinfacht eine realistischere Versagenswahrscheinlichkeit zu ermitteln @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 128].
Verwendet werden dafür Parameter, die in den Datenbanken der Infrastrukturbetreiber meist bereits erfasst sind.
Andere Verfahren wie die Bayessche Aktualisierung benötigen dagegen Daten, die bei den Betreibern meist nicht für alle Brücken vorliegen @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 128].

Für die Brücken des #gls("astra") wurde das Konzept im ASTRA-Bericht weiterentwickelt und im #gls("referenzprogramm") (`BridgeRisks.py`) umgesetzt, das die Daten der Datenbank #gls("kuba") auswertet.
Die Berechnung erfolgt hybrid: Eine generische Versagenswahrscheinlichkeit auf Grundlage der Normen wird mit den Ergebnissen der statistischen Auswertung von Brückeneinstürzen korrigiert @proskeASTRABericht[S. 42].
Die Einsturzwahrscheinlichkeit einer Brücke ergibt sich als Produkt aus dem Grundwert $P_"f" dot K_4$ und zwölf weiteren Korrekturfaktoren @proskeASTRABericht[S. 42]:

$ P_"c" = K_1 dot K_2 dot K_3 dot (P_"f" dot K_4) dot K_5 dot K_6 dot K_7 dot K_8 dot K_9 dot K_10 dot K_11 dot K_12 dot K_13 $ <eq:pc-allgemein>

Die Bedeutung der einzelnen Faktoren ist in @tab:faktoren-uebersicht zusammengestellt.
Der Grundwert $P_"f" dot K_4$ verbindet die Versagenswahrscheinlichkeit mit dem Zustand und dem Alter der Brücke und wird in @sec:alterungsmodell erläutert.
Die übrigen Faktoren erfassen Bauwerksmerkmale, die aus den Einsturzstatistiken einen messbaren Einfluss auf die Einsturzhäufigkeit zeigen.

#figure(
  table(
    columns: (auto, 1fr, 1fr, auto),
    align: left,
    table.header([Faktor], [Bedeutung], [Eingangsgrösse (Datenbank #gls("kuba"))], [Wirksam]),
    [$K_1$], [Menschliche Fehler], [Normgeneration (Jahr der Belastungsnorm, sonst Baujahr)], [ja],
    [$K_2$], [Korrelation der Grenzzustände], [–], [fest 1],
    [$K_3$], [Statische Bestimmtheit], [Tragsystem (Einfeld-, Gerber-, Durchlaufträger)], [ja],
    [$K_4$], [Zustandsklasse (mit $P_"f"$ als Grundwert)], [Zustandsklasse und Alter], [ja],
    [$K_5$], [Frühe Vorankündigung], [–], [fest 1],
    [$K_6$], [Überführung], [überquertes Hindernis], [ja],
    [$K_7$], [Statische Berechnung], [Spannweite], [ja],
    [$K_8$], [Brückentyp], [Brückentyp], [ja],
    [$K_9$], [Baustoff], [Bauart], [ja],
    [$K_10$], [Bautechnologie], [–], [fest 1],
    [$K_11$], [Robustheit], [–], [fest 1],
    [$K_12$], [Gebrauchstauglichkeit], [–], [fest 1],
    [$K_13$], [Erdbeben], [Erdbebenzone, Baujahr, Brückentyp, Schiefe, Erdbebenüberprüfung], [ja, hier 1],
  ),
  caption: [Korrekturfaktoren der Einsturzwahrscheinlichkeit nach dem ASTRA-Bericht @proskeASTRABericht[S. 42–48, 88]],
) <tab:faktoren-uebersicht>

Die Faktoren sind unterschiedlich gut abgesichert: Für den Baustoff liegen mindestens zehn Studien vor, für andere Faktoren dagegen praktisch keine @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
Faktoren ohne ausreichende Grundlage wie die Bautechnologie ($K_10$) oder die Gebrauchstauglichkeit ($K_12$) sind deshalb derzeit auf 1 gesetzt @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
Dasselbe gilt für die Korrelation der Grenzzustände ($K_2$) und die frühe Vorankündigung ($K_5$) @proskeASTRABericht[S. 43, 45].
Die Robustheit ($K_11$) ist im Referenzprogramm ebenfalls fest 1, weil sie bereits über die Normgeneration im Faktor $K_1$ enthalten ist (A09) @proskeASTRABericht[S. 48].
Der Erdbebenfaktor $K_13$ ist im Referenzprogramm wirksam, wird in dieser Arbeit aber für beide Datensätze auf 1 gesetzt (A10, @sec:einleitung[Kapitel]).
Wirksam bleiben damit der Grundwert und die sechs Faktoren $K_1$, $K_3$, $K_6$, $K_7$, $K_8$ und $K_9$.

Die Faktorwerte wurden nicht unverändert aus der Literatur übernommen, sondern in Absprache mit dem #gls("astra") angepasst.
So wurden die Werte für menschliche Fehler ($K_1$) um den Faktor 10 reduziert @proskeASTRABericht[S. 43].
Begründet wird dies damit, dass Brücken mit hohen Einsturzwahrscheinlichkeiten meist schon lange bestehen und sich Fehler in dieser Zeit durch Schäden zeigen sollten @proskeASTRABericht[S. 43].
Zudem führt nicht jeder Fehler zu einem Schaden; ein Fehler kann auch eine Überbemessung zur Folge haben @proskeASTRABericht[S. 43].
Die Werte für den Brückentyp ($K_8$) stammen aus amerikanischen Daten und wurden für die Schweiz gesenkt: Der Maximalwert sank von 5 auf 3, und alle grösseren Werte wurden im Verhältnis 3/5 verkleinert @proskeASTRABericht[S. 46].
Für den Vergleich mit dem #gls("nbi") ist dies von Bedeutung, weil der Faktorsatz damit bereits auf Schweizer Verhältnisse abgestimmt ist und unverändert auf die amerikanischen Brücken angewendet wird.
Die Zahlenwerte aller Faktoren und ihre Zuordnung zu den Daten beider Länder folgen in @sec:methodik[Kapitel].

== Zustands- und Alterungsmodell <sec:alterungsmodell>

Der Grundwert $P_"f" dot K_4$ beschreibt die Versagenswahrscheinlichkeit einer Brücke in Abhängigkeit von ihrem Zustand und ihrem Alter.
Er wird im ASTRA-Bericht als gewichtete Summe zweier Hilfswerte berechnet @proskeASTRABericht[S. 44]:

$ P_"f" dot K_4 = 0.7 dot H_1 + 0.3 dot H_2 $ <eq:grundwert>

Der Hilfswert $H_1$ übersetzt die Zustandsklasse aus der Bauwerksinspektion in eine Versagenswahrscheinlichkeit.
Für die Zustandsklassen 1 und 2 beträgt er 1.0~·~10#super[−6], für Klasse 3 3.0~·~10#super[−6], für Klasse 4 1.0~·~10#super[−5] und für Klasse 5 3.0~·~10#super[−5] @proskeASTRABericht[S. 44].
Brücken ohne Zustandsklasse erhalten den ungünstigsten Wert (A03).
Das Verhältnis von grösstem zu kleinstem Wert liegt bei 30 @proskeASTRABericht[S. 44].

Der Hilfswert $H_2$ bildet die Alterung ab und beruht auf einer Darstellung nach Fischer @proskeASTRABericht[S. 44].
Er steigt in Stufen von 1.128~·~10#super[−6] im ersten Jahr auf 1.019~·~10#super[−4] für Brücken, die älter als 90 Jahre sind, und bleibt danach konstant @proskeASTRABericht[S. 45].
Das Verhältnis von grösstem zu kleinstem Wert beträgt damit rund 90 @proskeASTRABericht[S. 44].
Der Verlauf lässt sich zwar auch mit einer quadratischen Gleichung im Alter beschreiben, gerechnet wird im Referenzprogramm aber ausschliesslich mit den Tabellenwerten in ganzen Jahren @proskeASTRABericht[S. 44].
#footnote[Im ASTRA-Bericht ist die zweite Stufe von $H_2$ mit «bis 3 Jahre» angegeben @proskeASTRABericht[S. 45], im Referenzprogramm mit «bis 2 Jahre». Diese Arbeit folgt dem Referenzprogramm, damit die Ergebnisse mit dem Referenzergebnis übereinstimmen (A41, @sec:kuba-referenz). Betroffen sind nur Brücken mit einem Alter von genau drei Jahren.]
Massgebend ist das Alter seit dem Baujahr, und Instandsetzungen werden programmtechnisch nicht berücksichtigt @proskeASTRABericht[S. 52].

@fig:grundwert zeigt den Grundwert nach @eq:grundwert in Abhängigkeit vom Alter für die verschiedenen Zustandsklassen.
Er liegt zwischen rund 1.0~·~10#super[−6] für neue Brücken in gutem Zustand und 5.2~·~10#super[−5] für über 90-jährige Brücken der Zustandsklasse 5, also in einem Bereich von etwa dem Faktor 50.
Trotz der geringeren Gewichtung von 0.3 prägt das Alter den Grundwert älterer Brücken stärker als der Zustand, weil $H_2$ bis 1.019~·~10#super[−4] reicht, $H_1$ aber höchstens 3.0~·~10#super[−5] erreicht.
So erreicht eine über 90-jährige Brücke in Zustandsklasse 1 mit 3.1~·~10#super[−5] einen höheren Grundwert als eine neue Brücke in Zustandsklasse 5 mit 2.1~·~10#super[−5].
Mit zunehmendem Alter nähern sich die Kurven der Zustandsklassen 1 bis 3 einander an.

#figure(
  image("../bilder/grundlagen/grundwert_alter_zustand.svg", width: 100%),
  caption: [Grundwert $P_"f" dot K_4 = 0.7 dot H_1 + 0.3 dot H_2$ in Abhängigkeit vom Alter für die Zustandsklassen 1 bis 5, Werte nach @proskeASTRABericht[S. 44–45]],
) <fig:grundwert>

In der Literatur werden weitere Alterungsmodelle beschrieben, etwa eine Badewannenkurve, ein Modell nach Taricska auf Grundlage beobachteter Einstürze oder ein Modell ganz ohne Alterung @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
In dieser Arbeit wird ausschliesslich das im Referenzprogramm hinterlegte Modell verwendet (A17).

== Bisherige Anwendungen und Vergleiche <sec:anwendungen>

Erstmals praktisch umgesetzt wurde das Verfahren für die rund 6~000 Brücken der Schweizerischen Bundesbahnen (#gls("sbb")) @proskeRiskBasedMaintenance2022[S. 167].
Die #gls("sbb") hatten ihre Erhaltung bis dahin über die Zustandsklassen der einzelnen Brücken gesteuert und wollten langfristig zu einem risikobasierten Vorgehen wechseln @proskeRiskBasedMaintenance2022[S. 167].
Die dafür entwickelte Software in Excel und Python ist mit den Datenbanken der #gls("sbb") verbunden und verwendet 12 Parameter zur Anpassung der Ausgangsversagenswahrscheinlichkeit sowie 15 Schadensparameter @proskeRiskBasedMaintenance2022[S. 167].
Die risikobasierte Rangliste zeigte, dass bestimmte Brückentypen dominieren, und stimmte gut mit früheren, von Hand durchgeführten Untersuchungen überein @proskeRiskBasedMaintenance2022[S. 167].
Zugleich zeigte sich, dass einige der ursprünglich vorgesehenen Faktoren mangels Eingangsdaten nicht umsetzbar waren @proskeRiskBasedMaintenance2022[S. 167].

Anschliessend wurde das Verfahren auf die Nationalstrassenbrücken des #gls("astra") übertragen @proskeASTRABericht @proskeRiskAssessmentAll2025.
Zusammen mit den Eisenbahnbrücken umfasste die Bewertung fast 14~000 Brücken, davon 4~551 in der Datenbank des #gls("astra") @proskeRiskAssessmentAll2025.
Die Daten aus der Datenbank #gls("kuba") wurden dafür umfangreich auf inkonsistente, lückenhafte und fehlerhafte Einträge geprüft.
Dies war mit erheblichem Aufwand verbunden, weil die Datenbank vermutlich nicht für diese Anwendung entwickelt wurde @proskeASTRABericht[S. 42].
Aus diesem Projekt stammen der in dieser Arbeit verwendete Faktorsatz und das Referenzprogramm, mit dem das Referenzergebnis für die ASTRA-Brücken erzeugt wird (@sec:kuba-referenz).

Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 nutzten die Einsturzwahrscheinlichkeit schliesslich als Leistungsparameter für den Vergleich zweier Infrastrukturbetreiber benachbarter Länder mit zusammen rund 35~000 Brücken.
Die Betreiber wurden dabei anonymisiert, und die Ergebnisse wurden als auf einen Bezugswert normierte Mediane dargestellt.
In den Klassen hoher Einsturzwahrscheinlichkeiten wies einer der Betreiber rund viermal so hohe Werte auf wie der andere @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154].
Zudem wurde geprüft, wie stark die Ergebnisse vom gewählten Alterungsmodell und von veränderten Korrekturfaktoren abhängen, einschliesslich der Veränderung der Rangliste einzelner Brücken.
Diese Arbeit übernimmt das Vorgehen mit Histogrammen, normierten Medianen und Sensitivitätsanalyse als methodisches Vorbild.

Alle bisherigen Anwendungen betreffen damit Bestände von einigen Tausend bis einigen Zehntausend Brücken in der Schweiz und ihrem Umfeld.
Ein Vergleich mit einem aussereuropäischen Bestand in der Grössenordnung des #gls("nbi") liegt in den ausgewerteten Quellen nicht vor.
Hinzu kommt, dass ein Teil der Faktoren auf amerikanischen Einsturzdaten beruht, für die Schweiz angepasst wurde und in dieser Arbeit wieder auf die amerikanischen Brücken übertragen wird.
An dieser Stelle setzen die Forschungsfragen in @sec:einleitung[Kapitel] an.
