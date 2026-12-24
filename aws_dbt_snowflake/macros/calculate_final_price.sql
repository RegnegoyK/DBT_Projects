{% macro calculate_final_price(nightsBookedValue,BookingAmountValue,CleaningFeeValue,ServiceFeeValue,precision) %}
    round(({{nightsBookedValue}}*{{BookingAmountValue}}+{{CleaningFeeValue}}+{{ServiceFeeValue}}),{{precision}})
 {% endmacro %}