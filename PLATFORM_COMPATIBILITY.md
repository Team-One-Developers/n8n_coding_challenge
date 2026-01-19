# Plattform-Kompatibilität

Diese Challenge funktioniert auf **Windows**, **macOS** und **Linux**.

## Getestete Plattformen

| Plattform | Docker | Python | Status |
|-----------|--------|--------|--------|
| Windows 10/11 | Docker Desktop | Python 3.8+ | ✅ Vollständig unterstützt |
| macOS (Intel/Apple Silicon) | Docker Desktop | Python 3.8+ | ✅ Vollständig unterstützt |
| Linux (Ubuntu/Debian) | Docker Engine | Python 3.8+ | ✅ Vollständig unterstützt |

## Plattform-spezifische Unterschiede

### Docker-Installation

**Windows**:
- Benötigt Docker Desktop
- WSL 2 Backend empfohlen
- [Installationsanleitung](https://docs.docker.com/desktop/install/windows-install/)

**macOS**:
- Benötigt Docker Desktop
- Funktioniert auf Intel und Apple Silicon (M1/M2/M3)
- [Installationsanleitung](https://docs.docker.com/desktop/install/mac-install/)

**Linux**:
- Docker Engine + Docker Compose
- Native Performance (kein VM-Overhead)
- [Installationsanleitung](https://docs.docker.com/engine/install/)

### Python Virtual Environment

**Windows (CMD)**:
```cmd
python -m venv venv
venv\Scripts\activate.bat
```

**Windows (PowerShell)**:
```powershell
python -m venv venv
venv\Scripts\Activate.ps1
```

**macOS/Linux**:
```bash
python3 -m venv venv
source venv/bin/activate
```

### Setup-Scripts

Wir stellen plattform-spezifische Setup-Scripts bereit:

- **Windows**: `scripts/setup.bat`
- **macOS/Linux**: `scripts/setup.sh`

Diese Scripts kümmern sich automatisch um plattform-spezifische Unterschiede.

## Docker Compose Kommandos

Alle Docker-Befehle funktionieren identisch auf allen Plattformen:

```bash
# Starten
docker-compose up -d

# Stoppen
docker-compose stop

# Status
docker-compose ps

# Logs
docker-compose logs -f

# Cleanup
docker-compose down -v
```

**Hinweis**: Neuere Docker Desktop Versionen unterstützen auch `docker compose` (ohne Bindestrich).

## n8n UI Zugriff

Identisch auf allen Plattformen:

```
http://localhost:5678
```

## Sample-Daten

Die bereitgestellten Sample-Daten (`data/sample_emails.json`) funktionieren ohne Anpassung auf allen Plattformen.

## Dateipfade

### Im Code (Python)

✅ **Richtig** (Plattform-unabhängig):
```python
import os
path = os.path.join('data', 'sample_emails.json')
```

❌ **Falsch** (nur Linux/macOS):
```python
path = 'data/sample_emails.json'  # Windows: data\sample_emails.json
```

### Im Docker Container

Innerhalb der Docker-Container werden **immer Linux-Pfade** verwendet:
```
/data/sample_emails.json
```

Dies funktioniert automatisch, auch wenn du Windows als Host-System nutzen!

## Bekannte Plattform-spezifische Probleme

### Windows

**Problem**: Line Endings (CRLF vs LF)
- **Lösung**: Git konvertiert automatisch, kein Problem für die Challenge

**Problem**: PowerShell Execution Policy
- **Lösung**: `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser`

**Problem**: Virtualisierung nicht aktiviert
- **Lösung**: Im BIOS aktivieren, siehe [WINDOWS_SETUP.md](WINDOWS_SETUP.md)

### macOS (Apple Silicon)

**Problem**: Langsamere Performance bei x86-Images
- **Lösung**: n8n und PostgreSQL bieten ARM64-Images, automatisch verwendet

### Linux

**Problem**: Docker benötigt sudo
- **Lösung**: User zur docker-Gruppe hinzufügen
  ```bash
  sudo usermod -aG docker $USER
  newgrp docker
  ```

## Performance-Vergleich

| Plattform | Performance | Bemerkung |
|-----------|-------------|-----------|
| **Linux** | ⭐⭐⭐⭐⭐ Exzellent | Native Container, keine VM |
| **macOS (Apple Silicon)** | ⭐⭐⭐⭐ Sehr gut | ARM64-native Images |
| **macOS (Intel)** | ⭐⭐⭐⭐ Sehr gut | Gute VM-Performance |
| **Windows (WSL 2)** | ⭐⭐⭐⭐ Sehr gut | WSL 2 ist fast nativ |
| **Windows (Hyper-V)** | ⭐⭐⭐ Gut | Etwas langsamer |

**Fazit**: Auf allen Plattformen ist die Performance mehr als ausreichend für diese Challenge!

## Empfehlungen

### Für Windows-Nutzer

1. ✅ Nutze WSL 2 mit Docker Desktop
2. ✅ Verwende PowerShell oder Windows Terminal
3. ✅ Lesen du [WINDOWS_SETUP.md](WINDOWS_SETUP.md) für detaillierte Anweisungen

### Für macOS-Nutzer

1. ✅ Docker Desktop ist die beste Option
2. ✅ Terminal.app oder iTerm2 funktionieren perfekt
3. ✅ Keine spezielle Konfiguration nötig

### Für Linux-Nutzer

1. ✅ Docker Engine ist effizienter als Docker Desktop
2. ✅ Füge deinen User zur docker-Gruppe hinzu
3. ✅ Keine spezielle Konfiguration nötig

## Zusätzliche Ressourcen

- **Windows**: [WINDOWS_SETUP.md](WINDOWS_SETUP.md)
- **Alle Plattformen**: [README.md](README.md)
- **Docker Dokumentation**: [docs.docker.com](https://docs.docker.com)

## Testing-Matrix

| Feature | Windows | macOS | Linux |
|---------|---------|-------|-------|
| Docker Compose | ✅ | ✅ | ✅ |
| n8n UI | ✅ | ✅ | ✅ |
| PostgreSQL | ✅ | ✅ | ✅ |
| Sample Daten | ✅ | ✅ | ✅ |
| Python Script | ✅ | ✅ | ✅ |
| Workflow Import | ✅ | ✅ | ✅ |

**Alle Features funktionieren auf allen Plattformen!** ✅

---

**Version**: 1.0
**Zuletzt aktualisiert**: 2026-01-18
