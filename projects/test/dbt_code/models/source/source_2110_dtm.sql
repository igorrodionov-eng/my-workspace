{{ config(
    post_hook="analyze {{ this }}",
    indexes=[
      {'columns': ['"__ID__"']}
    ]
)}}
SELECT
    gen_random_uuid()::text AS "_row_id_",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc24d"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc24d"::TEXT ELSE NULL END AS "__ID__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc24e"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedc24e"::DECIMAL(38, 0) ELSE NULL END AS "__INDEX__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc24f"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc24f"::TEXT ELSE NULL END AS "__2110__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc250"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedc250"::DECIMAL(38, 0) ELSE NULL END AS "DTM01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc251"::TEXT, 'DATE') THEN "695fc675fe1865493eedc251"::DATE ELSE NULL END AS "DTM02",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc252"::TEXT, 'TIME') THEN "695fc675fe1865493eedc252"::TIME ELSE NULL END AS "DTM03",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc253"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc253"::TEXT ELSE NULL END AS "DTM04",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc254"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc254"::TEXT ELSE NULL END AS "DTM05",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc255"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc255"::TEXT ELSE NULL END AS "DTM06",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc256"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc256"::TEXT ELSE NULL END AS "__source__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc257"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc257"::TEXT ELSE NULL END AS "__bucket__"
FROM {{ source('prj_695fc5edb81b_tmp', '695fc673fe1865493eedb876') }}