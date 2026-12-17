# Notiz: Statistische Methoden für eine mögliche Bachelor-Thesis

Stand: 17.12.2026.
Thema: Kalibrierung der K-Faktoren des Einsturzmodells (Proske et al.) aus beobachteten Einstürzen.
Siehe auch `bachelorthesis/Brückeneinstürze USA Literatur und Daten.md` (Notizen in `bachelorthesis/recherche_notizen/`) und `bachelorthesis/2026-12-17-anfrage-cook-datenbank.md`.

Alle drei Ansätze sind eng verwandt. Sie beschreiben, wie eine Einsturzrate von Eigenschaften der Brücke abhängt, und alle drei können **multiplikative Faktoren** liefern, also genau das, was die K-Faktoren sind.

---

## 1. Poisson-Regression (GLM mit Log-Link)

### Was ist es?

Ein Modell für **Zähldaten**, also wie oft etwas in einem Zeitraum passiert. Hier: Wie viele Einstürze gab es in einer Gruppe von Brücken?

- **Poisson-Verteilung:** Ereignisse sind selten und unabhängig und treten mit einer Rate λ auf, z. B. 2·10⁻⁴ pro Brücke und Jahr.
- **GLM** (generalisiertes lineares Modell): Die Rate wird über eine *Link-Funktion* mit den Merkmalen verbunden. Beim **Log-Link** gilt:

  log(λ) = β₀ + β₁·Stahl + β₂·über Wasser + β₃·Zustand 3 + …

  Auf beiden Seiten exponentiert:

  **λ = e^β₀ · e^β₁ · e^β₂ · e^β₃ · …**

Das ist exakt die Form des Modells: Basisrate × K₁ × K₂ × … Jedes **e^β ist ein K-Faktor**, in der Statistik *Rate Ratio* genannt.

- **Offset:** Die Exposition (Brückenjahre) geht als log(Brückenjahre) mit festem Koeffizienten 1 ein. So zählt eine Gruppe mit 100 000 Brückenjahren mehr als eine mit 1 000.

Beispiel aus Cook (2014): In New York gab es 92 Einstürze auf 432 500 Brückenjahre, also eine Rate von 2,13·10⁻⁴. Das ist eine Poisson-Regression ohne Merkmale, nur mit β₀.

### Was kann man damit machen?

- **Faktoren gemeinsam schätzen:** Heute stammt jeder K-Faktor aus einem einfachen Verhältnis, z. B. Stahl zu Beton nach Taricska. Ist Stahl aber gleichzeitig älter und öfter über Wasser, zählt der Stahlfaktor diese Effekte mit. Die Regression schätzt alle Faktoren **gleichzeitig**. Jedes e^β ist dann der Effekt von Stahl *bei gleichem Alter, Zustand usw.* Das ist die direkte Antwort auf das Korrelationsproblem.
- **Unsicherheit angeben:** Man bekommt Konfidenzintervalle, z. B. K_Stahl = 2,1 [1,4; 3,2] (Zahlen nur zur Illustration).
- **Signifikanz prüfen:** Wenn das Intervall eines Faktors die 1 einschliesst, ist sein Effekt nicht nachweisbar.
- **Interaktionen testen:** Ein Beispiel ist Alter × Ursache. Laut Cook hängen hydraulische Einstürze nicht vom Alter ab.
- **Neue Faktoren prüfen:** z. B. ob kolkkritisch (NBI Item 113) als eigener Faktor etwas erklärt.

### Praktisch

Man muss nicht 18 Millionen Zeilen rechnen (600 000 Brücken × 30 Jahre). Für ein Poisson-Modell kann man **aggregieren**: Zellen bilden, etwa Material × Altersklasse × Zustandsklasse × Überführung, und pro Zelle Einstürze und Brückenjahre summieren. Das Ergebnis ist mathematisch identisch.

In Python geht das mit `statsmodels`, z. B. `smf.glm(..., family=Poisson(), offset=np.log(brueckenjahre))`.

### Fallstricke

