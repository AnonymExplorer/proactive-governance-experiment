# Artificial Intelligence-Powered Data Governance Platform: Experimental Replication Package

This repository contains the experimental code and data for the paper titled: *"Artificial Intelligence-Powered Data Governance Platform: A Design Science Research Approach"*.

## Citation

If you use this code or refer to our results in your research, please cite the paper:

```bibtex
@article{_,
  title     = {Artificial Intelligence-Powered Data Governance Platform: A Design Science Research Approach},
  author    = {},
  year      = {},
  journal   = {},
  volume    = {},
  pages     = {},
  publisher = {},
  issn      = {},
  doi       = {}
}
```

## Repository Structure
The package is organized to map directly to the workflow of the experiment.
-   `evaluation_notebook.ipynb`: The main Jupyter Notebook that runs the evaluation and generates results.
-   `data/`: Contains the input data for the experiment:
    -   **`create_schemas.sql`**: The SQL script used to create the 99 tables and 323 columns in Apache Hive.
    -   `ground_truth.csv`: The ground truth data used for the effectiveness analysis.
-   `results/`: Contains the output CSV files and PDF figures generated after running the experiment.
-   `requirements.txt`: Lists all Python dependencies.
-   `LICENSE`: Attribution 4.0 International License.

## Setup Instructions

### Prerequisites
To replicate this experiment, you need a running environment with the following components:
1.  An Apache Atlas instance.
2.  An Apache Ranger instance.
3.  An Apache Hive data warehouse.
4.  A locally hosted, OpenAI-compatible LLM server.
5.  Python 3.8+

### Installation and Data Setup

1. Clone this repository:
   ```bash
   git clone https://github.com/makermi/proactive-governance-experiment.git
   cd proactive-governance-experiment
   ```
2. Populate your Apache Hive data warehouse: Execute the SQL script to create the test schemas:
   ```bash
   hive -f data/create_schemas.sql
   ```

3.  Setup the Python environment: Create a virtual environment and install dependencies:
    ```bash
    python -m venv venv
    source venv/bin/activate
    pip install -r requirements.txt
    ```

### Configuration

The experiment requires API endpoints and credentials. Create a file named `.env` in the project root and add your values:
```
ATLAS_USER="admin"
ATLAS_PASS="your-atlas-password"
```

**Note:** Confirm that Apache Atlas, Apache Ranger, and Apache Hive instances are well configured, i.e., all necessary plugins, hooks, tags, and services must be configured and enabled *before* running the experiment.

## Running the Experiment
Follow these steps to generate the results:
1.  Launch the Jupyter Notebook server:
    ```bash
    jupyter notebook
    ```
2.  Open `evaluation_notebook.ipynb` in your browser.
3.  Update the hostnames within the notebook code for your Atlas and LLM server to match your environment.
4.  Run all cells in the notebook from top to bottom.

The notebook executes the full evaluation pipeline, prints the summary tables, and saves the raw results and figures to the `results/` directory.
