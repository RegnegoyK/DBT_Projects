{{config(materialized = 'incremental', keys = 'BOOKING_ID',
  incremental_strategy = 'merge',
  merge_update_columns = ['BOOKING_ID']

) }}

select
booking_id,
listing_id,
booking_date,
{{ calculate_final_price('NIGHTS_BOOKED', 'BOOKING_AMOUNT','CLEANING_FEE','SERVICE_FEE',2) }} as total_amount,
booking_status,
created_at
from {{ref('raw_bookings')}}
{% if is_incremental() %}
 where CREATED_AT > (select coalesce(max(CREATED_AT),'1900-01-01') from  {{ this }} )
{%endif%}