- **Überdispersion:** Einstürze kommen gehäuft vor, das Hochwasser 1993 allein brachte über 100 Fälle. Abhilfe schafft ein Negativ-Binomial-Modell oder ein Zufallseffekt pro Jahr.
- **Wenige Ereignisse:** Bei rund 400 Einstürzen und vielen Faktoren werden einzelne Zellen leer. Abhilfe schaffen Klassen zusammenlegen, die Firth-Korrektur oder Bayes (siehe Abschnitt 2).
- **Datenqualität:** Die Einstürze sind untererfasst. Ein Basiswert, der zu tief ausfällt, ist weniger schlimm als *verzerrte* Verhältnisse, z. B. wenn Medien über Stahlbrücken häufiger berichten.

---

## 2. Bayes: Aktualisierung und Bayes'sche Netze

Das sind **zwei verschiedene Dinge**, die nur den Namen teilen.

### 2a. Bayes'sche Aktualisierung (Updating)

**Was ist es?** Vorwissen mit Daten kombinieren:

**Posterior ∝ Likelihood × Prior**

- **Prior:** Was man vor den Daten glaubt, z. B. K_Stahl ≈ 5,67 laut ASTRA-Bericht, aber unsicher, etwa Faktor 2 nach oben oder unten.
- **Likelihood:** Was die Einsturzdaten sagen, also dasselbe Poisson-Modell wie oben.
- **Posterior:** Das aktualisierte Wissen.

Ein einfaches Beispiel ist das Gamma-Poisson-Modell. Ist der Prior für die Rate eine Gamma(a, b)-Verteilung und beobachtet man n Einstürze in T Brückenjahren, dann ist der Posterior einfach Gamma(a + n, b + T). Mit wenig Daten bleibt das Ergebnis nahe am Prior, mit vielen Daten bestimmen die Daten das Ergebnis.

**Was kann man damit machen?**

- **Wenige Fälle auffangen:** Bei Mauerwerksbrücken gibt es vielleicht nur 3 Einstürze. Eine reine Regression liefert dann ein riesiges Intervall. Bayes „leiht“ sich Stabilität vom Prior.
- **Expertenwissen und Statistik verbinden:** Proskes Faktoren werden nicht verworfen, sondern *aktualisiert*. Das kann man fachlich gut verkaufen.
- **Hierarchische Modelle** (*partial pooling*), eine Stärke von Bayes: Jeder Bundesstaat und die Schweiz bekommen eine eigene Rate, die aber zu einem gemeinsamen Mittel hingezogen wird. Die Schweiz mit sehr wenigen Einstürzen profitiert dann von den US-Daten, ohne gleichgesetzt zu werden. Das passt hervorragend zum Ländervergleich.
- **Direkte Wahrscheinlichkeitsaussagen:** z. B. „Mit 90 % Wahrscheinlichkeit ist K_Stahl > 1,5.“

**Praktisch:** Gerechnet wird meist mit MCMC-Verfahren (zufallsbasierte Simulation) in `PyMC` oder `Stan`. Diese Werkzeuge muss man lernen, aber im Rahmen einer Bachelorarbeit ist das machbar.

### 2b. Bayes'sche Netze

**Was ist es?** Ein **Graph** aus Variablen (Knoten) und Pfeilen für Abhängigkeiten, mit einer Tabelle bedingter Wahrscheinlichkeiten pro Knoten. Ein Beispiel:

```
Baujahr ──► Normgeneration ──► Bauweise
   │                              │
   ▼                              ▼
Zustand ◄── Unterhalt         Einsturz ◄── Hochwasser
   │                              ▲
   └──────────────────────────────┘
Überführung Wasser ──► Kolk ──────┘
```

**Was kann man damit machen?**

- **Korrelationen ursächlich abbilden:** Statt Faktoren blind zu multiplizieren, modelliert man, *warum* Alter und Zustand zusammenhängen. Doppelzählungen werden so explizit vermieden.
- **In beide Richtungen schliessen:**
  - Prognose: Brücke mit Zustand 4, über Wasser → P(Einsturz)?
  - Diagnose: Brücke ist eingestürzt → welche Ursache ist am wahrscheinlichsten?
