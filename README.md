# n8n E-Mail Postfach System - Challenge

Willkommen zur n8n Engineering-Challenge!

## Was erwartet dich?

Du wirst ein **intelligentes E-Mail-Postfach-System** mit n8n und OpenAI entwickeln - ähnlich wie ein echtes Support-Ticket-System.

### Deine Aufgabe

Baue ein System, das:

- **E-Mails automatisch klassifiziert** (Kategorie, Priorität, Sentiment)
- **E-Mails strukturiert im Postfach ablegt** (PostgreSQL Datenbank)
- **Automatische Actions bestimmt** basierend auf der Klassifizierung
  - z.B. Auto-Reply bei Incidents, Weiterleitung an Fachabteilung, Eskalation bei kritischen Fällen
- **Actions in der Datenbank speichert** für spätere Ausführung
- **(Optional) Die Qualität validiert** anhand von echten Ground-Truth Daten

### Was du bekommst

- ✅ 28.000+ realistische Customer Support E-Mails mit Ground-Truth Labels
- ✅ Vollständig konfiguriertes Docker-Setup (n8n + PostgreSQL)
- ✅ OpenAI API Zugang ($20 Budget-Limit)
- ✅ Vordefiniertes Datenbank-Schema

### Zeitrahmen

- **Maximale Bearbeitungszeit**: 8 Stunden
- **Wichtig**: Wir wissen, dass diese Aufgabe in 8 Stunden nicht vollständig perfekt lösbar ist
- **Schau einfach, wie weit du kommst!**
  - Setze Prioritäten (was ist wichtig, was ist "nice to have"?)
  - Baue ein funktionierendes Minimal-System
  - Dokumentiere, was du mit mehr Zeit anders/zusätzlich machen würdest
- Uns interessiert vor allem: **Dein Ansatz**, **deine Entscheidungen** und **wie du Probleme löst**

### Skills die wir testen

- **n8n Workflow-Design** - Strukturiertes, wartbares Workflow-Design
- **Prompt Engineering** - Effektive Nutzung von OpenAI zur Klassifizierung
- **Business Logic** - Intelligente Action-Bestimmung basierend auf Klassifizierung
- **Datenverarbeitung** - Transformation und Validierung von Daten
- **PostgreSQL Integration** - Multi-Table Schema mit Foreign Keys

---

📋 **Detaillierte Aufgabenstellung**: Siehe [CHALLENGE.md](CHALLENGE.md)

---

## Voraussetzungen

Bevor du startest, stelle sicher dass du folgendes hast:

