{% macro entity_name(ontology, entity) -%}
    {{ ref(get_entity_model(ontology, entity)) }}
{%- endmacro %}

{% macro function_name(function) -%}
    {{ function }}
{%- endmacro %}

{% macro full_property_name(ontology, entity, property) -%}
    "{{ get_entity_name(ontology, entity) }}"."{{ get_property_name(ontology, entity, property) }}"
{%- endmacro %}

{% macro property_name(ontology, entity, property) -%}
    "{{ get_property_name(ontology, entity, property) }}"
{%- endmacro %}