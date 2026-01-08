{{ config(alias='Header', post_hook="analyze {{ this }}") }}

WITH data AS (
    SELECT
        "_row_id_",
        CASE WHEN pg_input_is_valid("id"::TEXT, 'TEXT') THEN "id"::TEXT ELSE NULL END AS "id",
        CASE WHEN pg_input_is_valid("name"::TEXT, 'TEXT') THEN "name"::TEXT ELSE NULL END AS "name",
        "__source__",
        "__bucket__"
    FROM (
        SELECT
            "ST_LOOP"."_row_id_",
            "ST_LOOP"."__ID__" AS "id",
            NULL AS "name",
            "ST_LOOP"."__source__",
            "ST_LOOP"."__bucket__"
        FROM {{ ref('source_st_loop') }} "ST_LOOP"
    ) result
)
SELECT * FROM data
