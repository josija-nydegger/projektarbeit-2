# To-do: Einsturzwahrscheinlichkeit NBI vs. ASTRA

> Fokus: **nur Einsturzwahrscheinlichkeit P_c**, kein finanzielles Risiko (keine Schadenskosten, keine Verkehrsdaten).
>
> **Termine:** Abgabe Freitag, 11.12.2026 · Abgabe Präsentation Montag, 14.12.2026 · Präsentation Mittwoch, 16.12.2026 · Arbeitsversion an Betreuer am Sonntag, 6.12.2026 abends · Besprechung mit Betreuer Dienstag, 8.12.2026

## Besprechung mit Betreuer, Dienstag 08.12.2026

> Seitenangaben: Seite im aktuellen Bericht (Seitenzahl in der Fusszeile, Stand 08.12.2026), nicht im Feedback-PDF.

### Offene Fragen

- [x] Quelle für die Einsturzhäufigkeit der Schweiz («im Mittel 1 Einsturz pro Jahr bei 50 000 Brücken») und Angaben zu Proske & Gasparini (2027) erhalten → Kap. 7.2, S. 47 (zurzeit persönliche Mitteilung, TODO im Text)
    - Ich habe hier eine Neue Quelle zum zitieren: Proske/Gasparini: Entwicklung der Brückeneinsturzhäufigkeit in der Schweiz. Ist in Zotero (proskeEntwicklungBrueckeneinsturzhaeufigkeitSchweiz)
    - hier auch erwähnen, dass es allerdings hauptsächlich Einstürze im ländlichen Raum und selten bei Autobahnen waren
- [x] Quelle für die Konservativität der Schnittgrössen (bis Faktor 2) und für die nicht berücksichtigten Faktoren (Gebrauchstauglichkeit, Korrelation der Grenzzustände) → Kap. 7.3.3, S. 49 (zurzeit persönliche Mitteilung, TODO im Text); dabei klären, warum eine Korrelation der Grenzzustände P_c verringert, obwohl der ASTRA-Bericht (S. 76) für K_2 früher 1.25 nennt
    - hier braucht es keine zusätzliche Quelle. "Persönliche Mitteilung" passt so
- [x] Vorgabe zum Abstract: zusätzlich ein englisches Abstract nötig? Längenvorgabe? → Abstract, S. 2 (`00-abstract.typ`)
    - nein, Abstract passt so
- [x] Empfehlungen an das ASTRA gemeinsam gewichten: welche sind realistisch? → Kap. 7.4, S. 53
    - nicht gemacht -> einfach so lassen
- [x] Warum nennen Proske & Standtke (2025) 4 551 Brücken in der ASTRA-Datenbank, der verwendete Auszug aber 4 336 (anderer Abfragezeitpunkt, andere Bauwerkstypen)? → Kap. 2.5, S. 14
    - müsste man beim ASTRA nachfragen aber das lassen wir
- [x] Bei 705 ASTRA-Brücken liegt das Baujahr vor dem Normjahr: nach einer späteren Norm nachgerechnet oder verstärkt? → Kap. 7.3.7, S. 52 (TODO im Text)
    - konnte nicht gekärt werden. Passt so für diesen Umfang der Arbeit
- [x] Rangliste für den Ländervergleich nötig oder weglassen? In den erledigten Fragen als beantwortet markiert, aber keine Antwort in `meetings/` oder `mails/` gefunden; im Bericht noch TODO → Kap. 6, S. 44, und Anhang, S. 75–76
    - Rangliste unbedingt so lassen. Betreuer findet sie gut. Einen Unterschied gibt es zu Proske/Sarokhan: dort wurden die Faktoren zufällig variert und so die Ranglisten-Grafik erstellt. In unserer Abbildung 13 wurden ja die einzelnen Varianten kombiniert. Deshalb gibt es wohl diese diagonalen Bänder
- [x] Optional: Erklärung, warum die Schweizer Platten und Rahmen höhere Mediane haben als im NBI? → Kap. 5, S. 35 (TODO im Text)
    - konnte nicht aus dem Stand beurteilt werden. Bei Platten könnte evtl. eine Rolle spielen, dass ASTRA mehr Anteil bei Brücken in >10^-3 hat gegenüber dem allgemeinen Anteil.
- [x] H1/H2: "Nach Auskunft des Betreuers ist diese Gewichtung von Zustand und Alter so gewollt (D. Proske, persönliche Mitteilung, 05.12.2026)." S. 46
    - Das Verhältnis von Alter zu Zustand soll in diesem Stil begründet werden: "Im vorliegenden Fall handelt es sich um eine vereinfachende Festlegung, weil die Interaktion zwischen Gebrauchstauglichkeit, Tragsicherheit, Versagen, Einsturz, Zustandsklassen sehr komplex ist und den Rahmen dieser Arbeit übersteigt." Im Zustand stecken viel mehr Faktoren als im Alter

### Nach der Besprechung

- [x] Rückmeldungen zur Arbeitsversion notieren und in `meetings/2026-12-08-besprechung.md` festhalten
- [x] Antworten im Bericht umgesetzt: Proske & Gasparini in Kap. 7.1 und 7.2 zitiert (Seitenzahlen der Fahnenkorrektur, nach Erscheinen prüfen), TODOs zu Schnittgrössen, 705 Brücken, Platten/Rahmen, Rangliste, Abstract und Empfehlungen aufgelöst, H1/H2-Begründung in Kap. 7.1, Unterschied der Rangliste zu Proske & Sarokhan im Anhang, Hauptkomponentenanalyse im Ausblick

### Erledigte Fragen

- [x] Übernahme von Kantons-/Gemeindebrücken durch das ASTRA: Zeitpunkt und Quelle (nicht mehr nötig: als persönliche Mitteilung zitiert)
- [x] Wie KUBA im Bericht bezeichnen, wenn der Berechnungscode gemeint ist (z. B. «Berechnungsmodul des Betreuers», «KUBA-Auswertung»)? → Student entschied: «Referenzprogramm»
- [x] Kapitel 1.2: Abschnitt 2. Sollte ich es anders formulieren? Fast überall "Basisfall" verwendet bisher → «Basisfall» bleibt, einmal «Referenzfall» als Synonym
- [x] Falls nicht schon per Mail beantwortet: Rangliste im Anhang behalten oder weglassen?; A43 (NBI-Bauwerke unter der Mindestlänge im Datensatz belassen)

## Feedback Betreuer zur Arbeitsversion (07.12.2026)

> PDF mit Kommentaren: `reference/betreuer/2026-12-07_Feedback_Arbeitsversion_Proske.pdf` (47 Markierungen, «S.» = PDF-Seite).
> Branch: `feedback-arbeitsversion`.

### Durchgehend

