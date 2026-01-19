# Bewertungskriterien - n8n E-Mail-Klassifizierungs-Challenge

Dieses Dokument dient Evaluatoren als Leitfaden für die Bewertung der eingereichten Lösungen.

## Gesamtpunktzahl: 100 Punkte

Die Challenge wird in drei Hauptkategorien bewertet:

1. **Workflow-Design** (30 Punkte)
2. **Prompt Engineering** (35 Punkte)
3. **Datenverarbeitung** (35 Punkte)

**Bonus-Punkte**: Bis zu 15 zusätzliche Punkte für außergewöhnliche Leistungen

---

## 1. Workflow-Design (30 Punkte)

### 1.1 Logische Node-Struktur (10 Punkte)

**10 Punkte**: Exzellent
- Workflow folgt einer klaren, logischen Struktur
- Sinnvolle Aufteilung in einzelne Verarbeitungsschritte
- Nodes sind sinnvoll benannt (nicht "HTTP Request 1", sondern "Classify Email with OpenAI")
- Guter Datenfluss ohne unnötige Komplexität

**7-9 Punkte**: Gut
- Workflow ist größtenteils logisch strukturiert
- Kleinere Verbesserungsmöglichkeiten in der Organisation
- Meiste Nodes sind sinnvoll benannt

**4-6 Punkte**: Befriedigend
- Workflow funktioniert, aber Struktur ist verbesserungswürdig
- Einige Nodes sind unklar benannt
- Teilweise unnötige Komplexität

**0-3 Punkte**: Unzureichend
- Unstrukturierter, chaotischer Workflow
- Schwer nachvollziehbare Logik
- Nodes mit Standard-Namen belassen

### 1.2 Verwendung geeigneter n8n-Nodes (10 Punkte)

**10 Punkte**: Exzellent
- Optimale Node-Auswahl für jeden Schritt
- Effiziente Nutzung von n8n-Features (z.B. Split in Batches, Merge, Code)
- Keine unnötigen oder redundanten Nodes

**7-9 Punkte**: Gut
- Passende Nodes gewählt
- Einzelne suboptimale Entscheidungen, aber funktional

**4-6 Punkte**: Befriedigend
- Funktioniert, aber es gibt bessere Node-Alternativen
- Umständliche Lösungen für einfache Probleme

**0-3 Punkte**: Unzureichend
- Falsche Node-Typen verwendet
- Offensichtliche Fehler in der Node-Auswahl

### 1.3 Übersichtlichkeit und Dokumentation (10 Punkte)

**10 Punkte**: Exzellent
- Workflow ist visuell übersichtlich (Nodes gut angeordnet)
- Sticky Notes zur Dokumentation komplexer Bereiche
- Kommentare in Code-Nodes
- SOLUTION.md erklärt Designentscheidungen klar

**7-9 Punkte**: Gut
- Workflow ist verständlich
- Grundlegende Dokumentation vorhanden
- SOLUTION.md vorhanden und hilfreich

**4-6 Punkte**: Befriedigend
- Workflow funktioniert, aber schwer zu lesen
- Minimale oder unklare Dokumentation
- SOLUTION.md ist sehr knapp

**0-3 Punkte**: Unzureichend
- Chaotischer, unübersichtlicher Workflow
- Keine Dokumentation
- SOLUTION.md fehlt oder ist nicht hilfreich

---

## 2. Prompt Engineering (35 Punkte)

### 2.1 Korrekte Klassifizierung (15 Punkte)

**Bewertung basiert auf Accuracy-Metriken:**

**15 Punkte**: Exzellent (>85% Accuracy)
- Kategorie-Accuracy > 85%
- Priorität-Accuracy > 80%
- Sentiment-Accuracy > 90%

**12-14 Punkte**: Sehr gut (75-85% Accuracy)
- Kategorie-Accuracy 75-85%
- Priorität-Accuracy 70-80%
- Sentiment-Accuracy 85-90%

**9-11 Punkte**: Gut (65-75% Accuracy)
- Kategorie-Accuracy 65-75%
- Gute Ergebnisse, aber Optimierungspotenzial

**6-8 Punkte**: Befriedigend (50-65% Accuracy)
- Funktioniert grundsätzlich
- Viele Fehler, aber Ansatz ist erkennbar

**0-5 Punkte**: Unzureichend (<50% Accuracy)
- Klassifizierung funktioniert kaum
- Offensichtliche Probleme im Prompt-Design

### 2.2 Effektive Datenextraktion (10 Punkte)

**10 Punkte**: Exzellent
- Alle geforderten Informationen werden extrahiert
- Extraktion ist präzise und zuverlässig
- Gute Handhabung fehlender Informationen

**7-9 Punkte**: Gut
- Meiste Informationen werden extrahiert
- Kleinere Fehler oder Ungenauigkeiten

