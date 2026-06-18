import duckdb
import os

# Connect to the DuckDB database file (will create if not exists)
db_path = "ecommerce.db"
conn = duckdb.connect(db_path)

# Create raw schema
conn.execute("CREATE SCHEMA IF NOT EXISTS raw;")

# List of CSV files and target tables
datasets = {
    "raw_customers":            "dataset/olist_customers_dataset.csv",
    "raw_geolocation":          "dataset/olist_geolocation_dataset.csv",
    "raw_order_items":          "dataset/olist_order_items_dataset.csv",
    "raw_order_payments":       "dataset/olist_order_payments_dataset.csv",
    "raw_order_reviews":        "dataset/olist_order_reviews_dataset.csv",
    "raw_orders":               "dataset/olist_orders_dataset.csv",
    "raw_products":             "dataset/olist_products_dataset.csv",
    "raw_sellers":              "dataset/olist_sellers_dataset.csv",
    "raw_category_translation": "dataset/product_category_name_translation.csv"
}

print("🚀 Starting data ingestion into DuckDB...")
for table_name, csv_path in datasets.items():
    if os.path.exists(csv_path):
        conn.execute(f"""
            CREATE OR REPLACE TABLE raw.{table_name} AS 
            SELECT * FROM read_csv_auto('{csv_path}');
        """)
        print(f"✅ Loaded {csv_path} into raw.{table_name}")
    else:
        print(f"❌ File not found: {csv_path}")

# Verify count of tables loaded
tables = conn.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'raw';").fetchall()
print(f"\n📊 Verification: Loaded {len(tables)} tables into schema 'raw'")
for t in tables:
    count = conn.execute(f"SELECT COUNT(*) FROM raw.{t[0]};").fetchone()[0]
    print(f"  - raw.{t[0]}: {count:,} rows")

conn.close()
print("\n🎉 Ingestion completed successfully!")