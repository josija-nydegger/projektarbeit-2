#import "../vorlage/bfh.typ": gls

= Diskussion <sec:diskussion>

// KI-Entwurf (Claude Code), vom Studenten in eigenen Worten zu überarbeiten.
// Zahlen: Kap. 5 und 6 bzw. results/faktorvergleich/, results/auswertung_gruppen/, results/sensitivitaet/kennwerte.csv,
// results/plausibilisierung/vergleich.csv, results/k1_vereinfachung/kennwerte.json, results/regression/astra_abweichungen.csv;
// Klassenwerte H1 und H2 aus mappings/klassengrenzen.csv. Rechenjahr 2026.

Dieses Kapitel ordnet die Ergebnisse aus @sec:ergebnisse[Kapitel] und @sec:sensitivitaet[Kapitel] fachlich ein.
Zunächst wird erläutert, worauf die Unterschiede zwischen beiden Beständen zurückgehen (@sec:interpretation).
Danach werden die berechneten Werte anhand beobachteter Brückeneinstürze in den USA plausibilisiert (@sec:plausibilisierung).
Im Anschluss stehen die Grenzen der Daten und der Methode im Mittelpunkt, insbesondere die Faktoren $K_3$ und $K_1$ (@sec:grenzen).
Den Abschluss bilden konkrete Empfehlungen für eine bessere Abstimmung von Brückendatenbanken (@sec:empfehlungen).

== Interpretation der Unterschiede <sec:interpretation>

Im Basisfall liegt die berechnete Einsturzwahrscheinlichkeit der amerikanischen Brücken je nach Kennwert 1.47- bis 3.14-mal so hoch wie jene der Schweizer Nationalstrassenbrücken (@tab:kennwerte-pc).
Dieser Abstand verteilt sich jedoch nicht gleichmässig über den gesamten Bestand.
In den mittleren Klassen stimmen die Anteile beider Datensätze weitgehend überein, und deutliche Unterschiede treten erst in den beiden höchsten Klassen ab 10#super[−3] pro Jahr auf (@fig:histogramm-basisfall, @tab:kennwerte-pc).
Entsprechend fällt der Unterschied beim Median am kleinsten aus, da dieser von hohen Werten kaum beeinflusst wird, und beim Mittelwert am grössten, weil gerade diese Werte ihn bestimmen.

Auf den ersten Blick liesse sich erwarten, dass die amerikanischen Brücken vor allem wegen des Baustoffs Stahl, der statischen Bestimmtheit, der Überführung und des Zustands ungünstiger abschneiden.
Die Zerlegung nach Korrekturfaktoren in @tab:faktorbeitrag bestätigt diese Erwartung jedoch nur teilweise.
Tatsächlich liefern statische Bestimmtheit ($K_3$, Verhältnis 1.80) und Baustoff ($K_9$, 1.50) die grössten Beiträge, weil das #gls("nbi") deutlich weniger Durchlaufträger und sehr viel mehr Stahlbrücken enthält.
Der Brückentyp ($K_8$) trägt dagegen nur wenig zum Unterschied bei.
Umgekehrt fallen die Überführung ($K_6$), der Faktor aus Zustand und Alter ($P_"f" dot K_4$) sowie $K_1$ bei den Schweizer Brücken ungünstiger aus.
Bei der Überführung liegt dies an den fehlenden Angaben im ASTRA-Datensatz, bei $K_1$ am verwendeten Normjahr für die Schweizer Brücken; beides wird in @sec:grenzen diskutiert.

Dass der Zustand kaum ins Gewicht fällt, obwohl amerikanische Brücken deutlich häufiger den schlechteren Zustandsklassen 3 bis 5 angehören (29.2 % gegenüber 8.5 %, @tab:faktorbeitrag), folgt aus dem Aufbau des Zustands- und Alterungsmodells (@sec:alterungsmodell).
In die Formel geht der Faktor als $P_"f" dot K_4 = 0.7 dot H_1 + 0.3 dot H_2$ ein.
Der Zustandswert $H_1$ liegt je nach Klasse zwischen 1·10#super[−6] (Klassen 1 und 2) und 3·10#super[−5] (Klasse 5).
Der Alterswert $H_2$ beträgt dagegen bei einem Alter von 41 bis 50 Jahren bereits 5.1·10#super[−5].
In dieser Altersklasse erreicht der Altersanteil $0.3 dot H_2$ rund 1.5·10#super[−5]; der Zustandsanteil $0.7 dot H_1$ liegt in den Klassen 1 bis 4 bei 0.7·10#super[−6] bis 7·10#super[−6].
Erst in Zustandsklasse 5 erreichen beide Anteile eine ähnliche Grössenordnung.
Der schlechtere Zustand der amerikanischen Brücken erhöht zwar $H_1$, doch senkt ihr im Median etwas tieferes Alter den Wert $H_2$ (@tab:faktorbeitrag).
Obwohl $H_2$ mit 0.3 schwächer gewichtet ist als $H_1$ mit 0.7, überwiegt der Alterseffekt, weil $0.3 dot H_2$ meist deutlich grösser ist als $0.7 dot H_1$.
Nach Auskunft des Betreuers ist diese Gewichtung von Zustand und Alter so gewollt (D. Proske, persönliche Mitteilung, 05.12.2026).
Es handelt sich um eine vereinfachende Festlegung, weil die Zusammenhänge zwischen Gebrauchstauglichkeit, Tragsicherheit, Versagen, Einsturz und Zustandsklassen sehr komplex sind und ihre genaue Abbildung den Rahmen dieser Arbeit übersteigt (D. Proske, persönliche Mitteilung, 08.12.2026).
Die höhere Gewichtung des Zustands lässt sich damit begründen, dass in die Zustandsklasse wesentlich mehr Einflüsse eingehen als in das Alter (D. Proske, persönliche Mitteilung, 08.12.2026).

