{{ config(
    post_hook="analyze {{ this }}",
    indexes=[
      {'columns': ['"__ID__"']}
    ]
)}}
SELECT
    gen_random_uuid()::text AS "_row_id_",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbb43"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbb43"::TEXT ELSE NULL END AS "__ID__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbb44"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedbb44"::DECIMAL(38, 0) ELSE NULL END AS "__INDEX__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbb45"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbb45"::TEXT ELSE NULL END AS "__2100__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbb46"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbb46"::TEXT ELSE NULL END AS "REF01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbb47"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbb47"::TEXT ELSE NULL END AS "REF02",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbb49"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbb49"::TEXT ELSE NULL END AS "REF03",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbb4a"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbb4a"::TEXT ELSE NULL END AS "__source__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbb4b"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbb4b"::TEXT ELSE NULL END AS "__bucket__"
FROM {{ source('prj_695fc5edb81b_tmp', '695fc673fe1865493eedb872') }}