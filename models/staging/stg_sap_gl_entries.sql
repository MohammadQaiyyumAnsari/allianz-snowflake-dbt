SELECT
    gl_id,
    UPPER(TRIM(entry_type)) AS entry_type,
    CAST(amount_eur AS DOUBLE) AS amount_eur,
    CAST(posting_date AS DATE) AS posting_date
FROM read_csv_auto('raw_data/sap_gl_entries.csv')
WHERE gl_id IS NOT NULL
