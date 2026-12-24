select
*
from
{{ref('bronze_orders')}}
where total_revenue_gbp <=0


