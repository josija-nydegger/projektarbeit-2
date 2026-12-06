#import "../vorlage/bfh.typ": gls

// KI-Entwurf (Claude Code, Opus 5.5), vom Studenten zu überarbeiten und zu ergänzen.
// Quellen: ASTRA-Bericht 82025 (@proskeASTRABericht, gedruckte Seitenzahlen),
// Proske et al. (2020), Proske & Sarokhan (2026), Proske et al. (2022, 2025),
// Taricska (2014), Güner & Proske (2023).
// Abbildung: `python -m src.plot_grundwert` (Werte aus mappings/klassengrenzen.csv).

= Grundlagen <sec:grundlagen>

Dieses Kapitel stellt die Begriffe und das Rechenkonzept vor, auf denen die Arbeit aufbaut.
Zuerst werden Risiko, Versagenswahrscheinlichkeit, Einsturzhäufigkeit und Einsturzwahrscheinlichkeit voneinander abgegrenzt.
Danach folgen die wichtigsten Einsturzursachen aus Einsturzdatenbanken, das Konzept der Korrekturfaktoren und das in #gls("kuba") verwendete Zustands- und Alterungsmodell.
Den Abschluss bilden die bisherigen Anwendungen des Verfahrens.
Die konkreten Zahlenwerte der Faktoren und ihre Zuordnung zu den Daten folgen erst in der Methodik (@sec:methodik[Kapitel]).

== Risiko, Versagenswahrscheinlichkeit und Einsturzhäufigkeit <sec:begriffe>

=== Risikobegriff

Risiko wird üblicherweise als Kombination aus der Eintrittsmöglichkeit eines Ereignisses und dem Umfang seiner negativen Konsequenzen verstanden @proskeASTRABericht[S. 16].
Für die Brücken des #gls("astra") wird das Risiko deshalb als Produkt aus der Einsturzwahrscheinlichkeit und den Schadensfolgen eines Einsturzes berechnet @proskeASTRABericht[S. 42]:

$ R = P_"c" dot S $ <eq:risiko>

Dabei bezeichnet $R$ das jährliche Risiko, P#sub[c] die jährliche Einsturzwahrscheinlichkeit und $S$ die Schadensfolgen, etwa Wiederbeschaffungskosten, Betriebsausfall und Personenschäden.
Diese Arbeit behandelt ausschliesslich den ersten Faktor in @eq:risiko.
Die Schadensseite ist nicht Gegenstand der Untersuchung (@sec:einleitung[Kapitel]).

=== Versagenswahrscheinlichkeit

Die Sicherheit von Tragwerken wird in der probabilistischen Bemessung über die Versagenswahrscheinlichkeit P#sub[f] oder ein gleichwertiges Ersatzmass, den Sicherheitsindex $beta$, beschrieben @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 129].
Die Eingangsgrössen wie Einwirkungen und Widerstände werden dabei als Zufallsvariablen $bold(X)$ mit einer gemeinsamen Wahrscheinlichkeitsdichte $f_bold(X)$ aufgefasst.
Eine Grenzzustandsfunktion $g(bold(X))$ teilt diese Dichte in einen sicheren und einen versagenden Bereich @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 129].
Im einfachsten Fall ist dies die Differenz aus Widerstand $R_"W"$ und Einwirkung $E$, also $g = R_"W" - E$.
Die Versagenswahrscheinlichkeit ist die Wahrscheinlichkeit, dass $g$ null oder negativ wird:

$ P_"f" = P(g(bold(X)) <= 0) = integral_(g(bold(x)) <= 0) f_bold(X) (bold(x)) dif bold(x) $ <eq:pf>

Versagenswahrscheinlichkeit und Sicherheitsindex hängen über die Standardnormalverteilung $Phi$ zusammen @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 129]:

$ P_"f" = Phi(-beta) $ <eq:beta>