- **[Docker Desktop](https://docs.docker.com/get-docker/)** (Version 20.10+)
  - Windows: Docker Desktop für Windows
  - macOS: Docker Desktop für Mac
  - Linux: Docker Engine + Docker Compose
- **Einen modernen Webbrowser** (Chrome, Firefox, Edge)
- **4 GB RAM** und **2 GB freier Festplattenspeicher**

**Plattform-Kompatibilität**: Diese Challenge funktioniert auf Windows, macOS und Linux.

- **Windows-Nutzer**: Siehe [WINDOWS_SETUP.md](WINDOWS_SETUP.md) für Windows-spezifische Details (WSL2 empfohlen)
- **Alle Plattformen**: Siehe [PLATFORM_COMPATIBILITY.md](PLATFORM_COMPATIBILITY.md)

## Quick Start

### 1. Docker-Services starten

```bash
# Im Projektverzeichnis (coding_challenge/)
docker-compose up -d
```

**Warte ca. 30-60 Sekunden**, bis beide Services hochgefahren sind.

### 2. n8n öffnen

Öffne deinen Browser:

```text
http://localhost:5678
```

Beim ersten Start wirst du aufgefordert, ein lokales Konto zu erstellen (nur für deine lokale Instanz).

### 3. OpenAI API Key konfigurieren

1. In n8n: Klicke auf **Settings** (⚙️ oben rechts) → **Credentials**
2. Klicke auf **Add Credential** → Wähle **OpenAI API**
3. Gib deinen API Key ein (wird dir separat bereitgestellt)
4. Klicke auf **Save**

### 4. Los geht's!

Die Sample-Daten befinden sich in `data/sample_emails.json` und sind sofort verwendbar.

**Lies jetzt die detaillierte Aufgabenstellung**: [CHALLENGE.md](CHALLENGE.md)

---

## Zusätzliche Setup-Optionen

### Mehr Sample-Daten herunterladen (optional)

**WICHTIG**: 28.261 Sample-E-Mails sind bereits in `data/sample_emails.json` vorhanden!

Falls du andere Daten vom HuggingFace Dataset herunterladen möchtest (z.B. deutsche E-Mails oder eine andere Anzahl):

**Empfohlene Methode** (funktioniert auf allen Plattformen):

```bash
cd scripts
pip install pandas pyarrow
python3 prepare_dataset_simple.py
```

Das Script lädt automatisch ALLE englischen E-Mails (~28.000) herunter. Du kannst die Anzahl im Script anpassen (Zeile 167: `num_samples=None` → z.B. `num_samples=500` für nur 500 E-Mails).

#### Manuell (alle Plattformen):

```bash
cd scripts

# Virtuelle Umgebung erstellen
python3 -m venv venv          # macOS/Linux
python -m venv venv            # Windows

# Aktivieren
source venv/bin/activate       # macOS/Linux
venv\Scripts\activate          # Windows

# Dependencies installieren
pip install -r requirements.txt

# Dataset herunterladen
python prepare_dataset.py      # macOS/Linux
python prepare_dataset.py      # Windows (auch python3 möglich)
```

**Erwartete Ausgabe:**
```
============================================================
n8n Challenge - Dataset Preparation
============================================================

[1/4] Loading dataset from HuggingFace...
✓ Dataset loaded successfully
  Total samples available: 1000

[2/4] Selecting and shuffling samples...
✓ Selected 100 samples

[3/4] Converting to n8n format...
✓ Converted 100 emails

[4/4] Saving to file...
✓ 100 emails saved to: ../data/sample_emails.json
```

### 3. Docker-Services starten

#### Für alle Plattformen (Windows/macOS/Linux)

```bash
# Im Hauptverzeichnis (coding_challenge/)
docker-compose up -d
```

**Warte ca. 30 Sekunden**, bis beide Services hochgefahren sind.

**Windows-Hinweis**: Stelle sicher, dass Docker Desktop läuft!

### 4. Services überprüfen

```bash
# Status prüfen
docker-compose ps

# Erwartete Ausgabe:
# NAME            STATUS         PORTS
# n8n             Up             0.0.0.0:5678->5678/tcp
# n8n_postgres    Up (healthy)   0.0.0.0:5432->5432/tcp
```

### 5. n8n UI öffnen

Öffne deinen Browser und navigiere zu:

```
http://localhost:5678
```

Bei der ersten Nutzung wirst du aufgefordert, ein Konto zu erstellen. Dies ist nur lokal und dient der Authentifizierung.

### 6. OpenAI Credentials konfigurieren

1. Klicke in n8n auf **Settings** (Zahnrad-Symbol oben rechts)
2. Navigiere zu **Credentials**
3. Klicke auf **Add Credential**
4. Wähle **OpenAI API**
5. Gib deinen API Key ein (wird dir separat bereitgestellt)
6. Klicke auf **Save**

### 7. Challenge starten

**Jetzt bist du bereit!** Lies die detaillierte Aufgabenstellung in [CHALLENGE.md](CHALLENGE.md).

## Projekt-Struktur

```
coding_challenge/
├── README.md                    # Diese Datei
├── CHALLENGE.md                 # Aufgabenstellung
├── EVALUATION.md                # Bewertungskriterien
├── SOLUTION_GUIDE.md            # Musterlösung (für Evaluatoren)
├── docker-compose.yml           # Docker-Konfiguration
├── .env.example                 # Umgebungsvariablen Template
├── .gitignore
│
├── data/
│   ├── sample_emails.json      # 100 Sample E-Mails (nach Script-Ausführung)
│   └── schema.sql              # PostgreSQL Schema
│
├── scripts/
│   ├── prepare_dataset.py      # Dataset-Download Script
│   └── requirements.txt        # Python Dependencies
│
└── workflows/
    ├── starter_template.json   # Optional: Starter Workflow
    └── solution_example.json   # Musterlösung (für Evaluatoren)
```

## Datenbank-Zugriff

### Via n8n Postgres Node

In deinem Workflow kannst du den Postgres Node mit folgenden Credentials konfigurieren:

- **Host**: `postgres` (innerhalb Docker-Netzwerk)
- **Database**: `n8n_emails`
- **User**: `n8n_user`
- **Password**: `n8n_password`
- **Port**: `5432`

### Via psql (Kommandozeile)

Für Debugging oder Inspektion:

```bash
docker exec -it n8n_postgres psql -U n8n_user -d n8n_emails
```

**Nützliche SQL-Befehle:**
```sql
-- Alle Tabellen anzeigen
\dt

-- Schema ansehen
\d emails
\d email_actions

-- Daten abfragen
SELECT * FROM emails LIMIT 5;
SELECT * FROM email_actions LIMIT 5;

-- Hilfreiche Views nutzen
SELECT * FROM emails_with_actions LIMIT 5;
SELECT * FROM category_statistics;

-- Exit
\q
```

## Datenbank-Schema anpassen

### Hinweis

Das vorbereitete Schema in `data/schema.sql` ist bereits komplett für die Challenge - du musst es **NICHT** ändern!

Falls du das Schema trotzdem erweitern möchtest (z.B. für Bonus-Features), hast du **3 Optionen**:

### Option 1: Datenbank komplett neu aufsetzen ⚠️

**ACHTUNG: Löscht ALLE Daten in der Datenbank!**

Wenn du das Schema ändern möchtest und ein kompletter Neustart OK ist:

1. **Schema-Datei bearbeiten**: `data/schema.sql`
2. **Datenbank neu erstellen**:
   ```bash
   docker-compose down -v  # Löscht Volumes inkl. aller Daten!
   docker-compose up -d    # Erstellt DB neu mit neuem Schema
   ```

Das `-v` Flag löscht die PostgreSQL Volumes (`postgres_data`), wodurch beim nächsten Start die `schema.sql` automatisch neu ausgeführt wird.

### Option 2: Migration manuell ausführen (fortgeschritten)

Falls du Änderungen **ohne Datenverlust** machen möchtest:

1. **Migration erstellen**: Erstelle eine `.sql` Datei in `db/migrations/`
   ```sql
   -- db/migrations/001_add_custom_field.sql
   ALTER TABLE emails ADD COLUMN custom_field VARCHAR(100);
   ```

2. **Migration ausführen**:
   ```bash
   docker-compose exec postgres psql -U n8n_user -d n8n_emails \
     -f /docker-entrypoint-initdb.d/migrations/001_add_custom_field.sql
   ```

### Option 3: Direkt in der Datenbank (für schnelle Tests)

```bash
# PostgreSQL Shell öffnen
docker-compose exec postgres psql -U n8n_user -d n8n_emails

# SQL direkt eingeben
ALTER TABLE emails ADD COLUMN test_field TEXT;
\q
```

**Mehr Details**: Siehe [db/README.md](db/README.md)

## Validierung durchführen

### Ground-Truth Labels nutzen

Die Sample-E-Mails in `data/sample_emails.json` enthalten Ground-Truth Labels:

```json
{
  "email_id": "email_001",
  "subject": "...",
  "body": "...",
  "ground_truth": {
    "category": "Technical Support",
    "priority": "High",
    "department": "Customer Service"
  }
}
```

### Accuracy berechnen

**Beispiel-Ansatz in n8n:**

1. Nach der Klassifizierung: Vergleiche `predicted_category` mit `ground_truth.category`
2. Zähle korrekte Predictions
3. Berechne: `accuracy = correct_predictions / total_samples`
4. Speichere das Ergebnis in `validation_results` Tabelle

**Beispiel mit Code Node:**
```javascript
// Angenommen, items enthält alle Ergebnisse
let correct = 0;
let total = items.length;

for (const item of items) {
  if (item.json.predicted_category === item.json.ground_truth.category) {
    correct++;
  }
}

const accuracy = correct / total;

return [{
  json: {
    run_id: 'run_001',
    metric_name: 'category_accuracy',
    metric_value: accuracy,
    total_samples: total,
    correct_predictions: correct
  }
}];
```

## Workflow-Entwicklung

### Workflow erstellen

1. Klicke auf **Add Workflow** in n8n
2. Benenne deinen Workflow
3. Füge Nodes hinzu via **+** Button
4. Verbinde die Nodes

### Workflow testen

1. Klicke auf **Execute Workflow** (Play-Button)
2. Überprüfe die Ausgabe jeder Node
3. Nutze die Execution-Logs für Debugging

### Workflow exportieren

1. Klicke auf das **...**-Menü
2. Wähle **Export**
3. Speichere als `workflow_submission.json`

## Troubleshooting

### n8n startet nicht

```bash
# Logs überprüfen
docker-compose logs -f n8n

# Container neu starten
docker-compose restart n8n
```

### PostgreSQL-Verbindungsprobleme

```bash
# PostgreSQL Status prüfen
docker-compose logs postgres

# Health-Check
docker exec n8n_postgres pg_isready -U n8n_user -d n8n_challenge
```

### Sample-Daten neu generieren

Falls du die Sample-Daten neu generieren möchtest, nutze das vereinfachte Script:

```bash
cd scripts
pip install pandas pyarrow
python3 prepare_dataset_simple.py
```

Die Datei `data/sample_emails.json` wird dann mit allen englischen E-Mails (~28.000) überschrieben.

### OpenAI API Fehler

- **401 Unauthorized**: Überprüfe deinen API Key
- **429 Rate Limit**: Zu viele Requests - füge Delays ein
- **500 Server Error**: OpenAI-Probleme - versuch es später erneut

### Docker-Speicherplatz-Probleme

```bash
# Ungenutzte Volumes aufräumen
docker system prune -a --volumes

# Neustart
docker-compose up -d
```

## Nützliche Kommandos

```bash
# Services starten
docker-compose up -d

# Services stoppen
docker-compose stop

# Services stoppen und Daten löschen
docker-compose down -v

# Logs in Echtzeit anzeigen
docker-compose logs -f

# Nur n8n Logs
docker-compose logs -f n8n

# Services neu starten
docker-compose restart
```

## Datensatz-Informationen

Die Sample-E-Mails stammen aus dem **Tobi-Bueck/customer-support-tickets** Dataset auf HuggingFace:

- **Quelle**: [HuggingFace Dataset](https://huggingface.co/datasets/Tobi-Bueck/customer-support-tickets)
- **Anzahl**: 28.261 E-Mails (alle englischen E-Mails aus 61.800 verfügbaren)
- **Kategorien**:
  - Incident (39.7%) - Störungen, Ausfälle, Sicherheitsvorfälle
  - Request (28.9%) - Service-Anfragen, Zugriffswünsche
  - Problem (20.9%) - Wiederkehrende Fehler, Root-Cause-Analysen
  - Change (10.6%) - Änderungswünsche, Konfigurationsanpassungen
- **Prioritäten**: Low (20%), Medium (41%), High (39%)
- **Sprache**: Englisch
- **Format**: JSON mit Ground-Truth Labels für Validierung
- **Dateigröße**: ~16 MB

## Abgabe

Wenn du fertig bist, reiche bitte ein:

1. **workflow_submission.json** - Dein exportierter n8n Workflow
2. **SOLUTION.md** - Dokumentation deines Ansatzes
3. **Validierungs-Ergebnisse** - Screenshot oder Export

Details siehe [CHALLENGE.md](CHALLENGE.md#abgabekriterien).

## Ressourcen

### n8n
- [Offizielle Dokumentation](https://docs.n8n.io)
- [Community Forum](https://community.n8n.io)
- [YouTube Tutorials](https://www.youtube.com/c/n8n-io)

### OpenAI
- [API Dokumentation](https://platform.openai.com/docs)
- [Prompt Engineering Guide](https://platform.openai.com/docs/guides/prompt-engineering)
- [Best Practices](https://platform.openai.com/docs/guides/production-best-practices)

### PostgreSQL
- [n8n Postgres Node](https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.postgres/)
- [PostgreSQL Dokumentation](https://www.postgresql.org/docs/)

## Support

Bei Fragen oder Problemen:
- Prüfe zuerst dieses README
- Schau in die [CHALLENGE.md](CHALLENGE.md)
- Kontaktiere uns per E-Mail

---

**Viel Erfolg bei der Challenge! 🚀**

Entwickelt mit ❤️ für Engineering-Excellence
