{%- set text = ["Shubh","Laabh","Jay","Ajay"] -%}


{% for i in text %}
  {%if i != "Jay" %}

    {{- i -}}

   {%else%}
    I will kill {{ i }}

   {% endif %}
 {% endfor %}




