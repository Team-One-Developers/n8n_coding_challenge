# Windows Setup Guide

Diese Anleitung richtet sich speziell an Windows-Benutzer.

## Voraussetzungen für Windows

### 1. Docker Desktop für Windows installieren

**Download**: [Docker Desktop für Windows](https://www.docker.com/products/docker-desktop/)

**Systemanforderungen**:
- Windows 10/11 64-bit: Pro, Enterprise oder Education
- WSL 2 Backend (empfohlen)
- Mindestens 4 GB RAM

**Installation**:
1. Docker Desktop Installer herunterladen
2. Installer ausführen
3. WSL 2 aktivieren (wenn nicht bereits aktiviert)
4. Docker Desktop starten

**Überprüfe die Installation**:
```cmd
docker --version
docker-compose --version
```

### 2. Python installieren (optional)

**Download**: [Python für Windows](https://www.python.org/downloads/)

**Installation**:
1. Python 3.8+ Installer herunterladen
2. Installer ausführen
3. ✅ **WICHTIG**: "Add Python to PATH" aktivieren!
4. Installation abschließen

**Überprüfen**:
```cmd
python --version
```

## Schnellstart (Windows)

### Schritt 1: Repository öffnen

Öffne die **Eingabeaufforderung** (cmd) oder **PowerShell**:

```cmd
cd C:\Pfad\zu\coding_challenge
```

### Schritt 2: Sample-Daten prüfen

Die Sample-Daten sind bereits vorhanden:
```cmd
dir data\sample_emails.json
```

Falls du mehr Daten herunterladen möchten:
```cmd
cd scripts
setup.bat
cd ..
```

### Schritt 3: Docker starten

**Wichtig**: Stelle sicher, dass Docker Desktop läuft!

```cmd
docker-compose up -d
```

Warte ca. 30 Sekunden, bis die Container gestartet sind.

### Schritt 4: Status überprüfen

```cmd
docker-compose ps
```

Erwartete Ausgabe:
```
NAME           STATUS
n8n            Up
n8n_postgres   Up (healthy)
```

### Schritt 5: n8n öffnen

Öffne deinen Browser:
```
http://localhost:5678
```

## Häufige Probleme (Windows)

### Problem: Docker Desktop startet nicht

**Lösung**:
1. Überprüfe, ob Virtualisierung im BIOS aktiviert ist
2. Aktiviere WSL 2:
   ```powershell
   wsl --install
   wsl --set-default-version 2
   ```
3. Starte Windows neu
4. Starte Docker Desktop erneut

### Problem: "docker-compose" wird nicht erkannt

**Lösung**:
- Bei Docker Desktop für Windows ist `docker-compose` bereits integriert
- Versuche stattdessen:
  ```cmd
  docker compose up -d
  ```
  (ohne Bindestrich!)

### Problem: Port 5678 oder 5432 bereits belegt

**Lösung**:
Finden du das Programm, das den Port nutzt:
```cmd
netstat -ano | findstr :5678
netstat -ano | findstr :5432
```

Beende das Programm oder ändere den Port in `docker-compose.yml`.

### Problem: Python "venv\Scripts\activate" funktioniert nicht

**Lösung**:

**In PowerShell**:
```powershell
# Execution Policy anpassen (einmalig)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Dann aktivieren
venv\Scripts\Activate.ps1
```

**In CMD**:
```cmd
venv\Scripts\activate.bat
```

### Problem: Git klont mit UNIX Line Endings (LF statt CRLF)

**Lösung**:
Dies ist kein Problem! Die Dateien funktionieren auch unter Windows mit LF.

Falls du es ändern möchtest:
```cmd
git config core.autocrlf true
```

## Windows-spezifische Befehle

### Verzeichnis-Navigation

```cmd
# Verzeichnis wechseln
cd scripts

# Ein Verzeichnis nach oben
cd ..

# Dateien auflisten
dir

# Verzeichnis erstellen
mkdir data
```

### Docker-Befehle

```cmd
# Container starten
docker-compose up -d

# Container stoppen
docker-compose stop

# Logs anzeigen
docker-compose logs -f

# Container und Volumes löschen
docker-compose down -v

# Status prüfen
docker-compose ps
```

### PostgreSQL-Zugriff (Windows)

```cmd
docker exec -it n8n_postgres psql -U n8n_user -d n8n_challenge
```

Innerhalb von PostgreSQL:
```sql
-- Tabellen anzeigen
\dt

-- Daten abfragen
SELECT * FROM classified_emails LIMIT 5;

-- Beenden
\q
```

## PowerShell vs. CMD

Beide funktionieren! Empfehlung:
- **PowerShell**: Moderner, mehr Features
- **CMD**: Einfacher, klassisch

Die meisten Befehle funktionieren in beiden.

## WSL 2 (Windows Subsystem for Linux)

Falls du WSL 2 nutzen möchten:

```powershell
# WSL 2 aktivieren
wsl --install

# Ubuntu installieren
wsl --install -d Ubuntu

# In WSL wechseln
wsl
```

Dann kannst du die Linux/macOS-Befehle aus dem Haupt-README nutzen!

## Visual Studio Code (empfohlen)

**Download**: [VS Code](https://code.visualstudio.com/)

Nützliche Extensions:
- Docker
- Remote - WSL
- Python (falls du Daten-Scripts entwickelst)

**Projekt öffnen**:
```cmd
code .
```

## Troubleshooting Checkliste

- [ ] Docker Desktop läuft
- [ ] WSL 2 ist aktiviert (falls genutzt)
- [ ] Virtualisierung im BIOS aktiviert
- [ ] Ports 5678 und 5432 sind frei
- [ ] Genug RAM verfügbar (mindestens 4 GB frei)
- [ ] Windows Firewall erlaubt Docker

## Support

Bei weiteren Problemen:
1. Überprüfe das Haupt-[README.md](README.md)
2. Schau in die Docker Desktop Logs
3. Starte Docker Desktop neu
4. Starte Windows neu (manchmal hilft das!)

---

**Viel Erfolg mit der Challenge!** 🚀

Bei technischen Fragen kannst du sich jederzeit an uns wenden.
