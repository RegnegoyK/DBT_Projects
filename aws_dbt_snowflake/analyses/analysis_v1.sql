{% set nights_booked_inp =1 %}
{% set flag_val =2 %}
{% set columns_to_select =  ['NIGHTS_BOOKED','BOOKING_ID','BOOKING_AMOUNT'] %}

select
{% for columns in columns_to_select %}
    {{columns}}
    {% if not loop.last %}, {% endif %}
{% endfor %}
from {{ ref('raw_bookings') }}
{% if flag_val  ==  1 %}
    where nights_booked > {{nights_booked_inp}}
{% else %}
    where nights_booked = {{nights_booked_inp}}
{% endif %}