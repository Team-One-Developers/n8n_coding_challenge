# Workflows

Dieses Verzeichnis enthält n8n Workflow-Dateien.

## Für Kandidaten

### starter_template.json

Ein optionales Starter-Template, das dir den Einstieg erleichtert. Es enthält:
- Manual Trigger Node
- Read Binary File Node (liest sample_emails.json)
- Code Node (parsed JSON zu Array)

**Importiere diesen Workflow:**
1. Öffne n8n (http://localhost:5678)
2. Klicke auf "Import from File"
3. Wähle `starter_template.json`

du kannst von hier aus weiterbauen oder komplett neu starten - beides ist okay!

### solution_example.json

**Achtung**: Dies ist die Musterlösung für Evaluatoren. Bitte schau hier NICHT hinein, wenn du die Challenge selbstständig lösen möchtest!

## Workflow exportieren

Wenn du deinen Workflow fertig hast:

1. Öffne deinen Workflow in n8n
2. Klicke auf das **...** Menü (oben rechts)
3. Wähle **Export**
4. Speichere als `workflow_submission.json`
5. Diese Datei reiche zusammen mit deiner Dokumentation ein

## Workflow-Tipps

- **Benenne deine Nodes sinnvoll**: "Classify Email" statt "HTTP Request 1"
- **Nutze Sticky Notes**: Dokumentiere komplexe Bereiche
- **Teste schrittweise**: Führe den Workflow aus und prüfe jede Node
- **Nutze Error-Handling**: Try-Catch Nodes für robuste Workflows

Viel Erfolg! 🚀
