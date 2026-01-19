# Datenbank Schema & Migrations

## Aktuelles Schema

Das vollständige Datenbank-Schema befindet sich in [`../data/schema.sql`](../data/schema.sql).

Es definiert:
- **`emails` Tabelle**: Das E-Mail-Postfach mit Klassifizierung
- **`email_actions` Tabelle**: Automatische Actions für jede E-Mail
- **Views**: `emails_with_actions`, `category_statistics`
- **Indizes**: Für performante Abfragen
- **Trigger**: Automatische Volltext-Suche (optional)

## Schema aktualisieren

### Option 1: Datenbank neu initialisieren (empfohlen für diese Challenge)

Wenn du das Schema ändern möchtest:

1. **Schema-Datei bearbeiten**: [`../data/schema.sql`](../data/schema.sql)
2. **Datenbank neu erstellen**:
   ```bash
   docker-compose down -v  # ACHTUNG: Löscht alle Daten!
   docker-compose up -d
   ```

Die `schema.sql` wird automatisch beim ersten Start ausgeführt.

### Option 2: Migrations manuell ausführen (fortgeschritten)

Falls du Änderungen ohne Datenverlust machen möchtest:

1. **Migration erstellen**: Erstelle eine neue `.sql` Datei in `migrations/`
   - Beispiel: `001_add_new_column.sql`

2. **Migration ausführen**:
   ```bash
   docker-compose exec postgres psql -U n8n_user -d n8n_emails -f /docker-entrypoint-initdb.d/migrations/001_add_new_column.sql
   ```

**Hinweis**: Docker muss Zugriff auf die Datei haben. Entweder:
- Datei in diesem Ordner erstellen (wird automatisch gemountet)
- Oder SQL direkt in der psql-Shell ausführen

### Option 3: Direkt in der Datenbank arbeiten

Für schnelle Tests:

```bash
# PostgreSQL Shell öffnen
docker-compose exec postgres psql -U n8n_user -d n8n_emails

# SQL direkt eingeben
ALTER TABLE emails ADD COLUMN new_field VARCHAR(100);
```

## Beispiel-Migration

Hier ist ein Beispiel, wie du das Schema erweitern könntest:

**`migrations/001_add_response_template.sql`**:
```sql
-- Füge Response-Template Feld zu email_actions hinzu
ALTER TABLE email_actions
ADD COLUMN response_template TEXT;

-- Index für schnelle Abfrage
CREATE INDEX idx_actions_template ON email_actions(response_template);

-- Kommentar
COMMENT ON COLUMN email_actions.response_template
IS 'Vordefinierter Template-Name für automatische Antworten';
```

Ausführen:
```bash
docker-compose exec postgres psql -U n8n_user -d n8n_emails \
  -f /docker-entrypoint-initdb.d/migrations/001_add_response_template.sql
```

## Schema inspizieren

```bash
# Verbindung zur DB
docker-compose exec postgres psql -U n8n_user -d n8n_emails

# Tabellen anzeigen
\dt

# Schema einer Tabelle ansehen
\d emails
\d email_actions

# Views anzeigen
\dv

# Indizes anzeigen
\di
```

## Wichtige Hinweise

1. **Für diese Challenge**: Du musst das Schema NICHT ändern - es ist bereits komplett vorbereitet
2. **Falls du Änderungen machst**: Dokumentiere sie in deiner `SOLUTION.md`
3. **Bei Schema-Fehlern**: Einfach `docker-compose down -v && docker-compose up -d` ausführen
