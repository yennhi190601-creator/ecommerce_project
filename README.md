# 🛒 E-Commerce Data Warehouse & Analytics Platform

This repository contains a modern data warehouse (DWH) and analytics platform designed for the **Olist Brazilian E-Commerce Dataset** (over 1M+ rows of customers, items, reviews, and geo coordinates). 

It implements a complete end-to-end ELT pipeline using **DuckDB** as the local OLAP database, **dbt Core** for Kimball dimensional transformations.

---

## 🏗️ The Technology Stack

* **Storage & Query Engine**: **DuckDB** (`ecommerce.db`) - extremely fast vectorized local columnar database.
* **Transformation**: **dbt Core** (`dbt-duckdb` adapter) - modular SQL compiling, dependency graphs, and documentation.
* **Orchestration**: **Apache Airflow & Astronomer Cosmos** - schedules the python ingestion and compiles dbt projects dynamically into Airflow tasks.
* **Validation & Lineage**: **Bruin CLI** - fast validation of sql syntax, query rendering, and local connections.
* **Reporting (BI)**: **Evidence.dev** - markdown-based static BI dashboard querying DuckDB natively.
* **Formatting & Quality**: **SQLFluff** - SQL linter to enforce style guides.
* **Package Management**: **uv** - Astral's lightning-fast Rust-based Python packaging tool.

---

## 📁 Project Structure

```

ecommerce_pipeline/
├── .env                        # Local environment variables (paths)
├── .gitignore                  # Git exclusions for db, target, logs
├── requirements.txt            # Python dependencies (dbt, duckdb, airflow, cosmos)
├── README.md                   # Project overview & documentation
├── dataset/                    # Raw Olist CSV files
├── ingestion/
│   └── ingest.py               # Vectorized Python script to load CSVs into DuckDB
├── ecommerce_dbt/              # dbt Project root
│   ├── dbt_project.yml         # dbt settings (staging, intermediate, marts schemas)
│   ├── profiles.yml            # DuckDB adapter configurations
│   ├── packages.yml            # dbt dependencies (dbt_utils)
│   └── models/
│       ├── staging/            # Staging views (1:1 maps, type casting, renaming)
│       ├── intermediate/       # Intermediate views (payment and review rollups, joins)
│       └── marts/              # Star Schema analytics tables (dim_ & fct_)
└── ecommerce.db/  
└── dashboard/                  # Evidence.dev Dashboard
    
```
---
## 📊 Analytical Dimensional Model

The pipeline maps the Olist database to a clean Star Schema:
* **`dim_customers`**: Deduplicated geographic demographics (State, City, coordinates) mapped to customer accounts.
* **`dim_products`**: Product dimensions translated to English category labels.
* **`dim_sellers`**: Seller records supplemented with geolocation coordinates.
* **`fct_orders`**: Grain at the order level, summing totals, payment divisions, review rankings, and shipping delays.
* **`fct_order_items`**: Grain at the order line-item level.
* **`fct_monthly_kpis`**: Monthly financial, traffic, and rating aggregation matrix.

---

## 🤝 Connect & Community

* **Author**: [Nhi Nguyen](https://www.linkedin.com/in/nhinguyen/)