Wie die Gruppenauswertungen in @sec:ergebnisse[Kapitel] zeigen, geht der Unterschied zwischen beiden Ländern vor allem auf die Zusammensetzung der Bestände zurück.
Innerhalb desselben Baustoffs liegen die Mediane von #gls("nbi") und ASTRA für Beton und Stahl nahe beieinander (@tab:baustoff), und bei den Durchlaufträgern liegt das #gls("nbi") sogar tiefer (@tab:gipfel).
Der grosse Abstand entsteht erst bei den älteren Brücken ohne Durchlaufwirkung aus der Zeit vor 1973.
Hier ist der Median des #gls("nbi") 2.85-mal so hoch wie bei ASTRA, und 58.6 % dieser amerikanischen Brücken liegen ab 10#super[−3] pro Jahr, gegenüber 26.1 % der Schweizer Brücken dieser Gruppe.
Obwohl diese Gruppe in beiden Ländern einen ähnlichen Anteil ausmacht, haben ihre Brücken im #gls("nbi") viel häufiger ungünstige Merkmale (@sec:gipfel).
Bei diesen Brücken treffen ein hohes $K_1$, ein hohes $K_9$ für Stahl oder Holz und das fehlende $K_3$ eines Durchlaufträgers zusammen.

Die Methode führt den Unterschied somit nicht auf schlechtere gleichartige Brücken in den USA zurück, sondern auf den höheren Anteil alter, statisch bestimmter Stahl- und Holzbrücken.
Für diese Bauweisen ergeben die aus Einsturzstatistiken abgeleiteten Korrekturfaktoren höhere Einsturzwahrscheinlichkeiten @proskeASTRABericht[S. 42].
Das Ergebnis beschreibt damit, wie sich die bekannten Risikomerkmale auf beide Bestände verteilen, und stellt keine unabhängige Messung der tatsächlichen Sicherheit dar.
Auch in der Schweiz stürzen Holzbrücken bezogen auf ihren Bestand deutlich häufiger ein als Massivbrücken, nach Proske und Gasparini rund 6-mal so häufig @proskeEntwicklungBrueckeneinsturzhaeufigkeitSchweiz[S. 6].
Im ASTRA-Datensatz kommen sie jedoch kaum vor: Nur 11 der 4~336 Brücken sind als Holzkonstruktion erfasst.
Weil der Datensatz nur die Nationalstrassen umfasst (@sec:abgrenzung), dürfte der Anteil an Holzbrücken im gesamten Schweizer Brückenbestand höher liegen, da Holzbrücken überwiegend Gemeinden gehören und auf Nebenstrecken liegen @proskeEntwicklungBrueckeneinsturzhaeufigkeitSchweiz[S. 8].
Der Unterschied beim Baustoff besteht deshalb zwischen dem #gls("nbi") und dem Schweizer Nationalstrassennetz, nicht unbedingt zwischen den Brückenbeständen beider Länder.

// KI-Entwurf (Claude Code, 2026-12-07), vom Studenten zu überarbeiten. Quelle: Taricska, Kap. 4.4.
Ein bekanntes Beispiel für das Zusammentreffen solcher Merkmale ist der Einsturz der I-35W-Brücke in Minneapolis im Jahr 2007, bei dem das Hauptfeld in den Mississippi stürzte @taricskaCivilEngineeringGraduate[S. 54].
Die 1967 eröffnete Brücke wurde über weite Teile von zwei stählernen Fachwerkträgern unter der Fahrbahn getragen @taricskaCivilEngineeringGraduate[S. 55–56].
Ursache des Einsturzes waren nach Taricska zu dünn bemessene Knotenbleche, die unter der zusätzlichen Last von Unterhaltsarbeiten versagten; mit ihrem Bruch verlor das ganze Fachwerk seine Tragfähigkeit @taricskaCivilEngineeringGraduate[S. 56–57].
In der Methode treffen bei einer solchen Brücke eine Gewässerquerung ($K_6$), Stahl ($K_9$), ein Fachwerk ($K_8$, Gruppe «Andere») und eine der beiden höchsten Klassen von $K_1$ zusammen.
Der Bemessungsfehler entspricht dabei genau der Art menschlicher Fehler, die $K_1$ abbilden soll, und der Einsturz nach dem Versagen eines einzelnen Bauteils zeigt die fehlende Redundanz des Tragwerks (@sec:k3-diskussion).

Wie belastbar diese Befunde gegenüber den geprüften Annahmen sind, zeigt die Sensitivitätsanalyse (@sec:sens-zusammenfassung).
In allen Varianten und Kombinationen ist der Anteil der Brücken ab 10#super[−3] pro Jahr im #gls("nbi") höher als bei ASTRA, mit einem Verhältnis von mindestens 1.46.
Das Verhältnis der Mediane reagiert dagegen stark auf einzelne Annahmen und kehrt sich in den ungünstigen Kombinationen um.
Verzichtet man auf die Strafwerte für fehlende Angaben, die fast nur ASTRA treffen, steigt dieses Verhältnis von 1.47 auf 3.50.
Der Basisfall bleibt in dieser Hinsicht vorsichtig, macht aber zugleich sichtbar, wie stark der Vergleich von der Vollständigkeit der Daten abhängt.

== Plausibilisierung mit beobachteten Einstürzen <sec:plausibilisierung>

// Zahlen: results/plausibilisierung/vergleich.csv (python -m src.plausibilisierung), Quellenwerte in mappings/einstuerze_beobachtet.csv.

Für die USA lassen sich die berechneten Einsturzwahrscheinlichkeiten grob anhand beobachteter Einstürze plausibilisieren.
Taricska @taricskaCivilEngineeringGraduate dokumentiert für den Zeitraum 2000 bis 2012 insgesamt 341 Voll- und Teileinstürze amerikanischer Brücken, was 26 Einstürzen pro Jahr entspricht @taricskaCivilEngineeringGraduate[S. 15–16].
Bezogen auf die 476~122 Brücken des #gls("nbi") im Basisfall ergibt sich daraus eine beobachtete Einsturzhäufigkeit von 5.5·10#super[−5] pro Jahr.
Legt man stattdessen die rund 340~000 Brücken zugrunde, die Taricska für die vier Baustoffe zählt, resultieren 7.7·10#super[−5] pro Jahr.
Auch andere Arbeiten haben Brückeneinstürze in den USA ausgewertet, etwa Wardhana und Hadipriono @wardhanaAnalysisRecentBridge2003, Lee et al. @leeStudyUSBridge und Cook @cookBridgeFailureRates.
Diese Arbeit stützt sich auf Taricska, weil er die Einstürze je Baustoff auf den Bestand im #gls("nbi") bezieht @taricskaCivilEngineeringGraduate[S. 37–38] und seine Auswertung bereits dem ASTRA-Bericht als Grundlage für die Brückentypen dient (A26).

