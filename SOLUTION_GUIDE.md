# Musterlösung - n8n E-Mail-Klassifizierungs-Challenge

**Hinweis für Evaluatoren**: Dies ist eine Referenz-Lösung. Kandidaten können unterschiedliche (und durchaus valide) Ansätze wählen. Bewerte Kreativität und Problemlösungsfähigkeit!

---

## Lösungsübersicht

Die Musterlösung demonstriert einen robusten, gut strukturierten Workflow mit:
- Effizienter OpenAI-Integration
- Vollständiger Validierung gegen Ground-Truth
- Error-Handling
- Strukturierter Datenspeicherung

**Geschätzte Entwicklungszeit**: 2-3 Stunden für Junior-Level

---

## Workflow-Architektur

### High-Level Struktur

```
1. Manual Trigger
   ↓
2. Read Email Data (JSON File)
   ↓
3. Parse JSON
   ↓
4. Split In Batches (10 items) - Optional für API-Limits
   ↓
5. Loop über E-Mails
   ↓
6. OpenAI Classification
   ↓
7. Set Node - Daten transformieren
   ↓
8. PostgreSQL - In classified_emails speichern
   ↓
9. Code Node - Validation Metriken berechnen
   ↓
10. PostgreSQL - Validation Results speichern
```

### Detaillierte Node-Beschreibung

#### 1. Manual Trigger
- **Node-Typ**: Manual Trigger
- **Zweck**: Workflow manuell starten
- **Konfiguration**: Standard

#### 2. Read Email Data
- **Node-Typ**: Read Binary File
- **Zweck**: sample_emails.json einlesen
- **Konfiguration**:
  - File Path: `/data/sample_emails.json`
  - Property Name: `data`

#### 3. Parse JSON
- **Node-Typ**: Code Node (oder JSON Node)
- **Zweck**: JSON String in Objekte konvertieren
- **Code**:
```javascript
const jsonData = JSON.parse(items[0].binary.data.data.toString());
return jsonData.map(email => ({ json: email }));
```

#### 4. Split In Batches (Optional)
- **Node-Typ**: Split In Batches
- **Zweck**: Rate Limiting für OpenAI API
- **Konfiguration**:
  - Batch Size: 10
  - Options: Reset

#### 5. OpenAI Classification
- **Node-Typ**: OpenAI
- **Resource**: Chat
- **Konfiguration**:
  - Model: gpt-3.5-turbo (oder gpt-4)
  - System Message: (siehe unten)
  - User Message: (siehe unten)

**System Message (Beispiel)**:
```
You are an AI assistant specialized in customer support email classification.

Your task is to analyze customer support emails and provide:
1. Category classification
2. Priority assessment
3. Sentiment analysis
4. Information extraction

Always respond with valid JSON in the following format:
{
  "category": "Technical Support|Billing|General Inquiry|Product Question|Account Issue",
  "priority": "Low|Medium|High|Critical",
  "sentiment": "Positive|Neutral|Negative",
  "customer_name": "extracted name or null",
  "product_reference": "extracted product/service or null",
  "problem_summary": "1-2 sentence summary"
}

Be accurate and consistent in your classifications.
```

**User Message (Expression)**:
```javascript
`Analyze the following customer support email:

Subject: {{ $json.subject }}

Body:
{{ $json.body }}

Classify this email and extract relevant information.`
```

#### 6. Set Node - Data Transformation
- **Node-Typ**: Set
- **Zweck**: OpenAI Response mit Original-Daten kombinieren
- **Konfiguration**:

```javascript
// Values to Set:
email_id: {{ $('Loop Over Items').item.json.email_id }}
email_subject: {{ $('Loop Over Items').item.json.subject }}
email_body: {{ $('Loop Over Items').item.json.body }}

// Parse OpenAI response
openai_response: {{ JSON.parse($json.message.content) }}

// Predictions
predicted_category: {{ JSON.parse($json.message.content).category }}
predicted_priority: {{ JSON.parse($json.message.content).priority }}
predicted_sentiment: {{ JSON.parse($json.message.content).sentiment }}

// Ground Truth
actual_category: {{ $('Loop Over Items').item.json.ground_truth.category }}
actual_priority: {{ $('Loop Over Items').item.json.ground_truth.priority }}

// Extracted Info
customer_name: {{ JSON.parse($json.message.content).customer_name }}
product_reference: {{ JSON.parse($json.message.content).product_reference }}
problem_summary: {{ JSON.parse($json.message.content).problem_summary }}

// Meta
openai_model: gpt-3.5-turbo
```

