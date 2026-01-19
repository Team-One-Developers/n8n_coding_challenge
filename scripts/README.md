# Dataset Scripts

Dieses Verzeichnis enthält Scripts zum Herunterladen und Vorbereiten der Sample-Daten.

## Verfügbare Sample-Daten

**Bereits bereitgestellt**: 15 handkuratierte Sample-E-Mails befinden sich bereits in `../data/sample_emails.json`.

Diese sind sofort einsatzbereit und du musst das Python-Script NICHT ausführen!

## Optional: HuggingFace Dataset herunterladen

Falls du mehr Daten wünschen (bis zu 100 E-Mails), kannst du das prepare_dataset.py Script verwenden.

### Voraussetzungen

- Python 3.8+
- Funktionierende Internet-Verbindung

### Installation

```bash
cd scripts

# Virtuelle Umgebung erstellen
python3 -m venv venv

# Aktivieren
source venv/bin/activate  # macOS/Linux
# oder
venv\Scripts\activate     # Windows

# Dependencies installieren
pip install -r requirements.txt
```

### Ausführung

```bash
python prepare_dataset.py
```

**Erwartete Ausgabe:**
```
============================================================
n8n Challenge - Dataset Preparation
============================================================

[1/4] Loading dataset from HuggingFace...
✓ Dataset loaded successfully
...
```

### Hinweis

Falls das Script Probleme macht (z.B. fehlende System-Bibliotheken), können du einfach die bereits bereitgestellten 15 Sample-E-Mails verwenden. Diese sind vollkommen ausreichend für die Challenge!

## Dateiformat

Die Sample-Daten haben folgendes Format:

```json
[
  {
    "email_id": "email_001",
    "subject": "Email subject",
    "body": "Email content...",
    "ground_truth": {
      "category": "Technical Support",
      "priority": "High",
      "department": "Technical Support"
    }
  },
  ...
]
```

## Datenquelle

Die Daten basieren auf dem **Tobi-Bueck/customer-support-tickets** Dataset von HuggingFace:
- https://huggingface.co/datasets/Tobi-Bueck/customer-support-tickets

Vielfältige, realistische Customer Support Szenarien aus verschiedenen Branchen.
