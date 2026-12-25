{{config(materialized = 'incremental', keys = 'LISTING_ID',
 incremental_strategy = 'merge',
  merge_update_columns = ['LISTING_ID']
) }}

select
LISTING_ID, HOST_ID, PROPERTY_TYPE, ROOM_TYPE, CITY, COUNTRY, ACCOMMODATES,
BEDROOMS, BATHROOMS, PRICE_PER_NIGHT,
{{ tag('cast(price_per_night as int)')}} as PRICE_PER_NIGHT_TAG,
CREATED_AT
from {{ref('raw_listings')}}
{% if is_incremental() %}
 where CREATED_AT > (select coalesce(max(CREATED_AT),'1900-01-01') from  {{ this }} )
{%endif%}
