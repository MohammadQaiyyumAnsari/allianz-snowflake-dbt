# 🏛️ Allianz SE Insurance Data Warehouse (dbt + DuckDB)

![dbt](https://img.shields.io/badge/Transform-dbt%20Core-FF694B?style=for-the-badge&logo=dbt&logoColor=white)
![DuckDB](https://img.shields.io/badge/Warehouse-DuckDB-FFF000?style=for-the-badge&logo=duckdb&logoColor=black)
![SQL](https://img.shields.io/badge/Language-SQL%20%26%20Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Tests](https://img.shields.io/badge/Build%20Verification-PASS%3D13%20%7C%20ERROR%3D0-2EA043?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Active-success?style=for-the-badge)

A modern **Analytics Engineering** project implementing Medallion-style **staging & marts**, **SCD Type 2 snapshots**, and automated **Data Quality tests** using **dbt (data build tool)** and **DuckDB**—built to model an insurance and reinsurance data warehouse locally with zero cloud cost.

---

## 🏗️ Architecture Overview

```text
Multi-Source Insurance Data (MySQL, SAP GL, Salesforce, Teradata)
        │
        ▼
┌──────────────────────────────────────────────────────────┐
│  1. Staging Layer (Views)                                │
│     ├── stg_mysql_policies     (Cleaned policy master)   │
│     ├── stg_sap_gl_entries     (GL reinsurance entries)  │
│     ├── stg_sf_brokers         (Salesforce brokers)      │
│     └── stg_td_claims          (Teradata claims staging) │
└──────────────────────────┬───────────────────────────────┘
                           │
                           ▼
┌──────────────────────────────────────────────────────────┐
│  2. Snapshot Layer (SCD Type 2)                          │
│     └── snapshots.dim_insured                            │
│         • Tracks historical changes via:                 │
│           dbt_scd_id, dbt_updated_at,                    │
│           dbt_valid_from, dbt_valid_to                   │
└──────────────────────────┬───────────────────────────────┘
                           │
                           ▼
┌──────────────────────────────────────────────────────────┐
│  3. Gold Marts Layer (Star Schema Tables)                │
│     ├── dim_policy                                       │
│     ├── fact_claims                                      │
│     └── fact_gl_reinsurance                              │
└──────────────────────────┬───────────────────────────────┘
                           │
                           ▼
┌──────────────────────────────────────────────────────────┐
│  4. Automated Data Quality Tests (5 Tests)               │
│     ├── not_null & unique: dim_policy.policy_id          │
│     ├── not_null & unique: fact_claims.claim_id          │
│     └── accepted_values: fact_claims.claim_status        │
│         ('APPROVED', 'PENDING', 'REJECTED')              │
└──────────────────────────────────────────────────────────┘
```

---

## ✨ Pipeline Layers

| Layer | Materialization | Models / Objects | Description |
| :--- | :--- | :--- | :--- |
| **Staging** | View | `stg_mysql_policies`, `stg_sap_gl_entries`, `stg_sf_brokers`, `stg_td_claims` | Cleans and standardizes raw source feeds for downstream modeling. |
| **Snapshot** | SCD Type 2 | `snapshots.dim_insured` | Tracks historical attribute changes over time using `dbt_scd_id`, `dbt_updated_at`, `dbt_valid_from`, and `dbt_valid_to`. |
| **Gold Marts** | Table (Star Schema) | `dim_policy`, `fact_claims`, `fact_gl_reinsurance` | Analytics-ready dimension and fact tables supporting claims and reinsurance reporting. |
| **Data Quality** | dbt Tests | `not_null`, `unique`, `accepted_values` | Automated validation checks across primary keys and `claim_status` values. |

---

## 🛠️ Tech Stack

- **Transformation & Modeling:** dbt (data build tool)
- **Analytical Database:** DuckDB (local analytical warehouse)
- **Languages:** SQL & Python

---

## 🚀 How to Run

```powershell
# 1. Clone the repository
git clone [https://github.com/MohammadQaiyyumAnsari/](https://github.com/MohammadQaiyyumAnsari/)<your-repo-name>.git
cd <your-repo-name>

# 2. Build snapshots, staging views, mart tables, and run data quality tests
dbt build --profiles-dir .

# 3. Generate and serve interactive dbt documentation & lineage graph
dbt docs generate --profiles-dir .
dbt docs serve --profiles-dir .
```

*(Replace `<your-repo-name>` with your exact GitHub repository name before committing.)*

---

## ✅ Build Verification

```text
Finished running 1 snapshot, 3 table models, 5 data tests, 4 view models in 4.12s.
Done. PASS=13 WARN=0 ERROR=0 SKIP=0 NO-OP=0 TOTAL=13
```

---

## 👤 Author

**Mohammad Qaiyyum Ansari**  
Senior Data Engineer | Python • SQL • PySpark • Databricks • Snowflake • dbt • AWS • Azure  
- **GitHub:** [@MohammadQaiyyumAnsari](https://github.com/MohammadQaiyyumAnsari)
- **LinkedIn:** [linkedin.com/in/mohammadqaiyyumansari](https://www.linkedin.com/in/mohammadqaiyyumansari/)
