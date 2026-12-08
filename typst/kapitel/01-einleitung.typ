#import "../vorlage/bfh.typ": gls

// KI-Entwurf (Antigravity, Gemini 4 Neon), vom Studenten zu überarbeiten und zu ergänzen.
// Quellen: ASTRA-Bericht 82025 (@proskeASTRABericht), Proske & Sarokhan (2026),
// Proske et al. (2020, 2022), Proske & Standtke (2025), FHWA Coding Guide (1995), Taricska (2014).

= Einleitung <sec:einleitung>

== Ausgangslage

Brücken sind ein zentraler Bestandteil der Verkehrsinfrastruktur und sichern die Leistungsfähigkeit moderner Volkswirtschaften @proskeRiskAssessmentAll2025.
Weltweit wurde der Bestand an Brücken mit einer Spannweite ab 2 m bereits 2018 auf fünf bis sechs Millionen Bauwerke geschätzt @proskeRiskAssessmentAll2025.
In Europa umfasst der Bestand rund 1.5 Millionen Brücken @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 151].
Der überwiegende Teil entstand mit dem Aufbau des Eisenbahnnetzes und dem Wachstum des Individualverkehrs @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.
In stark wachsenden Volkswirtschaften wie China werden weiterhin rund 50~000 Strassenbrücken pro Jahr neu gebaut @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.
In den Industriestaaten Europas und Nordamerikas hat sich der Schwerpunkt dagegen längst vom Neubau zur Erhaltung bestehender Bauwerke verlagert @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.

Die wirtschaftliche Bedeutung dieser Bauwerke zeigt sich am Schweizer Nationalstrassennetz.
Das rund 2~250 km lange Netz hat einen geschätzten Wiederbeschaffungswert von 95.3 Milliarden Franken, wovon 26.3 Milliarden Franken auf die Kunstbauten entfallen @proskeASTRABericht[S. 7].
Zu den knapp 16~000 Kunstbauten des Nationalstrassennetzes zählen rund 4~500 Brücken, Viadukte, Über- und Unterführungen @proskeASTRABericht[S. 7].
Das #gls("astra") investiert jährlich rund 220 Millionen Franken in deren Unterhalt, was 0.84 % des Wiederbeschaffungswerts entspricht @proskeASTRABericht[S. 7].
Bei begrenzten finanziellen und personellen Mitteln müssen grosse Infrastrukturbetreiber deshalb laufend entscheiden, nach welchen Kriterien Erhaltungsmassnahmen priorisiert werden.

Bislang stützt sich die Erhaltungsplanung grosser Betreiber überwiegend auf regelmässige Inspektionen und daraus abgeleiteten Zustandsklassen @proskeASTRABericht[S. 7].
Diese Bewertungen bilden den baulichen Zustand ab, erfassen jedoch nur teilweise die Einsturzgefährdung und die Folgen eines möglichen Versagens @proskeRiskAssessmentAll2025.
Zur Ergänzung berechnet ein datenbankgestütztes Verfahren die jährliche Einsturzwahrscheinlichkeit, indem es eine generische Ausgangsversagenswahrscheinlichkeit über Korrekturfaktoren aus Einsturzstatistiken und der Literatur bauwerksspezifisch anpasst @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020 @proskeASTRABericht[S. 18, 42].
Die benötigten Merkmale wie Baustoff, Brückentyp, statisches System, Spannweite, Alter und überquertes Hindernis liegen meist bereits in Bestandsdatenbanken vor.
Das Verfahren lässt sich daher ohne aufwendige Berechnungen auf ganze Netze mit Tausenden oder Hunderttausenden Bauwerken anwenden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.

