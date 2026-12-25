{{
  config(
    materialized = 'ephemeral',
    )
}}

WITH hosts AS
(
    SELECT
        HOST_ID,
        HOST_NAME,
        HOST_SINCE,
        IS_SUPERHOST,
        RESPONSE_RATE_FLAG,
        HOST_CREATED_AT
    FROM
       {{ ref('data_final') }}
)
SELECT * FROM hosts