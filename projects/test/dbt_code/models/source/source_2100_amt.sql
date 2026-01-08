{{ config(
    post_hook="analyze {{ this }}",
    indexes=[
      {'columns': ['"__ID__"']}
    ]
)}}
SELECT
    gen_random_uuid()::text AS "_row_id_",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbc6d"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbc6d"::TEXT ELSE NULL END AS "__ID__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbc6e"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedbc6e"::DECIMAL(38, 0) ELSE NULL END AS "__INDEX__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbc6f"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbc6f"::TEXT ELSE NULL END AS "__2100__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbc70"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbc70"::TEXT ELSE NULL END AS "AMT01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbc71"::TEXT, 'DOUBLE PRECISION') THEN "695fc675fe1865493eedbc71"::DOUBLE PRECISION ELSE NULL END AS "AMT02",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbc72"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbc72"::TEXT ELSE NULL END AS "AMT03",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbc73"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbc73"::TEXT ELSE NULL END AS "__source__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbc74"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbc74"::TEXT ELSE NULL END AS "__bucket__"
FROM {{ source('prj_695fc5edb81b_tmp', '695fc673fe1865493eedb873') }}