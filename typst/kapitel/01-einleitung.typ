#import "../vorlage/bfh.typ": gls

// KI-Entwurf (Antigravity, Gemini 4 Neon), vom Studenten zu überarbeiten und zu ergänzen.
// Quellen: ASTRA-Bericht 82025 (@proskeASTRABericht), Proske & Sarokhan (2026),
// Proske et al. (2020, 2022), Proske & Standtke (2025), FHWA Coding Guide (1995), Taricska (2014).

= Einleitung <sec:einleitung>

== Ausgangslage

Brücken sind ein zentraler Bestandteil der Verkehrsinfrastruktur und sichern die Leistungsfähigkeit moderner Volkswirtschaften @proskeRiskAssessmentAll2025.
Weltweit wurde der Bestand an Brücken mit einer Mindestspannweite von 2 m bereits 2018 auf fünf bis sechs Millionen Bauwerke geschätzt @proskeRiskAssessmentAll2025.
In Europa umfasst der Bestand rund 1.5 Millionen Brücken @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026[S. 151].
Der überwiegende Teil davon entstand während des Aufbaus des Eisenbahnnetzes und während des Wachstums des Individualverkehrs @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.
In stark wachsenden Volkswirtschaften wie China werden weiterhin rund 50 000 Strassenbrücken pro Jahr neu errichtet @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.
In den entwickelten Industriestaaten Europas und Nordamerikas hat sich der Schwerpunkt dagegen längst vom Neubau hin zur Erhaltung bestehender Bauwerke verlagert @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.

Die wirtschaftliche Bedeutung dieser Bauwerke zeigt sich exemplarisch am Schweizer Nationalstrassennetz.
Das rund 2 250 km lange Netz weist einen geschätzten Wiederbeschaffungswert von 95.3 Milliarden Franken auf, wovon 26.3 Milliarden Franken allein auf die Kunstbauten entfallen @proskeASTRABericht[S. 7].
Unter den knapp 16 000 Kunstbauten des Nationalstrassennetzes befinden sich rund 4 500 Brücken, Viadukte, Über- und Unterführungen @proskeASTRABericht[S. 7].
Das #gls("astra") investiert jährlich rund 220 Millionen Franken in deren Unterhalt, was 0.84 % des Wiederbeschaffungswerts entspricht @proskeASTRABericht[S. 7].
Bei begrenzten finanziellen und personellen Mitteln stellt sich für grosse Infrastrukturbetreiber deshalb laufend die Frage, nach welchen Kriterien Erhaltungsmassnahmen priorisiert werden sollen.

Bislang stützt sich die Erhaltungsplanung grosser Betreiber überwiegend auf regelmässige Inspektionen und die daraus abgeleiteten Zustandsklassen @proskeASTRABericht[S. 7].
Solche Zustandsbewertungen bilden den aktuellen baulichen Zustand ab, erfassen jedoch nur teilweise die tatsächliche Einsturzgefährdung und die Folgen eines möglichen Versagens @proskeRiskAssessmentAll2025.
Zur Ergänzung wurde deshalb das Konzept einer datenbankgestützten Berechnung der jährlichen Einsturzwahrscheinlichkeit entwickelt, das eine generische Ausgangsversagenswahrscheinlichkeit über Korrekturfaktoren aus Einsturzstatistiken und der Literatur bauwerksspezifisch anpasst @proskeKorrekturfaktorenEinsturzwahrscheinlichkeitBruecken2020 @proskeASTRABericht[S. 18, 42].
Die benötigten Bauwerksmerkmale – etwa Baustoff, Brückentyp, statisches System, Spannweite, Alter und überquertes Hindernis – liegen in der Regel bereits in den Bestandsdatenbanken vor.
Deshalb lässt sich das Verfahren ohne aufwendige Einzelberechnungen auf ganze Netze mit Tausenden oder Hunderttausenden Bauwerken anwenden @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.

