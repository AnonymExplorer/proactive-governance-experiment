#!/usr/bin/env python3
"""PDGP Evaluation Framework"""

import argparse
import ast
import logging
import sys
import time
from datetime import datetime
from pathlib import Path

import pandas as pd
from openai import OpenAI

from proactive import get_atlas_assets_by_type, classify_asset_with_llm, apply_tags_to_atlas


def fetch_or_load_assets(args, atlas_host, atlas_auth, logger):
    """Fetch assets from Atlas or load from CSV."""
    if args.load_assets:
        logger.info(f"Loading assets from {args.load_assets}...")
        all_assets_df = pd.read_csv(args.load_assets)
        all_assets = [
            {'guid': row['guid'], 'typeName': row['typeName'],
             'attributes': {'qualifiedName': row['qualifiedName'], 'name': row['name']}}
            for _, row in all_assets_df.iterrows()
        ]
        logger.info(f"Loaded {len(all_assets)} assets")
    else:
        all_assets = []
        for asset_type in args.types:
            logger.info(f"Fetching {asset_type}...")
            assets = get_atlas_assets_by_type(asset_type, atlas_host, atlas_auth, logger=logger)
            all_assets.extend(assets)
            logger.info(f"Found {len(assets)} {asset_type}")

        all_assets_df = pd.DataFrame([{
            'guid': a['guid'],
            'typeName': a.get('typeName'),
            'qualifiedName': a['attributes'].get('qualifiedName'),
            'name': a['attributes'].get('name'),
            'owner': a['attributes'].get('owner'),
        } for a in all_assets])
        all_assets_df.to_csv(output_dir / "assets_fetched.csv", index=False)
        logger.info(f"Saved {len(all_assets)} assets")

    return all_assets


def classify_assets(all_assets, args, client, atlas_host, atlas_auth, output_dir, logger):
    """Classify assets and measure processing time."""
    logger.info("Classifying...")
    results = []
    max_retries = 20

    for asset in all_assets:
        name = asset['attributes'].get('qualifiedName', asset['guid'])
        guid = asset['guid']
        tags_found = None
        evidence = None
        processing_time = 0

        for attempt in range(max_retries):
            try:
                start = time.time()
                tags_found, evidence = classify_asset_with_llm(
            asset, args.tags, client, args.llm_model,
            reasoning_effort=args.reasoning, logger=logger
        )
                processing_time = time.time() - start
                
                if tags_found and not args.dry_run:
                    apply_tags_to_atlas(guid, tags_found, atlas_host, atlas_auth)
                
                break  # success
            except Exception as e:
                if attempt < max_retries - 1:
                    logger.info(f"Retry {attempt + 2}/{max_retries} for {name}: {e}")
                    continue
                # all retries failed
                logger.error(f"Fatal after {max_retries} retries: {e}")
                logger.info("Saving partial results before exit...")
                partial_df = pd.DataFrame(results)
                partial_df.to_csv(output_dir / "results_partial.csv", index=False)
                sys.exit(1)

        results.append({
            "asset_name": name,
            "tags": tags_found,
            "evidence": evidence,
            "processing_time_sec": round(processing_time, 2)
        })
        logger.info(f"{name}: {tags_found} ({processing_time:.2f}s)")

    return pd.DataFrame(results)


def compute_metrics(results_df, gt_df, logger):
    """Compute classification metrics against ground truth."""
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

    logger.info(f"Results: TP={tp} TN={tn} FP={fp} FN={fn}")
    logger.info(f"Precision: {precision:.3f}, Recall: {recall:.3f}, F1: {f1:.3f}")

    return {
        'tp': tp, 'tn': tn, 'fp': fp, 'fn': fn,
        'precision': precision, 'recall': recall, 'f1': f1, 'accuracy': accuracy,
        'mean_time': results_df['processing_time_sec'].mean(),
        'std_dev': results_df['processing_time_sec'].std()
    }, comparison