#### 7. PostgreSQL - Save Classifications
- **Node-Typ**: Postgres
- **Operation**: Insert
- **Table**: classified_emails
- **Konfiguration**:
  - Columns: Alle Felder aus Set Node
  - Return Fields: *

#### 8. Code Node - Calculate Validation Metrics
- **Node-Typ**: Code
- **Zweck**: Accuracy berechnen
- **Code**:

```javascript
// Alle verarbeiteten E-Mails sammeln
const allItems = $('PostgreSQL - Save').all();

let categoryCorrect = 0;
let priorityCorrect = 0;
let sentimentCorrect = 0;
const totalSamples = allItems.length;

// Vergleich mit Ground Truth
for (const item of allItems) {
  if (item.json.predicted_category === item.json.actual_category) {
    categoryCorrect++;
  }
  if (item.json.predicted_priority === item.json.actual_priority) {
    priorityCorrect++;
  }
  // Sentiment hat kein Ground Truth in diesem Dataset
}

const categoryAccuracy = categoryCorrect / totalSamples;
const priorityAccuracy = priorityCorrect / totalSamples;

const runId = `run_${new Date().getTime()}`;

// Ergebnisse als Array für DB
return [
  {
    json: {
      run_id: runId,
      metric_name: 'category_accuracy',
      metric_value: categoryAccuracy,
      total_samples: totalSamples,
      correct_predictions: categoryCorrect
    }
  },
  {
    json: {
      run_id: runId,
      metric_name: 'priority_accuracy',
      metric_value: priorityAccuracy,
      total_samples: totalSamples,
      correct_predictions: priorityCorrect
    }
  },
  {
    json: {
      run_id: runId,
      metric_name: 'overall_accuracy',
      metric_value: (categoryAccuracy + priorityAccuracy) / 2,
      total_samples: totalSamples,
      correct_predictions: Math.round((categoryCorrect + priorityCorrect) / 2)
    }
  }
];
```

#### 9. PostgreSQL - Save Validation Results
- **Node-Typ**: Postgres
- **Operation**: Insert
- **Table**: validation_results
- **Konfiguration**:
  - Columns: Alle Felder aus Code Node

---

## Prompt Engineering - Best Practices

### 1. Strukturierung

**Warum JSON Output?**
- Einfach zu parsen
- Konsistentes Format
- Fehlerreduktion

**System vs User Message:**
- System: Rollendefinition, Format-Vorgaben
- User: Konkrete Aufgabe, Email-Content

### 2. Kategorien explizit definieren

❌ **Schlecht**: "Classify this email"
✅ **Gut**: "Classify into: Technical Support|Billing|General Inquiry|Product Question|Account Issue"

### 3. Few-Shot Learning (Optional)

Für höhere Accuracy können Beispiele hinzugefügt werden:

```
Example 1:
Subject: Can't log into my account
Body: I've been trying to log in for the past hour...
→ Category: Account Issue, Priority: High, Sentiment: Negative

Example 2:
Subject: Question about pricing
Body: I'm interested in your Premium plan...
→ Category: Billing, Priority: Medium, Sentiment: Neutral
```

### 4. Extraction-Hinweise

```
Extract customer name from:
- Signature
- "My name is..."
- Email greeting
If not found, return null.
```

---

## Erwartete Metriken

### Realistische Zielwerte (GPT-3.5-Turbo)

| Metrik                  | Zielwert | Gut       | Exzellent |
|-------------------------|----------|-----------|-----------|
| Category Accuracy       | >75%     | 75-85%    | >85%      |
| Priority Accuracy       | >70%     | 70-80%    | >80%      |
| Sentiment Accuracy      | >85%     | 85-92%    | >92%      |
| Overall Accuracy        | >75%     | 75-85%    | >85%      |

### Faktoren für niedrige Accuracy

