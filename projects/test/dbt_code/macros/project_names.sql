-- Note: project data macro is auto generated

{% macro get_ontology(ontology_name) %}
    {% set data = get_project_data() %}
    {{ return (data['ontologies'][ontology_name]) }}
{% endmacro %}

{% macro get_entity_model(ontology_name, entity_name) %}
    {% set ontology = get_ontology(ontology_name) %}
    {{ return (ontology['entities'][entity_name]['model']) }}
{% endmacro %}

{% macro get_entity_name(ontology_name, entity_name) %}
    {% set ontology = get_ontology(ontology_name) %}
    {{ return (ontology['entities'][entity_name]['name']) }}
{% endmacro %}

{% macro get_property_name(ontology_name, entity_name, property_name) %}
    {% set ontology = get_ontology(ontology_name) %}
    {% set entity = ontology['entities'][entity_name] %}
    {{ return (entity['properties'][property_name]['name']) }}
{% endmacro %}
