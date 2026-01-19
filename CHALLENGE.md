# n8n E-Mail Postfach System - Challenge

## 📋 Aufgabenstellung

### Das Szenario

Du arbeitest für ein wachsendes Software-Unternehmen (SaaS), das täglich hunderte von Kunden-E-Mails erhält. Das Customer Support Team ist überlastet und benötigt ein **intelligentes E-Mail-Postfach-System**, das:

1. Eingehende E-Mails **automatisch klassifiziert**
2. E-Mails **strukturiert im Postfach ablegt**
3. **Automatische Actions** basierend auf der Klassifizierung bestimmt (z.B. Auto-Reply, Weiterleitung)

### Deine Aufgabe

Entwickle einen **n8n-Workflow**, der ein intelligentes E-Mail-Postfach-System implementiert:

```
E-Mail kommt rein
    ↓
KI-Klassifizierung (Kategorie, Priorität, Sentiment)
    ↓
Speichern in "emails" Tabelle (Postfach)
    ↓
Action bestimmen (z.B. Auto-Reply, Weiterleitung)
    ↓
Action in "email_actions" Tabelle speichern
```

### Zeitrahmen & Erwartungen

- **Maximale Bearbeitungszeit**: 8 Stunden
- **Wichtig**: Wir sind uns bewusst, dass diese Aufgabe in 8 Stunden nicht perfekt vollständig umsetzbar ist
- **Das erwarten wir**: Schau einfach, wie weit du kommst!
  - Setze Prioritäten
  - Baue ein funktionierendes Minimal-System
  - Dokumentiere, was du mit mehr Zeit anders/zusätzlich machen würdest
- **Perfektion ist nicht das Ziel** - uns interessiert dein Ansatz, deine Entscheidungen und wie du Probleme löst

---

## ✅ Kern-Anforderungen

### 1. E-Mail-Klassifizierung

Jede eingehende E-Mail soll automatisch klassifiziert werden:

**Pflicht-Klassifizierung:**
- **Kategorie**: Nutze die ITIL-Standard-Kategorien aus dem Dataset
  - `Incident` - Störungen, Ausfälle, Sicherheitsvorfälle
  - `Request` - Service-Anfragen, Zugriffswünsche, Informationsanfragen
  - `Problem` - Wiederkehrende Fehler, Root-Cause-Analysen
  - `Change` - Änderungswünsche, Konfigurationsanpassungen
- **Priorität**: `low`, `medium`, `high`, `critical`

**Optional:**
- **Sentiment**: `positive`, `neutral`, `negative`
- **Abteilung**: `Technical Support`, `Billing`, `Sales`, etc.

**Wie du klassifizierst:**
- **Empfohlen**: OpenAI API mit Prompt Engineering (einfach, schnell, effektiv)
- **Alternativ**: Eigener trainierter Klassifier (sehr aufwändig, nicht erforderlich)

### 2. E-Mails ins Postfach speichern

Speichere jede E-Mail in der `emails` Tabelle:

**Pflichtfelder:**
- Original E-Mail Daten (`email_id`, `subject`, `body`)
- Klassifizierung (`category`, `priority`)
- Extrahierte Infos (`customer_name`, `issue_summary`)
- Status (`status` = 'new')

**Optional:**
- `department`, `sentiment`, `product_reference`

**Tipp:** Nutze strukturierte OpenAI-Prompts, um alle Infos als JSON zurückzugeben.

### 3. Automatische Actions bestimmen

Basierend auf der Klassifizierung soll dein Workflow **automatisch eine Action** bestimmen:

**Beispiel Action-Logik:**

| Kategorie | Priorität   | Action                  | Beschreibung                            |
| --------- | ----------- | ----------------------- | --------------------------------------- |
| Incident  | critical    | `escalate`              | Sofort an Technical Lead weiterleiten   |
| Incident  | high/medium | `auto_reply`            | Automatische Eingangsbestätigung senden |
| Request   | any         | `forward_to_department` | An entsprechende Abteilung weiterleiten |
| Problem   | any         | `forward_to_department` | An Problem Management Team              |
| Change    | low         | `auto_reply`            | Bestätigung + "Wir prüfen Ihre Anfrage" |

**Du musst NICHT alle Actions implementieren** - zeige einfach, dass dein System intelligent Actions bestimmen kann.

**Actions in DB speichern:**

Speichere die bestimmte Action in der `email_actions` Tabelle:
- `action_type`: z.B. "auto_reply", "forward_to_department", "escalate"
- `action_payload`: JSON mit Action-Details
  - Beispiel Auto-Reply: `{"reply_text": "Danke für...", "template": "incident_ack"}`
  - Beispiel Forward: `{"forward_to": "support@company.com", "department": "Technical Support"}`
- `action_status`: "pending" (wird später ausgeführt)

### Beispiel: Vollständiger Flow für eine E-Mail

```
Input: E-Mail über Server-Ausfall
  ↓
KI klassifiziert:
  - category: "Incident"
  - priority: "critical"
  - sentiment: "negative"
  - customer_name: "Max Mustermann"
  - issue_summary: "Produktionsserver nicht erreichbar"
  ↓
Speichern in "emails" Tabelle:
  - email_id: "email_001"
  - subject: "URGENT: Server down"
  - category: "Incident"
  - priority: "critical"
  - status: "new"
  - ...
  ↓
Action bestimmen:
  - Weil: Incident + critical → Eskalation
  ↓
Speichern in "email_actions" Tabelle:
  - action_type: "escalate"
  - action_payload: {"escalate_to": "tech-lead@company.com", "reason": "Critical incident"}
  - action_status: "pending"
```

