{{ config(
    post_hook="analyze {{ this }}",
    indexes=[
      {'columns': ['"__ID__"']}
    ]
)}}
SELECT
    gen_random_uuid()::text AS "_row_id_",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc48b"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc48b"::TEXT ELSE NULL END AS "__ID__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc48c"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedc48c"::DECIMAL(38, 0) ELSE NULL END AS "__INDEX__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc48d"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc48d"::TEXT ELSE NULL END AS "__ISA_LOOP__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc48e"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc48e"::TEXT ELSE NULL END AS "GS.GS01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc48f"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc48f"::TEXT ELSE NULL END AS "GS.GS02",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc490"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc490"::TEXT ELSE NULL END AS "GS.GS03",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc491"::TEXT, 'DATE') THEN "695fc675fe1865493eedc491"::DATE ELSE NULL END AS "GS.GS04",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc492"::TEXT, 'TIME') THEN "695fc675fe1865493eedc492"::TIME ELSE NULL END AS "GS.GS05",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc493"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedc493"::DECIMAL(38, 0) ELSE NULL END AS "GS.GS06",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc494"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc494"::TEXT ELSE NULL END AS "GS.GS07",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc495"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc495"::TEXT ELSE NULL END AS "GS.GS08",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc496"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedc496"::DECIMAL(38, 0) ELSE NULL END AS "GE.GE01",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc497"::TEXT, 'DECIMAL(38, 0)') THEN "695fc675fe1865493eedc497"::DECIMAL(38, 0) ELSE NULL END AS "GE.GE02",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc498"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc498"::TEXT ELSE NULL END AS "__source__",
    CASE WHEN pg_input_is_valid("695fc675fe1865493eedc499"::TEXT, 'TEXT') THEN "695fc675fe1865493eedc499"::TEXT ELSE NULL END AS "__bucket__"
FROM {{ source('prj_695fc5edb81b_tmp', '695fc673fe1865493eedb86b') }}