1. **Ambige E-Mails**: Manche E-Mails können mehreren Kategorien zugeordnet werden
2. **Ground-Truth-Qualität**: Dataset-Labels sind nicht immer perfekt
3. **Prompt-Formulierung**: Unterschiedliche Prompts → unterschiedliche Ergebnisse
4. **Model-Varianz**: Gleicher Prompt kann leicht unterschiedliche Outputs liefern

**Wichtig**: Auch 70% Accuracy ist für diese Challenge akzeptabel, wenn der Ansatz solide ist!

---

## Error Handling - Implementierung

### Try-Catch Node hinzufügen

```javascript
// In OpenAI Node: Error Handling
try {
  // OpenAI Call
} catch (error) {
  return [{
    json: {
      error: true,
      error_message: error.message,
      email_id: $json.email_id
    }
  }];
}
```

### Retry-Mechanismus

**Node-Typ**: HTTP Request Node (falls OpenAI Node kein Retry hat)
- Retry On Fail: true
- Max Tries: 3
- Wait Between Tries: 1000ms

---

## Performance-Optimierungen

### 1. Batch Processing

Statt 100 einzelne API-Calls:
- Split In Batches (10 Emails)
- Warte 1 Sekunde zwischen Batches

### 2. Prompt-Optimierung

- Kürzere Prompts = schneller + günstiger
- Entferne unnötige Erklärungen
- Nutze JSON Schema (wenn verfügbar)

### 3. Model-Wahl

- **GPT-3.5-Turbo**: Schneller, günstiger, ausreichend für Klassifizierung
- **GPT-4**: Höhere Accuracy, aber langsamer und teurer

---

## Häufige Fehler und Lösungen

### Problem 1: JSON Parsing Fehler

**Fehler**: OpenAI gibt manchmal zusätzlichen Text zurück

**Lösung**:
```javascript
// Robustes JSON-Parsing
let response;
try {
  // Versuche, JSON aus der Response zu extrahieren
  const content = $json.message.content;
  const jsonMatch = content.match(/\{[\s\S]*\}/);
  response = JSON.parse(jsonMatch ? jsonMatch[0] : content);
} catch (e) {
  // Fallback
  response = { category: "Unknown", priority: "Medium", sentiment: "Neutral" };
}
```

### Problem 2: Ground Truth Mapping

**Fehler**: Dataset-Kategorien ≠ OpenAI-Kategorien

**Lösung**: Normalisierung implementieren
```javascript
const categoryMapping = {
  "Technical Issue": "Technical Support",
  "Payment": "Billing",
  "Question": "General Inquiry"
};

const normalizedCategory = categoryMapping[actualCategory] || actualCategory;
```

### Problem 3: Rate Limits

**Fehler**: 429 Too Many Requests

**Lösung**:
- Split In Batches verwenden
- Wait Node zwischen Batches (1-2 Sekunden)
- Retry-Mechanismus

---

## Validierungs-Ansätze

### Ansatz 1: Simple Accuracy (Minimum)

```javascript
const correct = items.filter(item =>
  item.predicted_category === item.actual_category
).length;
const accuracy = correct / items.length;
```

### Ansatz 2: Multi-Metric (Empfohlen)

```javascript
// Category, Priority, Sentiment jeweils einzeln
const metrics = ['category', 'priority', 'sentiment'];
const results = {};

metrics.forEach(metric => {
  const correct = items.filter(item =>
    item[`predicted_${metric}`] === item[`actual_${metric}`]
  ).length;
  results[`${metric}_accuracy`] = correct / items.length;
});
```

### Ansatz 3: Per-Category Breakdown (Advanced)

```javascript
// Accuracy pro Kategorie
const categories = [...new Set(items.map(i => i.actual_category))];
const breakdown = {};

categories.forEach(cat => {
  const catItems = items.filter(i => i.actual_category === cat);
  const correct = catItems.filter(i => i.predicted_category === cat).length;
  breakdown[cat] = correct / catItems.length;
});
```

---

## Nice-to-Have Features

### 1. Suggested Response Template

```javascript
// In Code Node nach Classification
const templates = {
  "Technical Support": "Thank you for contacting our technical support...",
  "Billing": "Thank you for your billing inquiry...",
  "General Inquiry": "Thank you for reaching out..."
};

return {
  ...item,
  suggested_response: templates[item.predicted_category]
};
```

### 2. Confidence Score