---

## 🎁 Bonus-Features (Optional)

### Validierung ⭐

Vergleiche deine Klassifizierung mit den Ground-Truth Labels:
- Berechne Accuracy für Kategorien
- Dokumentiere Ergebnisse in `SOLUTION.md`

### Weitere Bonus-Features

- **Action-Templates**: Vordefinierte Reply-Templates für verschiedene Kategorien
- **Visualisierung**: Dashboard mit Kategorie-Verteilung
- **Volltext-Suche**: Nutze den `search_vector` im Schema für E-Mail-Suche

**Wichtig:** Konzentriere dich zuerst auf die Kern-Anforderungen!

---

## 📦 Bereitgestellte Ressourcen

### 1. Docker-Setup
- **n8n** (Port 5678)
- **PostgreSQL** (Port 5432)
- Fertiges DB-Schema in `data/schema.sql`

### 2. Datenbank-Schema

Das Schema ist bereits vorbereitet mit 2 Haupttabellen:

**`emails` Tabelle** (Das Postfach)
- E-Mail Daten: `email_id`, `subject`, `body`
- Klassifizierung: `category`, `priority`, `department`, `sentiment`
- Extrahierte Infos: `customer_name`, `product_reference`, `issue_summary`
- Status-Tracking: `status` ('new', 'processed', 'action_taken', 'closed')
- Ground Truth: `ground_truth_category`, `ground_truth_priority`

**`email_actions` Tabelle** (Automatische Actions)
- Action: `action_type`, `action_status`, `action_payload` (JSON)
- Metadaten: `confidence_score`, `reasoning`
- Referenz: `email_id` (Foreign Key zu `emails`)

**Bonus: Hilfreiche Views**
- `emails_with_actions`: E-Mails mit allen ihren Actions
- `category_statistics`: Statistiken pro Kategorie

### 3. Sample-Daten

- **28.261 realistische Customer Support E-Mails** aus HuggingFace Dataset
- Datei: `data/sample_emails.json`
- **Du musst NICHT alle verarbeiten** - wähle eine sinnvolle Anzahl (z.B. 50-200)

Jede E-Mail enthält:
```json
{
  "email_id": "email_001",
  "subject": "Server not responding",
  "body": "Our production server...",
  "ground_truth": {
    "category": "Incident",
    "priority": "high",
    "department": "Technical Support"
  }
}
```

### 4. OpenAI API Access

- Du erhältst einen OpenAI API Key mit **$20 Budget-Limit**
- **Empfohlen**: GPT-3.5-Turbo oder GPT-4o-mini (kostengünstig und ausreichend für diese Aufgabe)
- **Wichtig**: Achte auf effiziente Prompt-Gestaltung, um innerhalb des Budgets zu bleiben
  - Tipp: Teste erst mit 10-20 E-Mails, bevor du größere Mengen verarbeitest
  - GPT-3.5-Turbo: ~$0.001 pro E-Mail | GPT-4o-mini: ~$0.0003 pro E-Mail (ca.)

---

## 📤 Abgabe & Präsentation

### Was du abgeben sollst

**n8n Workflow (Pflicht)**
- Exportiere deinen Workflow als JSON: `workflow_submission.json`
- Export: n8n → Settings → Workflows → Export
- Sende uns die Datei per E-Mail

### Live-Präsentation

Nach der Abgabe laden wir dich zu einem **kurzen Call** ein (ca. 30-45 Minuten), in dem du:

- **Deinen Workflow live zeigst** und durch die wichtigsten Teile führst
- **Deinen Ansatz erklärst**: Warum hast du dich für diese Lösung entschieden?
- **Herausforderungen besprichst**: Was war schwierig? Welche Kompromisse musstest du eingehen?
- **Fragen beantwortest**: Wir fragen nach Details zu deiner Implementierung

**Tipp**: Bereite dich darauf vor, deinen Workflow zu starten und Ergebnisse in der Datenbank zu zeigen. Das macht die Präsentation lebendiger!

**Viel Erfolg! Wir freuen uns auf deine Lösung!**

---

## 💡 Support

### Bei Fragen

Du kannst uns jederzeit unter **benjamin.groener@team-one.de** erreichen.

### Bei technischen Problemen
1. Prüfe [README.md](README.md) für Setup-Anweisungen
2. Docker-Logs: `docker-compose logs -f`
3. n8n Workflow-Executions in der UI anschauen

### Nützliche Ressourcen
- [n8n Dokumentation](https://docs.n8n.io)
- [OpenAI API Dokumentation](https://platform.openai.com/docs)
- [PostgreSQL n8n Node](https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.postgres/)
- [Prompt Engineering Guide](https://platform.openai.com/docs/guides/prompt-engineering)

### Datenbank-Schema verstehen

Das Schema ist in `data/schema.sql` vollständig dokumentiert. Du kannst es dir ansehen oder die Tabellen direkt in der Datenbank inspizieren:

```bash
# Schema anzeigen
docker-compose exec postgres psql -U n8n_user -d n8n_emails -c "\d emails"
docker-compose exec postgres psql -U n8n_user -d n8n_emails -c "\d email_actions"

# Hilfreiche Views nutzen
docker-compose exec postgres psql -U n8n_user -d n8n_emails -c "SELECT * FROM emails_with_actions LIMIT 5;"
```