Demgegenüber beträgt der Mittelwert der berechneten Einsturzwahrscheinlichkeit 1.96·10#super[−3] pro Jahr (@tab:kennwerte-pc).
Summiert über alle Brücken entspricht dies 933 erwarteten Einstürzen pro Jahr und damit rund 25- bis 36-mal so vielen wie beobachtet.
Dies bestätigt die Einschätzung der Autoren der Methode, dass die absoluten Werte überhöht sind @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Zwar liegt der Median mit 1.46·10#super[−4] näher an der beobachteten Häufigkeit, für die Gesamtzahl der Einstürze ist jedoch die Summe über alle Brücken und damit der Mittelwert massgebend.

// Seitenzahlen Proske & Gasparini nach der Fahnenkorrektur (Zotero-PDF); nach Erscheinen prüfen.
Auch für die Schweiz liegen ausgewertete Brückeneinstürze vor.
Proske und Gasparini erfassen 124 Einstürze aus den Jahren 1852 bis 2025 und beziehen sie auf den gesamten Schweizer Brückenbestand, den sie aus dem topografischen Landschaftsmodell von swisstopo auf rund 55~000 Brücken schätzen @proskeEntwicklungBrueckeneinsturzhaeufigkeitSchweiz[S. 2–3].
Ab 1910 liegt die Einsturzhäufigkeit nach ihrer Auswertung relativ stabil bei 1.1 bis 1.2·10#super[−5] pro Jahr, im Mittel bei 1.36·10#super[−5] @proskeEntwicklungBrueckeneinsturzhaeufigkeitSchweiz[S. 6].
Seit dem Jahr 2000 stürzt im Durchschnitt mehr als eine Brücke pro Jahr ein @proskeEntwicklungBrueckeneinsturzhaeufigkeitSchweiz[S. 6], was bei diesem Bestand rund 2·10#super[−5] pro Jahr entspricht.
Die meisten dieser Einstürze betreffen Brücken im ländlichen Raum und nur selten Autobahnbrücken (D. Proske, persönliche Mitteilung, 08.12.2026).
Die beobachtete Häufigkeit bezieht sich damit auf einen deutlich grösseren und anders zusammengesetzten Bestand als die 4~336 ASTRA-Brücken; für die Nationalstrassenbrücken allein dürfte sie tiefer liegen.
Der ASTRA-Bericht schätzt die mittlere Einsturzhäufigkeit Schweizer Brücken auf 10#super[−5] bis 10#super[−4] pro Jahr @proskeASTRABericht[S. 59]; die beobachtete Häufigkeit liegt im unteren Teil dieses Bereichs.
Der berechnete Mittelwert der ASTRA-Brücken von 6.25·10#super[−4] (@tab:kennwerte-pc) liegt rund 6- bis 60-mal über diesem Bereich und rund 30- bis 46-mal über der beobachteten Häufigkeit.
Die Überschätzung liegt damit in derselben Grössenordnung wie bei den amerikanischen Brücken (25- bis 36-mal).
Ausgewertete Brückeneinstürze liegen auch für weitere Länder vor, etwa für Italien @dangeloBridgeCollapsesItaly2025; ein Vergleich mit diesen Werten geht jedoch über den Rahmen dieser Arbeit hinaus.

Wichtiger als das absolute Niveau ist für diese Arbeit, ob die Methode die Unterschiede zwischen einzelnen Gruppen zutreffend abbildet.
In @tab:plausibilisierung werden dafür jene Baustoffe gegenübergestellt, für die Taricska die Einstürze auf den jeweiligen Bestand bezogen hat @taricskaCivilEngineeringGraduate[S. 38].

