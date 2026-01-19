#!/usr/bin/env python3
"""
Download und Aufbereitung des HuggingFace Customer Support Datasets
für die n8n Challenge

Dieses Script lädt den Datensatz 'Tobi-Bueck/customer-support-tickets'
von HuggingFace herunter und bereitet ihn für die Nutzung in n8n auf.
"""

from datasets import load_dataset
import json
import random
import os

def prepare_dataset():
    """
    Lädt das HuggingFace Dataset und bereitet es für n8n auf.
    Ground-Truth Labels werden für die Validierung beibehalten.
    """
    print("=" * 60)
    print("n8n Challenge - Dataset Preparation")
    print("=" * 60)

    # Dataset laden
    print("\n[1/4] Loading dataset from HuggingFace...")
    try:
        dataset = load_dataset("Tobi-Bueck/customer-support-tickets")
        print(f"✓ Dataset loaded successfully")
        print(f"  Total samples available: {len(dataset['train'])}")
    except Exception as e:
        print(f"✗ Error loading dataset: {e}")
        return

    # Sample-Größe konfigurierbar machen
    print("\n[2/4] Selecting and shuffling samples...")
    num_samples = min(200, len(dataset['train']))  # 200 statt 100

    # Zufällige Indizes auswählen (besser als nur die ersten N)
    random.seed(42)  # Für Reproduzierbarkeit
    total_available = len(dataset['train'])
    random_indices = random.sample(range(total_available), num_samples)
    samples = [dataset['train'][i] for i in random_indices]

    print(f"✓ Selected {num_samples} samples from {total_available} total")

    # In n8n-Format konvertieren
    print("\n[3/4] Converting to n8n format...")
    prepared_data = []

    for idx, item in enumerate(samples):
        prepared_item = {
            "email_id": f"email_{idx+1:03d}",
            "subject": item.get('subject', 'No Subject'),
            "body": item.get('body', ''),
            # Ground Truth Labels für Validierung
            "ground_truth": {
                "category": item.get('type', 'Unknown'),
                "priority": item.get('priority', 'Unknown'),
                "department": item.get('queue', 'Unknown')
            }
        }
        prepared_data.append(prepared_item)

    print(f"✓ Converted {len(prepared_data)} emails")

    # Als JSON speichern
    print("\n[4/4] Saving to file...")
    output_dir = os.path.join(os.path.dirname(__file__), '../data')
    os.makedirs(output_dir, exist_ok=True)
    output_path = os.path.join(output_dir, 'sample_emails.json')

    with open(output_path, 'w', encoding='utf-8') as f:
        json.dump(prepared_data, f, indent=2, ensure_ascii=False)

    print(f"✓ {len(prepared_data)} emails saved to: {output_path}")

    # Statistiken ausgeben
    print("\n" + "=" * 60)
    print("Dataset Statistics")
    print("=" * 60)

    categories = [item['ground_truth']['category'] for item in prepared_data]
    priorities = [item['ground_truth']['priority'] for item in prepared_data]
    departments = [item['ground_truth']['department'] for item in prepared_data]

    print(f"\nCategories distribution:")
    for cat in sorted(set(categories)):
        count = categories.count(cat)
        percentage = (count / len(categories)) * 100
        print(f"  - {cat:30s}: {count:3d} ({percentage:5.1f}%)")

    print(f"\nPriorities distribution:")
    for prio in sorted(set(priorities)):
        count = priorities.count(prio)
        percentage = (count / len(priorities)) * 100
        print(f"  - {prio:30s}: {count:3d} ({percentage:5.1f}%)")

    print(f"\nDepartments distribution:")
    for dept in sorted(set(departments)):
        count = departments.count(dept)
        percentage = (count / len(departments)) * 100
        print(f"  - {dept:30s}: {count:3d} ({percentage:5.1f}%)")

    print("\n" + "=" * 60)
    print("✓ Dataset preparation complete!")
    print("=" * 60)

if __name__ == "__main__":
    prepare_dataset()
