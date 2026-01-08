{{ config(
    post_hook="analyze {{ this }}",
    indexes=[
      {'columns': ['"__ID__"']}
    ]
)}}
SELECT
    gen_random_uuid()::text AS "_row_id_",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc096"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc096"::TEXT ELSE NULL END AS "__ID__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc098"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedc098"::DECIMAL(38, 0) ELSE NULL END AS "__INDEX__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc09a"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc09a"::TEXT ELSE NULL END AS "__2100__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc09c"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc09c"::TEXT ELSE NULL END AS "PER01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc09f"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc09f"::TEXT ELSE NULL END AS "PER02",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc0a1"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc0a1"::TEXT ELSE NULL END AS "PER03",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc0a2"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedc0a2"::DECIMAL(38, 0) ELSE NULL END AS "PER04",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc0a4"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc0a4"::TEXT ELSE NULL END AS "PER05",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc0a6"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc0a6"::TEXT ELSE NULL END AS "PER06",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc0a8"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc0a8"::TEXT ELSE NULL END AS "PER07",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc0aa"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc0aa"::TEXT ELSE NULL END AS "PER08",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc0ab"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc0ab"::TEXT ELSE NULL END AS "PER09",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc0ac"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc0ac"::TEXT ELSE NULL END AS "__source__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc0ad"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc0ad"::TEXT ELSE NULL END AS "__bucket__"
FROM {{ source('prj_695fc5edb81b_tmp', '695fc673fe1865493eedb871') }}