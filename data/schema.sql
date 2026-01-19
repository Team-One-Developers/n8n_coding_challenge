-- ============================================================================
-- E-MAIL POSTFACH SYSTEM
-- ============================================================================
-- Dieses Schema bildet ein intelligentes E-Mail-Postfach ab:
-- 1. Emails kommen rein → werden klassifiziert → landen in 'emails' Tabelle
-- 2. Basierend auf Klassifizierung → automatische Actions werden bestimmt
-- 3. Actions werden in 'email_actions' Tabelle gespeichert
-- ============================================================================

-- Tabelle: Eingehende E-Mails (das "Postfach")
CREATE TABLE IF NOT EXISTS emails (
    id SERIAL PRIMARY KEY,

    -- E-Mail Identifikation
    email_id VARCHAR(255) UNIQUE NOT NULL,
    subject TEXT NOT NULL,
    body TEXT NOT NULL,

    -- Klassifizierung (automatisch durch n8n + OpenAI)
    category VARCHAR(100),              -- z.B. "Incident", "Request", "Problem", "Change"
    priority VARCHAR(50),               -- z.B. "low", "medium", "high", "critical"
    department VARCHAR(100),            -- z.B. "Technical Support", "Billing", "Sales"
    sentiment VARCHAR(50),              -- z.B. "positive", "neutral", "negative"

    -- Extrahierte Informationen
    customer_name VARCHAR(255),
    product_reference VARCHAR(255),
    issue_summary TEXT,                 -- Kurze Zusammenfassung des Problems

    -- Status-Tracking
    status VARCHAR(50) DEFAULT 'new',   -- "new", "processed", "action_taken", "closed"

    -- Ground Truth (für optionale Validierung)
    ground_truth_category VARCHAR(100), -- Aus dem HuggingFace Dataset
    ground_truth_priority VARCHAR(50),

    -- Metadaten
    received_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    processed_at TIMESTAMP,
    classification_model VARCHAR(100),  -- z.B. "gpt-4o-mini"

    -- Volltext-Suche vorbereiten
    search_vector tsvector
);

-- Tabelle: Automatische Actions für E-Mails
CREATE TABLE IF NOT EXISTS email_actions (
    id SERIAL PRIMARY KEY,
    email_id INTEGER REFERENCES emails(id) ON DELETE CASCADE,

    -- Action-Details
    action_type VARCHAR(100) NOT NULL,  -- "auto_reply", "forward_to_department", "escalate", "archive"
    action_status VARCHAR(50) DEFAULT 'pending',  -- "pending", "executed", "failed"

    -- Action-spezifische Daten (JSON für Flexibilität)
    action_payload JSONB,               -- z.B. {"reply_text": "...", "template": "incident_ack"}
                                        -- oder {"forward_to": "support@company.com", "department": "Technical Support"}

    -- Ausführungs-Details
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    executed_at TIMESTAMP,
    error_message TEXT,

    -- Metadaten
    confidence_score DECIMAL(3,2),      -- Wie sicher ist die Action? (0.00 - 1.00)
    reasoning TEXT                      -- Warum wurde diese Action gewählt?
);

-- ============================================================================
-- INDIZES für bessere Performance
-- ============================================================================

-- Schnelles Finden von E-Mails
CREATE INDEX idx_emails_email_id ON emails(email_id);
CREATE INDEX idx_emails_status ON emails(status);
CREATE INDEX idx_emails_category ON emails(category);
CREATE INDEX idx_emails_priority ON emails(priority);
CREATE INDEX idx_emails_received_at ON emails(received_at DESC);

-- Schnelles Finden von Actions
CREATE INDEX idx_actions_email_id ON email_actions(email_id);
CREATE INDEX idx_actions_status ON email_actions(action_status);
CREATE INDEX idx_actions_type ON email_actions(action_type);

-- Volltext-Suche in E-Mails (Bonus-Feature)
CREATE INDEX idx_emails_search ON emails USING GIN(search_vector);

-- ============================================================================
-- TRIGGER für automatische Volltext-Suche (Optional)
-- ============================================================================

CREATE OR REPLACE FUNCTION emails_search_trigger() RETURNS trigger AS $$
BEGIN
    NEW.search_vector :=
        setweight(to_tsvector('german', COALESCE(NEW.subject, '')), 'A') ||
        setweight(to_tsvector('german', COALESCE(NEW.body, '')), 'B') ||
        setweight(to_tsvector('german', COALESCE(NEW.issue_summary, '')), 'C');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER emails_search_update
    BEFORE INSERT OR UPDATE ON emails
    FOR EACH ROW EXECUTE FUNCTION emails_search_trigger();

-- ============================================================================
-- HILFREICHE VIEWS
-- ============================================================================

-- View: E-Mails mit ihren Actions
CREATE OR REPLACE VIEW emails_with_actions AS
SELECT
    e.id,
    e.email_id,
    e.subject,
    e.category,
    e.priority,
    e.status,
    e.received_at,
    COUNT(a.id) as action_count,
    json_agg(
        json_build_object(
            'action_type', a.action_type,
            'action_status', a.action_status,
            'created_at', a.created_at
        ) ORDER BY a.created_at
    ) FILTER (WHERE a.id IS NOT NULL) as actions
FROM emails e
LEFT JOIN email_actions a ON e.id = a.email_id
GROUP BY e.id;

-- View: Statistiken pro Kategorie
CREATE OR REPLACE VIEW category_statistics AS
SELECT
    category,
    COUNT(*) as total_emails,
    COUNT(*) FILTER (WHERE priority = 'critical') as critical_count,
    COUNT(*) FILTER (WHERE priority = 'high') as high_count,
    COUNT(*) FILTER (WHERE status = 'closed') as closed_count,
    ROUND(AVG(EXTRACT(EPOCH FROM (processed_at - received_at))/60), 2) as avg_processing_time_minutes
FROM emails
WHERE category IS NOT NULL
GROUP BY category;

-- ============================================================================
-- KOMMENTARE für besseres Verständnis
-- ============================================================================

COMMENT ON TABLE emails IS 'E-Mail-Postfach: Speichert alle eingehenden E-Mails mit KI-basierter Klassifizierung';
COMMENT ON TABLE email_actions IS 'Automatische Actions: Antworten, Weiterleitungen, Eskalationen basierend auf E-Mail-Klassifizierung';

COMMENT ON COLUMN emails.category IS 'ITIL-Kategorie: Incident, Request, Problem, Change';
COMMENT ON COLUMN emails.status IS 'Bearbeitungsstatus: new → processed → action_taken → closed';
COMMENT ON COLUMN email_actions.action_type IS 'Art der Action: auto_reply, forward_to_department, escalate, archive';
COMMENT ON COLUMN email_actions.action_payload IS 'Flexible JSON-Daten je nach Action-Typ (Reply-Text, Forward-Ziel, etc.)';
COMMENT ON COLUMN email_actions.confidence_score IS 'KI-Konfidenz für diese Action (0.00 - 1.00)';