def save_outputs(results_df, metrics, comparison, output_dir, logger, llm_model=None, reasoning=None):
    """Save all output files."""
    # Results
    results_df.to_csv(output_dir / "results.csv", index=False)

    # Summary stats
    summary = {
        'timestamp': datetime.now().isoformat(),
        'llm_model': llm_model,
        'reasoning': reasoning,
        'total_assets': len(results_df),
        **metrics
    }
    pd.DataFrame([summary]).to_csv(output_dir / "summary_stats.csv", index=False)
    logger.info(f"Summary saved to {output_dir / 'summary_stats.csv'}")

    # Comparison
    comparison.to_csv(output_dir / "comparison.csv", index=False)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--atlas-host', default="http://10.20.20.167:21000", help='Apache Atlas host URL')
    parser.add_argument('--atlas-user', default="admin", help='Apache Atlas username')
    parser.add_argument('--atlas-pass', default="admin", help='Apache Atlas password')
    parser.add_argument('--base-url', default="http://10.20.20.21:11434/v1", help='OpenAI-compatible API endpoint')
    parser.add_argument('--api-key', default="dummy", help='API key for LLM provider')
    parser.add_argument('--llm-model', default="gpt-oss:20b", help='LLM model identifier')
    parser.add_argument('--tags', nargs='+', default=["PII"], help='Classification tags to apply')
    parser.add_argument('--types', nargs='+', default=["hive_column"], help='Asset types to classify')
    parser.add_argument('--data-dir', type=Path, default=Path("data"), help='Directory containing ground truth CSV')
    parser.add_argument('--results-dir', type=Path, default=Path("results"), help='Directory for output results')
    parser.add_argument('--load-assets', type=Path, default=None, help='Load previously fetched assets from CSV')
    parser.add_argument('--reasoning', default='none', help='Reasoning effort (none/low/medium/high)')
    parser.add_argument('--dry-run', action='store_true', help='Test without applying tags to Atlas')
    parser.add_argument('--no-timestamp', action='store_true', help='Use 'latest' instead of timestamp for results dir')
    parser.add_argument('-v', '--verbose', action='store_true', help='Enable verbose/debug logging')
    args = parser.parse_args()

    # Output dir (must be before logging config)
    if args.no_timestamp:
        output_dir = args.results_dir / "latest"
    else:
        output_dir = args.results_dir / datetime.now().strftime("%Y%m%d_%H%M%S")
    output_dir.mkdir(parents=True, exist_ok=True)

    logging.basicConfig(
        level=logging.DEBUG if args.verbose else logging.INFO,
        format='%(asctime)s - %(levelname)s - %(message)s',
        handlers=[
            logging.StreamHandler(sys.stdout),
            logging.FileHandler(output_dir / 'evaluation.log')
        ]
    )
    logger = logging.getLogger()

    # Initialize client
    client = OpenAI(base_url=args.base_url, api_key=args.api_key)
    atlas_auth = (args.atlas_user, args.atlas_pass)

    # Fetch or load assets
    all_assets = fetch_or_load_assets(args, args.atlas_host, atlas_auth, logger)

    # Classify
    results_df = classify_assets(
        all_assets, args, client, args.atlas_host, atlas_auth, output_dir, logger
    )

    # Compare with ground truth
    logger.info("Comparing with ground truth...")
    try:
        gt_df = pd.read_csv(args.data_dir / "ground_truth.csv")
        metrics, comparison = compute_metrics(results_df, gt_df, logger)
        save_outputs(results_df, metrics, comparison, output_dir, logger, 
                       llm_model=args.llm_model, reasoning=args.reasoning)
    except Exception as e:
        logger.error(f"Comparison failed: {e}")
        results_df.to_csv(output_dir / "results.csv", index=False)

    logger.info(f"Done. Output: {output_dir}")


if __name__ == "__main__":
    sys.exit(main())