- **Was-wäre-wenn:** Was bringt eine Sanierung von Zustand 4 auf 2? Das wäre ideal für die Idee mit dem Betreiber-Werkzeug.

**Grenzen:**

- Die Struktur, also die Pfeile, muss man festlegen oder aus Daten lernen; beides ist anspruchsvoll.
- Stetige Grössen müssen meist in Klassen eingeteilt werden.
- Mit vielen Knoten und Zuständen werden die Tabellen gross, und es braucht viele Daten.

In Python geht das mit `pgmpy`. Bayes'sche Netze sind in der Zuverlässigkeitsforschung verbreitet. Für eine Bachelorarbeit eignen sie sich eher als *Zusatzteil*, nicht als Kern.

---

## 3. Überlebensanalyse und Cox-Modell

### Was ist es?

Statistik für die Frage **„Wie lange dauert es bis zu einem Ereignis?“** Sie kommt aus der Medizin (Zeit bis zum Tod), passt aber genau auf „Zeit bis zum Einsturz“.

Die Grundbegriffe:

- **Überlebensfunktion S(t):** Anteil der Brücken, die das Alter t erreichen, ohne einzustürzen.
- **Hazard h(t):** momentane Einsturzrate im Alter t, sofern die Brücke bis dahin überlebt hat. Das ist P_c pro Jahr, aber als Funktion des Alters.
- **Zensierung:** Die zentrale Idee. Die meisten Brücken stürzen nie ein, und viele werden abgebrochen oder ersetzt. Sie zählen nicht als Einsturz, sondern als „bis Alter X beobachtet, dann nicht mehr“. Die Überlebensanalyse nutzt diese Information korrekt.

**Cox-Modell:**

**h(t | x) = h₀(t) · exp(β₁x₁ + β₂x₂ + …)**

- **h₀(t)** ist der Grundverlauf über das Alter. Er wird *nicht* vorgegeben, sondern aus den Daten bestimmt.
- **exp(β)** ist die *Hazard Ratio*, also wieder ein multiplikativer K-Faktor.

### Was kann man damit machen?

- **Die Altersfunktion H2 ersetzen:** Statt einer vorgegebenen Alterskurve und der festen Gewichtung 0,7·H1 + 0,3·H2 liefert man den Altersverlauf direkt aus den Daten.
- **Zeitabhängige Merkmale:** Die Zustandsnote ändert sich jedes Jahr im NBI, und das Cox-Modell kann das abbilden.
- **Konkurrierende Risiken:** Getrennte Modelle pro Ursache (Kolk, Überlast, Anprall) zeigen, für welche Ursachen das Alter überhaupt eine Rolle spielt. Cook findet: nur bei Verschlechterung und Überlast.

### Fallstricke

- **Linkstrunkierung:** Die Beobachtung beginnt 1992, aber eine Brücke von 1930 ist dann schon 62 Jahre alt. Sie darf erst ab Alter 62 „ins Risiko“ eintreten, sonst wird die Rate verfälscht. Das nennt man *delayed entry*.
- **Proportional-Hazards-Annahme:** Das Modell nimmt an, dass ein Faktor über alle Alter gleich wirkt. Das muss man prüfen, z. B. mit Schoenfeld-Residuen.

In Python geht das mit `lifelines`.

### Der Zusammenhang

Eine Poisson-Regression mit Altersklassen und Brückenjahren als Offset ist mathematisch fast dasselbe wie ein Überlebensmodell (das „stückweise exponentielle Modell“). Man muss sich also nicht für ein Lager entscheiden: Poisson ist der einfache Einstieg, Cox die verfeinerte Sicht auf das Alter, und Bayes ist eine Art, beide zu schätzen.

---

## 4. Und Machine Learning?

Ja, aber mit klarer Rolle. Proske selbst hat die IABSE-Einsturzdatenbank mit KI/ML ausgewertet (Beton- und Stahlbetonbau 2023). Das Paper liegt bereits in `reference/literature/`.

