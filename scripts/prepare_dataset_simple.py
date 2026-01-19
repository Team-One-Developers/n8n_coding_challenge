#!/usr/bin/env python3
"""
Download und Aufbereitung des HuggingFace Customer Support Datasets
für die n8n Challenge - Vereinfachte Version ohne komplexe Dependencies

Dieses Script lädt den Datensatz direkt als Parquet-Datei herunter
und konvertiert ihn zu JSON.
"""

import json
import random
import os
import urllib.request
import sys

try:
    import pandas as pd
except ImportError:
    print("✗ pandas ist nicht installiert.")
    print("  Bitte installiere es mit: pip install pandas pyarrow")
    sys.exit(1)

def download_dataset():
    """
    Lädt das HuggingFace Dataset als Parquet-Datei herunter
    """
    print("=" * 60)
    print("n8n Challenge - Dataset Preparation (Simple Version)")
    print("=" * 60)

    # Parquet-Datei URL (HuggingFace Auto-Convert)
    parquet_url = "https://huggingface.co/datasets/Tobi-Bueck/customer-support-tickets/resolve/refs%2Fconvert%2Fparquet/default/train/0000.parquet"

    print("\n[1/5] Downloading Parquet file from HuggingFace...")
    print(f"  URL: {parquet_url}")

    temp_file = "/tmp/customer_support_tickets.parquet"

    try:
        urllib.request.urlretrieve(parquet_url, temp_file)
        print(f"✓ Downloaded to {temp_file}")
    except Exception as e:
        print(f"✗ Error downloading: {e}")
        print("\nAlternative: Nutze das HuggingFace datasets package:")
        print("  pip install datasets")
        print("  python prepare_dataset.py")
        return None

    # Parquet laden
    print("\n[2/5] Loading Parquet file...")
    try:
        df = pd.read_parquet(temp_file)
        print(f"✓ Loaded {len(df)} rows")
        print(f"  Columns: {', '.join(df.columns.tolist())}")
    except Exception as e:
        print(f"✗ Error loading Parquet: {e}")
        return None

    return df

def prepare_samples(df, num_samples=None):
    """
    Wählt Samples aus und konvertiert sie zu n8n-Format
    Wenn num_samples=None, werden ALLE englischen E-Mails verwendet
    """
    print(f"\n[3/5] Selecting samples...")

    # Nur englische E-Mails auswählen (für bessere OpenAI-Kompatibilität)
    if 'language' in df.columns:
        df_english = df[df['language'] == 'en']
        print(f"✓ Filtered to {len(df_english)} English emails")
    else:
        df_english = df

    # Alle oder Zufällige Samples
    if num_samples is None:
        # ALLE englischen E-Mails verwenden
        sample_df = df_english
        print(f"✓ Using ALL {len(sample_df)} English emails")
    else:
        # Zufällige Auswahl
        random.seed(42)
        if len(df_english) < num_samples:
            num_samples = len(df_english)
            print(f"  (Adjusted to {num_samples} samples - maximum available)")

        sample_df = df_english.sample(n=num_samples, random_state=42)
        print(f"✓ Selected {num_samples} random samples")

    # Zu n8n-Format konvertieren
    print("\n[4/5] Converting to n8n format...")
    prepared_data = []

    for idx, row in sample_df.iterrows():
        prepared_item = {
            "email_id": f"email_{len(prepared_data)+1:03d}",
            "subject": str(row.get('subject', 'No Subject')),
            "body": str(row.get('body', '')),
            # Ground Truth Labels für Validierung
            "ground_truth": {
                "category": str(row.get('type', 'Unknown')),
                "priority": str(row.get('priority', 'Unknown')),
                "department": str(row.get('queue', 'Unknown'))
            }
        }
        prepared_data.append(prepared_item)

    print(f"✓ Converted {len(prepared_data)} emails")

    return prepared_data

def save_json(prepared_data):
    """
    Speichert die Daten als JSON
    """
    print("\n[5/5] Saving to file...")
    output_dir = os.path.join(os.path.dirname(__file__), '../data')
    os.makedirs(output_dir, exist_ok=True)
    output_path = os.path.join(output_dir, 'sample_emails.json')

    with open(output_path, 'w', encoding='utf-8') as f:
        json.dump(prepared_data, f, indent=2, ensure_ascii=False)

    print(f"✓ {len(prepared_data)} emails saved to: {output_path}")

    # Statistiken
    print("\n" + "=" * 60)
    print("Dataset Statistics")
    print("=" * 60)

    categories = [item['ground_truth']['category'] for item in prepared_data]
    priorities = [item['ground_truth']['priority'] for item in prepared_data]

    print(f"\nCategories distribution:")
    cat_counts = {}
    for cat in categories:
        cat_counts[cat] = cat_counts.get(cat, 0) + 1

    for cat in sorted(cat_counts.keys()):
        count = cat_counts[cat]
        percentage = (count / len(categories)) * 100
        print(f"  - {cat:30s}: {count:3d} ({percentage:5.1f}%)")

    print(f"\nPriorities distribution:")
    prio_counts = {}
    for prio in priorities:
        prio_counts[prio] = prio_counts.get(prio, 0) + 1

    for prio in sorted(prio_counts.keys()):
        count = prio_counts[prio]
        percentage = (count / len(priorities)) * 100
        print(f"  - {prio:30s}: {count:3d} ({percentage:5.1f}%)")

    print("\n" + "=" * 60)
    print("✓ Dataset preparation complete!")
    print("=" * 60)

def main():
    # Dataset herunterladen
    df = download_dataset()
    if df is None:
        sys.exit(1)

    # Samples vorbereiten
    # num_samples=None bedeutet: ALLE englischen E-Mails verwenden (~28.000)
    # Alternativ: num_samples=500 für nur 500 zufällige E-Mails
    prepared_data = prepare_samples(df, num_samples=None)

    # Als JSON speichern
    save_json(prepared_data)

if __name__ == "__main__":
    main()