In der Schweiz wurde dieser Ansatz bereits für die rund 6~000 #gls("sbb")-Eisenbahnbrücken und die Nationalstrassenbrücken des #gls("astra") umgesetzt @proskeRiskBasedMaintenance2022 @proskeRiskAssessmentAll2025.
Zudem zeigten Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 am Beispiel zweier benachbarter Betreiber mit insgesamt rund 35~000 Brücken, dass die Einsturzwahrscheinlichkeit auch als Leistungsparameter für Betreiber- und Ländervergleiche dienen kann.
Solche Vergleiche machen Unterschiede in Bauweisen, Altersstruktur und Erhaltungsstrategien sichtbar und können Hinweise auf wirksame Vorgehensweisen liefern @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.
Gleichzeitig zeigte dieser erste Vergleich, dass unterschiedliche Datenbankstrukturen und Begriffsfestlegungen erhebliche Anpassungen und Annahmen erfordern, deren Einfluss systematisch über Sensitivitätsanalysen geprüft werden muss @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.

Vor diesem Hintergrund liegt es nahe, das Verfahren auf einen deutlich grösseren, strukturell anders geprägten Bestand ausserhalb Europas zu übertragen.
Die USA bieten sich dafür aus mehreren Gründen an.
Der Zustand der amerikanischen Brücken gilt als kritisch: Laut der American Society of Civil Engineers (#gls("asce")) waren 2012 rund 67~000 Brücken, etwa jede neunte, strukturell mangelhaft (_structurally deficient_) @taricskaCivilEngineeringGraduate[S. 1].
Für die Jahre 2000 bis 2012 trug Taricska @taricskaCivilEngineeringGraduate 341 Voll- und Teileinstürze amerikanischer Brücken zusammen, darunter den Einsturz der I-35-Brücke in Minnesota 2007 @taricskaCivilEngineeringGraduate[S. 2].
Diese beobachteten Einstürze erlauben zumindest eine grobe Plausibilisierung der berechneten Werte.
Zudem ist die Datengrundlage gut: Das #gls("nbi") der #gls("fhwa") erfasst die öffentlichen Strassenbrücken nach einheitlichen Codierungsrichtlinien und ist frei zugänglich @federalhighwayadministrationRecordingCodingGuide1995.
Der verwendete Datensatz von 2024 umfasst 623~904 Brücken einschliesslich der Durchlässe (@tab:nbi-filter).
Der amerikanische Bestand ist damit rund zwei Grössenordnungen grösser als der Schweizer Nationalstrassenbestand in der Datenbank #gls("kuba") des #gls("astra") und unterscheidet sich stark nach Baustoffen, Brückentypen, Tragsystemen und Erfassungsregeln.
Ein direkter Vergleich mit demselben Faktorsatz erlaubt es, die Unterschiede zwischen beiden Beständen zu quantifizieren.
Gleichzeitig lässt sich prüfen, wie gut sich die Methodik der Korrekturfaktoren auf einen sehr grossen, heterogenen Datensatz übertragen lässt und wo ihre Grenzen liegen.

== Zielsetzung und Forschungsfragen

Ziel dieser Arbeit ist es, die jährliche Einsturzwahrscheinlichkeit der amerikanischen Strassenbrücken (#gls("nbi") 2024) zu berechnen und mit jener der Schweizer Nationalstrassenbrücken des #gls("astra") zu vergleichen.
Beide Bestände werden dafür mit derselben Methodik und demselben Faktorsatz gerechnet.
Die Einsturzwahrscheinlichkeit der ASTRA-Brücken wird bisher mit einem Python-Programm aus dem ASTRA-Projekt berechnet, das die Daten der Datenbank #gls("kuba") auswertet und im Folgenden als #gls("referenzprogramm") bezeichnet wird.
Da dieses für die interaktive Auswertung weniger tausend Bauwerke ausgelegt ist, wird der Rechenkern in Python vektorisiert neu aufgebaut und an einem Referenzergebnis des Referenzprogramms verifiziert.
Zudem wird geprüft, wie robust der Vergleich gegenüber den Annahmen ist und wie sich die berechneten Werte gegenüber beobachteten Einstürzen einordnen.

Im Zentrum der Arbeit steht der Ländervergleich und damit die Hauptfrage:
_Wie unterscheidet sich die berechnete Einsturzwahrscheinlichkeit amerikanischer Strassenbrücken und Schweizer Nationalstrassenbrücken, und worauf ist dieser Unterschied zurückzuführen?_

Zu ihrer Beantwortung dienen drei Teilfragen:

+ *Übertragbarkeit und Datenharmonisierung:* Wie lassen sich Felder und Codierungen des #gls("nbi") auf das Kategoriensystem und den Faktorsatz des Referenzprogramms abbilden?
  Welche fachlichen Annahmen sind dafür erforderlich?
+ *Ländervergleich und Ursachen:* Wie unterscheidet sich die berechnete Einsturzwahrscheinlichkeit amerikanischer Strassenbrücken und Schweizer Nationalstrassenbrücken im Basisfall?
  Welche Korrekturfaktoren und Bestandsmerkmale bestimmen diesen Unterschied massgeblich?
+ *Robustheit und Plausibilität:* Wie empfindlich reagieren die Vergleichsergebnisse in einer Sensitivitätsanalyse auf die getroffenen Zuordnungs- und Modellannahmen?
  Wie ordnen sich die berechneten Werte gegenüber beobachteten amerikanischen Brückeneinstürzen ein?

Die erste Teilfrage schafft die Voraussetzung für den Vergleich, die zweite beantwortet die Hauptfrage und die dritte prüft, wie belastbar diese Antwort ist.
Als Basisfall (auch Referenzfall) wird dabei die Berechnung mit den in dieser Arbeit gewählten Zuordnungen und Annahmen bezeichnet; die Sensitivitätsanalyse verändert jeweils einzelne davon.

== Abgrenzung <sec:abgrenzung>

Untersucht wird ausschliesslich die rechnerische jährliche Einsturzwahrscheinlichkeit $P_"c"$ als erste Komponente einer Risikobewertung.
Folgen eines Einsturzes wie Schadenskosten, Verkehrsdaten, Umleitungslängen oder Personenschäden bleiben unberücksichtigt, ebenso finanzielle Risiken und Risikoranglisten.
Die absoluten Werte gelten nach Einschätzung der Autoren der Methode als überhöht @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.
Die Ergebnisse werden daher vorrangig als relativer Vergleich interpretiert, die Absolutwerte aber zusätzlich angegeben.

Methodisch wird der Faktorsatz des Referenzprogramms @proskeASTRABericht für beide Datensätze übernommen.
Die getroffenen Annahmen tragen im Text ihre Kennung (A01, A02, …) und sind im Anhang zusammengestellt (@sec:annahmen).
Dabei gelten folgende Einschränkungen und Abweichungen:

- *Alterungsmodell:* Für die Altersabhängigkeit wird ausschliesslich das Alterungsmodell des Referenzprogramms verwendet (A17), ohne Vergleich mit weiteren Literaturmodellen.
- *Robustheit ($K_11$):* Der Faktor wird in beiden Datensätzen auf 1 gesetzt, da er bereits über die Normgeneration in $K_1$ abgebildet ist (A09).
- *Erdbeben ($K_13$):* Der Faktor wird für beide Länder auf 1 gesetzt (A10), da seine Bestimmung unterschiedliche nationale Gefährdungskarten erfordern würde und er nicht zu den Kernparametern zählt.
  Die Rechnung für die ASTRA-Brücken weicht damit bewusst vom ursprünglichen Ergebnis des Referenzprogramms ab, das $K_13$ einbezieht.
  Das Referenzergebnis für die Verifikation des eigenen Codes wird daher ohne $K_13$ gebildet (@sec:kuba-referenz).
- *Menschliche Fehler ($K_1$):* Weil das #gls("nbi") kein Normjahr enthält, werden die Schweizer Normgenerationen auf das Baujahr der amerikanischen Brücken angewendet (A21).
  Der Einfluss dieser wesentlichen Vereinfachung wird in der Sensitivitätsanalyse geprüft und in @sec:k1-diskussion diskutiert.
- *Stützbauwerke:* Aus der ASTRA-Datenbank werden nur Brücken berücksichtigt, nicht aber die dort ebenfalls geführten Stützbauwerke (A34).

Datenseitig stützt sich die Arbeit auf 4~336 Schweizer Nationalstrassenbrücken aus der Datenbank #gls("kuba") (Abfrage 2024) sowie auf den Gesamtdatensatz des #gls("nbi") 2024.
Auf Schweizer Seite ist damit nur das Nationalstrassennetz eines einzelnen Betreibers, des #gls("astra"), erfasst, ohne die Brücken der Kantons- und Gemeindestrassen.
Dazu gehören allerdings auch Brücken, die das #gls("astra") vor einigen Jahren von Kantonen und Gemeinden übernommen hat (D. Proske, persönliche Mitteilung, 07.12.2026).
Das #gls("nbi") umfasst dagegen den gesamten öffentlichen Strassenbrückenbestand aller Verwaltungsebenen.
Alle 50 Bundesstaaten, der District of Columbia sowie die Territorien Puerto Rico, Guam und die Virgin Islands werden vollständig berücksichtigt (A13).
Unterschiede im Ergebnis können daher auch auf diese ungleiche Abgrenzung zurückgehen und sind nicht allein als Länderunterschied zu deuten.
Der in der Themeneingabe vorgesehene Vergleich mit deutschen Strassenbrücken wird innerhalb dieser Projektarbeit ebenso wenig durchgeführt wie der Einbezug weiterer Länder (A14).
// TODO: Evtl. noch kürzen (Verweis auf Themeneingabe prüfen).
Durchlässe (`STRUCTURE_TYPE_043B` = 19; 147~782 Datensätze) werden im Basisfall ausgeschlossen, weil ASTRA keine entsprechende Bauwerkskategorie führt (A12), in der Sensitivitätsanalyse jedoch als Variante geprüft (@sec:sensitivitaet).
Räumliche Auswertungen über Koordinaten, Erdbebenvarianten sowie Teilauswertungen nach Eigentümerschaft, Klimazonen oder angeglichener Altersverteilung bleiben dem Ausblick vorbehalten (@sec:ausblick).

== Aufbau der Arbeit

Nach dieser Einleitung gliedert sich der Bericht in sieben weitere Kapitel und einen Anhang:

- *@sec:grundlagen[Kapitel] (Grundlagen)* grenzt Versagens- und Einsturzwahrscheinlichkeit ab, erklärt Korrekturfaktoren und Alterungsmodell und ordnet bisherige Ländervergleiche ein.
- *@sec:datengrundlagen[Kapitel] (Datengrundlagen)* beschreibt die Datenbank #gls("kuba") des #gls("astra") und das #gls("nbi") und stellt beide Brückenbestände deskriptiv gegenüber.
- *@sec:methodik[Kapitel] (Methodik)* dokumentiert Formel, Datenaufbereitung, NBI-Mapping, den Umgang mit fehlenden Angaben sowie den Aufbau der vektorisierten Python-Berechnung und deren Vergleich mit dem Referenzprogramm.
- *@sec:ergebnisse[Kapitel] (Ergebnisse)* zeigt den Basisfall, den Vergleich USA–Schweiz mit Unsicherheiten, die Faktorzerlegung sowie Auswertungen nach Baustoff und Verteilungsstruktur.
- *@sec:sensitivitaet[Kapitel] (Sensitivitätsanalyse)* prüft die Robustheit des Vergleichs anhand von Einzelvarianten und ungünstigen Annahmekombinationen.
- *@sec:diskussion[Kapitel] (Diskussion)* interpretiert die Unterschiede, plausibilisiert die US-Werte mit beobachteten Einstürzen nach Taricska @taricskaCivilEngineeringGraduate und diskutiert Grenzen und Harmonisierungsempfehlungen.
- *@sec:fazit[Kapitel] (Fazit und Ausblick)* beantwortet die Forschungsfragen und zeigt Ansätze für weiterführende Arbeiten auf.

Im *Anhang* (@sec:anhang[Kapitel]) folgen die Faktorenübersicht, die Zuordnungstabellen, das Annahmenverzeichnis, der Abschnitt «Code und Reproduktion» (@sec:code-reproduktion) mit Skripten, Laufzeit, Umgebung des Referenzprogramms und Tests sowie ergänzende Auswertungen.
