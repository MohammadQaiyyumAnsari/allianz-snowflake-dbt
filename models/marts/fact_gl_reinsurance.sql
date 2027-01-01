SELECT
    gl_id,
    entry_type,
    amount_eur,
    posting_date
FROM {{ ref('stg_sap_gl_entries') }}