Aufgrund der gesetzlichen Anforderungen sind im Bauwesen sehr kleine Versagenswahrscheinlichkeiten üblich, zum Beispiel 10#super[−6] pro Jahr und Nachweis im Grenzzustand der Tragfähigkeit @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 129].
Die Versagenswahrscheinlichkeit ist damit ein rechnerischer Wert, der sich auf einen einzelnen Nachweis bzw. ein einzelnes Bauwerk bezieht @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
Für eine Berechnung nach @eq:pf werden hochspezifische Angaben zu jedem Bauteil, zu den Schnittgrössen und zu den Nachweisgleichungen benötigt.
Für einen ganzen Brückenbestand ist dies nicht oder nur mit aussergewöhnlich grossem Aufwand umsetzbar @proskeASTRABericht[S. 18].

=== Einsturzhäufigkeit

Die Einsturzhäufigkeit ist dagegen ein empirischer Wert.
Sie wird aus beobachteten Einstürzen für eine Grundgesamtheit von Bauwerken bestimmt, etwa für alle Brücken eines Landes @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
In der Literatur wird ein Zusammenhang zwischen berechneten Versagenswahrscheinlichkeiten und beobachteten Einsturzhäufigkeiten häufig verneint @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 128].
Ein häufiges Argument ist, dass die beobachteten Einsturzhäufigkeiten grösser sein müssen, weil die Berechnung menschliche Fehler und andere Einflüsse nicht abbildet @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 128].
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
Ausgangspunkt ist eine rechnerische Versagenswahrscheinlichkeit, wie sie die Normen vorgeben.
Diese wird mit Korrekturfaktoren an die beobachtete Einsturzhäufigkeit angepasst, wobei Faktoren grösser als 1 die Wahrscheinlichkeit erhöhen und Faktoren kleiner als 1 sie verringern @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 130].
Grundlage ist die Annahme, dass die statistische Auswertung der Einstürze aller Brücken Rückschlüsse auf einzelne Brücken erlaubt @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 130].

Daraus ergibt sich der wesentliche Vorteil des Verfahrens.
Die Einsturzwahrscheinlichkeit lässt sich wie die Versagenswahrscheinlichkeit für jede einzelne Brücke angeben, ist aber wie die Einsturzhäufigkeit mit vertretbarem Aufwand für Bestände von Tausenden oder Zehntausenden Brücken berechenbar @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 153].
Die Einsturzhäufigkeit allein ist dagegen nur ein Parameter der Grundgesamtheit und erlaubt keine Aussage über einzelne Brücken @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 153].
Nachteilig sind die Vereinfachungen bei den Korrekturfaktoren.
Insbesondere werden Korrelationen zwischen den Faktoren bisher nicht berücksichtigt, obwohl etwa Brückentyp und Baustoff miteinander zusammenhängen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 153].

In den Quellen wird die Einsturzwahrscheinlichkeit unterschiedlich bezeichnet, etwa als E#sub[f], E#sub[CB] oder F#sub[c].
In dieser Arbeit wird einheitlich P#sub[c] für die jährliche Einsturzwahrscheinlichkeit verwendet.

== Einsturzursachen aus Einsturzdatenbanken <sec:einsturzursachen>

Die Korrekturfaktoren werden aus Einsturzdatenbanken abgeleitet.
Aus diesen werden die dominierenden Parameter, etwa die Lage der Brücke oder der Baustoff, mit statistischen Auswertungen, Verfahren der künstlichen Intelligenz oder Angaben aus der Literatur bestimmt und als Faktoren quantifiziert @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
Weil in der Schweiz trotz hoher Brückendichte nur wenige Brücken eingestürzt sind, stützen sich die Faktoren in #gls("kuba") überwiegend auf amerikanische Daten @proskeASTRABericht[S. 42].

