import os
import json
import csv
from langgraph_sdk import get_client

# Function to detect file type and load data
def load_input_file(file_path):
    if file_path.endswith('.csv'):
        with open(file_path, 'r') as f:
            reader = csv.DictReader(f)
            data = [row for row in reader]
        return data, 'csv'
    elif file_path.endswith('.json'):
        with open(file_path, 'r') as f:
            data = json.load(f)
        return data, 'json'
    else:
        raise ValueError("Unsupported file format. Please use .csv or .json.")

def detect_foreign_keys(data):
    # Simple foreign key detection: look for columns ending with '_id' that are not 'id'
    foreign_keys = []
    if isinstance(data, list) and data:
        columns = data[0].keys()
        for col in columns:
            if col.endswith('_id') and col != 'id':
                # Assume reference to another table named after the prefix
                ref_table = col[:-3]  # Remove '_id'
                foreign_keys.append({
                    'column': col,
                    'ref_table': f"{ref_table}",
                    'ref_column': 'id'
                })
    return foreign_keys

def generate_column_descriptions(data):
    # Placeholder: Implement AI-based column description generation
    # For demonstration, return generic descriptions
    if isinstance(data, list) and data:
        return {col: f"Description for {col}" for col in data[0].keys()}
    return {}

def generate_sql_schema(data, foreign_keys, column_descriptions, table_name="data_vault_table"):
    # Segregate table names as dim_ or fact_ based on typical logic
    dim_tables = ["users", "products", "categories", "coupons", "addresses"]
    fact_tables = ["orders", "order_coupons", "payments", "shipments", "reviews", "sample_data"]
    prefix = "dim_" if table_name in dim_tables else "fact_"
    table_name_prefixed = f"{prefix}{table_name}"

    if isinstance(data, list) and data:
        columns = data[0].keys()
        sql = f"DROP TABLE IF EXISTS {table_name_prefixed};\nCREATE TABLE IF NOT EXISTS {table_name_prefixed} (\n"
        col_defs = []
        for col in columns:
            col_def = f"    {col} VARCHAR(255) -- {column_descriptions.get(col, '')}"
            col_defs.append(col_def)
        sql += ",\n".join(col_defs)
        # Add foreign key constraints
        if foreign_keys:
            fk_defs = []
            for fk in foreign_keys:
                fk_defs.append(f"    FOREIGN KEY ({fk['column']}) REFERENCES {fk['ref_table']}({fk['ref_column']})")
            sql += ",\n" + ",\n".join(fk_defs)
        sql += "\n);\n"
        return sql
    return ""

def generate_data_vault_model(data, file_type, table_name="data_vault_table"):
    # Use LangGraph client for future MCP integration (placeholder)
    client = get_client(url=None)

    foreign_keys = detect_foreign_keys(data)
    column_descriptions = generate_column_descriptions(data)
    sql_schema = generate_sql_schema(data, foreign_keys, column_descriptions, table_name)
    return sql_schema, foreign_keys, column_descriptions

# Main function
def main():
    input_folder = './bronze/'
    output_folders = {
        'bronze': './bronze/',
        'silver': './silver/',
        'gold': './gold/'
    }

    # Ensure all output folders exist
    for folder in output_folders.values():
        os.makedirs(folder, exist_ok=True)

    # Aggregate DDLs for each layer
    ddls = {layer: [] for layer in ['bronze', 'silver', 'gold']}

    for file_name in os.listdir(input_folder):
        file_path = os.path.join(input_folder, file_name)
        table_name = os.path.splitext(file_name)[0]

        try:
            data, file_type = load_input_file(file_path)
            sql_model, foreign_keys, column_descriptions = generate_data_vault_model(data, file_type, table_name)

            # Collect DDLs for each layer
            for layer in ['bronze', 'silver', 'gold']:
                ddls[layer].append(sql_model)

            # ...existing code...

            print(f"Processed: {file_name}")
        except Exception as e:
            print(f"Failed to process {file_name}: {e}")

    # Write aggregated DDLs to a single .sql file per layer
    for layer in ['bronze', 'silver', 'gold']:
        output_file = os.path.join(output_folders[layer], "data_vault_model.sql")
        with open(output_file, 'w') as f:
            f.write("\n\n".join(ddls[layer]))
    print("Aggregated DDLs saved to data_vault_model.sql in each layer.")

if __name__ == '__main__':
    main()