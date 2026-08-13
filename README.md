# 🛒 E-Commerce Pipeline end to end

This repository contains a modern data warehouse (DWH) and analytics platform designed for the **Olist Brazilian E-Commerce Dataset** (over 1M+ rows of customers, items, reviews, and geo coordinates). 

It implements a complete end-to-end ELT pipeline using **DuckDB** as the local OLAP database, **dbt Core** for Kimball dimensional transformations, **Prefect** for orchestrating task groups.

---

## 🏗️ The Technology Stack

* **Storage & Query Engine**: **DuckDB** (`ecommerce.db`) - extremely fast vectorized local columnar database.
* **Transformation**: **dbt Core** (`dbt-duckdb` adapter) - modular SQL compiling, dependency graphs, and documentation.
* **Orchestration**: **Prefect** - schedules the python ingestion and compiles dbt projects dynamically into Prefect tasks.

---

## 📁 Project Structure

```

ecommerce_pipeline/
├── .gitignore                  
├── requirements.txt            
├── README.md                   
├── dataset/                    
├── ingestion/
│   └── ingest.py               
├── ecommerce_dbt/              
│   ├── dbt_project.yml         
│   ├── profiles.yml            
│   ├── packages.yml            
│   └── models/
│       ├── staging/            
│       ├── intermediate/       
│       └── marts/              
|── orchestraion/
│   └── prefect.py             
└── ecommerce.db/  
└── images/   
└── dashboard/                 
    
```
---

## 🚀 Overview dataset
![Overview dataset](images/image.png)

---
## 📊 Analytical Dimensional Model

The pipeline maps the Olist database to a clean Star Schema:
* **`dim_customers`**: 
* **`dim_products`**: 
* **`dim_sellers`**: 
* **`dim_date`**: 
* **`fct_orders`**: 
* **`fct_order_items`**: Grain at the order line-item level.

---

## 🤝 Connect & Community

* **Author**: [Nhi Nguyen]
