{% snapshot dim_insured %}
{{
    config(
      target_schema='snapshots',
      unique_key='insured_id',
      strategy='check',
      check_cols=['country', 'broker_id']
    )
}}
SELECT
    insured_id,
    broker_id,
    country,
    email_masked,
    updated_at
FROM {{ ref('stg_sf_brokers') }}
{% endsnapshot %}
