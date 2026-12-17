# Datenbanken und Datensätze zu Brückenversagen in den USA

Stand der Recherche: 16.12.2026. Fokus: Welche Ereignisdaten taugen für eine Kalibrierung der K-Faktoren (z. B. Poisson-Regression mit Brückenjahren aus dem NBI als Exposition), und lassen sie sich mit NBI-Strukturnummern verknüpfen?

## NYSDOT-Datenbank (Bridge Safety Assurance Unit): Geschichte, Inhalt, Verfügbarkeit, Status

### Takeaway
Die NYSDOT-Datenbank ist die Primärquelle fast aller US-Versagensstudien (Wardhana & Hadipriono 2003, Lee et al. 2013, Taricska 2014, Cook 2014/2015, Wirkijowski & Moon 2020). Sie beruht auf freiwilligen Fragebogen-Antworten der Staaten, ist unvollständig, enthält **keine NBI-Strukturnummern** und ist nicht öffentlich herunterladbar; Zugang nur über persönliche Anfrage bei NYSDOT.

### Cited Findings
- Entstanden nach dem Kolkeinsturz der Schoharie-Creek-Brücke (I-90 Thruway) 1987; NYSDOT gründete die Bridge Safety Assurance Unit, die 1990 mit der Sammlung von Versagensfällen in den ganzen USA begann. — [Wardhana & Hadipriono 2003 (lokal: Analysis-of-Recent-Bridge-Failures-in-the-United-States.pdf)](https://doi.org/10.1061/(ASCE)0887-3828(2003)17:3(144)); [Wirkijowski & Moon 2020](https://par.nsf.gov/servlets/purl/10273129)
- Erhebung per Fragebogen an alle Staats-DOTs in rund 4-Jahres-Intervallen; erfasst werden sechs Angaben pro Einsturz: (1) Identifikation (Ort, getragene Strasse und überquertes Hindernis), (2) Baujahr, (3) Versagensjahr, (4) Material und Brückentyp, (5) Versagensursache, (6) Einsturzart (total/partiell). — [Wirkijowski & Moon 2020](https://par.nsf.gov/servlets/purl/10273129)
- Definitionen NYSDOT (persönliche Mitteilung 2018, zitiert): Totaleinsturz = alle Haupttragglieder eines oder mehrerer Felder stark verformt, keine Fahrspur befahrbar; partieller Einsturz = alle oder einige Haupttragglieder so verformt, dass Personen auf oder unter dem Bauwerk gefährdet sind. — [Wirkijowski & Moon 2020](https://par.nsf.gov/servlets/purl/10273129)
- Grösse: Lee et al. (2013) beziffern die NYSDOT-Datenbank auf „rund 1800" Versagensfälle; erste Umfrage 1992, letzte (Stand 2013) im Juni 2008, damals hatten nur 18 Staaten geantwortet; zusätzlich werden Fälle aus Internet und Zeitungen nachgetragen. — [Lee et al. 2013, MCEER-13-0008, S. 7](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)
- Datenqualität: freiwillige Meldung, nicht vollständig (viele Staaten melden nicht), Qualität/Vollständigkeit nicht durchsetzbar; einige DOTs meldeten „keine Änderungen", obwohl anderswo dokumentierte Einstürze stattgefunden hatten; die Datenbank soll ausdrücklich **nicht** für Vergleiche von Versagensraten zwischen Staaten verwendet werden. — [Wirkijowski & Moon 2020](https://par.nsf.gov/servlets/purl/10273129) (unter Berufung auf Cook et al. 2015)
- NYSDOT gilt (Stand 2003 bzw. 2020) als einzige Stelle, auch auf Bundesebene, die aktiv eine nationale Versagensdatenbank führt. — [Wardhana & Hadipriono 2003](https://doi.org/10.1061/(ASCE)0887-3828(2003)17:3(144)); [Wirkijowski & Moon 2020](https://par.nsf.gov/servlets/purl/10273129)
- Taricska (2014) erhielt die Daten direkt von NYSDOT (Danksagung „for their help in locating bridge failure data"). — [Taricska 2014, OhioLINK ETD](https://rave.ohiolink.edu/etdc/view?acc_num=osu1397600086)

### Inferences
- Zugang für eine Bachelorarbeit realistisch nur per E-Mail-Anfrage an NYSDOT (Structures Division / Bridge Safety Assurance); kein öffentlicher Download gefunden.
- Ohne Strukturnummer ist die Verknüpfung mit dem NBI Handarbeit (siehe Abschnitt NBI-Verknüpfung); für eine Kalibrierung der K-Faktoren ist das der grösste Aufwandstreiber.
- Wegen der staatsweise sehr ungleichen Meldequote ist eine landesweite Rate nur mit Hochrechnung (wie Cook) oder mit Beschränkung auf gut meldende Staaten (wie Wirkijowski & Moon) vertretbar.

### Gaps
- Aktueller Stand (2020–2026): ob NYSDOT die Umfragen weiterführt und wie viele Fälle die Datenbank heute enthält, wurde nicht gefunden.
- Keine offizielle NYSDOT-Webseite zur Datenbank gefunden; Kontaktstelle unbestätigt.

## MCEER / University at Buffalo: Lee et al. (2013) „A Study of U.S. Bridge Failures (1980–2012)"

### Takeaway
Korrekte Autoren: **G. C. Lee, S. B. Mohan, C. Huang, B. N. Fard** (nicht „Fang, Tavarez, Ghosn"), MCEER-13-0008, 15.06.2013, FHWA-finanziert. 1254 Versagensfälle weltweit, davon 1062 „Nordamerika", die im Bericht als „U.S." analysiert werden. Eine Tabellen-Datei (56 Felder) war früher als ZIP bei MCEER verlinkt; der Link ist tot.

### Cited Findings
- Bericht MCEER-13-0008, Universität Buffalo, finanziert durch FHWA-Vertrag DTFH61-08-C-00012 (Projekt Multi-Hazard-LRFD). — [Lee et al. 2013](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf); [MCEER-Katalog](https://www.buffalo.edu/mceer/catalog.host.html/content/shared/www/mceer/publications/MCEER-13-0008.detail.html)
- Quellen: AASHTO-Berichte, MCEER-Berichte, Fachzeitschriften (u. a. J. Perform. Constr. Facil.), **NYSDOT-Datenbank**, ACI-Artikel, Bücher (Åkesson; Scheer), Zeitungen und Webseiten; zusätzlich Erdbebenfälle sowie Hurrikan Katrina 2005 und das Hochwasser 1995 in Virginia separat ergänzt. — [Lee et al. 2013, Kap. 2.1](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)
- Umfang: 1254 Fälle 1980–2012; 85 % (1062) Nordamerika, 7 % Ostasien, 8 % übrige. Ab da werden nur die 1062 nordamerikanischen Fälle als „U.S. bridges" ausgewertet. — [Lee et al. 2013, Tab. 2-1, S. 9–10](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)
- Versagensdefinition umfasst Totaleinsturz, partiellen Einsturz **und Distress** (Gesamtdatensatz: 455 total, 368 partiell, 17 Distress, 414 unbekannt). — [Lee et al. 2013, Tab. 2-1](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)
- Lücken: Baujahr/Alter nur bei 714 von 1062 Fällen, Material bei 949, Tragwerkstyp bei 907, Versagensart bei 633. — [Lee et al. 2013, Kap. 2](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)
- Ursachen (1980–2012): Hochwasser und Kolk 47 %, Anprall 15 %, Überlast 13 %, Umwelteinwirkung/Degradation 7 %; Fälle je Jahrzehnt: 379 (1980–89), 419 (1990–99), 257 (2000–12). — [Lee et al. 2013, Kap. 3](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)
- Vergleich mit NBI nur aggregiert: Materialanteile der Versagensfälle (65 % Stahl, 22 % Beton, 12 % Holz) gegenüber NBI-Bestand (607 375 Brücken). Keine Verknüpfung auf Einzelbrückenebene. — [Lee et al. 2013, Tab. 2-5](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)
- Anhang A beschreibt eine Tabelle mit 56 Feldern (u. a. „Bridge number", Name, Quelle, Land/Staat, Tragwerkstyp, Material, Spannweiten, Baujahr, Versagensjahr, Alter, Bemessungsnorm, Ursache, Versagensart, Bauteil-Versagensdetails). Download-Link: mceer.buffalo.edu/publications/reports/13-0008/default.asp; die archivierte Seite (Wayback, 2018) verlinkt eine Datei `Bridge_Failures2013_0704.zip`. — [Lee et al. 2013, S. 97–100](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf); [Wayback-Snapshot](http://web.archive.org/web/20181211180108/http://mceer.buffalo.edu:80/publications/reports/13-0008/default.asp)
- Die Autoren halten die Daten selbst für ungenügend für Lastmodelle/Zuverlässigkeitskalibrierung, weil quantitative Angaben zu Einwirkung, Bemessung und Schaden fehlen. — [Lee et al. 2013, Abstract](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)
- Verwandte frühere Arbeit: Sharma (2010) / Sharma & Mohan (TRB 2011) „Status of Bridge Failures in the United States (1800–2009)", 1814 Fälle aus NYSDOT- und Cambridge-Datenbank. — [Lee et al. 2013, S. 7](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)

### Inferences
- „Bridge number" im Anhang ist vermutlich eine laufende Nummer, keine NBI-Strukturnummer (nicht verifiziert, weil die ZIP-Datei nicht abrufbar war).
- Die Gleichsetzung „Nordamerika = U.S." ist eine Unschärfe des Berichts (Kanada möglicherweise enthalten).
- Für eine Kalibrierung ist der Datensatz wegen Distress-Fällen und fehlender Felder nur mit Filterung brauchbar.

### Gaps
- Die ZIP-Datei konnte nicht geprüft werden (MCEER-Seite nicht mehr online; Internet Archive am 16.12.2026 „temporarily offline"). Später erneut versuchen: `http://web.archive.org/web/2018*/mceer.buffalo.edu/publications/reports/13-0008/*`. ZIP nicht entpacken ohne Prüfung.
- Ob es die MCEER „Database of Damaged Bridges (DDB)" öffentlich gibt, wurde nicht gefunden.

## Taricska (2014), Ohio State University

### Takeaway
Michael Robert **Taricska**, „An Analysis of Recent Bridge Failures in the United States (2000–2012)", MSc-Thesis Civil Engineering, The Ohio State University, 2014 (Betreuer Dr. Fabian Tan; Ko-Referenten Halil Sezen, Frank Croft). 341 Versagensfälle 2000–2012, Hauptquelle NYSDOT, ergänzt aus Fachpresse/News/NTSB/FHWA. Keine Verknüpfung mit NBI-Einzeldatensätzen. PDF frei (OhioLINK ETD), abgelegt.

### Cited Findings
- Setzt die Reihe 1977–81, 1981–89, 1989–2000 (Hadipriono-Gruppe, Ohio State; letzte: Wardhana & Hadipriono 2003) für 2000–2012 fort; Auswertung zusätzlich mit Fuzzy-Logik-Modell (C#-Programm). — [Taricska 2014](https://rave.ohiolink.edu/etdc/view?acc_num=osu1397600086)
- Datengrundlage: primär NYSDOT-Datenbank; wo Lücken, ergänzt aus ASCE Civil Engineering, J. Bridge Eng., FHWA- und NTSB-Publikationen, Engineering News-Record und weiteren Quellen. — [Taricska 2014, Kap. 3.1](https://rave.ohiolink.edu/etdc/view?acc_num=osu1397600086)
- Felder je Fall: Ort (getragene Strasse), überquertes Hindernis, Bundesstaat, Brückentyp, Material, Baujahr, Versagensjahr, Versagensart, Ursache. — [Taricska 2014, Kap. 3.1](https://rave.ohiolink.edu/etdc/view?acc_num=osu1397600086)
- 341 Fälle 2000–2012 (rund 0,09 % des Bestands bzw. „1 von 1100 Brücken" laut Autor); Versagen umfasst Totaleinsturz, partiellen Einsturz und Distress. NY und Missouri mit den meisten Fällen. — [Taricska 2014](https://rave.ohiolink.edu/etdc/view?acc_num=osu1397600086)
- Bestand als Nenner: rund 310 000 Brücken aus einer NBI-Websuche (nationalbridges.com) mit Staat, Baujahr, Alter, Material und Typ — also nur aggregierter Vergleich. — [Taricska 2014, Kap. 3.1](https://rave.ohiolink.edu/etdc/view?acc_num=osu1397600086)
- Hauptbefund: Kolk und Alter als verwundbarste Faktoren. Proske (2023) bestätigt diese Aussage mit einer KI/ML-Auswertung nicht. — [Taricska 2014](https://rave.ohiolink.edu/etdc/view?acc_num=osu1397600086); [Proske 2023, Beton- und Stahlbetonbau](https://onlinelibrary.wiley.com/doi/10.1002/best.202200098)

### Inferences
- Die Nennerzahl von 310 000 Brücken weicht stark vom damaligen NBI-Bestand (rund 600 000) ab; die Raten in der Thesis sind daher mit Vorsicht zu verwenden.
- Ob die 341 Fälle als Tabelle im Anhang stehen, ist unklar: Anhang A enthält laut Inhaltsverzeichnis nur „Figures created by author".

### Gaps
- Eine Einzelfallliste der 341 Fälle wurde in der Thesis nicht gefunden (nur Inhaltsverzeichnis und Text geprüft).

## Bundesquellen: FHWA, NBI-Codes, NTSB, OSHA

### Takeaway
Weder FHWA noch NBI führen eine Einsturzstatistik. Das NBI hat keinen „Einsturz"-Code; Item 41 = „K" (gesperrt für allen Verkehr) und das Verschwinden einer Strukturnummer zwischen zwei Jahrgängen sind nur unscharfe Hilfsgrössen. NTSB untersucht nur einzelne grosse Ereignisse.

### Cited Findings
- NBI Item 41 „Structure Open, Posted, or Closed to Traffic": Codes A, B, D, E, G, **K = Bridge closed to all traffic**, P, R. Kein Code für eingestürzt; K umfasst auch Sperrungen bei Umbau. — [FHWA Recording and Coding Guide (1995, lokal `data/raw/NBI Coding Guide.pdf`, S. 22–23)](https://www.fhwa.dot.gov/bridge/bripub.htm)
- Michigan DOT verlangt K auch für Brücken, die während eines Umbaus ganz gesperrt sind (Item 103 dann „T"). — [MDOT Bridge Advisory 2009-05](https://www.michigan.gov/documents/mdot/MDOT_BA-2009-05_291375_7.pdf)
- SNBI (Pilot-Feldhandbuch Wisconsin 2023): Zustandsnote 1 „Imminent Failure" (wegen Bauteilzustand gesperrt), 0 „Failed" (gesperrt und nicht mehr instand zu setzen). Das ist eine Zustandsnote, kein Einsturzereignis. — [WisDOT SNBI Pilot Field Guide 2023](https://wisconsindot.gov:443/dtsdManuals/strct/inspection/2023%20Pilot%20Field%20Guide%20Update.pdf)
- Die alte NBI-Zustandsskala (Items 58–60) hat ebenfalls 1 „Imminent failure condition" (Brücke gesperrt, Instandsetzung evtl. noch möglich) und 0 „Failed condition"; diese Noten beschreiben einen Zustand, kein Ereignis. — [FHWA Coding Guide, S. 38 der lokalen PDF](https://www.fhwa.dot.gov/bridge/bripub.htm)
- NBI-Jahrgänge sind seit 1992 öffentlich; Wirkijowski & Moon suchten für jeden Versagensfall den letzten NBI-Datensatz vor dem Versagensjahr. — [Wirkijowski & Moon 2020](https://par.nsf.gov/servlets/purl/10273129)
- NTSB-Untersuchungsberichte zu Einzelfällen (z. B. I-35W 2007, Skagit River 2013, FIU 2018, Fern Hollow 2022, Key Bridge 2024) wurden von einer parallelen Recherche abgelegt (`NTSB_*.pdf` im Download-Ordner). Lee et al. nutzen NTSB nur fallweise (z. B. I-35W). — [Lee et al. 2013](https://www.eng.buffalo.edu/mceer-reports/13/13-0008.pdf)

### Inferences
- Eine NBI-basierte Hilfsgrösse („Brücke verschwindet aus dem NBI ohne geplanten Ersatz" oder „Wechsel auf K plus Zustandsnote ≤ 1") ist methodisch machbar, liefert aber vor allem Ersatz- oder Abbruchfälle; als Ereignisdefinition nur mit manueller Prüfung (News, DOT) belastbar. Das wäre eine eigene methodische Leistung für eine Bachelorarbeit.
- Eine Neuheit für eine Thesis wäre, Ereignisdaten (NYSDOT/Lee/Taricska) gegen Strukturnummern-Verläufe im NBI 1992–2025 abzugleichen.

### Gaps
- NTSB CAROL (Abfrage aller Highway-Untersuchungen) und OSHA (Unfälle beim Bau oder Abbruch) nicht geprüft; sie decken voraussichtlich nur wenige, vor allem tödliche Ereignisse ab.
- Keine FHWA-Statistik zu Einstürzen gefunden; ob FHWA-Divisionen intern „bridge failure reports" sammeln, ist offen.

## Neuere Datensätze (2015–2026) und Verknüpfung mit dem NBI

### Takeaway
Zum NBI verknüpft wurden bisher nur Teilmengen, meist hydraulische Versagen: Wirkijowski & Moon (2020) mit 125 von Hand zugeordneten Fällen aus 3 Staaten, Flint et al. (2017) mit 35 Fällen an Pegelstandorten und Cook (2014/2015) bzw. Montalvo, Cook & Keeney (2020), die NBI-Merkmale vor dem Einsturz auswerten. Neu: ein weltweiter offener Datensatz auf Zenodo (Condor, …, Lantsoght 2026, CC BY 4.0) ohne NBI-Nummern.

### Cited Findings
- **Cook (2014)**, Dissertation Utah State University („Bridge Failure Rates, Consequences, and Predictive Trends"; Betreuer Barr/Halling): nutzt die Einsturzdaten des Staates New York über 25 Jahre und schätzt daraus rund 128 Einstürze pro Jahr in den USA (Bandbreite 87–222). Todesopfer bei rund 4 % der Einstürze; eingestürzte Brücken waren gehäuft „structurally deficient", hatten eine Tragfähigkeit unter der gesetzlichen Last oder eine geringe lichte Höhe; Alter nur bei bestimmten Ursachen relevant. — [Cook 2014, USU Digital Commons](https://digitalcommons.usu.edu/etd/2163)
- **Cook, Barr & Halling (2015)**, „Bridge failure rate", J. Perform. Constr. Facil. 29(3), 04014080: Jahresversagen mit geometrischer Verteilung (konstante Rate) modelliert; Änderungen an Normen und Unterhaltsvorschriften ohne signifikanten Einfluss auf die Rate. Hydraulisch bedingte Einstürze nicht altersabhängig, Jahresrate 1,52 × 10⁻⁴ (zitiert bei Wirkijowski & Moon). — [ASCE Library](https://ascelibrary.com/doi/10.1061/%28ASCE%29CF.1943-5509.0000571); [Wirkijowski & Moon 2020](https://par.nsf.gov/servlets/purl/10273129)
- **Montalvo, Cook & Keeney (2020)**, „Retrospective Analysis of Hydraulic Bridge Collapse", J. Perform. Constr. Facil. 34(1): 239 hydraulische Einstürze (55 % aller Einstürze im Datensatz), Jahresrate etwa 1/8500; „structurally deficient" bei 44 % der Einstürze gegenüber 15 % in der Kontrollgruppe (NBI). — [ASCE Library](https://ascelibrary.com/doi/10.1061/%28ASCE%29CF.1943-5509.0001378); [Structurae](https://structurae.net/en/literature/journal-article/retrospective-analysis-of-hydraulic-bridge-collapse)
- **Wirkijowski & Moon (2020)**, J. Perform. Constr. Facil., Artikel 04020109 (online 29.08.2020): NYSDOT 1992–2018 nach Stichworten gefiltert („hydraulic", „flood", „scour", „ice", „storm", „hurricane", „erosion") ergibt 439 hydraulische Fälle in 30 Staaten. Zuordnung zum NBI-Jahrgang 1992 **von Hand**, weil Strukturnummern fehlen, über die Merkmale getragene Strasse, überquertes Hindernis, Baujahr und Brückentyp. 35 Fälle waren kürzer als 6,1 m (nicht im NBI). Ergebnis: 125 sicher zugeordnete von 217 Fällen in 3 Staaten (63/32/30); 80 % mit NBI-Datensatz im Jahr vor dem Versagen. Die Autoren betonen, dass Strukturnummern in den Meldungen die Arbeit stark vereinfacht hätten. — [Wirkijowski & Moon 2020](https://par.nsf.gov/servlets/purl/10273129)
- **Flint et al. (2017)**, J. Infrastruct. Syst. 23(3): 35 hydraulische Einstürze mit Pegel an oder nahe der Brücke; Daten, Skripte und Abbildungen offen im Stanford Digital Repository (ODC-ODbL v1.0). — [Stanford PURL](https://purl.stanford.edu/xq579rb2654); [ASCE](https://ascelibrary.com/doi/10.1061/%28ASCE%29IS.1943-555X.0000354)
- **Condor, Cervantes, Valdivieso & Lantsoght (2026)**, „Worldwide Bridge Collapse Dataset", Zenodo, v1 vom 12.10.2026, CC BY 4.0: 1537 Ereignisse (bekannte Daten 1091–2025), Felder Name, Tragwerkstyp, Material, Ursache, Schwere, Betriebszustand, Land, Koordinaten; XLSX 127,9 kB. Anzahl US-Fälle und Quellen nicht angegeben; keine NBI-Nummern. — [Zenodo 10.5281/zenodo.23322370](https://zenodo.org/records/23322370)
- Historische Vorläufer: Harik et al. (1990), Medienauswertung 1951–1988; Wardhana & Hadipriono (2003), 503 Fälle 1989–2000 (53 % Hochwasser und Kolk). — [Wirkijowski & Moon 2020](https://par.nsf.gov/servlets/purl/10273129); [Wardhana & Hadipriono 2003](https://doi.org/10.1061/(ASCE)0887-3828(2003)17:3(144))
- Proske (Betreuer) hat Einsturzhäufigkeiten bereits in einer Metaanalyse mit Versagenswahrscheinlichkeiten verglichen (Springer 2018; ICE Bridge Eng. 2019; Bautechnik 2017) und die IABSE-Einsturzdatenbank mit KI/ML ausgewertet (2023). — [Springer 2018](https://link.springer.com/978-3-030-08864-4); [Bautechnik 2017](https://onlinelibrary.wiley.com/doi/abs/10.1002/bate.201700007); [Beton- und Stahlbetonbau 2023](https://onlinelibrary.wiley.com/doi/10.1002/best.202200098)

### Inferences
- Für die Thesis-Idee (Kalibrierung der K-Faktoren über eine Poisson-Regression mit NBI-Brückenjahren) eignet sich am ehesten das Vorgehen von Wirkijowski & Moon: NYSDOT-Fälle beschaffen, auf gut meldende Staaten beschränken, von Hand oder halbautomatisch (Fuzzy-Matching der Strassen- und Hindernisnamen plus Baujahr) dem NBI zuordnen und den letzten NBI-Datensatz vor dem Versagen als Kovariaten verwenden. Ohne Beschränkung auf gut meldende Staaten verfälscht die Untererfassung die Raten.
- Cooks Hochrechnung (128 pro Jahr bei rund 600 000 Brücken, also etwa 2 × 10⁻⁴ pro Jahr) eignet sich als Kontrollwert für die Grössenordnung der absoluten P_c.
- Weil Lee et al., Taricska und Wardhana grösstenteils auf denselben NYSDOT-Daten beruhen, sind sie keine unabhängigen Stichproben; Zählungen dürfen nicht addiert werden.

### Gaps
- Kein öffentlicher US-Datensatz gefunden, der Einstürze mit NBI-Strukturnummern enthält; Kaggle, GitHub und Mendeley lieferten nur NBI-Zustandsmodelle, keine Einsturzlisten.
- Datengrundlage von Montalvo et al. (vermutlich Cooks Sammlung, rund 430 Einstürze) nicht im Volltext geprüft (ASCE, kostenpflichtig).
- Ob die Stanford-Daten von Flint et al. NBI-Strukturnummern enthalten, ist ungeprüft (Dateiliste nicht abrufbar).
- Texas- oder Tennessee-DOT-Studien zu Einstürzen und eine Zhang-et-al.-Arbeit wurden nicht gefunden bzw. nicht geprüft.