Falls OpenAI Function Calling verwendet wird:
```javascript
{
  "category": "Technical Support",
  "category_confidence": 0.95,
  "priority": "High",
  "priority_confidence": 0.87
}
```

### 3. Confusion Matrix

```javascript
// Welche Kategorien werden verwechselt?
const confusionMatrix = {};

items.forEach(item => {
  const key = `${item.actual_category} -> ${item.predicted_category}`;
  confusionMatrix[key] = (confusionMatrix[key] || 0) + 1;
});
```

---

## Datenbank-Schema Nutzung

### Erwartete Tabellen-Inhalte

**classified_emails** (100 Rows erwartet):
```sql
SELECT
  email_id,
  predicted_category,
  actual_category,
  CASE WHEN predicted_category = actual_category THEN 'CORRECT' ELSE 'WRONG' END as result
FROM classified_emails
ORDER BY processed_at DESC;
```

**validation_results** (2-3 Rows erwartet):
```sql
SELECT
  metric_name,
  ROUND(metric_value::numeric, 4) as accuracy,
  correct_predictions,
  total_samples,
  created_at
FROM validation_results
ORDER BY created_at DESC;
```

---

## Testing und Debugging

### Schritt-für-Schritt Testing

1. **Teste mit 1 E-Mail**
   - Workflow ausführen
   - Output jeder Node prüfen
   - JSON-Format validieren

2. **Teste mit 5 E-Mails**
   - Batch-Processing überprüfen
   - Error-Handling testen

3. **Teste mit allen 100 E-Mails**
   - Performance beobachten
   - Rate Limits beachten

### Debugging-Tipps

**Sticky Notes verwenden:**
- Erkläre komplexe Nodes
- Dokumentiere Designentscheidungen

**Console Logs:**
```javascript
console.log('Processing email:', $json.email_id);
console.log('OpenAI Response:', $json.message.content);
```

**Execution Logs:**
- n8n UI → Executions
- Fehlerhafte Executions analysieren

---

## Dokumentation (SOLUTION.md)

### Empfohlene Struktur

```markdown
# Meine Lösung - E-Mail-Klassifizierung

## Ansatz
[Beschreibung deiner Strategie]

## Workflow-Aufbau
[Node-Struktur erklären]

## Prompt Engineering
[Verwendete Prompts zeigen]

## Validierung
[Wie du Accuracy berechnet haben]

## Ergebnisse
- Category Accuracy: XX%
- Priority Accuracy: XX%

## Herausforderungen
[Was war schwierig?]

## Kompromisse
[Wo haben du Abstriche gemacht?]

## Verbesserungsideen
[Mit mehr Zeit würde ich...]
```

---

## Zeitmanagement (2-3 Stunden)

### Empfohlener Zeitplan

- **00:00-00:15**: Setup & Datensatz-Download (15 min)
- **00:15-00:30**: Workflow-Grundstruktur (15 min)
- **00:30-01:15**: OpenAI Integration & Prompt Engineering (45 min)
- **01:15-01:45**: Datenbank-Integration (30 min)
- **01:45-02:30**: Validierung implementieren (45 min)
- **02:30-03:00**: Testing, Dokumentation, Polish (30 min)

**Prioritäten:**
1. Must-Haves zuerst
2. Validierung ist wichtig!
3. Nice-to-Haves nur wenn Zeit bleibt

---

## Zusammenfassung

### Kernpunkte einer guten Lösung

✅ **Workflow funktioniert** und verarbeitet alle E-Mails
✅ **Klassifizierung ist solide** (>70% Accuracy)
✅ **Validierung ist implementiert** und dokumentiert
✅ **Code ist lesbar** und gut strukturiert
✅ **Dokumentation ist klar** und erklärt Entscheidungen

### Was NICHT erwartet wird

❌ Perfekte 100% Accuracy
❌ Alle Nice-to-Have Features
❌ Production-ready Code mit umfassendem Error-Handling
❌ Optimierung bis ins letzte Detail

---

**Für Evaluatoren**: Erinnere dich, dass dies eine Junior-Level Challenge ist. Bewerte den Problemlösungsansatz und die Fähigkeit zu priorisieren, nicht nur das Endergebnis!

**Version**: 1.0
**Stand**: 2026-01-18