Weltweit sind Hochwasser und die damit verbundenen fluvialen Prozesse wie Kolk und Murgänge die Hauptursache von Brückeneinstürzen @gunerAIMLassistedAnalysis2023[S. 1].
Für die USA bestätigt dies Taricska @taricskaCivilEngineeringGraduate anhand von 341 Voll- und Teileinstürzen zwischen 2000 und 2012.
Kolk und Hochwasser waren je für sich häufiger als jede andere Einzelursache und machten zusammen fast 50 % aller Einstürze aus @taricskaCivilEngineeringGraduate[S. 27–28].
Weitere erfasste Ursachen sind unter anderem Überlast, Anprall, Bauzustand, mangelnder Unterhalt, Brand und Erdbeben @taricskaCivilEngineeringGraduate[S. 27].
Da ein Hochwasser nur Brücken an oder über Gewässern treffen kann, spielt die Art des überquerten Hindernisses eine wesentliche Rolle für die Einsturzwahrscheinlichkeit @proskeASTRABericht[S. 45].
Dies ist die Begründung für den Faktor der Überführung (K#sub[6]), der Gewässerquerungen am stärksten gewichtet.

Ebenso zeigen frühere statistische Auswertungen, dass Betonbrücken deutlich seltener einstürzen als Brücken aus Stahl oder Holz @gunerAIMLassistedAnalysis2023[S. 1].
Bezogen auf den Bestand und normiert auf Betonbrücken ergeben sich nach Taricska @taricskaCivilEngineeringGraduate für Stahl- und Verbundbrücken das 5.67-Fache, für Holzbrücken das 6.67-Fache und für Mauerwerksbrücken das 6.80-Fache der Einsturzhäufigkeit von Betonbrücken @gunerAIMLassistedAnalysis2023[S. 2].
Die Werte für Stahl und Holz entsprechen den Baustofffaktoren (K#sub[9]) in #gls("kuba").
Andere Datenbanken zeigen zwar dieselbe Tendenz, aber teils deutlich andere Verhältnisse.
In der Einsturzdatenbank der International Association for Bridge and Structural Engineering (IABSE) mit 834 Einstürzen zwischen 1966 und 2020 liegt das Verhältnis für Stahl- und Verbundbrücken nur bei 1.50 und für Mauerwerk bei 0.78 @gunerAIMLassistedAnalysis2023[S. 1–2].
Die naheliegende Erklärung, dass das hohe Eigengewicht Betonbrücken bei Hochwasser und Anprall robuster macht, konnte mit einer KI-gestützten Auswertung dieser Datenbank nicht bestätigt werden @gunerAIMLassistedAnalysis2023[S. 1].
Die Faktoren sind deshalb als statistisch begründete, aber mit Unsicherheiten behaftete Grössen zu verstehen.

== Konzept der Korrekturfaktoren <sec:korrekturfaktoren>

Das Konzept der Korrekturfaktoren wurde von Proske et al. @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020 eingeführt.
Ziel ist eine vereinfachte Ermittlung einer realistischeren Versagenswahrscheinlichkeit für einzelne Brücken durch eine faktorielle Korrektur der Ausgangsversagenswahrscheinlichkeit @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 128].
Verwendet werden dafür Parameter, die in den Datenbanken der Infrastrukturbetreiber meist bereits erfasst sind.
Andere Verfahren wie die Bayessche Aktualisierung benötigen dagegen Daten, die bei den Betreibern meist nicht für alle Brücken vorliegen @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 128].

Für die Brücken des #gls("astra") wurde das Konzept im ASTRA-Bericht weiterentwickelt und im Programm #gls("kuba") umgesetzt.
Die Berechnung erfolgt hybrid: Eine generische Versagenswahrscheinlichkeit auf Grundlage der Normen wird mit den Ergebnissen der statistischen Auswertung von Brückeneinstürzen korrigiert @proskeASTRABericht[S. 42].
Die Einsturzwahrscheinlichkeit einer Brücke ergibt sich als Produkt aus dem Grundwert P#sub[f] · K#sub[4] und zwölf weiteren Korrekturfaktoren @proskeASTRABericht[S. 42]:

$ P_"c" = K_1 dot K_2 dot K_3 dot (P_"f" dot K_4) dot K_5 dot K_6 dot K_7 dot K_8 dot K_9 dot K_10 dot K_11 dot K_12 dot K_13 $ <eq:pc-allgemein>

Die Bedeutung der einzelnen Faktoren ist in @tab:faktoren-uebersicht zusammengestellt.
Der Grundwert P#sub[f] · K#sub[4] verbindet die Versagenswahrscheinlichkeit mit dem Zustand und dem Alter der Brücke und wird in @sec:alterungsmodell erläutert.
Die übrigen Faktoren erfassen Bauwerksmerkmale, die aus den Einsturzstatistiken einen messbaren Einfluss auf die Einsturzhäufigkeit zeigen.

