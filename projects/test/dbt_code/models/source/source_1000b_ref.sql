{{ config(
    post_hook="analyze {{ this }}",
    indexes=[
      {'columns': ['"__ID__"']}
    ]
)}}
SELECT
    gen_random_uuid()::text AS "_row_id_",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbe5e"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbe5e"::TEXT ELSE NULL END AS "__ID__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbe5f"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedbe5f"::DECIMAL(38, 0) ELSE NULL END AS "__INDEX__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbe60"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbe60"::TEXT ELSE NULL END AS "__ST_LOOP__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbe61"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbe61"::TEXT ELSE NULL END AS "REF01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbe62"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedbe62"::DECIMAL(38, 0) ELSE NULL END AS "REF02",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbe63"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbe63"::TEXT ELSE NULL END AS "REF03",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbe64"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbe64"::TEXT ELSE NULL END AS "__source__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbe65"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbe65"::TEXT ELSE NULL END AS "__bucket__"
FROM {{ source('prj_695fc5edb81b_tmp', '695fc673fe1865493eedb86e') }}