- [x] KUBA überall als **Datenbank des ASTRA** bezeichnen, nicht als Programm/Berechnung der Einsturzwahrscheinlichkeit (S. 1, 6); z. B. «unter Verwendung der Datenbank KUBA»; Link https://www.astra.admin.ch/de/kuba-kunstbauten-und-tunnel. Betrifft auch «Programmcode von KUBA», «KUBA-Referenzergebnis», «wie in KUBA» in allen Kapiteln → Code heisst jetzt «Referenzprogramm» (Glossar, Kap. 0–8, Anhang, Abbildungen)
- [x] Begriff «Basisfall» beibehalten, evtl. einmal «Referenzfall» als Synonym nennen (S. 6) → in Kap. 1.2 definiert, mit «(auch Referenzfall)»

### Abstract (`00-abstract.typ`, S. 1)

- [x] «im Programm KUBA umgesetzt» → «unter Verwendung der Datenbank KUBA»
- [x] «das NBI 2024» → «die amerikanische Brückendatenbank NBI»
- [x] Satz «…zugeordnet; wo das nicht eindeutig möglich ist…» teilen: neuer Satz «In Fällen, in denen das nicht …»
- [x] «Rechenkern dieselben Ergebnisse wie KUBA» umformulieren (KUBA ist Datenbank, nicht Berechnungssoftware)
- [x] «Werte ab 10⁻³ pro Jahr» → «Einsturzwahrscheinlichkeiten ab 10⁻³ pro Jahr»
- [x] «aus der Bestandszusammensetzung» → «aus der Zusammensetzung des Brückenbestandes»
- [x] Übergangssatz vor «Dass im NBI ein höherer Anteil …»: «Neben der Untersuchung eines Referenzfalles wurden auch verschiedene Varianten im Rahmen einer Sensitivitätsanalyse berechnet.»
- [x] «ist damit nicht geprüft» → «wurde damit allerdings nicht geprüft»
- [x] Letzte Sätze («… nur relativ interpretiert werden. Die Arbeit zeigt, dass sich das Verfahren … übertragen lässt …») für Betreuer unverständlich → neu formulieren

### Kap. 1 Einleitung (`01-einleitung.typ`, S. 5–7)

- [x] «Inspektionen und Zustandsklassen» → «… und daraus abgeleiteten Zustandsklassen»
- [x] «Einzelberechnungen auf ganze Netze … anwenden» unklar → z. B. «ohne aufwendige Berechnungen»
- [x] Zitat «[6, S. 2, 15–16]»: Betreuer versteht die Seitenangabe nicht → Seitenangabe klarer schreiben (z. B. «S. 2 und 15–16») oder im Zitierstil erklären
- [x] «Da KUBA für die interaktive Auswertung weniger tausend Bauwerke ausgelegt ist …» umformulieren (KUBA = Datenbank)
- [x] Forschungsfrage 2 (Ländervergleich) ist eigentlich das **Hauptziel** → Gewichtung/Reihenfolge der Fragen anpassen → Hauptfrage mit drei Teilfragen; Kap. 8 beantwortet die Hauptfrage am Schluss der Zusammenfassung
- [x] Absatz «Methodisch wird der Faktorsatz … übernommen, mit folgenden Einschränkungen …» als Aufzählung gestalten
- [x] Abgrenzung ASTRA: Hinweis ergänzen, dass das ASTRA vor einigen Jahren Brücken von Kantonen und Gemeinden übernommen hat (Zeitpunkt und Quelle beim Betreuer erfragen; möglicherweise Netzbeschluss 2020, unbestätigt)
- [x] Abgrenzung Deutschland: «… wird **innerhalb dieser Projektarbeit** ebenso wenig durchgeführt …»
- [x] «Der Bericht gliedert sich in acht inhaltliche Kapitel» → «inhaltlich» streichen bzw. Zahl mit Aufzählung abgleichen (Betreuer zählt nur 7)

### Kap. 2 Grundlagen (`02-grundlagen.typ`, S. 8–12)

- [x] Risikodefinition (Z. 20): nur eine Quelle ist ok, es gäbe viele (kein Handlungsbedarf, evtl. «u. a.»)
  - ~~Gefundene Quellen (07.12., Metadaten geprüft, Volltext noch nicht): Kaplan & Garrick (1981) Risk Analysis 1(1), 11–27, DOI 10.1111/j.1539-6924.1981.tb01350.x; Faber & Stewart (2003) Reliability Engineering & System Safety 80, 173–184, DOI 10.1016/S0951-8320(03)00027-9; JCSS (2008) Risk Assessment in Engineering, Hrsg. M. H. Faber, ISBN 978-3-909386-78-9; Proske (2008) Catalogue of Risks, Springer, DOI 10.1007/978-3-540-79555-1 → verwendet: Kaplan & Garrick (1981) und Proske (2004, Katalog der Risiken, statt der englischen Ausgabe 2008)~~
- [x] Z. 43: «einzelnes Bauwerk» → «einzelnes Bauelement»; Formulierung vorsichtig: Versagenswahrscheinlichkeit für ganze Bauwerke ist möglich, aber sehr aufwendig (Verknüpfung der Nachweise und Bauteile)
- [x] Nach «… Korrelationen … bisher nicht berücksichtigt werden [2, S. 153]» Begründung ergänzen: Korrelation konvergiert statistisch sehr langsam, braucht grosse Stichproben, die kaum vorliegen → nur grobe Schätzungen, weitere Forschung nötig (Aussage des Betreuers, als persönliche Mitteilung zitieren?)
- [x] $K_6$ (Gewässerquerung): Problem der Überflutungsflächen ergänzen (Überführungen über Gewässer nur im Hochwasserfall)

### Kap. 3 Datengrundlagen (`03-datengrundlagen.typ`, S. 16)

- [x] Abschnitte (z. B. 3.3.1 Baujahr, 3.3.2 Baustoff) nicht direkt mit Abbildung beginnen, zuerst kurzer Text
- [x] Alle Abbildungen und Tabellen im Text referenzieren («wie @fig:… zeigt»); im ganzen Bericht prüfen

### Kap. 4 Methodik (`04-methodik.typ`, S. 22)

- [x] Bei «absolute Werte … als überhöht»: Betreuer plant künftig Anpassungen; Aussage zur Einsturzhäufigkeit der Schweiz stimmt nur bedingt: im Mittel **1 Einsturz pro Jahr bei 50 000 Brücken** (Referenz beim Betreuer anfragen)

### Kap. 7 Diskussion (`07-diskussion.typ`, S. 45–51)

