{{ config(
    post_hook="analyze {{ this }}",
    indexes=[
      {'columns': ['"__ID__"']}
    ]
)}}
SELECT
    gen_random_uuid()::text AS "_row_id_",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedb933"::TEXT, 'TEXT') THEN "695fc675fe1865493eedb933"::TEXT ELSE NULL END AS "__ID__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedb934"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedb934"::DECIMAL(38, 0) ELSE NULL END AS "__INDEX__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedb935"::TEXT, 'TEXT') THEN "695fc675fe1865493eedb935"::TEXT ELSE NULL END AS "__ST_LOOP__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedb937"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedb937"::DECIMAL(38, 0) ELSE NULL END AS "LX.LX01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedb938"::TEXT, 'TEXT') THEN "695fc675fe1865493eedb938"::TEXT ELSE NULL END AS "__source__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedb939"::TEXT, 'TEXT') THEN "695fc675fe1865493eedb939"::TEXT ELSE NULL END AS "__bucket__"
FROM {{ source('prj_695fc5edb81b_tmp', '695fc673fe1865493eedb86f') }}