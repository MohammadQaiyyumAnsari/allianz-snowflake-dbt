SELECT
    c.claim_id,
    c.policy_id,
    p.insured_id,
    p.region,
    c.claim_amount_eur,
    c.claim_status,
    c.claim_date
FROM {{ ref('stg_td_claims') }} c
LEFT JOIN {{ ref('stg_mysql_policies') }} p
    ON c.policy_id = p.policy_id
