# Smart Benefits & Healthcare Claims Analytics (dbt + Airflow)

Automated analytics engineering pipeline modeling member benefit allocations, merchant redemptions (healthy food, OTC, transportation), and state partner KPIs for Metabase self-service reporting.

## Architecture
- **Orchestration:** Apache Airflow daily DAG (`dags/smart_benefits_daily_dag.py`)
- **Transformations:** dbt Core SQL models (`models/staging/` -> `models/marts/`)
- **Data Quality:** Automated schema uniqueness, not-null, and balance reconciliation tests (`schema.yml`)
- **BI Layer:** Curated marts powering internal Finance/Operations and external State Partner Metabase dashboards