#figure(
  table(
    columns: (1.6fr, 1fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right, right),
    table.header([Baustoff], [beobachtet], [berechnet Mittelwert], [berechnet Median], [Mittelwert / beobachtet]),
    [Beton], [2.3·10#super[−5]], [3.7·10#super[−4]], [8.5·10#super[−5]], [16],
    [Stahl], [1.3·10#super[−4]], [4.5·10#super[−3]], [5.3·10#super[−4]], [34],
    [Holz, Mauerwerk], [1.5·10#super[−4]], [7.4·10#super[−3]], [5.1·10#super[−3]], [48],
    [alle Brücken], [5.5·10#super[−5]], [2.0·10#super[−3]], [1.5·10#super[−4]], [36],
  ),
  caption: [Beobachtete Einsturzhäufigkeit amerikanischer Brücken 2000 bis 2012 nach Taricska @taricskaCivilEngineeringGraduate und berechnete Einsturzwahrscheinlichkeit des #gls("nbi") im Basisfall, pro Brücke und Jahr; «alle Brücken» bezogen auf den Bestand des Basisfalls],
) <tab:plausibilisierung>

Beobachtet stürzen Stahlbrücken 5.7-mal so häufig ein wie Betonbrücken, was dem Faktor $K_9$ für Stahl (5.67) und dem Verhältnis der berechneten Mediane (6.3) fast genau entspricht.
Für die Schweiz ermitteln Proske und Gasparini ein ähnliches Bild: Bezogen auf den Bestand stürzen Stahlbrücken 8.2-mal und Holzbrücken 5.8-mal so häufig ein wie Massivbrücken @proskeEntwicklungBrueckeneinsturzhaeufigkeitSchweiz[S. 6].
Beim Verhältnis der berechneten Mittelwerte ergibt sich mit 12 hingegen der doppelte Wert.
Die Methode überschätzt Stahlbrücken (34-fach) sowie Holz- und Mauerwerksbrücken (48-fach) demnach stärker als Betonbrücken (16-fach).
Ein Grund dürfte darin liegen, dass alte Stahl- und Holzbrücken zusätzlich ungünstige Werte bei $K_1$ und $K_3$ erhalten (@sec:gipfel) und sich die Faktoren dadurch gegenseitig verstärken (@sec:grenzen-methode).
Weil das #gls("nbi") viel mehr Stahlbrücken enthält als ASTRA, ist das Verhältnis der Mittelwerte zwischen beiden Datensätzen (3.14) wahrscheinlich zu hoch.
Auf das Verhältnis der Mediane (1.47) wirkt sich dieser Effekt dagegen weniger stark aus.

Dieser Vergleich ist allerdings nur eine grobe Plausibilisierung.
Taricska weist selbst darauf hin, dass nicht alle Bundesstaaten Einstürze melden, wodurch die beobachtete Häufigkeit eher zu tief ausfällt @taricskaCivilEngineeringGraduate[S. 15].
Diese Untererfassung dürfte erheblich sein.
Das #gls("nbi") erfasst bereits Bauwerke ab einer lichten Öffnung von 6.1 m (@sec:nbi-datensatz), und Einstürze solch kleiner Brücken im ländlichen Raum werden kaum oder gar nicht in öffentlichen Medien berichtet (D. Proske, persönliche Mitteilung, 07.12.2026).
Die beobachtete Einsturzhäufigkeit ist deshalb als Untergrenze zu verstehen, und die tatsächliche Überschätzung durch die Methode dürfte kleiner sein als der hier ermittelte Faktor.
Umgekehrt enthält ihre Auswertung auch Teileinstürze und Einstürze im Bauzustand, welche die berechnete Einsturzwahrscheinlichkeit nicht erfasst.
Zudem nennt die Quelle uneinheitliche Bestandszahlen (rund 310~000 Brücken im Text gegenüber rund 340~000 in der Baustoffauswertung).
Ausserdem liegt der Beobachtungszeitraum 2000 bis 2012 vor dem hier verwendeten #gls("nbi") 2024.
Trotz dieser Unsicherheiten liegt die berechnete Zahl der Einstürze deutlich mehr als eine Grössenordnung über der beobachteten.
Die Unterschiede zwischen den Baustoffen gibt die Methode dagegen in der richtigen Grössenordnung wieder.

== Grenzen der Methode und der Daten <sec:grenzen>

=== Abgrenzung und Vollständigkeit der Daten

Eine erste Einschränkung ergibt sich aus der unterschiedlichen Abgrenzung der beiden Bestände (@sec:einleitung[Kapitel]).
Auf Schweizer Seite umfasst die Auswertung die 4~336 Nationalstrassenbrücken und damit das Netz eines einzelnen Betreibers.
Auf amerikanischer Seite steht dem mit 476~122 Brücken der gesamte öffentliche Strassenbrückenbestand aller Verwaltungsebenen gegenüber.
Ein Teil des Unterschieds kann daher auf diese ungleiche Abgrenzung zurückgehen und lässt sich nicht allein als Länderunterschied deuten.
In welche Richtung diese Abgrenzung wirkt, ist allerdings offen.
Brücken im Autobahn- und Bundesnetz sind in der Regel in einem besseren Zustand als kommunale Brücken (D. Proske, persönliche Mitteilung, 07.12.2026).
Umgekehrt schliesst die Mindestlänge des #gls("nbi") kleine Brücken aus, die im ASTRA-Datensatz enthalten sind (@sec:nbi-datensatz).
Wie stark sich diese beiden Effekte auf den Vergleich auswirken, lässt sich mit den vorliegenden Daten nicht beantworten und bleibt eine offene Frage (@sec:ausblick).
Zudem bestimmt der vergleichsweise kleine Schweizer Bestand fast die gesamte statistische Unsicherheit des Vergleichs (@tab:unsicherheit-pc).

Auch bei der Datenvollständigkeit unterscheiden sich beide Quellen deutlich (@tab:fehlende-angaben).
Im #gls("nbi") fehlen kaum Einträge, im ASTRA-Datensatz hingegen vor allem die Überführung, daneben der Baustoff und die Zustandsklasse.
Wie im Referenzprogramm erhalten diese Brücken den ungünstigsten Wert; die Variante ohne Strafwerte zeigt, dass diese den ASTRA-Median mehr als verdoppeln (@sec:sens-strafwerte).
Das Ergebnis für die Schweiz hängt somit stark vom Umgang mit fehlenden Angaben ab, und der Vergleich spiegelt zum Teil auch Unterschiede in der Datenqualität wider.
Welcher Faktorwert für die Brücken ohne Angabe zur Überführung tatsächlich zutrifft, lässt sich aus den vorliegenden Daten nicht klären.

Da das Alter wie im Referenzprogramm anhand des aktuellen Jahres bestimmt wird, gelten alle Ergebnisse für das Rechenjahr 2026 (A01).
Für den relativen Vergleich spielt dies kaum eine Rolle, weil beide Datensätze im selben Lauf gerechnet werden.

=== Angleichung der Datensätze

Die Datenbank #gls("nbi") beschreibt Brücken mit anderen Merkmalen als die Datenbank KUBA, weshalb sich nicht jedes Merkmal eindeutig übertragen lässt (@sec:mapping).
Am deutlichsten zeigt sich diese Schwierigkeit beim Brückentyp, weil die Datenbank KUBA vor allem das Tragsystem erfasst, das #gls("nbi") dagegen eher die Querschnittsform wie Kastenträger oder Plattenbalken.
Die feineren Typen nach Taricska sind daher nur auf das #gls("nbi") anwendbar; diese Variante verletzt den gemeinsamen Faktorsatz und senkt das Medianverhältnis auf 1.02 (@sec:sensitivitaet[Kapitel]).
Zudem erfasst das #gls("nbi") die Durchlaufwirkung ausschliesslich für Beton, Spannbeton und Stahl, weshalb Holz-, Mauerwerks- und Eisenbrücken als Einfeldträger gelten (A28).

Auch der Zustand basiert in beiden Ländern auf Inspektionen mit unterschiedlichen Bewertungsskalen.
Die amerikanischen Noten werden anhand einer Umrechnungstabelle des Betreuers in Schweizer Zustandsklassen überführt (A18; D. Proske, persönliche Mitteilung, 14.10.2026).
Neben den Skalen können sich auch die bewerteten Parameter und deren Wichtung bei der Ermittlung der Zustandsklassen zwischen beiden Ländern unterscheiden (D. Proske, persönliche Mitteilung, 07.12.2026).
Um dies zu beurteilen, müssten die Vorschriften zur Zustandserfassung beider Länder im Einzelnen verglichen werden, was über den Rahmen dieser Arbeit hinausgeht.
Zwar stellt diese Zuordnung eine Annahme dar, wegen des geringen Einflusses des Zustands auf den Grundwert (@sec:interpretation) wirkt sie sich aber nur wenig aus.
Ebenso verändert die Variante mit alleiniger Verwendung der Überbaunote das Verhältnis der Mediane kaum (1.44 statt 1.47).

Schliesslich werden Durchlässe im Basisfall ausgeschlossen, da ASTRA keinen entsprechenden Bauwerkstyp führt (A12).
Ihr Einschluss erhöht das Verhältnis der Mediane auf 1.76 und senkt jenes der Anteile ab 10#super[−3] auf 1.58.
Die Bestandsabgrenzung beeinflusst den Vergleich also merklich, ändert aber nicht die Richtung der Aussagen.

=== Methode der Korrekturfaktoren <sec:grenzen-methode>

Weil die absoluten Werte überhöht sind (@sec:plausibilisierung), lassen sich die berechneten Einsturzwahrscheinlichkeiten nur als relativer Vergleich heranziehen.

Zur Überschätzung dürfte auch beitragen, dass einige Einflüsse, welche die Einsturzwahrscheinlichkeit verringern würden, in der Methode derzeit nicht berücksichtigt sind (D. Proske, persönliche Mitteilung, 07.12.2026).
Dazu gehört die Bemessungswirksamkeit der Gebrauchstauglichkeit ($K_12$): Werden Nachweise der Gebrauchstauglichkeit für die Bemessung massgebend, erhöht dies die Tragsicherheit @proskeASTRABericht[S. 88].
In aktuellen Normen ist dies häufig der Fall @proskeASTRABericht[S. 146], für Brücken aus Beton und Stahl wird es im ASTRA-Bericht jedoch bisher nicht berücksichtigt @proskeASTRABericht[S. 88].
Ebenfalls auf 1 gesetzt ist der Faktor für die Korrelation der Grenzzustände ($K_2$, @tab:faktoren-uebersicht).
Zudem sind in den berechneten Schnittgrössen Konservativitäten bis zu einem Faktor 2 nachgewiesen (D. Proske, persönliche Mitteilung, 07.12.2026).
Diese Einflüsse dürften einen Teil der Überschätzung erklären; ob sie beide Länder gleich stark betreffen, lässt sich mit den vorliegenden Daten nicht beurteilen.

Eine wesentliche methodische Grenze liegt in der Annahme unabhängiger Korrekturfaktoren, die einfach miteinander multipliziert werden.
Tatsächlich hängen mehrere Merkmale zusammen: Alte Brücken bestehen häufiger aus Stahl oder Holz, sind öfter statisch bestimmt und wurden nach älteren Normen bemessen.
Treffen bei solchen Brücken mehrere ungünstige Faktoren zusammen, verstärken sie sich im Produkt.
Darauf deutet auch die Plausibilisierung hin, bei der Stahl- und Holzbrücken deutlich stärker überschätzt werden als Betonbrücken.
Da derartige Brücken im #gls("nbi") viel häufiger vorkommen, dürfte der berechnete Unterschied zwischen beiden Ländern vor allem beim Mittelwert und in den hohen Klassen zu gross ausfallen.
Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 benennen die unberücksichtigten Korrelationen selbst als Schwäche des Verfahrens und schlagen vor, sie künftig einzubeziehen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 155, 157].
Bisher ist lediglich eine Abhängigkeit zwischen $K_11$ und $K_1$ abgebildet: Die Robustheit gilt als vollständig in $K_1$ enthalten (A09).

Wie in @sec:interpretation erläutert, prägt im Faktor $P_"f" dot K_4$ das Alter das Ergebnis stärker als der Zustand.
Ein schlechter Zustand erhöht die Einsturzwahrscheinlichkeit erst in Zustandsklasse 5 merklich.
Für einen Vergleich zweier Bestände, die sich gerade beim Zustand deutlich unterscheiden, stellt dies eine wichtige Einschränkung dar.

Die Faktorwerte und Klassengrenzen stammen aus dem ASTRA-Bericht für Schweizer Brücken @proskeASTRABericht und werden für einen einheitlichen Faktorsatz unverändert auf die amerikanischen Brücken übertragen.
Dort, wo der ASTRA-Bericht spezifische Schweizer Verhältnisse berücksichtigt, bleibt diese Übertragung jedoch fraglich.
Dies betrifft neben den Normgenerationen von $K_1$ (@sec:k1-diskussion) vor allem den Faktor für Stahl, den der ASTRA-Bericht wegen der in der Schweiz seltenen alten Fachwerke auf 3.67 absenkt.
Im Referenzprogramm und in dieser Arbeit gilt stattdessen der Wert 5.67 (A25).
Der Erdbebenfaktor $K_13$ bleibt in beiden Datensätzen unberücksichtigt (A10).

=== Statische Bestimmtheit ($K_3$) <sec:k3-diskussion>

// KI-Entwurf (Claude Code, 2026-12-07), vom Studenten zu überarbeiten.
// Zahlen: results/k3_diskussion/kennwerte.json und nbi_balken_durchlauf.csv (python -m src.auswertung_k3),
// übrige Werte aus @tab:faktorbeitrag und @tab:brueckentyp (Kap. 5).
// Redundanz, Umlagerung und Systemreserven sind Grundlagen der Baustatik; bei Bedarf ein eigenes Lehrbuch oder Vorlesungsskript zitieren.

Der Faktor $K_3$ trägt am stärksten zum Unterschied zwischen beiden Beständen bei (Verhältnis 1.80, @tab:faktorbeitrag), und seine beiden Werte unterscheiden sich um das 71-Fache.
Deshalb wird er hier aus tragwerkstechnischer Sicht eingeordnet.

Ein Einfeldträger ist statisch bestimmt: Er besitzt genau so viele Lagerbedingungen, wie für das Gleichgewicht nötig sind.
Versagt ein massgebender Querschnitt oder ein Lager, wird das System kinematisch, und es steht kein zweiter Lastpfad zur Verfügung.
Ein Durchlaufträger ist dagegen statisch unbestimmt und besitzt damit eine Redundanz, also mehr Bindungen, als für das Gleichgewicht erforderlich sind.
Erreicht ein Querschnitt, etwa über einer Stütze, seine Tragfähigkeit, kommt es zu einer Umlagerung der Schnittgrössen auf weniger beanspruchte Querschnitte, zum Beispiel vom Stützmoment ins Feldmoment.
Das Tragwerk versagt erst, wenn sich genügend Fliessgelenke zu einem Mechanismus verbinden.
Diese Systemreserven gehen über die Tragfähigkeit des einzelnen Querschnitts hinaus und werden bei einer Bemessung nach der Elastizitätstheorie in der Regel nicht vollständig ausgenutzt.
Zudem kündigt sich ein Versagen bei duktilen, statisch unbestimmten Tragwerken eher durch grosse Verformungen und Risse an.
Ein Gerberträger ist trotz mehrerer Felder statisch bestimmt und erhält im ASTRA-Bericht deshalb wie der Einfeldträger den Wert 1 @proskeASTRABericht[S. 43].
Gerbergelenke gelten im ASTRA-Bericht zudem als bekannte konstruktive Schwachstelle @proskeASTRABericht[S. 88].
Umgekehrt sind Rahmenbrücken wie Durchlaufträger meist statisch unbestimmt, erhalten im Verfahren aber wie alle anderen Brückentypen ausser Balken und Plattenbalken den Wert 1 (A04, A32).
Darauf geht zu einem grossen Teil zurück, dass die Schweizer Rahmenbrücken in @tab:brueckentyp einen deutlich höheren Median aufweisen als die Schweizer Balkenbrücken.

Fachlich ist die Richtung des Faktors damit gut begründet, seine Grösse jedoch unsicher.
Der ASTRA-Bericht stützt den Wert 0.014 auf Schneider et al., nach denen die statische Unbestimmtheit die Versagenswahrscheinlichkeit um rund zwei Zehnerpotenzen verändern kann @proskeASTRABericht[S. 76].
In der ursprünglichen Fassung der Methode wurde mit Verweis auf dieselbe Quelle nur eine Zehnerpotenz und damit der Faktor 0.1 angesetzt @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020[S. 131].
Der ASTRA-Bericht nennt selbst die Option, nur eine Zehnerpotenz zu verwenden, weil die statische Unbestimmtheit vor allem bei Verkehrslasten wirkt, nicht aber zwangsläufig bei Hochwasser, der Hauptursache der Einstürze @proskeASTRABericht[S. 76].
Dies ist tragwerkstechnisch nachvollziehbar.
Wird ein Pfeiler durch Kolk unterspült und setzt sich, erhält ein Durchlaufträger zusätzliche Zwangsschnittgrössen, während Einfeldträger auf Stützensenkungen nicht mit Zwang reagieren.
Fällt der Pfeiler ganz aus, vergrössert sich die Stützweite stark, wofür auch ein Durchlaufträger in der Regel nicht bemessen ist.
Mit dem Faktor 0.1 statt 0.014 würde der Vorteil der Durchlaufträger um das Siebenfache kleiner.
Da Durchlaufträger im ASTRA-Bestand häufiger sind (32.6 % gegenüber 18.9 %), würde das Verhältnis zwischen #gls("nbi") und ASTRA dadurch kleiner; diese Variante wurde nicht gerechnet.

Hinzu kommt eine Unsicherheit in der Codierung des #gls("nbi").
Von den 211~463 amerikanischen Balken- und Plattenbalkenbrücken mit mehr als einem Feld sind nur 89~906 (42.5 %) als durchlaufend codiert; die übrigen 121~557 gelten als Einfeldträger.
Bei Spannbeton beträgt dieser Anteil 33.3 %, bei Stahl 61.9 %.
Bei ASTRA sind dagegen drei Viertel der Balkenbrücken Durchlaufträger (@tab:brueckentyp).
Aus den Daten allein lässt sich nicht unterscheiden, ob diese Brücken tatsächlich als Ketten von Einfeldträgern gebaut sind oder ob die Durchlaufwirkung nicht einheitlich codiert wurde.
Unklar ist insbesondere die Einordnung von Fertigteilträgern, die als Einfeldträger versetzt und erst nachträglich über den Stützen verbunden werden und damit nur teilweise als Durchlaufträger wirken.
Wie verbreitet diese Bauweise ist und wie sie im #gls("nbi") codiert wird, wurde in dieser Arbeit nicht geprüft.
Je nach Codierung wird die Einsturzwahrscheinlichkeit solcher Brücken über- oder unterschätzt.

Zusammengefasst bildet $K_3$ einen tragwerkstechnisch begründeten Unterschied ab, nämlich die fehlende Redundanz statisch bestimmter Tragwerke.
Die Grösse des Faktors und die Codierung der Durchlaufwirkung im #gls("nbi") gehören aber zu den grössten Unsicherheiten des Vergleichs.
Eine Variante mit $K_3 = 0.1$ für Durchlaufträger wäre eine sinnvolle Ergänzung der Sensitivitätsanalyse.

=== Stahlträger als Verbundträger ($K_9$) <sec:verbund-diskussion>

// KI-Entwurf (Claude Code, 2026-12-07), vom Studenten zu überarbeiten.
// Zahlen: results/sensitivitaet/kennwerte.csv und stahltraeger_als_verbund.md, Variante stahltraeger_als_verbund
// (python -m src.berechnung --alle-varianten, python -m src.sensitivitaet), Rechenjahr 2026.

Der Baustoff liefert nach $K_3$ den zweitgrössten Beitrag zum Unterschied zwischen beiden Beständen (Verhältnis 1.50, @tab:faktorbeitrag).
Massgebend ist dafür eine Annahme, die in der Sensitivitätsanalyse nicht als Variante enthalten ist.
Das #gls("nbi") kennt keine Kategorie für Verbundbrücken, weshalb die 140~450 Stahlträgerbrücken mit dem Faktor für Stahl (5.67) gerechnet werden (A33).
Im ASTRA-Bericht erhalten Verbundkonstruktionen dagegen den Faktor 1 wie Beton @proskeASTRABericht[S. 48].
Tragwerkstechnisch dürfte ein Teil dieser Brücken als Verbundträger wirken, bei denen die Betonfahrbahnplatte über Schubverbinder mit den Stahlträgern zusammenwirkt.
Wie gross dieser Anteil ist, lässt sich aus dem #gls("nbi") nicht ablesen.

Um die Bedeutung dieser Annahme abzuschätzen, wurde eine Zusatzrechnung durchgeführt, in der alle Stahlträgerbrücken als Verbund gelten (A44).
Sie stellt eine obere Grenze dar, weil damit auch Stahlträger ohne Verbundwirkung den günstigen Wert erhalten.
Der Median der amerikanischen Brücken sinkt dadurch auf das 0.64-Fache, und das Verhältnis der Mediane fällt von 1.47 auf 0.95 (95 %-VB 0.83–1.21).
Der Anteil der amerikanischen Brücken ab 10#super[−3] pro Jahr sinkt von 23.3 % auf 17.9 %, liegt aber weiterhin 1.51-mal so hoch wie bei ASTRA (95 %-VB 1.39–1.65).
Die Zusatzrechnung bestätigt damit das Muster der Sensitivitätsanalyse: Das Verhältnis der Mediane hängt stark von einzelnen Annahmen ab, während der höhere Anteil hoher Einsturzwahrscheinlichkeiten im #gls("nbi") bestehen bleibt (@sec:sens-zusammenfassung).

Für den Basisfall spricht die Herkunft des Faktors.
Taricska unterscheidet nur die Baustoffe Beton, Stahl, Stein und Holz und bezieht die Einstürze auf den Bestand nach dem #gls("nbi") @taricskaCivilEngineeringGraduate[S. 35, 37–38].
Da das #gls("nbi") keine Verbundbrücken ausweist, enthält seine Gruppe Stahl auch die Stahlträgerbrücken mit Verbundwirkung.
Aus diesen Daten ergibt sich das Verhältnis von Stahl zu Beton von 5.67 (@sec:einsturzursachen), das dem Faktor $K_9$ für Stahl entspricht.
Für die amerikanischen Stahlträgerbrücken ist der Basisfall deshalb mit der Herleitung des Faktors vereinbar.
Die Zusatzrechnung wird aus diesem Grund nicht in die Kombinationen der Sensitivitätsanalyse aufgenommen, sondern zeigt nur die Grösse dieser Unsicherheit.

=== Angaben des NBI zu Kolk und bruchkritischen Bauteilen <sec:nbi-kolk>

// KI-Entwurf (Claude Code, 2026-12-07), vom Studenten zu überarbeiten.
// Zahlen: results/us_kontext/kennwerte.json, kolk_113.csv und fracture_092a.csv (python -m src.auswertung_us_kontext).

Das #gls("nbi") enthält zwei Angaben, die eng mit den Einsturzursachen und den Faktoren der Methode zusammenhängen, in dieser Arbeit aber nicht in die Berechnung eingehen.
Item 113 beschreibt die Kolkgefährdung.
Als kolkkritisch (_scour critical_, Codes 0 bis 3) gilt eine Brücke, deren Widerlager- oder Pfeilerfundationen wegen beobachteter Kolkung oder nach einer Kolkuntersuchung als instabil eingestuft sind @federalhighwayadministrationRecordingCodingGuide1995[S. 75–76].
Item 92A kennzeichnet Brücken mit bruchkritischen Bauteilen (_fracture critical details_), die besonders geprüft werden, weil ihr Versagen zum Einsturz eines Felds oder der ganzen Brücke führen kann @federalhighwayadministrationRecordingCodingGuide1995[S. 39, 63].
Inhaltlich entspricht dies der fehlenden Redundanz aus @sec:k3-diskussion.

Von den 368~578 Gewässerbrücken des Basisfalls sind 19~043 (5.2 %) als kolkkritisch eingestuft, bei weiteren 23~995 ist die Fundation unbekannt und nicht auf Kolk untersucht (Code U).
Bruchkritische Bauteile weisen 16~666 Brücken (3.5 %) auf, davon 16~223 aus Stahl.
Die Methode erfasst beide Merkmale nur indirekt, weil $K_6$ für alle Gewässerbrücken gleich ist und $K_3$ nur das Tragsystem unterscheidet.
Trotzdem liegt der Median der kolkkritischen Gewässerbrücken mit 8.9·10#super[−4] pro Jahr rund viermal so hoch wie jener der übrigen Gewässerbrücken (2.1·10#super[−4]).
Bruchkritische Stahlbrücken liegen mit 7.1·10#super[−3] rund 15-mal über den übrigen Stahlbrücken (4.6·10#super[−4]).
Die Methode stuft diese Brücken also bereits über Alter, Brückentyp und Tragsystem höher ein.
Da für die ASTRA-Brücken keine vergleichbaren Angaben verwendet wurden, würde ein Einbezug den gemeinsamen Faktorsatz verletzen.
Für eine Verfeinerung von $K_6$ und $K_3$ innerhalb des amerikanischen Bestands bieten sich beide Angaben aber an (@sec:ausblick).

=== Menschliche Fehler mit Schweizer Normgenerationen ($K_1$) <sec:k1-diskussion>

// Zahlen: results/k1_vereinfachung/kennwerte.json und nbi_k1_designlast.csv (python -m src.auswertung_k1, nach python -m src.berechnung --alle-varianten).

Über den Faktor $K_1$ wird jeder Brücke anhand ihrer Bemessungsnorm ein Wert für menschliche Fehler zugewiesen, in dem die Robustheit bereits enthalten ist (A09).
Für die amerikanischen Brücken beruht diese Zuordnung auf zwei Vereinfachungen (A21).
Erstens tritt das Baujahr an die Stelle des Normjahrs, weil das #gls("nbi") kein Normjahr führt.
Zweitens gelten die Klassengrenzen der Schweizer Normgenerationen, obwohl sich die amerikanischen Normen nicht zu denselben Zeitpunkten geändert haben müssen.

Die Wirkung der ersten Vereinfachung lässt sich am ASTRA-Bestand abschätzen, in dem für 3~152 der 4~336 Brücken ein Normjahr erfasst ist.
Rechnet man diese Brücken wie im #gls("nbi") allein mit dem Baujahr, behalten 1~063 denselben Wert $K_1$, 1~403 erhalten einen tieferen und 686 einen höheren Wert.
Rund zwei Drittel dieser Brücken wechseln damit die Klasse.
Im Median liegt das Baujahr 7 Jahre nach dem Normjahr, was dazu passt, dass eine Brücke nach der bei der Planung gültigen Norm bemessen wird.
Bei 705 Brücken liegt das Baujahr vor dem Normjahr.
Die Ursache dafür konnte im Rahmen dieser Arbeit nicht geklärt werden; denkbar ist, dass diese Brücken später nach einer neueren Norm nachgerechnet oder verstärkt wurden.
Für den gesamten ASTRA-Bestand steigt der Median der Einsturzwahrscheinlichkeit durch den Wechsel zum Baujahr von 9.9·10#super[−5] auf 1.1·10#super[−4] und damit um rund 15 %.
Die Vereinfachung verschiebt also viele einzelne Brücken deutlich, den Median hingegen nur mässig.
Wird ASTRA wie das #gls("nbi") nur mit dem Baujahr gerechnet, sinkt das Verhältnis der Mediane entsprechend von 1.47 auf 1.28 (@sec:sensitivitaet[Kapitel]).

Die zweite Vereinfachung lässt sich mit den vorhandenen Daten nicht direkt prüfen.
Mit der Bemessungslast (`DESIGN_LOAD_031`) enthält das #gls("nbi") zwar eine Angabe zur Bemessung, jedoch kein zugehöriges Jahr @federalhighwayadministrationRecordingCodingGuide1995[S. 16].
Die Codes 1 bis 9 bezeichnen Lastmodelle wie H 15 oder HS 20.
Die im Datensatz zusätzlich auftretenden Codes A, B und C hat die FHWA erst 2011 eingeführt, mit Wirkung ab der NBI-Lieferung 2012 @federalhighwayadministrationRevisionsRecordingCoding2011.
Code A steht für das Lastmodell HL 93 der #gls("aashto")-#gls("lrfd")-Bemessung, Code B für ein darüber hinausgehendes Lastmodell und Code C für andere, nicht auf #gls("aashto") beruhende Lastmodelle @federalhighwayadministrationRevisionsRecordingCoding2011.
Das Lastmodell HS 20 (Code 5) tritt in allen Altersklassen häufig auf, bei 28 % der Brücken mit $K_1 = 9$ und bei 25 % mit $K_1 = 0.5$.
Die Bemessungslast trennt daher keine Normgenerationen und kann das Normjahr nicht ersetzen.
Einzig Code A tritt fast nur bei neueren Brücken auf: Er betrifft 44 % der Brücken mit $K_1 = 0.5$, aber nur 2 % der Brücken mit $K_1 = 9$.
Wie empfindlich der Vergleich auf die Lage der Klassengrenzen reagiert, zeigen die beiden Varianten mit um fünf Jahre verschobenen Grenzen im #gls("nbi").
Das Verhältnis der Mediane reicht dann von 1.19 bis 2.38, womit $K_1$ zu den einflussreichsten Annahmen zählt (@sec:sens-zusammenfassung).
Klassengrenzen entlang amerikanischer Normgenerationen, etwa nach den Ausgaben der #gls("aashto")-Bemessungsnormen, wären fachlich besser begründet.
Da sie zunächst aus einer Quelle zur amerikanischen Normengeschichte hergeleitet werden müssten, bleiben sie ein Ansatz für weiterführende Arbeiten.

Für den Ländervergleich hat $K_1$ grosses Gewicht, weil die Werte zwischen 0.5 und 9 und damit um den Faktor 18 streuen.
Ein Drittel der amerikanischen Brücken (33 %) erhält den Höchstwert 9, im ASTRA-Bestand sind es 21 %.
Trotzdem fällt $K_1$ im geometrischen Mittel bei den Schweizer Brücken ungünstiger aus (0.84, @tab:faktorbeitrag), weil 35.1 % von ihnen über das Normjahr in die Klasse 1967 bis 1972 fallen.
Die Vereinfachung wirkt damit in beide Richtungen und stellt eine der wichtigsten Unsicherheiten des Vergleichs dar.

=== Umsetzung und Referenzrechnung

Die eigene Python-Umsetzung wurde für die ASTRA-Daten anhand eines direkt mit dem Referenzprogramm erzeugten Referenzergebnisses verifiziert (@sec:kuba-referenz).
Für alle 4~336 Schweizer Brücken ausser 17 stimmen alle Faktoren sowie die Einsturzwahrscheinlichkeit ohne $K_13$ mit der Referenz überein.
Bei diesen 17 Brücken fehlen sowohl Normjahr als auch Baujahr; das Referenzprogramm vergibt ihnen den günstigsten Wert $K_1 = 0.5$, während die eigene Berechnung die dokumentierte Regel mit dem ungünstigsten Wert 9 umsetzt (A35).
Für das #gls("nbi") existiert kein entsprechendes Referenzergebnis; geprüft wurden dort die Zuordnungen und Zählungen mit Tests.

== Empfehlungen zur Datenharmonisierung <sec:empfehlungen>

Der Vergleich macht deutlich, wie stark die Ergebnisse von der Beschreibung und Vollständigkeit der Daten abhängen.
Wie Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 festhalten, wurden Brückendatenbanken meist nicht für solche Auswertungen aufgebaut, weshalb nachträgliche Korrekturen viel Aufwand verursachen @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 157].
Sie empfehlen den Betreibern daher, sich über Aufbau und Definitionen ihrer Datenbanken abzustimmen.
Aus den Erfahrungen dieser Arbeit lassen sich dafür sieben konkrete Ansatzpunkte ableiten:

+ *Überführung bei ASTRA vollständig erfassen.*
  Bei 79 % der Schweizer Brücken fehlt ein «Überquert»-Eintrag.
  Allein ohne den Strafwert für diese Angabe sinkt der ASTRA-Median um rund 40 % (@sec:sens-strafwerte), stärker als bei jeder anderen fehlenden Angabe.
+ *Baustoff bei ASTRA ergänzen.*
  Die 459 Brücken ohne Baustoffangabe erhalten den ungünstigsten Wert und stellen einen grossen Teil der Schweizer Brücken mit hoher Einsturzwahrscheinlichkeit.
  Ohne diesen Strafwert sinkt der ASTRA-Anteil ab 10#super[−3] pro Jahr von 11.8 % auf 7.5 %.
+ *Bemessungsnorm im #gls("nbi") erfassen.*
  Bisher führt das #gls("nbi") nur das Lastmodell, nicht aber die Bemessungsnorm und deren Ausgabe.
  Ein entsprechendes Feld würde die wichtigste Vereinfachung dieser Arbeit (A21) überflüssig machen.
+ *Tragsystem und Querschnitt getrennt erfassen.*
  Die Datenbank KUBA beschreibt vor allem das Tragsystem, das #gls("nbi") eher den Querschnitt.
  Zwei getrennte Merkmale würden eine eindeutige Zuordnung in beide Richtungen ermöglichen.
+ *Durchlaufwirkung für alle Baustoffe angeben.*
  Im #gls("nbi") fehlt diese Angabe für Holz, Mauerwerk und Eisen, obwohl $K_3$ den grössten Beitrag zum Unterschied zwischen beiden Ländern liefert.
+ *Unbekannt und nicht zutreffend unterscheiden.*
  Beide Datensätze verwenden Codes für nicht beurteilte Zustände (ASTRA Klassen 9 und 91, #gls("nbi") Note N).
  Eine klare Trennung zwischen «nicht erfasst» und «nicht zutreffend» würde Strafwerte auf jene Fälle beschränken, in denen die Angabe tatsächlich fehlt.
+ *Zuordnungen offenlegen und in beide Richtungen prüfen.*
  Die Zuordnungstabellen dieser Arbeit liegen als eigene Dateien vor und lassen sich auf weitere Länder übertragen.
  Ergänzend empfehlen Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 eine Kontrollrechnung, bei der die Daten jeweils in die Beschreibung des anderen Betreibers überführt werden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 156–157].
