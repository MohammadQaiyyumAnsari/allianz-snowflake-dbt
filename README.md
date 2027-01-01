# Allianz SE Insurance Data Warehouse (dbt + DuckDB)

A modern analytics engineering project implementing **Medallion-style staging & marts**, **SCD Type 2 snapshots**, and automated **Data Quality tests** using **dbt** and **DuckDB**.

## Architecture Overview

1. **Staging Layer (Views)**
   - stg_mysql_policies - Cleaned policy master data
   - stg_sap_gl_entries - General ledger reinsurance entries
   - stg_sf_brokers - Salesforce broker records
   - stg_td_claims - Teradata claims staging

2. **Snapshot Layer (SCD Type 2)**
   - snapshots.dim_insured - Tracks historical attribute changes over time using dbt_scd_id, dbt_updated_at, dbt_valid_from, and dbt_valid_to.

3. **Gold Marts Layer (Star Schema Tables)**
   - dim_policy
   - fact_claims
   - fact_gl_reinsurance

4. **Data Quality Tests**
   - not_null & unique on dim_policy.policy_id and fact_claims.claim_id
   - accepted_values on fact_claims.claim_status (APPROVED, PENDING, REJECTED)

## Tech Stack
- **dbt (data build tool)**
- **DuckDB** (local analytical database)
- **SQL & Python**

## How to Run
- dbt build --profiles-dir .
- dbt docs generate --profiles-dir .
- dbt docs serve --profiles-dir .

## Build Verification
Finished running 1 snapshot, 3 table models, 5 data tests, 4 view models in 4.12s
Done. PASS=13 WARN=0 ERROR=0 SKIP=0 NO-OP=0 TOTAL=13
