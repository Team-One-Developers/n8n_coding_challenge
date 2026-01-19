#!/bin/bash
# Setup script for macOS/Linux
# This script prepares the sample dataset

set -e  # Exit on error

echo "============================================================"
echo "n8n Challenge - Dataset Preparation (macOS/Linux)"
echo "============================================================"
echo

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed"
    echo "Please install Python 3.8+ from https://www.python.org/downloads/"
    exit 1
fi

echo "[1/4] Creating virtual environment..."
python3 -m venv venv
echo "✓ Virtual environment created successfully"

echo
echo "[2/4] Activating virtual environment..."
source venv/bin/activate
echo "✓ Virtual environment activated"

echo
echo "[3/4] Installing dependencies..."
pip install -q -r requirements.txt
echo "✓ Dependencies installed successfully"

echo
echo "[4/4] Running dataset preparation script..."
if python prepare_dataset.py; then
    echo
    echo "============================================================"
    echo "✓ Setup completed successfully!"
    echo "============================================================"
    echo
    echo "Sample data is ready in ../data/sample_emails.json"
    echo "You can now start the challenge with: docker-compose up -d"
else
    echo
    echo "NOTE: If you see errors, you can skip this step."
    echo "Sample data is already provided in ../data/sample_emails.json"
    exit 1
fi
