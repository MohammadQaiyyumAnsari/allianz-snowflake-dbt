SELECT
    p.policy_id,
    p.insured_id,
    p.coverage_type,
    p.region,
    p.annual_premium_eur,
    p.start_date
FROM {{ ref('stg_mysql_policies') }} p