**4-6 Punkte**: Befriedigend
- Grundlegende Extraktion funktioniert
- Viele Felder bleiben leer oder sind ungenau

**0-3 Punkte**: Unzureichend
- Extraktion funktioniert kaum
- Wichtige Informationen fehlen

### 2.3 Prompt-Qualität und Struktur (10 Punkte)

**10 Punkte**: Exzellent
- Klar strukturierter, präziser Prompt
- System Message und User Message sinnvoll genutzt
- JSON-Output korrekt spezifiziert
- Few-Shot Examples verwendet (falls sinnvoll)
- Kategorien explizit definiert

**7-9 Punkte**: Gut
- Solider Prompt mit klaren Anweisungen
- JSON-Format spezifiziert
- Kategorien definiert

**4-6 Punkte**: Befriedigend
- Prompt ist funktional, aber generisch
- Keine klare Struktur
- Output-Format nicht optimal definiert

**0-3 Punkte**: Unzureichend
- Sehr einfacher, unstrukturierter Prompt
- Keine klaren Anweisungen
- Output-Format unklar

---

## 3. Datenverarbeitung (35 Punkte)

### 3.1 Korrekte Datentransformation (10 Punkte)

**10 Punkte**: Exzellent
- Daten werden korrekt zwischen Nodes transformiert
- Saubere JSON-Struktur
- Fehlerfreie Mapping von Input zu Output
- Gute Code-Qualität in Code-Nodes

**7-9 Punkte**: Gut
- Transformation funktioniert größtenteils
- Kleinere Fehler oder Ineffizienzen

**4-6 Punkte**: Befriedigend
- Grundlegende Transformation funktioniert
- Mehrere Probleme oder unnötig komplexe Lösungen

**0-3 Punkte**: Unzureichend
- Transformation fehlerhaft
- Daten gehen verloren oder sind falsch strukturiert

### 3.2 PostgreSQL Integration (10 Punkte)

**10 Punkte**: Exzellent
- Alle Daten werden korrekt in DB gespeichert
- Beide Tabellen werden genutzt (`classified_emails` + `validation_results`)
- Korrekte Datenmappings
- Efficient Batch-Inserts (falls implementiert)

**7-9 Punkte**: Gut
- Daten werden gespeichert
- Kleinere Probleme im Schema-Mapping

**4-6 Punkte**: Befriedigend
- Grundlegende Speicherung funktioniert
- Nicht alle Felder werden befüllt
- Nur eine Tabelle wird genutzt

**0-3 Punkte**: Unzureichend
- DB-Integration funktioniert nicht oder kaum
- Viele fehlende oder falsche Daten

### 3.3 Validierung und Error-Handling (5 Punkte)

**5 Punkte**: Exzellent
- Error-Handling mit Try-Catch implementiert
- Robuste Fehlerbehandlung bei API-Fehlern
- Logging von Fehlern

**3-4 Punkte**: Gut
- Grundlegendes Error-Handling vorhanden
- Workflow bricht bei Fehlern nicht ab

**1-2 Punkte**: Befriedigend
- Minimales Error-Handling
- Workflow ist anfällig für Fehler

**0 Punkte**: Unzureichend
- Kein Error-Handling implementiert

### 3.4 Pipeline-Qualität Evaluierung ⭐ (10 Punkte)

**10 Punkte**: Exzellent
- Vollständige Validierung implementiert
- Mehrere Metriken berechnet (Accuracy, Precision, Recall)
- Ergebnisse in `validation_results` Tabelle gespeichert
- Per-Category Breakdown (z.B. Confusion Matrix)
- Visualisierung oder detaillierte Dokumentation

**7-9 Punkte**: Sehr gut
- Accuracy für alle Klassifizierungen berechnet
- Ergebnisse dokumentiert (DB oder JSON)
- Vergleich mit Ground Truth funktioniert

**4-6 Punkte**: Gut
- Grundlegende Accuracy-Berechnung
- Mindestens Category-Accuracy implementiert
- Ergebnisse vorhanden, aber nicht optimal dokumentiert

**1-3 Punkte**: Befriedigend
- Sehr einfache Validierung
- Nur manuelle Überprüfung oder unvollständige Implementierung

**0 Punkte**: Unzureichend
- Keine Validierung implementiert

---

## Bonus-Punkte (bis zu 15 Punkte)

Zusätzliche Punkte für außergewöhnliche Leistungen:

### Innovative Lösungen (+3-5 Punkte)
- Kreative Ansätze zur Problemlösung
- Nutzung fortgeschrittener n8n-Features
- Besonders elegante oder effiziente Workflows

### Besonders robustes Error-Handling (+2-4 Punkte)
- Retry-Mechanismen für API-Calls
- Detailliertes Logging
- Graceful Degradation

