{{ config(
    post_hook="analyze {{ this }}",
    indexes=[
      {'columns': ['"__ID__"']}
    ]
)}}
SELECT
    gen_random_uuid()::text AS "_row_id_",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcbe"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcbe"::TEXT ELSE NULL END AS "__ID__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcbf"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedbcbf"::DECIMAL(38, 0) ELSE NULL END AS "__INDEX__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc0"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcc0"::TEXT ELSE NULL END AS "__ST_LOOP__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc1"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcc1"::TEXT ELSE NULL END AS "PER01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc2"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcc2"::TEXT ELSE NULL END AS "PER02",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc3"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcc3"::TEXT ELSE NULL END AS "PER03",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc4"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedbcc4"::DECIMAL(38, 0) ELSE NULL END AS "PER04",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc5"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcc5"::TEXT ELSE NULL END AS "PER05",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc6"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcc6"::TEXT ELSE NULL END AS "PER06",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc7"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcc7"::TEXT ELSE NULL END AS "PER07",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc8"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcc8"::TEXT ELSE NULL END AS "PER08",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcc9"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcc9"::TEXT ELSE NULL END AS "PER09",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbcca"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbcca"::TEXT ELSE NULL END AS "__source__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedbccb"::TEXT, 'TEXT') THEN "695fc675fe1865493eedbccb"::TEXT ELSE NULL END AS "__bucket__"
FROM {{ source('prj_695fc5edb81b_tmp', '695fc673fe1865493eedb86d') }}