In der Schweiz wurde dieser Ansatz bereits für die rund 6 000 Eisenbahnbrücken der SBB sowie für die Nationalstrassenbrücken des #gls("astra") umgesetzt @proskeRiskBasedMaintenance2022 @proskeRiskAssessmentAll2025.
Darüber hinaus zeigten Proske und Sarokhan @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026 am Beispiel zweier benachbarter Infrastrukturbetreiber mit insgesamt rund 35 000 Brücken, dass die berechnete Einsturzwahrscheinlichkeit auch als Leistungsparameter für den Vergleich verschiedener Betreiber und Länder dienen kann.
Solche Vergleiche machen Unterschiede in den Bauweisen, der Altersstruktur und den Erhaltungsstrategien sichtbar und können Hinweise auf besonders wirksame Vorgehensweisen liefern @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.
Gleichzeitig zeigte dieser erste Vergleich, dass unterschiedliche Datenbankstrukturen und Begriffsfestlegungen erhebliche Anpassungen und Annahmen erfordern, deren Einfluss systematisch über Sensitivitätsanalysen geprüft werden muss @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.

Vor diesem Hintergrund liegt es nahe, das Verfahren auf einen deutlich grösseren und strukturell anders geprägten Brückenbestand ausserhalb Europas zu übertragen.
Die USA bieten sich dafür aus mehreren Gründen an.
Der Zustand der amerikanischen Brücken gilt als kritisch: Nach Angaben der American Society of Civil Engineers (ASCE) waren 2012 rund 67 000 Brücken und damit etwa jede neunte als strukturell mangelhaft (_structurally deficient_) eingestuft @taricskaCivilEngineeringGraduate[S. 1].
Für die Jahre 2000 bis 2012 hat Taricska @taricskaCivilEngineeringGraduate 341 Voll- und Teileinstürze amerikanischer Brücken zusammengetragen, darunter den Einsturz der I-35-Brücke in Minnesota im Jahr 2007 @taricskaCivilEngineeringGraduate[S. 2, 15–16].
Mit diesen beobachteten Einstürzen lassen sich die berechneten Werte zumindest grob plausibilisieren.
Zudem ist die Datengrundlage sehr gut: Das #gls("nbi") der #gls("fhwa") erfasst die öffentlichen Strassenbrücken nach einheitlichen Codierungsrichtlinien und ist öffentlich zugänglich @federalhighwayadministrationRecordingCodingGuide1995.
Der hier verwendete Datensatz von 2024 umfasst 623 904 Brücken einschliesslich der Durchlässe (@tab:nbi-filter).
Der amerikanische Bestand ist damit rund zwei Grössenordnungen grösser als der Schweizer Nationalstrassenbestand in der Datenbank #gls("kuba").
Er unterscheidet sich zudem stark in der Zusammensetzung nach Baustoffen, Brückentypen, Tragsystemen und Erfassungsregeln.
Ein direkter Vergleich beider Bestände mit demselben Faktorsatz erlaubt es, die Unterschiede zwischen den amerikanischen und den Schweizer Strassenbrücken zu quantifizieren.
Gleichzeitig lässt sich prüfen, wie gut sich die KUBA-Methodik auf einen sehr grossen, heterogenen Datensatz übertragen lässt und wo ihre Grenzen liegen.

== Zielsetzung und Forschungsfragen

Ziel dieser Arbeit ist es, die jährliche Einsturzwahrscheinlichkeit der amerikanischen Strassenbrücken aus dem #gls("nbi") 2024 zu berechnen und mit jener der Schweizer Nationalstrassenbrücken des #gls("astra") zu vergleichen.
Beide Bestände werden dafür mit derselben Methodik und demselben Faktorsatz gerechnet.
Da das bestehende Programm #gls("kuba") für die interaktive Auswertung weniger tausend Bauwerke ausgelegt ist, soll der Rechenkern in Python vektorisiert neu aufgebaut und anhand eines mit #gls("kuba") erzeugten Referenzergebnisses verifiziert werden.
Zudem soll geprüft werden, wie robust der Vergleich gegenüber den getroffenen Annahmen ist und wie sich die berechneten Werte im Vergleich zu beobachteten Einstürzen einordnen.

Aus dieser Zielsetzung ergeben sich drei leitende Forschungsfragen:

