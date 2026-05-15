#!/usr/bin/env python3
"""
Rule-based PII detection baseline.
Patterns from DataHub Classify (acryldata/datahub-classify).
Reference: https://github.com/acryldata/datahub-classify
"""

import ast
import argparse

import pandas as pd
import re
from datetime import datetime
from pathlib import Path

RULES = [
    # Email_Address
    "^.*mail.*id.*$",
    "^.*id.*mail.*$",
    "^.*mail.*add.*$",
    "^.*add.*mail.*$",
    "email",
    "mail",

    # Gender
    "^.*gender.*$",
    "^.*sex.*$",
    "gender",
    "sex",

    # Credit_Debit_Card_Number
    "^.*card.*number.*$",
    "^.*number.*card.*$",
    "^.*credit.*card.*$",
    "^.*debit.*card.*$",
    "ccn[^a-z]+.*",
    ".*[^a-z]+ccn",
    ".*[^a-z]+ccn[^a-z]+.*",
    "ccn",

    # Phone_Number
    ".*phone.*(num|no).*",
    ".*(num|no).*phone.*",
    ".*[^a-z]+ph[^a-z]+.*(num|no).*",
    ".*(num|no).*[^a-z]+ph[^a-z]+.*",
    ".*mobile.*(num|no).*",
    ".*(num|no).*mobile.*",
    ".*telephone.*(num|no).*",
    ".*(num|no).*telephone.*",
    ".*cell.*(num|no).*",
    ".*(num|no).*cell.*",
    ".*contact.*(num|no).*",
    ".*(num|no).*contact.*",
    ".*landline.*(num|no).*",
    ".*(num|no).*landline.*",
    ".*fax.*(num|no).*",
    ".*(num|no).*fax.*",
    "phone",
    "telephone",
    "landline",
    "mobile",
    "tel",
    "fax",
    "cell",
    "contact",

    # Street_Address
    ".*street.*add.*",
    ".*add.*street.*",
    ".*full.*add.*",
    ".*add.*full.*",
    ".*mail.*add.*",
    ".*add.*mail.*",
    "add[^a-z]+",
    "address",
    "street",

    # Full_Name
    ".*person.*name.*",
    ".*name.*person.*",
    ".*user.*name.*",
    ".*name.*user.*",
    ".*full.*name.*",
    ".*name.*full.*",
    "fullname",
    "name",
    "person",
    "user",

    # Age
    "age[^a-z]+.*",
    ".*[^a-z]+age",
    ".*[^a-z]+age[^a-z]+.*",
    "age",

    # IBAN
    "iban[^a-z]+.*",
    ".*[^a-z]+iban",
    ".*[^a-z]+iban[^a-z]+.*",
    ".*int.*bank.*acc.*",
    "iban",

    # US_Social_Security_Number
    "ssn[^a-z]+.*",
    ".*[^a-z]+ssn",
    ".*[^a-z]+ssn[^a-z]+.*",
    ".*social.*security.*",
    ".*us.*identification.*(num|no).*",
    ".*identification.*(num|no).*us.*",
    ".*united.*states.*identification.*(num|no).*",
    ".*identification.*(num|no).*united.*states.*",
    "social",
    "security",
    "ssn",

    # Vehicle_Identification_Number
    "vin[^a-z]+.*",
    ".*[^a-z]+vin",
    ".*[^a-z]+vin[^a-z]+.*",
    ".*vehicle.*identification.*",
    ".*chassis.*(num|no).*",
    ".*frame.*(num|no).*",
    "vin",

    # IP_Address_v4
    "ip[^a-z]+.*",
    ".*[^a-z]+ip",
    ".*[^a-z]+ip[^a-z]+.*",
    "ip[^a-z]{0,1}v4.*",
    ".*[^a-z]+ip[^a-z]{0,1}v4.*",
    ".*ip.*address.*",
    ".*source.*add.*",
    ".*add.*source.*",
    ".*destination.*add.*",
    ".*add.*destination.*",
    ".*src.*add.*",
    ".*add.*src.*",
    ".*d[e]{0,1}st.*add.*",
    ".*add.*d[e]{0,1}st.*",
    "ip",

    # IP_Address_v6
    "ip[^a-z]+.*",
    ".*[^a-z]+ip",
    ".*[^a-z]+ip[^a-z]+.*",
    "ip[^a-z]{0,1}v6.*",
    ".*[^a-z]+ip[^a-z]{0,1}v6.*",
    ".*ip.*address.*",
    ".*source.*add.*",
    ".*add.*source.*",
    ".*destination.*add.*",
    ".*add.*destination.*",
    ".*src.*add.*",
    ".*add.*src.*",
    ".*d[e]{0,1}st.*add.*",
    ".*add.*d[e]{0,1}st.*",
    "ip",

    # US_Driving_License_Number
    "dl[^a-z]+.*",
    ".*[^a-z]+dl",
    ".*[^a-z]+dl[^a-z]+.*",
    ".*license.*(num|no).*",
    ".*(num|no).*license.*",
    ".*driv.*lic.*",
    ".*lic.*driv.*",
    "driv",
    "lic",

    # Swift_Code
    "bic[^a-z]+.*",
    ".*[^a-z]+bic",
    ".*[^a-z]+bic[^a-z]+.*",
    ".*swift.*(num|no).*",
    ".*(num|no).*swift.*",
    ".*swift.*code.*",
    ".*code.*swift.*",
    ".*swift.*",
    ".*business.*identifier.*code.*",
    "bic",
]