- [x] Interpretation (S. 45): ergänzen, dass Holzbrücken auch in der Schweiz ein Problem sind, aber nicht im ASTRA-Datensatz enthalten → vier Sätze in Kap. 7.1 (11 von 4 336 ASTRA-Brücken aus Holz)
- [x] Plausibilisierung US (S. 46): weitere Quellen nennen, aber sagen, dass sich die Arbeit auf Taricska stützt: Cook (2004), Wardhana & Hadipriono (2003), Lee et al. (2013); für Italien D'Angelo et al. (2025) → **in Zotero erfassen** (Angaben im PDF-Kommentar S. 46) — Angaben am 09.12. herausgesucht (Jahr bei Cook prüfen: 2004 oder 2014?) → 09.12.: in Kap. 7.2 zitiert (Cook ist 2014); offen in Zotero: Typ bei Cook und Lee für das Literaturverzeichnis ergänzen
- [x] «Für die Schweiz stehen keine vergleichbaren Einsturzzählungen zur Verfügung» **stimmt nicht**: Proske & Gasparini (2027), Beton- und Stahlbetonbau, Heft 3 → in Zotero erfassen, Satz und Vergleich anpassen (zusammen mit 1/50 000 aus Kap. 4) → in Zotero (2026, im Druck) und in Kap. 7.1 und 7.2 zitiert; ASTRA-Mittelwert neu 30- bis 46-mal über der beobachteten Häufigkeit
- [x] Underreporting stärker gewichten: Einstürze kleiner Brücken (NBI-Definition) im ländlichen Raum werden kaum in Medien berichtet → drei Sätze in Kap. 7.2 (beobachtete Häufigkeit als Untergrenze)
- [x] Abgrenzung ASTRA vs. NBI (S. 47): Betreuer ergänzt: Autobahn-/Bundesnetzbrücken i. d. R. besser als kommunale, aber die US-Spannweitendefinition schliesst kleine Brücken aus → als offene Frage/Ausblick aufnehmen
- [x] Z. 134 «Da das NBI Brücken mit anderen Merkmalen beschreibt …» → «Die NBI-Datenbank …» (Formulierung prüfen) → «Die Datenbank NBI beschreibt …»
- [x] Zustandsklassen (S. 48): ergänzen, dass auch Parameter und Wichtungen bei der Ermittlung der Zustandsklassen in beiden Ländern verschieden sein können (Vorschriften im Einzelnen vergleichen → Ausblick)
- [x] Grenzen der Methode (S. 51, nach $K_1$-Diskussion): ergänzen, dass Faktoren für die Bemessungswirksamkeit der Gebrauchstauglichkeit und für die Korrelation der Grenzzustände nicht berücksichtigt sind; beide würden P_c verringern; Konservativitäten in den Schnittgrössen nachgewiesen (bis Faktor 2) → Quelle beim Betreuer anfragen → Absatz in Kap. 7.3.3 (Methode der Korrekturfaktoren); $K_12$ mit ASTRA-Bericht S. 88, 146 belegt, Schnittgrössen vorerst persönliche Mitteilung (TODO im Text)

### Kap. 8 Fazit und Ausblick (`08-fazit-ausblick.typ`, S. 53)

- [x] Ausblick: «Anpassung der Methode, sodass die berechneten Ergebnisse mit den beobachteten Einsturzhäufigkeiten übereinstimmen» (Kalibrierung) ergänzen → drei Sätze unter «Weiterentwicklung der Methode»

### Literaturverzeichnis (S. 56)

- [x] Links in den Referenzen funktionieren nicht (laut Betreuer nicht nötig); prüfen oder bewusst lassen → Literaturverzeichnis (IEEE) ist jetzt die Typst-Bibliografie selbst: Zitat im Text springt zum Eintrag, Nummer führt zur ersten Zitierung zurück; ohne Linien, Kursivschrift und Seitenzahlen

- [x] Annahmen-Kennungen im Text mit der Annahmentabelle im Anhang verlinkt (eigener Wunsch, `annahme()` in `bfh.typ`; neue Annahmen in der Tabelle mit `annahme("A45")` eintragen)

Positiv vermerkt (kein Handlungsbedarf): Abstract-Ergebnis Baustoffe, Einleitung Verfahren, Fussnote H2 (Kap. 2), Tabelle 5 (fehlende Angaben), Spannweite der P_c, Tabelle 7 (Abweichungen Code/Bericht), Kap. 7.1 Interpretation, 7.2 Vergleich mit 6- bis 60-fach, Kap. 7.4 Empfehlungen, Anhang 13.6.1 Rangliste.

## Offene Punkte aus der Durchsicht des Berichts (06.12.2026)

### Bis 06.12.2026 (Arbeitsversion an Betreuer)

- [x] Kap. 1, Abgrenzung: Satz zu K_13 korrigieren („Referenzergebnis … das K_13 berücksichtigt“ → Originalergebnis von KUBA; die Referenz ist ohne K_13)
- [x] Kap. 2, K_1: Satz „durch Schäden sichtbar … nicht zwingend zu Schäden führen“ klären (Quelldokument S. 43: Fehler können auch zu Überbemessung führen)
- [x] Kap. 1, Ausgangslage: Quelle für „1.5 Millionen Brücken in Europa“ ergänzen oder Satz streichen (Proske & Sarokhan 2026, S. 151)
- [x] Zotero: englische Titel in Satzschreibung ([1], [5], [6], [7], [8]); optional `ce/papers` klein schützen
- [x] Mail an Betreuer mit offenen Fragen: Rangliste nötig?, A43 (beantwortet bzw. erledigt: Gewichtung Zustand/Alter so gewollt, Ersatzregel A42 bestätigt, „Überquert“ auch dem Betreuer unbekannt); Hinweis, dass Code/Reproduktion, KI-Log und KI-Hilfsmittelverzeichnis in der Schlussversion folgen; Entwurf in `mails/2026-12-06-arbeitsversion-betreuer.md`, noch zu senden
- [x] Anhang (`13-anhang.typ`, A42): Status „Bestätigung Betreuer ausstehend“ an Kap. 6 und `annahmen.md` angleichen (dort bereits als bestätigt geführt)

### Bis 11.12.2026 (Abgabe)