+ *Übertragbarkeit und Datenharmonisierung:* Wie lassen sich die Felder und Codierungen des amerikanischen #gls("nbi") auf das Kategoriensystem und den Faktorsatz von #gls("kuba") abbilden?
  Welche fachlichen Annahmen sind dafür erforderlich?
+ *Ländervergleich und Ursachen:* Wie unterscheidet sich die berechnete Einsturzwahrscheinlichkeit amerikanischer und Schweizer Strassenbrücken im Basisfall?
  Welche Korrekturfaktoren und Bestandsmerkmale bestimmen diesen Unterschied massgeblich?
+ *Robustheit und Plausibilität:* Wie empfindlich reagieren die Vergleichsergebnisse in einer Sensitivitätsanalyse auf die getroffenen Zuordnungs- und Modellannahmen?
  Wie ordnen sich die berechneten Werte im Vergleich zu beobachteten amerikanischen Brückeneinstürzen ein?

== Abgrenzung

Untersucht wird ausschliesslich die rechnerische jährliche Einsturzwahrscheinlichkeit P#sub[c] als erste Komponente einer Risikobewertung.
Die Folgeseite eines Brückeneinsturzes – insbesondere Schadenskosten, Verkehrsdaten wie der durchschnittliche tägliche Verkehr, Umleitungslängen oder Personenschäden – ist nicht Gegenstand dieser Arbeit.
Entsprechend werden keine finanziellen Risiken und keine Risikoranglisten berechnet.
Die absoluten Werte der Einsturzwahrscheinlichkeit gelten nach Einschätzung der Autoren der Methode als überhöht @proskeVergleichEinsturzwahrscheinlichkeitBruecken2026.
Die Ergebnisse werden deshalb in erster Linie als relativer Vergleich zwischen den beiden Beständen interpretiert; die Absolutwerte werden zusätzlich angegeben.

Methodisch wird der Faktorsatz des Programms #gls("kuba") @proskeASTRABericht für beide Datensätze übernommen, mit den folgenden Einschränkungen und Abweichungen.
Die dafür getroffenen Annahmen werden im Text mit ihrer Kennung (A01, A02, …) bezeichnet und sind im Annahmenverzeichnis im Anhang (@sec:annahmen) zusammengestellt.
Für die Altersabhängigkeit wird ausschliesslich das in #gls("kuba") hinterlegte Alterungsmodell verwendet (A17); alternative Alterungsmodelle aus der Literatur werden nicht gegenübergestellt.
Der Robustheitsfaktor K#sub[11] wird in beiden Datensätzen auf 1 gesetzt, da er bereits über die Normgeneration in K#sub[1] abgebildet ist (A09).
Ebenso wird der Erdbebenfaktor K#sub[13] für beide Länder auf 1 gesetzt (A10).
Die seismische Gefährdung würde eine räumliche Verschneidung mit unterschiedlichen nationalen Gefährdungskarten erfordern und zählt nicht zu den Kernparametern des Bestandsvergleichs.
Damit weicht die Rechnung für die ASTRA-Brücken bewusst vom Originalergebnis von #gls("kuba") ab, das K#sub[13] berücksichtigt.
Das Referenzergebnis für die Verifikation des eigenen Codes wird deshalb ohne K#sub[13] gebildet (@sec:kuba-referenz).
Das #gls("nbi") enthält kein Normjahr.
Für den Faktor K#sub[1] werden deshalb die Klassengrenzen der Schweizer Normgenerationen mit dem Baujahr der amerikanischen Brücken verwendet (A21).
Diese Vereinfachung ist eine wesentliche Einschränkung des Vergleichs; ihr Einfluss wird in der Sensitivitätsanalyse geprüft und in @sec:k1-diskussion diskutiert.
Aus der ASTRA-Datenbank werden nur Brücken berücksichtigt; die dort ebenfalls geführten Stützbauwerke sind nicht Teil der Untersuchung (A34).

