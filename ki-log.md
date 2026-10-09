# KI-Log

Fortlaufende Dokumentation der KI-Unterstützung in dieser Projektarbeit.
Pro Tag und Thema ein Eintrag; kleinere Ergänzungen zum selben Thema werden im bestehenden Eintrag nachgetragen.

| Datum | Werkzeug | Wofür eingesetzt? | Was übernommen/verändert? | Wie geprüft? |
|---|---|---|---|---|
| 2026-09-24 | Claude Opus 5.5 (claude.ai) | Erklärung des Papers Proske & Sarokhan (2026): Methode, Erkenntnisse, Übertragbarkeit auf NBI-Daten | Als Verständnisgrundlage genutzt; Hinweise zu NBI-Feldern noch nicht verifiziert | Abgleich mit Originalpaper; NBI-Felder im FHWA Coding Guide zu prüfen |
| 2026-09-24 | Claude Opus 5.5 (claude.ai) | Analyse von `KUBA.py`; Step-by-step To-do-Liste und erste Kapitelstruktur für den Bericht | Grundlage für `todo.md` und `aufbau.md`; Fokus auf Einsturzwahrscheinlichkeit ohne finanzielles Risiko angepasst | Durchsicht durch Student; Abgleich mit Themeneingabe und Rücksprache Betreuer ausstehend |
| 2026-09-24 | Claude Opus 5.5 (claude.ai) | Erstellung der Repo-Dateien `todo.md`, `aufbau.md`, `ki-log.md`, `CLAUDE.md` (Regeln für Typst, Python, KI-Log, Git) | Vorgaben des Studenten umgesetzt (ein Satz pro Zeile, englische Kommentare, Commits/Push durch Student) | Durchsicht durch Student |
| 2026-09-24 | Claude Code (Sonnet 5) | Kapitel „KI-Hilfsmittelverzeichnis" mit Tabelle in `typst/vorlage/bfh.typ` ergänzt | Tabelle neu; Einrückung der Liste in der Selbständigkeitserklärung korrigiert (behob einen Compile-Fehler), Text unverändert | `typst compile` fehlerfrei, gerenderte Seite visuell geprüft |
| 2026-09-24 | Claude Code (Opus 5.5) | Abgleich von `CLAUDE.md` und `todo.md` mit KUBA-Code und Themeneingabe; `.gitignore` angepasst; `annahmen.md` erstellt | Formel und Faktorliste präzisiert, Regel „fehlende Faktoren = 1" korrigiert (KUBA nutzt ungünstigste Defaults), KUBA-Annahmen als A01–A12 erfasst, `data/` und `reference/` von Git ausgeschlossen, Ordner `redults/` → `results/` | Annahmen gegen `BridgeRisks.py`/`KUBA.py` geprüft, `git status --ignored` geprüft; ausstehend: Bestätigung der Annahmen durch Betreuer |
| 2026-10-09 | Claude Code (Opus 5.5) | Entscheide des Studenten in `todo.md` und `annahmen.md` nachgeführt; NBI-Rohdatei gesichtet; Erklärung zu K_11 Robustheit | A10 (K_13 = 1) angepasst, A13 (NBI 2024, alle Staaten) und A14 (nur ASTRA) neu; Kennzahlen der Rohdatei in `todo.md` eingetragen | Rohdatei mit Python ausgezählt (Spalten, Zeilen, State Codes, Record Types, Durchlässe); ausstehend: State Codes der Territorien und Feldbedeutungen im Coding Guide nachschlagen |
