SELECT
    policy_id,
    insured_id,
    UPPER(TRIM(coverage_type)) AS coverage_type,
    TRIM(region) AS region,
    CAST(annual_premium_eur AS DOUBLE) AS annual_premium_eur,
    CAST(start_date AS DATE) AS start_date
FROM read_csv_auto('raw_data/mysql_policies.csv')
WHERE policy_id IS NOT NULL