- [x] Text in eigenen Worten überarbeiten; Kap. 2–8 im Stil an Kap. 1 angleichen (erklärende Übergänge, Einordnung der Zahlen), Kap. 1 sprachlich straffen
- [x] Kap. 4 kürzen: Skripte, Tests, Laufzeit und KUBA-Umgebung in den Anhang „Code und Reproduktion“ verschieben (Branch `strukturelle-ueberarbeitung`)
- [x] Wiederholte Zahlen und fast wortgleiche Standardsätze (z. B. überhöhte Absolutwerte, 79 % fehlende Überführung) in Kap. 5–8 abbauen (Diskussion verweist auf Kap. 5 statt zu wiederholen) → 08.12.: grösstenteils schon erledigt; in Kap. 7 noch zwei Doppelungen gestrichen (79 %/10.6 %/4.6 % wie Kap. 6, «überhöht» wie Kap. 7.2)
- [x] Fazit „robust“ mit Kap. 7 abstimmen: Anteil ab 10⁻³ ist robust gegenüber den geprüften Annahmen, nicht gegenüber den Korrelationen der Faktoren → Kap. 8 und Abstract nennen die nicht geprüften Korrelationen
- [x] Ursache klären, warum ASTRA-Rahmen und -Platten höher liegen als im NBI (Kap. 5, TODO) → «nicht abschliessend geklärt» (Besprechung 08.12.)
- [x] Einleitende Sätze zu Kap. 3 und 7 ergänzen (Branch `strukturelle-ueberarbeitung`)
- [x] Aussagen des Betreuers formal als persönliche Mitteilung zitieren (Branch `strukturelle-ueberarbeitung` erledigt; Datum der Mail 05.12.2026 am 07.12. in Kap. 6 und 7 eingesetzt)
- [x] „Schweizer Brücken“ präzisieren, wo nur die Nationalstrassenbrücken gemeint sind (Branch `strukturelle-ueberarbeitung`: Definition in Kap. 3.3, Kernaussagen in Abstract, Kap. 5, 7, 8)
- [x] Kap. 6: Begründung zur 30-m-Grenze (A37) verständlicher formulieren (Branch `strukturelle-ueberarbeitung` umformuliert; vom Studenten am 09.12. bestätigt, TODO gestrichen)
- [x] Kap. 2: Baustoffverhältnisse direkt aus Taricska statt über Güner & Proske zitieren; optional Proske et al. (2023, Beton- und Stahlbetonbau) zitieren → Anteile 0.030/0.170/0.200/0.204 % aus Taricska S. 37–38, IABSE-Werte zusätzlich mit Proske et al. (2023) S. 77
- [x] Kleinigkeiten: ~~H3 schon in Kap. 4 erklären~~ (erklärt bei $K_7$, Kap. 4; genügt, Seitenangabe ASTRA-Bericht S. 46 ergänzt, 08.12.); ~~ungenutzte Abbildungen (`median_normiert`, `median_tornado_nbi`, `histogramme_varianten` in `typst/bilder/sensitivitaet/`) verwenden oder entfernen~~ (09.12. entfernt, nur noch in `results/`)
- [x] Typografie vereinheitlichen: Formelzeichen im Text als Mathe (z. B. `$P_"c"$`, `$K_1$`, `$H_1$`); Anführungszeichen Schweizer «…»; Tausendertrennzeichen mit `~`
- [x] Abbildungen finalisieren: Export als SVG mit Schrift Lucida Sans; y-Achsenbeschriftung vereinheitlichen (`[%]` vs. `in %` bei `histogramm_gipfel`); in `histogramme_differenz` die y-Skala im Teilbild „ohne Strafwerte (A42)“ erweitern (Balken bei 10⁻³ ragt unter −5 hinaus)
- [x] Offene Detail-TODOs schliessen: ~~Kap. 2.5 (Unterschied 4 551 vs. 4 336)~~ und ~~705 ASTRA-Brücken mit Baujahr vor Normjahr~~ (entfallen bzw. «nicht geklärt», Besprechung 08.12.); ~~Kap. 7.3.4 `DESIGN_LOAD_031`-Codes A/B/C~~ (im Text erklärt und mit dem FHWA-Memo vom 02.02.2011 belegt); ~~Baustoff Code 4 um `A33` ergänzen~~ (erledigt 08.12.)
- [x] Formales: Glossar um weitere Abkürzungen ergänzen (NBIS, AASHTO, LRFD, ASCE, IABSE, SBB am 08.12. ergänzt)
- [ ] Formales: Selbständigkeitserklärung ausfüllen (~~Ort, Datum~~: Lyss, 10.12.2026, eingetragen am 09.12.; offen: Unterschrift)
- [x] Anhang: „Code und Reproduktion“ (Branch `strukturelle-ueberarbeitung` erledigt) und KI-Log ausfüllen, KI-Hilfsmittelverzeichnis in `bfh.typ` befüllen → 08.12.: Anhang verweist auf `ki-log.md` im Repository, KI-Hilfsmittelverzeichnis mit Einleitung und 9 Zeilen (vor Abgabe auf Aktualität prüfen; Repository am 10.12. öffentlich gemacht)
- [x] Optional: Feld `file` im Better-BibTeX-Export ausschliessen (lokale Pfade in `bibliography.bib`) → 10.12. ausgeschlossen und neu exportiert, keine lokalen Pfade mehr in versionierten Dateien

## Phase 0 – Klären und Einrichten

- [x] Fehlende Module beim Dozenten holen: `BridgeRisks.py`, `Labels.py`, `ProgressBar.py`
- [x] ASTRA-Rohdaten holen (`Bauwerksdaten aus KUBA.xlsx`, liegt in `reference/kuba/data/`)
- [x] NBI-Rohdaten beschaffen und in `data/raw/` ablegen (`2024AllRecordsDelimitedAllStates.txt`, dazu `NBI Coding Guide.pdf`)
- [x] Mit Betreuer klären (Sitzung 14.10.2026, `meetings/2026-10-14.md`):
  - [x] Faktorsatz: KUBA-Faktoren und KUBA-Vorgehen bei fehlenden Werten für beide Datensätze (A02–A08)
  - [x] Erdbebenfaktor K_13: für beide Datensätze auf 1 gesetzt (A10)
  - [x] Alterungsmodell: nur die H2-Tabelle aus KUBA (A17)
  - [x] K_11 Robustheit: für beide 1, weil bereits in K_1 enthalten (A09)
  - [x] Bezugsjahr für das Alter: aktuelles Jahr wie in KUBA (A01)
  - [x] NBI-Jahr und Umfang: NBI 2024, alle Staaten (A13)
  - [x] Territorien Puerto Rico, Guam, Virgin Islands normal berücksichtigen (A13)
  - [x] Vergleich vorerst nur mit ASTRA, nicht mit deutschen Brücken (A14)
  - [x] NBI-Skript: existiert nicht, wird neu erstellt (Phase 5)
- [x] Quelldokument vom Betreuer erhalten: `reference/kuba/ASTRA-Bericht.pdf` (unveröffentlicht)
- [x] Zuordnung Zustandsklassen vom Betreuer erhalten: `reference/betreuer/Umrechnung Zustandsklassen Schweiz-USA.xlsx` → `mappings/zustand_nbi_astra.csv` (A18)
- [x] Git-Repo aufsetzen
- [x] Python-Environment aufsetzen: `.venv` mit Python 3.13, Pakete in `requirements.txt` (`pandas`, `numpy`, `pyarrow`, `openpyxl`, `geopandas`, `matplotlib`)
- [x] Ordnerstruktur anlegen (`data/raw`, `data/processed`, `src`, `notebooks`, `results`, `typst`)
- [x] `annahmen.md` starten (jede Annahme mit ID)
- [ ] `ki-log.md` laufend führen

