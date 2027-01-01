SELECT
    claim_id,
    policy_id,
    CAST(claim_amount_eur AS DOUBLE) AS claim_amount_eur,
    UPPER(TRIM(claim_status)) AS claim_status,
    CAST(claim_date AS DATE) AS claim_date
FROM read_csv_auto('raw_data/td_claims_hist.csv')
WHERE claim_id IS NOT NULL
