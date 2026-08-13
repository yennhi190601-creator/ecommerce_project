from pathlib import Path
import subprocess

from prefect import flow, task

# Thư mục gốc của project
ROOT = Path(__file__).resolve().parent.parent


@task(name="Ingest CSV to DuckDB")
def ingest():
    subprocess.run(
        ["python", str(ROOT / "ingestion" / "ingest.py")],
        check=True
    )


@task(name="Run dbt models")
def run_dbt():
    subprocess.run(
        ["dbt", "run"],
        cwd=ROOT / "ecommerce_dbt",
        check=True
    )


@task(name="Check data quality")
def check_data():
    subprocess.run(
        ["python", str(ROOT / "check_data.py")],
        check=True
    )


@flow(name="Ecommerce ELT")
def ecommerce_pipeline():
    ingest()
    run_dbt()
    check_data()


if __name__ == "__main__":
    ecommerce_pipeline()