## Nebenpunkte

- [x] Sitzung 28.10.: KI-Einsatz beim Betreuer angesprochen: kein Problem (insbesondere für Code), muss deklariert sein
- [x] Neues Dokument Taricska ablegen (in Zotero und lokal) und durchgehen betreffend Sitzungsnotizen, Faktoren etc. (Abbildung 3-12): Tab. 3.27 = NBI-Typen aus Abb. 3-12 (A26)
- [x] Notizen von Besprechung in Obsidian zu `meetings/2026-10-28.md` zurückführen
- [x] Zotero: beim Coding Guide die 124 von „Seiten" nach „Anzahl Seiten" verschieben (erscheint sonst als „S. 124" im Literaturverzeichnis)
- [x] Umzug auf den Mac: erledigt, `.gitattributes` am 08.12. angelegt (Arbeit läuft auf dem Mac mit `.venv`)
  - Repo klonen; `data/raw/` und `reference/` über Google Drive kopieren (Repo selbst nicht in den Drive-Ordner legen)
  - Python-Umgebung neu anlegen: `python3 -m venv .venv`, `.venv/bin/pip install -r requirements.txt`
  - Typst mit `--font-path typst/fonts` kompilieren; sonst fehlt „Lucida Sans" und Typst weicht still auf eine andere Schrift aus (unter Windows auf „Lucida Sans Unicode")
  - `.gitattributes` für einheitliche Zeilenenden anlegen (Git meldet bereits „LF will be replaced by CRLF")
  - Vor dem Arbeiten `git pull`, danach `commit` und `push`

## Phase 1 – Bestehenden Code verstehen, Referenz sichern

- [x] **Nächste Priorität (Betreuer 28.10.):** `KUBA.py` mit ASTRA-Daten lauffähig machen (Bezugsjahr bleibt `datetime.now()`, A01; Regressionstest im selben Kalenderjahr laufen lassen)
  - [x] In einer Kopie rechnen (`kuba_referenz/`, nicht in Git, erstellt mit `python kuba/setup_kuba_referenz.py`), Original in `reference/` unverändert; einzige Änderung: Gewässer massgebend (A31), Patch `kuba/a31_gewaesser_massgebend.patch`
  - [x] Stützbauwerke nicht rechnen (A34)
  - [x] Eigene Umgebung `kuba_referenz/.venv` (`kuba/requirements-kuba.txt`, pandas 2.x); Karten, Widgets, Tabellen und Plots werden in `kuba/run_kuba_referenz.py` durch Platzhalter ersetzt statt installiert
  - [x] KUBA-Code gibt bei fehlendem Norm- und Baujahr K_1 = 0.5 statt 9 (17 Brücken): Referenz bleibt wie KUBA, neue Pipeline nach A02 (A35)
  - [x] Code und Patch durchsehen (Student)
- [x] Faktortabelle erstellen: pro Faktor Eingangsspalte, Funktion, Klassengrenzen, Default bei fehlenden Daten: Tabelle im Anhang (`@tab:faktoruebersicht`), Werte aus `mappings/klassengrenzen.csv` und `faktoren.csv`
- [x] Referenzergebnisse speichern (pro Brücke alle Faktoren + P_c mit und ohne K_13, Rechenjahr): `kuba_referenz/.venv/Scripts/python kuba/run_kuba_referenz.py` → `results/kuba_referenz/astra_kuba_referenz.parquet` und `_meta.json` (Rechenjahr 2026)
- [x] Anzahl übersprungener Brücken ohne Koordinaten festhalten (A11): 8 ohne Koordinaten, mit shapely 2 überspringt KUBA aber 0 (alle 4 336 berechnet); Entscheid über die 8 beim Regressionstest
- [x] ASTRA-Rohdaten sichten (`notebooks/astra_rohdaten_sichtung.py`): 4 336 Brücken, 17 Typen, kein Typ „Durchlass"
- [x] 79 % der ASTRA-Brücken ohne Funktion „Überquert …" erhalten K_6 = 8.7: so belassen (A05)
- [x] Zustandsklassen 9 und 91 (18 Brücken) und Baujahr −1 (4 Brücken): erhalten den ungünstigsten Wert, im Quelldokument so festgelegt (A03)
- [x] Nicht benötigte Teile markieren: Übersicht aller KUBA-Dateien, Daten, Faktorfunktionen und Abschnitte mit Status und neuer Umsetzung in `kuba/kuba_module.md` (Original in `reference/` unverändert)

## Phase 2 – NBI einlesen und in Parquet umwandeln

- [x] txt-Struktur prüfen: Trennzeichen `,`, Quote-Zeichen `'`, UTF-8 (41 Zeilen mit Sonderzeichen in Ortsbeschreibungen), Kopfzeile mit 123 Spalten, 739 897 Datenzeilen (289 MB)
- [x] Eine Zeile hat eine abweichende Feldanzahl: Ursache ist ein Komma ohne Anführungszeichen im Feld `OTHR_STATE_STRUC_NO_099` (Zeile 542 169, Pennsylvania, Brücke `000000000021795`)
- [x] Beim Einlesen die beiden Teilfelder dieser Zeile wieder zusammenfügen (A15) und prüfen: Zeile hat 123 Felder, alle Werte stimmen mit der Rohzeile überein (`tests/test_nbi_load.py`)
- [x] Alles zuerst als String einlesen (`dtype=str`, führende Nullen erhalten): `src/nbi_load.py`
- [x] Nur benötigte Spalten behalten (23 Spalten, `src/nbi_clean.py`; Test prüft alle in `annahmen.md` und Sitzungsnotiz erwähnten Spalten):
  - `STRUCTURE_NUMBER_008`, `STATE_CODE_001`, `RECORD_TYPE_005A`, `OWNER_022`
  - `YEAR_BUILT_027` (Umbaujahr `106` wird nicht verwendet, A16)
  - `SERVICE_UND_042B`, `STRUCTURE_KIND_043A`, `STRUCTURE_TYPE_043B`
  - `MAIN_UNIT_SPANS_045`, `MAX_SPAN_LEN_MT_048`, `STRUCTURE_LEN_MT_049`
  - `LOWEST_RATING` (A19), dazu `DECK_COND_058`, `SUPERSTRUCTURE_COND_059`, `SUBSTRUCTURE_COND_060`, `CULVERT_COND_062` für Kontrollen und Varianten
  - `LAT_016`, `LONG_017` (für Karten und Auswertung pro Region)
  - `DEGREES_SKEW_034` nur für eine spätere Variante mit K_13 (A10)
  - `BRIDGE_LEN_IND_112` (Mindestlänge 20 ft, Sitzungsnotiz) und `OTHR_STATE_STRUC_NO_099` (Dokumentation A15)
- [x] Datentypen setzen: Codes als `category`, Jahre und Feldanzahl als `Int16`, Längen als `float64`, Nummer und Koordinaten als Text; kein Wert geht verloren (Test)
- [x] Als Parquet speichern: `python -m src.prepare_nbi` schreibt `data/processed/nbi_2024_alle.parquet` (mit Durchlässen) und `nbi_2024.parquet` (Basisfall ohne Durchlässe)
- [x] Dateigrösse, Zeilenanzahl, Ladezeit: txt 289 MB, 24 s; Parquet 16.9 MB bzw. 13.0 MB, unter 0.2 s
- [x] Brückennummer mit Staat ist nicht eindeutig (zwei Paare verschiedener Brücken in MA und VA): beide behalten, Identifikation über die Zeile (A24)

## Phase 3 – Datensichtung und Bereinigung

- [x] Nur `RECORD_TYPE_005A == "1"` behalten (Duplikate vermeiden): 623 904 von 739 897 Datensätzen (inkl. reparierter Zeile)
- [x] Durchlässe (`43B == 19`) ausschliessen: 147 782 Datensätze, es bleiben 476 122 Brücken (A12)
- [x] ASTRA wie NBI aufbereiten: Excel nach `data/raw/` kopiert, `src/astra_load.py`, `src/astra_clean.py`, `python -m src.prepare_astra` schreibt `data/processed/astra.parquet` (4 336 Brücken, 17 Spalten mit einfachen Namen, Funktion für K_6 wie KUBA; Tests in `tests/test_astra.py`)
- [x] Sitzung 28.10.: mehrere „Überquert"-Einträge bei ASTRA → Gewässer massgebend, in `src/astra_clean.py` umgesetzt (A31)
- [x] Deskriptive Statistik: Baujahr, Baustoff, Typ, Spannweite, Zustand (`python -m src.datensichtung` → `results/datensichtung/`, Tests in `tests/test_datensichtung.py`)
- [x] Fehlende und unplausible Werte zählen (`fehlende_werte.csv`, mit Behandlung nach KUBA-Regel)
- [x] NBI- und ASTRA-Verteilungen gegenüberstellen: Histogramme mit relativen Häufigkeiten, Baustoff und Typ als KUBA-Gruppen (Basisfall); dafür `mappings/baustoff_astra.csv` und `brueckentyp_astra.csv` aus dem KUBA-Code
- [x] Abbildungen und Befunde im Bericht: Kap. 3.1 (ASTRA-Daten), 3.3 (Gegenüberstellung, Abbildungen aus `typst/bilder/datensichtung/`, vom Skript kopiert), Kap. 4.2 (Aufbereitung ASTRA)
- [x] Nach Sitzung 28.10.: Datensichtung neu gerechnet (Plattenbalken, Gewässer massgebend), ergänzt um Überführung (K_6) und Tragsystem (K_3); Kap. 3 nachgeführt

## Phase 4 – Mapping NBI → KUBA-Kategorien

> Mapping als externe Tabelle (CSV/YAML), nicht hart codiert.

- [x] Faktorwerte je KUBA-Gruppe als gemeinsame Tabelle für ASTRA und NBI: `mappings/faktoren.csv`
- [x] Baustoff (K_9) aus `43A`: `mappings/baustoff_nbi.csv` (A22, A25)
- [x] Sitzung 28.10.: Stahl 5.67 wie KUBA-Code, 3.67 nur als Variante (A25); Stahlträgerbrücken als Stahl (A33)
- [x] Statische Bestimmtheit (K_3) aus `43A` + `045`, nur für Balken: `mappings/statik_nbi.csv` (A04, A28)
- [x] Brückentyp (K_8) aus `43B`: `mappings/brueckentyp_nbi.csv` mit Basisfall und Variante gemäss Tab. 3.27 (A23, A26, A27)
- [x] Sitzung 28.10.: Basisfall KUBA-Gruppen, Variante Tab. 3.27 nach Taricska (A26); Tee Beam als Plattenbalken 0.5 mit K_3 (A32)
- [x] Antwort Betreuer zu Tee Beam (29.10.): Option B bestätigt, eigene Gruppe Plattenbalken (0.5) mit K_3 wie umgesetzt (A32)
- [x] Überführung/Nutzung (K_6) aus `42B`: `mappings/ueberfuehrung_nbi.csv` (A29)
- [x] Spannweite (K_7): `048` → `049` → 25 m, 0 gilt als fehlend (A06, A30); kein Mapping nötig
- [x] Test: alle NBI-Codes zugeordnet, alle Gruppen mit Faktorwert (`tests/test_mappings.py`)
- [x] Zustand (P_f·K_4): Zuordnung NBI → ASTRA gemäss Betreuer in `mappings/zustand_nbi_astra.csv` (A18)
- [x] Zustand: `LOWEST_RATING` als massgebende Note (A19) und Note 0 → Klasse 5 (A20)
- [x] Alter (H2): nur Baujahr `027` (A16)
- [x] Menschliche Fehler (K_1): Schweizer Klassengrenzen mit dem Baujahr (A21), in Kap. 4.3 dokumentiert
- [x] K_1: Vereinfachung in Kap. 7 diskutieren: KI-Entwurf in Kap. 7.3.1 (Zahlen aus `python -m src.auswertung_k1`), vom Studenten umzuformulieren
- [x] Erdbeben (K_13): kein Mapping nötig, K_13 = 1 für beide Datensätze (A10)
- [x] Jede Mapping-Zeile begründen und in `annahmen.md` eintragen (A25–A34)
- [x] ASTRA-Mapping (KUBA-Codes → Gruppen) mit derselben `faktoren.csv`: `baustoff_astra.csv`, `brueckentyp_astra.csv`, `ueberfuehrung_astra.csv`, `statik_astra.csv`
- [x] Kap. 4.3 (Mapping) ausformuliert

## Phase 5 – Code neu aufbauen (vektorisiert)

- [x] Pipeline getrennt aufbauen: `load` → `clean` → `map` → `factors` → `compute_pc` → `export` → `plot` (ohne `plot`, siehe unten)
  - [x] `map` (`src/mapping.py`), `factors` (`src/factors.py`), `compute_pc` (`src/compute_pc.py`), `export` (`python -m src.berechnung`, Varianten in `src/varianten.py`)
  - [x] `plot`: entfällt, kein eigener Pipeline-Schritt (Entscheid 17.11., siehe Phase 8)
  - [x] Code durchsehen (Student)
- [x] NBI-Skript neu erstellen (es gibt keine Vorlage): Einlesen und Bereinigung (`src/nbi_load.py`, `src/nbi_clean.py`), Mapping `map_nbi()` in `src/mapping.py`
- [x] Faktorfunktionen aus `BridgeRisks.py` auf ganze Spalten umschreiben; Klassengrenzen K_1, H1, H2, H3 in `mappings/klassengrenzen.csv`
- [x] Lookups in Schleifen durch einmaligen `merge` bzw. `.map` ersetzen
- [x] K_13 als schaltbaren Faktor vorsehen, im Basisfall = 1 (A10); Erdbebenzonen mit `gpd.sjoin` nur für eine spätere Variante (Platzhalter `factors.k13()` = 1 vorhanden) → Variante im Ausblick (Kap. 8.2)
- [x] P_c als Produkt der Faktoren (`fillna(1).prod(axis=1)`, nach Anwendung der KUBA-Defaults)
- [x] Regressionstest (`tests/test_regression_astra.py`): alle Faktoren und P_c (ohne K_13) für alle 4 336 Brücken gleich wie KUBA, einzige Abweichung die 17 Brücken nach A35 (K_1 9 statt 0.5, P_c × 18); Liste pro Brücke in `results/regression/astra_abweichungen.csv`

## Phase 6 – Basisfall rechnen

- [x] NBI-Basisfall rechnen, Ergebnisse als Parquet speichern (`results/pc/nbi_basisfall.parquet`)
- [x] ASTRA mit demselben Faktorsatz durch dieselbe Pipeline (`results/pc/astra_basisfall.parquet`)
- [x] ~~Mehrere Alterungsmodelle rechnen~~: entfällt, nur das KUBA-Modell (A17)
- [x] Rechenjahr mit den Ergebnissen speichern (A01): Spalte `rechenjahr` und `results/pc/meta_<variante>.json`

## Phase 7 – Sensitivitätsanalyse

- [x] Varianten definieren und rechnen (jeweils nur eine Annahme ändern; `src/varianten.py`, `python -m src.berechnung --alle-varianten`, Kennwerte und ein Markdown pro Variante mit `python -m src.sensitivitaet` in `results/sensitivitaet/`):
  - [x] Zustandsmapping: `LOWEST_RATING` vs. nur Überbau `059` (A19): `zustand_nur_ueberbau`
  - [x] Stahl 3.67 statt 5.67 (A25): `stahl_367`
  - [x] K_8 nach Tab. 3.27 / Taricska (A26): `k8_taricska`
  - [x] Tee Beam ohne K_3 (A32): `teebeam_ohne_k3`
  - [x] K_6 bei ASTRA in KUBA-Reihenfolge statt Gewässer massgebend (A31): `k6_kuba_reihenfolge`
  - [x] K_1 für NBI mit anderen Klassengrenzen (A21): Grenzen ±5 Jahre (A39), `k1_grenzen_minus5`, `k1_grenzen_plus5`; echte US-Normgenerationen nur mit Quelle
  - [x] K_1 bei ASTRA nur mit Baujahr wie NBI (A21): `k1_nur_baujahr`
  - [x] Durchlässe ein/aus (Basisfall: aus, A12): `mit_durchlaessen`, Durchlässe als Brückentyp Unbekannt (A36)
  - [x] Regel unbekanntes System: nur 22 m (A37), `einfeld_bis_22m`; 30 m nicht gerechnet (Entscheid Student)
  - [x] Unbekannte Typen als Balken, Plattenbalken, Platte wie Proske & Sarokhan (2026) (A38): `unbekannt_als_*`
- [x] Pro Variante Histogramm und normierter Median (analog Bild 6 / Tab. 2): `python -m src.plot_sensitivitaet` → `results/sensitivitaet/abbildungen/histogramme_varianten` und `median_normiert` (PNG und SVG)
- [x] Optional: Stabilität der Rangliste (analog Bild 5): `abbildungen/rangliste_stabilitaet` (ASTRA Punkte, NBI Hexbin), Zahlen pro Fünftel der Rangliste in `rangliste_stabilitaet.csv`
- [x] Abbildungen und Ergebnisse der Sensitivitätsanalyse in den Bericht übernehmen (Kap. 6): Variantentabelle, drei Abbildungen (Kopie in `typst/bilder/sensitivitaet/`) und Text als KI-Entwurf
- [x] Kritische Durchsicht (09.11.): ein Tornado (Median NBI/ASTRA mit 95 %-Vertrauensbereichen), Taricska als einseitig gekennzeichnet, Anteil ab 10⁻³ mit Vertrauensbereich (Tabelle), ungünstige Kombinationen (A40), Differenz-Histogramme statt aller Histogramme, Rangliste in den Anhang
- [x] ASTRA-Varianten (K_6 unbekannt A05, Baustoff unbekannt A08, Umrechnung Zustand A18): entfällt, nicht gerechnet (Entscheid Student 09.11.)
- [x] Kap. 6 in eigenen Worten überarbeiten und TODO-Hinweise erledigen (~~Vergleich mit Tab. 2 des Papers~~ und Umkehr des Median-Verhältnisses in der Kombination: Absatz am 08.12. ergänzt; Text zu Taricska steht bei den Varianten)

## Phase 8 – Vergleich und Auswertung

- [x] ~~`plot`-Schritt der Pipeline~~: in den Ausblick verschoben (Entscheid 17.11.); die Abbildungen entstehen schon in den Skripten, ein eigener Pipeline-Schritt bringt dem Bericht nichts
- [x] ~~Koordinaten umrechnen (Grad-Minuten-Sekunden → Dezimalgrad, Länge negativ) und Hexbin-Karten~~: in den Ausblick verschoben (Entscheid 17.11.); nur für Karten und eine K_13-Variante nötig, beides braucht es für die Hauptaussage nicht
- [x] Histogramme (Zehnerpotenz-Klassen, relative Häufigkeiten) NBI vs. ASTRA: Basisfall in Kap. 5.2 (`@fig:histogramm-basisfall`)
- [x] Mediane auf ASTRA normieren: Kennwerte mit Verhältnis NBI/ASTRA und Vertrauensbereichen in Kap. 5.2 (`@tab:kennwerte-pc`), Beitrag der Faktoren in Kap. 5.2.1 (`@tab:faktorbeitrag`)
- [x] Kennwerte P_c für ASTRA und NBI in den Bericht aufnehmen (Median, Mittelwert, geometrisches Mittel, Anteil ab 10⁻³ und Vertrauensbereiche in Kap. 5.2; neu Standardabweichung, Variationskoeffizient, Standardfehler und Vertrauensbereiche von Mittelwert und Median in `@tab:unsicherheit-pc`, `results/faktorvergleich/unsicherheit_pc.csv`) (Mail Betreuer 07.11.: Mittelwert ASTRA deutlich über dem Median, Vertrauensbereiche relativ gross; Standardfehler des Medians etwas anders als beim Mittelwert)
- [x] Faktorvergleich NBI / ASTRA im Basisfall (Frage Betreuer, Mail): `python -m src.faktorvergleich` → `results/faktorvergleich/` (Median, Mittelwert, geometrisches Mittel pro Faktor, Beitrag jedes Faktors zum Verhältnis von P_c, Anteile pro Faktorwert, Alter und Zustand)
- [x] Auswertung pro Baustoff: `python -m src.auswertung_gruppen` → `results/auswertung_gruppen/`, Kap. 5.3.1 (`@tab:baustoff`); auch nach Brückentyp gerechnet (`gruppen_brueckentyp.csv`, nicht im Bericht)
- [x] Unterauswahlen (Entscheid 17.11. wegen Abgabetermin): höchstens eine Auswertung, sonst streichen
  - [x] Optional: Bundesstaat als Choroplethenkarte (09.12.): `python -m src.auswertung_bundesstaaten` → `results/auswertung_bundesstaaten/`, Anhang 13.6.2 (`@fig:karte-bundesstaaten`, KI-Entwurf); Satz im Ausblick angepasst
    - [x] Text im Anhang in eigenen Worten überarbeiten
    - [x] Quelle der Umrisse (US Census Bureau, Cartographic Boundary File 2024, 1:20 Mio.) in Zotero erfasst und in der Bildunterschrift zitiert (09.12.)
  - [x] Eigentümer (`OWNER_022`), Klimazone und angeglichene Alters- und Typverteilung weglassen und im Ausblick erwähnen (Kap. 8.2) → steht im Ausblick
- [x] Bimodalität prüfen und Ursache untersuchen: Gipfel durch K_3 (Durchlaufträger) und K_1 (vor/ab 1973), drei Gruppen erklären 65 % (NBI) bzw. 71 % (ASTRA) der Varianz von log10 P_c; Kap. 5.3.2 (`@fig:histogramm-gipfel`, `@tab:gipfel`); Unterschied NBI/ASTRA vor allem bei alten, nicht durchlaufenden Brücken (Median-Verhältnis 2.85)

## Phase 9 – Plausibilisierung und Kritik

- [x] Vergleich mit beobachteten US-Einstürzen (Taricska 2014): `python -m src.plausibilisierung` → `results/plausibilisierung/vergleich.csv`, Quellenwerte in `mappings/einstuerze_beobachtet.csv`; Kap. 7.2 als KI-Entwurf (`@tab:plausibilisierung`): berechnet rund 25- bis 36-mal mehr Einstürze als beobachtet, Stahl und Holz stärker überschätzt als Beton
- [x] Grenzen diskutieren: Korrelationen, überhöhte Absolutwerte, Datenqualität → Kap. 7.3

## Phase 10 – Bericht und Abgabe

- [x] Bericht schreiben (siehe `aufbau.md`) → Arbeitsversion am 06.12. verschickt; Überarbeitung siehe unten und «Bis 11.12.2026»
- [x] Arbeitsversion des Berichts rund eine Woche vor Abgabe an den Betreuer schicken, verschoben auf Sonntag, 6.12.2026 abends (Angebot Betreuer 28.10.)
- [ ] Bericht abgeben: Freitag, 11.12.2026
- [x] KI-Textentwürfe (u. a. Kap. 3.2, 4.1, 4.2, 4.4 und 4.5) in eigenen Worten überarbeiten; sonst als KI-generiert kennzeichnen (Selbständigkeitserklärung)
- [x] Darstellung der Abbildungen festlegen (Varianten und Empfehlung in `notebooks/plot_designvarianten.md`); SVG und Lucida Sans erledigt (06.12.); 09.12.: Titel bleiben; Baujahr als Spiegelbalken, Baustoff als horizontale Balken mit Werten, Brückentyp mit Prozentwerten, Zustand gestapelt mit allen Prozenten, übrige wie bisher (`src/datensichtung.py`)
- [x] Code aufräumen: ~~README, Reproduktionsanleitung~~ (`README.md`, 08.12.), Mapping-Tabellen im Anhang (`@sec:mapping-tabellen`, sechs Tabellen; ASTRA-Zuordnungen mit Verweis auf `mappings/`)
- [ ] `ki-log.md` vervollständigen und KI-Hilfsmittelverzeichnis im Bericht daraus befüllen (Verzeichnis am 08.12. befüllt; vor Abgabe nur noch nachführen)
- [ ] Optional, nach der Abgabe: Kernergebnisse für mögliche Veröffentlichung aufbereiten (nur falls vom Betreuer angeregt)

## Phase 11 – Präsentation

> Abgabe der Präsentation Montag, 14.12.2026; Präsentation Mittwoch, 16.12.2026.

- [ ] Präsentation abgeben: Montag, 14.12.2026, Präsentation findet dann am Mittwoch, 16.12.2026 statt
- [ ] Handout `abgabe/Handout_Nydegger_2026_Einsturzwahrscheinlichkeit_NBI_ASTRA.pdf` prüfen, beidseitig drucken; QR-Code auf Folie 18 und im Handout mit dem Handy testen, sobald die Seite live ist (Quelle `präsentation/handout.typ`, 13.12.)
- [ ] Projektseite https://josija-nydegger.ch/projektarbeit vor dem 16.12. live schalten (QR-Ziel seit 14.12.; zuerst einfache Seite mit Zusammenfassung, Bericht- und Handout-PDF, danach interaktives Handout); PDFs vorher auf persönliche Daten prüfen
- [x] Gliederung festgelegt und Foliensatz erstellt (12.12.): `präsentation/Nydegger_2026_Einsturzwahrscheinlichkeit_NBI_ASTRA.pptx`, 19 Folien + 9 Backup, Sprechernotizen mit Zeiten; Grafiken aus `src/plot_praesentation.py`, Folien aus `präsentation/build_praesentation.py` (überschreibt die pptx, nach Handänderungen nicht mehr laufen lassen)
- [ ] Foliensatz durchsehen, in eigenen Worten anpassen und Probelauf mit Stoppuhr (Ziel 15 min; Puffer: Folie 5 Rechenbeispiel, Folie 9 Zustand) – Sprechkarten `präsentation/sprechkarten.pdf` (A4 quer, 100 %, ausschneiden; nach Änderung der Notizen neu bauen mit `präsentation/build_sprechkarten.py`); ausformulierter Sprechtext zum Einüben: `präsentation/sprechtext.pdf`
- [ ] Mögliche Fragen für die Diskussion (20 min) durchgehen; Backup-Folien 20–28 (Fragenkatalog mit Antworten: `präsentation/diskussionsfragen.md`, Spickkarte `präsentation/spickkarte.pdf` ausdrucken, 13.12.)
- [x] Zu Beginn das Erhaltungsmanagement erwähnen (Folie 3): Was kann man von anderen Betreibern lernen? (Besprechung 08.12., `meetings/2026-12-08-besprechung.md`)
- [x] Karte der Bundesstaaten übernehmen (Folie 14; PNG `results/auswertung_bundesstaaten/abbildungen/karte_bundesstaaten.png` oder SVG; Anhang 13.6.2)