def detect_pii(column_name):
    """Detect PII in column name. Returns True if PII, False otherwise."""
    column_lower = column_name.lower()
    for pattern in RULES:
        if re.search(pattern, column_lower):
            return True
    return False


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--input', required=True, help='Input CSV with asset names')
    parser.add_argument('--output-dir', default='results/rule_based', help='Output directory')
    args = parser.parse_args()

    catalog = pd.read_csv(args.input)

    results = []
    for _, row in catalog.iterrows():
        column = row['name']
        asset_name = row['qualifiedName']
        is_pii = detect_pii(column)
        tags = ['PII'] if is_pii else []

        results.append({
            'asset_name': asset_name,
            'tags': tags,
        })

    results_df = pd.DataFrame(results)
    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    
    # Load ground truth and create comparison
    gt_df = pd.read_csv('data/ground_truth.csv')
    
    comparison = pd.merge(
        results_df[['asset_name', 'tags']],
        gt_df[['asset_name', 'true_tags']],
        on='asset_name', how='left'
    )
    comparison['true_tags'] = comparison['true_tags'].fillna('')
    
    # Convert string representations to actual lists
    comparison['true_tags_list'] = comparison['true_tags'].apply(
        lambda x: ast.literal_eval(x) if isinstance(x, str) else x
    )
    comparison['results_tags_list'] = comparison['tags'].apply(
        lambda x: x if isinstance(x, list) else []
    )
    
    comparison.to_csv(output_dir / 'comparison.csv', index=False)
    
    # Compute and print metrics
    results_sensitive = comparison['results_tags_list'].apply(lambda x: len(x) > 0)
    true_sensitive = comparison['true_tags_list'].apply(lambda x: len(x) > 0)
    
    tp = int((results_sensitive & true_sensitive).sum())
    tn = int((~results_sensitive & ~true_sensitive).sum())
    fp = int((results_sensitive & ~true_sensitive).sum())
    fn = int((~results_sensitive & true_sensitive).sum())
    
    precision = tp / (tp + fp) if (tp + fp) > 0 else 0
    recall = tp / (tp + fn) if (tp + fn) > 0 else 0
    f1 = 2 * precision * recall / (precision + recall) if (precision + recall) > 0 else 0
    accuracy = (tp + tn) / (tp + tn + fp + fn) if (tp + tn + fp + fn) > 0 else 0
    
    print(f"\nResults: TP={tp} TN={tn} FP={fp} FN={fn}")
    print(f"Precision: {precision:.3f}, Recall: {recall:.3f}, F1: {f1:.3f}, Accuracy: {accuracy:.3f}")
    
    # Save summary stats
    summary = {
        'timestamp': datetime.now().isoformat(),
        'total_assets': len(results_df),
        'tp': tp,
        'tn': tn,
        'fp': fp,
        'fn': fn,
        'precision': round(precision, 4),
        'recall': round(recall, 4),
        'f1': round(f1, 4),
        'accuracy': round(accuracy, 4)
    }
    pd.DataFrame([summary]).to_csv(output_dir / 'summary_stats.csv', index=False)
    
    pii_count = sum(1 for r in results if r['tags'])
    print(f"\nRule-based: {pii_count}/{len(results)} flagged as PII")
    print(f"Saved to {output_dir}")


if __name__ == '__main__':
    main()