### Was ML gut kann

- **Nichtlineare Zusammenhänge und Interaktionen automatisch finden,** z. B. mit Random Forest oder Gradient Boosting (XGBoost).
- **Wichtigkeit der Merkmale bestimmen:** Mit SHAP-Werten lässt sich zeigen, wie stark jedes Merkmal die Vorhersage beeinflusst. Das kann man mit den K-Faktoren vergleichen.

### Probleme in diesem Fall

- **Extrem seltene Ereignisse:** Ein paar hundert Einstürze stehen Millionen von Brückenjahren gegenüber. ML neigt dazu, einfach „nie Einsturz“ vorherzusagen, und lernt bei so wenigen Fällen leicht Rauschen auswendig.
- **Kein direktes K:** Man bekommt Vorhersagen, keine interpretierbaren Faktoren. Für das Faktormodell ist das ein Rückschritt.
- **Wahrscheinlichkeiten nicht kalibriert:** Ein Klassifikator liefert Werte, die man erst in echte Einsturzraten umrechnen müsste.

### Wo ML sinnvoller ist

1. **Als Benchmark:** Erreicht das einfache Faktormodell fast die gleiche Vorhersagegüte wie XGBoost? Dann ist das ein starkes Argument *für* das Faktormodell. Bewerten würde man mit Brier-Score und Kalibrierungsdiagramm statt Genauigkeit, weil die Klassen so ungleich verteilt sind.
2. **Für die Datenaufbereitung:**
   - **Fehlende Angaben schätzen:** z. B. Baustoff oder Überführung in den ASTRA-Lücken aus den anderen Merkmalen. Damit ersetzt man die Strafwerte durch begründete Schätzungen. Das passt direkt zu den offenen Punkten aus der Projektarbeit.
   - **Einstürze dem NBI zuordnen:** Fuzzy-Matching oder Textvergleich der NYSDOT-Einträge (Strasse, Gewässer, Ort) mit dem NBI. Genau diese Handarbeit war der Engpass bei Wirkijowski & Moon.

---

## Übersicht

| Methode | Beantwortet | Liefert | Aufwand |
|---|---|---|---|
| Poisson-GLM | Welche Faktoren, wie stark, bereinigt? | K-Faktoren mit Konfidenzintervallen | niedrig bis mittel |
| Bayes-Aktualisierung (hierarchisch) | Wie ändern Daten die Proske-Faktoren? Ländervergleich bei wenig Daten | Posterior-Verteilung der K-Faktoren | mittel bis hoch |
| Bayes'sches Netz | Warum hängen Faktoren zusammen? Was-wäre-wenn | Ursächliches Modell, Szenarien | hoch |
| Cox-Modell | Wie entwickelt sich die Rate mit dem Alter, je Ursache? | Hazard Ratios, Altersverlauf statt H2 | mittel |
| ML (XGBoost, SHAP) | Übersieht das Faktormodell etwas Wichtiges? | Benchmark, fehlende Daten ergänzen, Zuordnung | mittel |

Vorschlag für den Aufbau einer Bachelorarbeit:

- **Kern:** Poisson-GLM, gemeinsam geschätzt.
- **Vertiefung:** Bayes'sche Aktualisierung mit den Proske-Werten als Prior, optional hierarchisch für den Ländervergleich.
- **Zusatz:** ML als Benchmark oder als Werkzeug für die Datenaufbereitung.

Cox und Bayes'sche Netze wären schöne Ausblicke, aber für ein Semester zu viel auf einmal.

---

## 5. Methoden kombinieren

Die Methoden sind keine Kette, bei der jede Stufe die nächste braucht. Sie sind eher **verschiedene Blickwinkel auf dieselben Daten**, und ein Teil davon baut tatsächlich aufeinander auf.

### Wie sie zusammenhängen

