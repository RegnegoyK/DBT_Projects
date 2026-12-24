select
order_id,order_date,sales,current_timestamp() as curr_time
from {{source('source','sample_data')}}