Datenseitig stützt sich die Analyse auf den Auszug der Schweizer Nationalstrassenbrücken aus #gls("kuba") (4 336 Brücken, Abfrage 2024) sowie auf den Gesamtdatensatz des #gls("nbi") 2024.
Der Vergleich bezieht sich auf Schweizer Seite somit ausschliesslich auf das Nationalstrassennetz des #gls("astra") und nicht auf Kantons- oder Gemeindestrassen.
Weitere Länder werden nicht einbezogen; insbesondere wird der in der Themeneingabe vorgesehene Vergleich mit deutschen Strassenbrücken nicht durchgeführt (A14).
// TODO: Evtl. noch kürzen (Verweis auf Themeneingabe prüfen).
Auf amerikanischer Seite umfasst das #gls("nbi") dagegen öffentliche Strassenbrücken aller Verwaltungsebenen in allen 50 Bundesstaaten, dem District of Columbia sowie den Territorien Puerto Rico, Guam und den Virgin Islands, die vollständig berücksichtigt werden (A13).
Die beiden Bestände sind damit nicht gleich abgegrenzt: Auf Schweizer Seite steht das Netz eines einzelnen Betreibers, auf amerikanischer Seite der gesamte öffentliche Strassenbrückenbestand eines Landes.
Unterschiede im Ergebnis können deshalb auch auf diese unterschiedliche Abgrenzung zurückgehen und sind nicht allein als Länderunterschied zu deuten.
Durchlässe (`STRUCTURE_TYPE_043B` = 19; 147 782 Datensätze) werden im Basisfall ausgeschlossen, weil der ASTRA-Datensatz keine entsprechende Bauwerkskategorie führt (A12).
Ihr Einfluss wird als Variante in der Sensitivitätsanalyse geprüft (@sec:sensitivitaet).
Nicht Bestandteil dieser Arbeit sind räumliche Auswertungen auf Basis von Koordinaten, Erdbebenvarianten sowie vertiefende Teilauswertungen nach Eigentümerschaft, Klimazonen oder angeglichener Altersverteilung.
Sie werden im Ausblick (@sec:ausblick) als mögliche Erweiterungen aufgeführt.

== Aufbau der Arbeit

Der Bericht gliedert sich in acht inhaltliche Kapitel und einen ergänzenden Anhang:

- *@sec:grundlagen[Kapitel] (Grundlagen)* grenzt die Begriffe Versagens- und Einsturzwahrscheinlichkeit ab, erklärt das Korrekturfaktoren- und Alterungskonzept und ordnet bisherige Ländervergleiche ein.
- *@sec:datengrundlagen[Kapitel] (Datengrundlagen)* beschreibt die Datenbanken ASTRA/#gls("kuba") und #gls("nbi") und stellt beide Brückenbestände deskriptiv gegenüber.
- *@sec:methodik[Kapitel] (Methodik)* dokumentiert Formel, Datenaufbereitung, NBI-Mapping, Umgang mit fehlenden Angaben sowie die vektorisierte Python-Umsetzung und ihre Verifikation an #gls("kuba").
- *@sec:ergebnisse[Kapitel] (Ergebnisse)* präsentiert den Basisfall, den Vergleich USA–Schweiz mit Unsicherheiten, die Zerlegung nach Faktoren sowie Auswertungen nach Baustoff und Verteilungsstruktur.
- *@sec:sensitivitaet[Kapitel] (Sensitivitätsanalyse)* prüft die Robustheit des Vergleichs anhand von Einzelvarianten und ungünstigen Annahmekombinationen.
- *@sec:diskussion[Kapitel] (Diskussion)* interpretiert die Unterschiede, plausibilisiert die US-Werte anhand beobachteter Einstürze nach Taricska @taricskaCivilEngineeringGraduate und diskutiert Grenzen sowie Harmonisierungsempfehlungen.
- *@sec:fazit[Kapitel] (Fazit und Ausblick)* beantwortet die Forschungsfragen und zeigt Ansätze für weiterführende Arbeiten auf.

Im *Anhang* (@sec:anhang[Kapitel]) folgen die vollständige Faktorenübersicht, die Zuordnungstabellen, das Annahmenverzeichnis, Hinweise zur Code-Reproduktion sowie ergänzende Auswertungen.