- **Poisson-GLM und Bayes** sind kein Entweder-oder. Bayes ist eine andere *Art, dasselbe Modell zu schätzen*. Das Modell bleibt gleich (log λ = β₀ + β₁·Stahl + …); einmal wird es klassisch geschätzt, einmal mit Prior. Das ist eine natürliche Abfolge.
- **Poisson und Cox** sind nahe Verwandte. Ein Poisson-Modell mit Altersklassen ist fast ein Überlebensmodell. Das Cox-Modell ist die Verfeinerung, wenn speziell der Altersverlauf interessiert.
- **ML** steht daneben, nicht darauf. Es dient als Vergleich („findet ein flexibles Modell mehr?“) oder als Werkzeug davor, etwa um Einstürze dem NBI zuzuordnen oder fehlende Werte zu schätzen.
- **Bayes'sche Netze** sind ein eigener Modelltyp. Sie lassen sich nicht einfach an die anderen anhängen.

### Sinnvolle Reihenfolge

1. **Daten aufbereiten:** Einstürze dem NBI zuordnen (eventuell mit ML) und Brückenjahre berechnen.
2. **Beschreibende Auswertung:** einfache Raten pro Gruppe, wie Cook (2014) es gemacht hat.
3. **Poisson-GLM, klassisch:** Alle Faktoren gemeinsam schätzen. Das ist der Kern, und er ist schon für sich ein Ergebnis.
4. **Dasselbe Modell mit Bayes:** Proske-Werte als Prior, danach vergleichen: Wie stark verschieben die Daten die Faktoren?
5. **Erweiterungen, je nach Zeit:**
   - hierarchisch für Bundesstaaten und die Schweiz
   - getrennte Modelle pro Ursache, um den Altersverlauf wie in der Überlebensanalyse zu untersuchen
   - ML als Benchmark

Der Vorteil dieser Abfolge: Jede Stufe ist ein abgeschlossenes Ergebnis. Wird die Zeit knapp, hört man nach Stufe 3 oder 4 auf und hat trotzdem eine vollständige Arbeit.

### Worauf achten

**1. Daten nicht doppelt verwenden.** Das ist hier ein echtes Problem. K_9 stammt aus Taricska (2014), und Taricska beruht auf der NYSDOT-Datenbank. Nimmt man K_9 als Prior und aktualisiert ihn dann mit NYSDOT-Daten, zählen dieselben Einstürze zweimal. Das Ergebnis wirkt dann sicherer, als es ist. Dasselbe gilt für K_6 aus Cook (2014). Mögliche Auswege:

- einen bewusst breiten, „schwach informativen“ Prior verwenden
- die Daten zeitlich aufteilen: Prior aus der Zeit bis 2012 (Taricska), Aktualisierung mit späteren Einstürzen
- als Sensitivitätsanalyse zeigen, wie stark das Ergebnis vom Prior abhängt

**2. Nicht so lange Modelle probieren, bis eines „passt“.** Vor der Auswertung festlegen, welches das Hauptmodell ist, und die anderen als Vergleich oder Robustheitsprüfung zeigen. Sonst findet man bei wenigen hundert Einstürzen fast immer irgendeinen „signifikanten“ Effekt.

**3. Modelle fair vergleichen.** Varianten nur mit klaren Kriterien nebeneinanderstellen:

- Informationskriterien (AIC bei klassischer Schätzung, WAIC bei Bayes)
- Kreuzvalidierung, also schätzen auf einem Teil der Daten und prüfen auf dem Rest

Ein einfaches Modell, das fast so gut ist wie ein komplexes, ist für die Praxis meist das bessere.

**Kurz:** Kombinieren ja. Am stärksten ist eine klare Hauptlinie (Poisson, dann Bayes) mit den anderen Methoden als Prüfung und Ergänzung, nicht fünf gleichwertige Methoden nebeneinander.

## Zum Einlesen

- *An Introduction to Statistical Learning* (James et al., gratis online): GLM und ML.
- *Statistical Rethinking* (McElreath): Bayes, sehr anschaulich.
- *Survival Analysis: A Self-Learning Text* (Kleinbaum & Klein): Cox-Modell.