### Automatisierung/Batch-Processing (+2-3 Punkte)
- Effiziente Batch-Verarbeitung
- Optimierte API-Nutzung (z.B. weniger Calls)

### Herausragende Dokumentation (+2-3 Punkte)
- Sehr detaillierte SOLUTION.md
- Code-Kommentare
- Visualisierungen oder Diagramme

### Zusätzliche Features (+1-3 Punkte)
- Suggested Response Templates
- Confusion Matrix
- Dashboard oder Reporting
- Custom Error Messages

---

## Punkteverteilung-Übersicht

| Kategorie                          | Punkte |
|------------------------------------|--------|
| **1. Workflow-Design**             | 30     |
| 1.1 Logische Node-Struktur         | 10     |
| 1.2 Verwendung geeigneter Nodes    | 10     |
| 1.3 Übersichtlichkeit & Doku       | 10     |
| **2. Prompt Engineering**          | 35     |
| 2.1 Korrekte Klassifizierung       | 15     |
| 2.2 Effektive Datenextraktion      | 10     |
| 2.3 Prompt-Qualität                | 10     |
| **3. Datenverarbeitung**           | 35     |
| 3.1 Datentransformation            | 10     |
| 3.2 PostgreSQL Integration         | 10     |
| 3.3 Error-Handling                 | 5      |
| 3.4 Pipeline-Evaluierung ⭐         | 10     |
| **Gesamt**                         | **100**|
| **Bonus**                          | +15    |

---

## Bewertungsskala (Gesamt)

| Punkte      | Bewertung           | Beschreibung                                    |
|-------------|---------------------|-------------------------------------------------|
| 90-115      | Exzellent ⭐⭐⭐        | Außergewöhnliche Leistung, weit über Erwartungen |
| 75-89       | Sehr gut ⭐⭐         | Sehr gute Umsetzung, wenige Verbesserungspunkte |
| 60-74       | Gut ⭐               | Solide Lösung, erfüllt alle Anforderungen       |
| 45-59       | Befriedigend        | Grundlegende Umsetzung, wichtige Lücken         |
| 0-44        | Unzureichend        | Erhebliche Mängel, Anforderungen nicht erfüllt  |

---

## Bewertungshinweise für Evaluatoren

### Vor der Bewertung

1. **Workflow importieren** in eigene n8n-Instanz
2. **SOLUTION.md lesen** für Kontext
3. **Workflow ausführen** mit Sample-Daten
4. **Datenbank überprüfen** für gespeicherte Ergebnisse

### Während der Bewertung

- Seien du fair und objektiv
- Berücksichtige den Junior-Level
- Achte auf Problemlösungsansatz, nicht nur Perfektion
- Dokumentation und Reflexion zählen

### Konstruktives Feedback

Gib immer Feedback zu:
- **Stärken**: Was hat besonders gut funktioniert?
- **Verbesserungspotenzial**: Was könnte optimiert werden?
- **Lernempfehlungen**: Welche Konzepte sollten vertieft werden?

### Zeitmanagement berücksichtigen

Denke daran:
- Kandidaten hatten 2-3 Stunden Zielzeit
- Nicht alle Nice-to-Haves sind erforderlich
- Priorisierung ist wichtiger als Vollständigkeit

---

## Häufige Problemfelder

### Red Flags (Abzug)
- Hardcoded API Keys im Workflow
- Keine Validierung implementiert
- Workflow funktioniert nicht
- Keine Dokumentation

### Positive Indikatoren (Bonus)
- Durchdachte Fehlerbehandlung
- Klare Dokumentation des Denkprozesses
- Kreative Validierungsansätze
- Ehrliche Reflexion über Limitierungen

---

## Template für Feedback

```markdown
# Bewertung - [Kandidatenname]

## Gesamtpunktzahl: XX/100 (+X Bonus) = XX/115

### 1. Workflow-Design (XX/30)
- Logische Struktur: X/10
- Node-Auswahl: X/10
- Dokumentation: X/10

**Feedback:**
[...]

### 2. Prompt Engineering (XX/35)
- Klassifizierung: X/15
- Datenextraktion: X/10
- Prompt-Qualität: X/10

**Metrics:**
- Category Accuracy: XX%
- Priority Accuracy: XX%
- Sentiment Accuracy: XX%

**Feedback:**
[...]

### 3. Datenverarbeitung (XX/35)
- Transformation: X/10
- PostgreSQL: X/10
- Error-Handling: X/5
- Validierung: X/10

**Feedback:**
[...]

### Bonus-Punkte: +X
**Begründung:**
[...]

## Stärken
1. [...]
2. [...]

## Verbesserungspotenzial
1. [...]
2. [...]

## Empfehlungen
- [...]

## Gesamteindruck
[...]
```

---

**Stand**: 2026-01-18
**Version**: 1.0
