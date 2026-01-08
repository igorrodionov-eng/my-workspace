{{ config(
    post_hook="analyze {{ this }}",
    indexes=[
      {'columns': ['"__ID__"']}
    ]
)}}
SELECT
    gen_random_uuid()::text AS "_row_id_",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbfd1"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbfd1"::TEXT ELSE NULL END AS "__ID__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbfd2"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedbfd2"::DECIMAL(38, 0) ELSE NULL END AS "__INDEX__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbfd3"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbfd3"::TEXT ELSE NULL END AS "__2110__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbfd4"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbfd4"::TEXT ELSE NULL END AS "AMT01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbfd5"::TEXT, 'DOUBLE PRECISION') THEN "695fc675fe1865493eedbfd5"::DOUBLE PRECISION ELSE NULL END AS "AMT02",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbfd6"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbfd6"::TEXT ELSE NULL END AS "AMT03",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbfd7"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbfd7"::TEXT ELSE NULL END AS "__source__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbfd8"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbfd8"::TEXT ELSE NULL END AS "__bucket__"
FROM {{ source('prj_695fc5edb81b_tmp', '695fc673fe1865493eedb877') }}