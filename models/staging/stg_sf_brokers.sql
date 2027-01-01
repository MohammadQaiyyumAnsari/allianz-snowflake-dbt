SELECT
    insured_id,
    broker_id,
    TRIM(country) AS country,
    CASE
        WHEN email IS NULL THEN 'MISSING_EMAIL'
        ELSE CONCAT('***@', SPLIT_PART(email, '@', 2))
    END AS email_masked,
    CAST(updated_at AS DATE) AS updated_at
FROM read_csv_auto('raw_data/sf_brokers.csv')
WHERE insured_id IS NOT NULL
