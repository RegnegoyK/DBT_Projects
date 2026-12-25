{{ config(materialized = 'incremental', keys = 'HOST_ID',
    incremental_strategy = 'merge',
    merge_update_columns = ['HOST_ID']
 ) }}

select
HOST_ID,
replace(HOST_NAME,' ','_') as HOST_NAME,
HOST_SINCE, IS_SUPERHOST, RESPONSE_RATE,
case
when response_rate > 95 then  'Very Good'
when response_rate > 80 then  'Good'
when response_rate > 60 then  'Fair'
else 'Poor' end as RESPONSE_RATE_Flag,
CREATED_AT
from {{ref('raw_host')}}
{% if is_incremental() %}
 where CREATED_AT > (select coalesce(max(CREATED_AT),'1900-01-01') from  {{ this }} )
{%endif%}