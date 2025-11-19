# Data Vault Data Model Project

This project uses LangGraph to generate a Data Vault data model. It supports the following features:

- Input: `.csv` or `.json` files (automatic detection)
- Output: `.sql` file containing the data model creation queries
- Automatic foreign key detection
- Column description generation using AI
- ERD diagram generation
- JSON star schema conversion
- CSV data catalog metadata builder
- Save model as `.sql`

## Folder Structure

- `bronze/`: Raw data files
- `silver/`: Processed data files
- `gold/`: Finalized data models

## Future Integration

This project is designed for future integration with an MCP server.

## Getting Started

1. Place your input files in the `bronze/` folder.
2. Run the main script to generate the data model.
3. Check the `gold/` folder for the output `.sql` file.

## Requirements

- Python 3.8+
- LangGraph library

## Installation

Install the required dependencies:

```bash
pip install -r requirements.txt
```

## Usage

Run the main script:

```bash
python main.py
```