#figure(
  table(
    columns: (auto, 1fr, 1fr, auto),
    align: left,
    table.header([Faktor], [Bedeutung], [Eingangsgrösse in #gls("kuba")], [Wirksam]),
    [K#sub[1]], [Menschliche Fehler], [Normgeneration (Jahr der Belastungsnorm, sonst Baujahr)], [ja],
    [K#sub[2]], [Korrelation der Grenzzustände], [–], [fest 1],
    [K#sub[3]], [Statische Bestimmtheit], [Tragsystem (Einfeld-, Gerber-, Durchlaufträger)], [ja],
    [K#sub[4]], [Zustandsklasse (mit P#sub[f] als Grundwert)], [Zustandsklasse und Alter], [ja],
    [K#sub[5]], [Frühe Vorankündigung], [–], [fest 1],
    [K#sub[6]], [Überführung], [überquertes Hindernis], [ja],
    [K#sub[7]], [Statische Berechnung], [Spannweite], [ja],
    [K#sub[8]], [Brückentyp], [Brückentyp], [ja],
    [K#sub[9]], [Baustoff], [Bauart], [ja],
    [K#sub[10]], [Bautechnologie], [–], [fest 1],
    [K#sub[11]], [Robustheit], [–], [fest 1],
    [K#sub[12]], [Gebrauchstauglichkeit], [–], [fest 1],
    [K#sub[13]], [Erdbeben], [Erdbebenzone, Baujahr, Brückentyp, Schiefe, Erdbebenüberprüfung], [ja, hier 1],
  ),
  caption: [Korrekturfaktoren der Einsturzwahrscheinlichkeit nach dem ASTRA-Bericht @proskeASTRABericht[S. 42–48, 88]],
) <tab:faktoren-uebersicht>

Die Faktoren sind unterschiedlich gut abgesichert.
Für den Baustoff liegen mindestens zehn Studien vor, für andere Faktoren dagegen praktisch keine @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
Faktoren ohne ausreichende Grundlage wie die Bautechnologie (K#sub[10]) oder die Gebrauchstauglichkeit (K#sub[12]) sind deshalb derzeit auf 1 gesetzt @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
Dasselbe gilt für die Korrelation der Grenzzustände (K#sub[2]) und die frühe Vorankündigung (K#sub[5]) @proskeASTRABericht[S. 43, 45].
Die Robustheit (K#sub[11]) ist in #gls("kuba") ebenfalls fest 1, weil sie bereits über die Normgeneration im Faktor K#sub[1] enthalten ist (A09) @proskeASTRABericht[S. 48].
Der Erdbebenfaktor K#sub[13] ist in #gls("kuba") wirksam, wird in dieser Arbeit aber für beide Datensätze auf 1 gesetzt (A10, @sec:einleitung[Kapitel]).
Wirksam bleiben damit der Grundwert und die sechs Faktoren K#sub[1], K#sub[3], K#sub[6], K#sub[7], K#sub[8] und K#sub[9].

Die Faktorwerte wurden nicht unverändert aus der Literatur übernommen, sondern in Absprache mit dem #gls("astra") angepasst.
So wurden die Werte für menschliche Fehler (K#sub[1]) um den Faktor 10 reduziert @proskeASTRABericht[S. 43].
Begründet wird dies damit, dass Brücken mit hohen Einsturzwahrscheinlichkeiten meist schon lange bestehen und sich Fehler in dieser Zeit durch Schäden zeigen sollten @proskeASTRABericht[S. 43].
Zudem führt nicht jeder Fehler zu einem Schaden; ein Fehler kann auch eine Überbemessung zur Folge haben @proskeASTRABericht[S. 43].
Die aus amerikanischen Daten stammenden Werte für den Brückentyp (K#sub[8]) wurden für die Schweiz gesenkt, indem der Maximalwert von 5 auf 3 reduziert und alle grösseren Werte im Verhältnis 3/5 verkleinert wurden @proskeASTRABericht[S. 46].
Für den Vergleich mit dem #gls("nbi") ist dies von Bedeutung, weil der Faktorsatz damit bereits auf Schweizer Verhältnisse abgestimmt ist und unverändert auf die amerikanischen Brücken angewendet wird.
Die Zahlenwerte aller Faktoren und ihre Zuordnung zu den Daten beider Länder folgen in @sec:methodik[Kapitel].

== Zustands- und Alterungsmodell in KUBA <sec:alterungsmodell>

Der Grundwert P#sub[f] · K#sub[4] beschreibt die Versagenswahrscheinlichkeit einer Brücke in Abhängigkeit von ihrem Zustand und ihrem Alter.
Er wird in #gls("kuba") als gewichtete Summe zweier Hilfswerte berechnet @proskeASTRABericht[S. 44]:

$ P_"f" dot K_4 = 0.7 dot H_1 + 0.3 dot H_2 $ <eq:grundwert>

Der Hilfswert H#sub[1] übersetzt die Zustandsklasse aus der Bauwerksinspektion in eine Versagenswahrscheinlichkeit.
Für die Zustandsklassen 1 und 2 beträgt er 1.0~·~10#super[−6], für Klasse 3 3.0~·~10#super[−6], für Klasse 4 1.0~·~10#super[−5] und für Klasse 5 3.0~·~10#super[−5] @proskeASTRABericht[S. 44].
Brücken ohne Zustandsklasse erhalten den ungünstigsten Wert (A03).
Das Verhältnis von grösstem zu kleinstem Wert liegt bei 30 @proskeASTRABericht[S. 44].

Der Hilfswert H#sub[2] bildet die Alterung ab und beruht auf einer Darstellung nach Fischer @proskeASTRABericht[S. 44].
Er steigt in Stufen von 1.128~·~10#super[−6] im ersten Jahr auf 1.019~·~10#super[−4] für Brücken, die älter als 90 Jahre sind, und bleibt danach konstant @proskeASTRABericht[S. 45].
Das Verhältnis von grösstem zu kleinstem Wert beträgt damit rund 90 @proskeASTRABericht[S. 44].
Der Verlauf lässt sich zwar auch mit einer quadratischen Gleichung im Alter beschreiben, gerechnet wird in #gls("kuba") aber ausschliesslich mit den Tabellenwerten in ganzen Jahren @proskeASTRABericht[S. 44].
#footnote[Im ASTRA-Bericht ist die zweite Stufe von H#sub[2] mit „bis 3 Jahre“ angegeben @proskeASTRABericht[S. 45], im Programmcode von #gls("kuba") mit „bis 2 Jahre“. Diese Arbeit folgt dem Programmcode, damit die Ergebnisse mit dem KUBA-Referenzergebnis übereinstimmen (A41, @sec:kuba-referenz). Betroffen sind nur Brücken mit einem Alter von genau drei Jahren.]
Massgebend ist das Alter seit dem Baujahr; Instandsetzungen werden programmtechnisch nicht berücksichtigt @proskeASTRABericht[S. 52].

@fig:grundwert zeigt den Grundwert nach @eq:grundwert in Abhängigkeit vom Alter für die verschiedenen Zustandsklassen.
Er liegt zwischen rund 1.0~·~10#super[−6] für neue Brücken in gutem Zustand und 5.2~·~10#super[−5] für über 90-jährige Brücken der Zustandsklasse 5, also in einem Bereich von etwa dem Faktor 50.
Obwohl das Alter nur mit 0.3 gewichtet wird, prägt es den Grundwert bei älteren Brücken stärker als der Zustand, weil H#sub[2] deutlich grössere Werte annimmt als H#sub[1] (bis 1.019~·~10#super[−4] gegenüber höchstens 3.0~·~10#super[−5]).
So erreicht eine über 90-jährige Brücke in Zustandsklasse 1 mit 3.1~·~10#super[−5] einen höheren Grundwert als eine neue Brücke in Zustandsklasse 5 mit 2.1~·~10#super[−5].
Mit zunehmendem Alter nähern sich die Kurven der Zustandsklassen 1 bis 3 einander an.

#figure(
  image("../bilder/grundlagen/grundwert_alter_zustand.png", width: 100%),
  caption: [Grundwert P#sub[f] · K#sub[4] = 0.7 · H#sub[1] + 0.3 · H#sub[2] in Abhängigkeit vom Alter für die Zustandsklassen 1 bis 5, Werte nach @proskeASTRABericht[S. 44–45]],
) <fig:grundwert>

In der Literatur werden weitere Alterungsmodelle beschrieben, etwa eine Badewannenkurve, ein Modell nach Taricska auf Grundlage beobachteter Einstürze oder ein Modell ganz ohne Alterung @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 152].
In dieser Arbeit wird ausschliesslich das in #gls("kuba") hinterlegte Modell verwendet (A17).

== Bisherige Anwendungen und Vergleiche <sec:anwendungen>

Erstmals praktisch umgesetzt wurde das Verfahren für die rund 6 000 Brücken der Schweizerischen Bundesbahnen (SBB) @proskeRiskBasedMaintenance2022[S. 167].
Die SBB hatten ihre Erhaltung bis dahin über die Zustandsklassen der einzelnen Brücken gesteuert und wollten langfristig zu einem risikobasierten Vorgehen wechseln @proskeRiskBasedMaintenance2022[S. 167].
Die dafür entwickelte Software in Excel und Python ist mit den Datenbanken der SBB verbunden und verwendet 12 Parameter zur Anpassung der Ausgangsversagenswahrscheinlichkeit sowie 15 Schadensparameter @proskeRiskBasedMaintenance2022[S. 167].
Die risikobasierte Rangliste zeigte, dass bestimmte Brückentypen dominieren, und stimmte gut mit früheren, von Hand durchgeführten Untersuchungen überein @proskeRiskBasedMaintenance2022[S. 167].
Zugleich zeigte sich, dass einige der ursprünglich vorgesehenen Faktoren mangels Eingangsdaten nicht umsetzbar waren @proskeRiskBasedMaintenance2022[S. 167].

Anschliessend wurde das Verfahren auf die Nationalstrassenbrücken des #gls("astra") übertragen @proskeASTRABericht @proskeRiskAssessmentAll2025.
Zusammen mit den Eisenbahnbrücken umfasste die Bewertung fast 14 000 Brücken, davon 4 551 in der Datenbank des #gls("astra") @proskeRiskAssessmentAll2025.
Die Daten aus #gls("kuba") wurden dafür umfangreich auf inkonsistente, lückenhafte und fehlerhafte Einträge geprüft.
Dies war mit erheblichem Aufwand verbunden, weil die Datenbank vermutlich nicht für diese Anwendung entwickelt wurde @proskeASTRABericht[S. 42].
Aus diesem Projekt stammen der in dieser Arbeit verwendete Faktorsatz und das Programm #gls("kuba"), mit dem das Referenzergebnis für die ASTRA-Brücken erzeugt wird (@sec:kuba-referenz).

Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 nutzten die Einsturzwahrscheinlichkeit schliesslich als Leistungsparameter für den Vergleich zweier Infrastrukturbetreiber benachbarter Länder mit zusammen rund 35 000 Brücken.
Die Betreiber wurden dabei anonymisiert, und die Ergebnisse wurden als auf einen Bezugswert normierte Mediane dargestellt.
In den Klassen hoher Einsturzwahrscheinlichkeiten wies einer der Betreiber rund viermal so hohe Werte auf wie der andere @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 154].
Zudem wurde geprüft, wie stark die Ergebnisse vom gewählten Alterungsmodell und von veränderten Korrekturfaktoren abhängen, einschliesslich der Veränderung der Rangliste einzelner Brücken.
Diese Arbeit übernimmt das Vorgehen mit Histogrammen, normierten Medianen und Sensitivitätsanalyse als methodisches Vorbild.

Alle bisherigen Anwendungen betreffen damit Bestände von einigen Tausend bis einigen Zehntausend Brücken in der Schweiz und ihrem Umfeld.
Ein Vergleich mit einem aussereuropäischen Bestand in der Grössenordnung des #gls("nbi") liegt in den ausgewerteten Quellen nicht vor.
Hinzu kommt, dass ein Teil der Faktoren auf amerikanischen Einsturzdaten beruht, für die Schweiz angepasst wurde und in dieser Arbeit auf die amerikanischen Brücken zurück übertragen wird.
An dieser Stelle setzen die Forschungsfragen in @sec:einleitung[Kapitel] an.
