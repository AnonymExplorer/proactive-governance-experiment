# PDGP Evaluation Framework

This repository contains the experimental code and data for the paper titled: *"Artificial Intelligence-Powered Data Governance Platform: A Design Science Research Approach"*.

## Features

- **LLM-based classification**: Uses large language models to classify database columns as PII or non-PII
- **Rule-based baseline**: Implements DataHub Classify patterns for comparison
- **Multi-model evaluation**: Supports testing different LLM models and configurations
- **Comprehensive metrics**: Precision, Recall, F1, Accuracy, processing time
- **Apache Atlas integration**: Fetches metadata from and applies tags to Atlas

## Repository Structure

```
.
├── main.py              # LLM evaluation framework
├── baseline.py          # Rule-based baseline classifier
├── proactive.py         # Core LLM classification logic
├── generate_figures.py  # Visualization script
├── requirements.txt     # Python dependencies
├── import-hive.sh       # Hive schema import script
└── data/                # Database schemas and ground truth
    ├── *.hql           # 33 domain schemas (aerospace, healthcare, finance, etc.)
    └── ground_truth.csv # Expert-annotated ground truth (1776 columns)
```

## Prerequisites

To replicate this experiment, you need a running environment with the following components:

- An Apache Atlas instance
- An Apache Ranger instance
- An Apache Hive data warehouse
- An OpenAI-compatible provider

## Installation and Data Setup

Clone this repository:

```bash
git clone https://github.com/AnonymExplorer/proactive-governance-experiment.git
cd proactive-governance-experiment
```

Populate your Apache Hive data warehouse:

```bash
# Execute the SQL script to create the test schemas
./import-hive.sh data/
```

Setup the Python environment:

```bash
# Create a virtual environment and install dependencies
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

## Configuration

The experiment requires API endpoints and credentials via command-line arguments:

```bash
# Apache Atlas connection
--atlas-host http://your-atlas-host:21000
--atlas-user admin
--atlas-pass your-password

# LLM provider connection
--base-url http://your-ollama-host:11434/v1
--api-key dummy
--llm-model your-model-name
```

## Running the Experiment

**Note:** Confirm that Apache Atlas, Apache Ranger, and Apache Hive instances are well configured, i.e., all necessary plugins, hooks, tags, and services must be configured and enabled before running the experiment.

```bash
# Example configuration (adjust for your environment)
python main.py --atlas-host http://your-atlas:21000 --base-url http://your-llm:11434/v1

# Test without applying tags
python main.py --dry-run

# Run the full evaluation pipeline
python main.py --llm-model gpt-oss:20b

# Run the rule-based baseline for comparison
python baseline.py --input results/latest/assets_fetched.csv

```

The experiment executes the full evaluation pipeline, prints the summary tables, and saves the raw results and figures to the `results/` directory.

## Arguments

### main.py

| Argument | Default | Description |
|----------|---------|-------------|
| `--atlas-host` | http://10.20.20.167:21000 | Apache Atlas host URL |
| `--atlas-user` | admin | Apache Atlas username |
| `--atlas-pass` | admin | Apache Atlas password |
| `--base-url` | http://10.20.20.21:11434/v1 | OpenAI-compatible API endpoint |
| `--api-key` | dummy | API key for LLM provider |
| `--llm-model` | gpt-oss:20b | LLM model identifier |
| `--tags` | ["PII"] | Classification tags to apply |
| `--types` | ["hive_column"] | Asset types to classify |
| `--data-dir` | data | Directory containing ground truth CSV |
| `--results-dir` | results | Directory for output results |
| `--load-assets` | None | Load previously fetched assets from CSV |
| `--reasoning` | none | Reasoning effort (none/low/medium/high) |
| `--dry-run` | - | Test without applying tags to Atlas |
| `--no-timestamp` | - | Use 'latest' instead of timestamp for results dir |
| `-v, --verbose` | - | Enable verbose/debug logging |

### baseline.py

| Argument | Default | Description |
|----------|---------|-------------|
| `--input` | - | Input CSV with asset names (required) |
| `--output-dir` | results/rule_based | Output directory |

## Output

Results are saved to `results/YYYYMMDD_HHMMSS/` with:

- `results.csv` - Classification results
- `comparison.csv` - Comparison with ground truth
- `summary_stats.csv` - Metrics summary
- `assets_fetched.csv` - Fetched asset inventory
- `evaluation.log` - Execution log

## Example Results

### LLM (gpt-oss:20b)

| Metric | Value |
|--------|-------|
| F1 | 0.848 |
| Precision | 0.776 |
| Recall | 0.934 |
| Mean Time | 4.6s/asset |

### Rule-Based Baseline

| Metric | Value |
|--------|-------|
| F1 | 0.620 |
| Precision | 0.586 |
| Recall | 0.657 |

**LLM improvement: +37% F1 over rule-based baseline**

## Dataset

- **1776 hive_column** entities distributed across **200 hive_table** entities within **87 hive_db** entities.
- **33 domains**: aerospace, agriculture, astronomy, automotive, biology, books, chemistry, cryptocurrency, education, energy, fashion, finance, food, games, government, healthcare, insurance, legal, logistics, manufacturing, movies, music, pets, pharmacy, real estate, retail, social media, sports, technology, telecom, transportation, travel, university.
- The ground truth was annotated based on GDPR Article 4(1) definition of personal data.
