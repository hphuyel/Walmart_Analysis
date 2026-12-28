
{{ config(
    materialized = 'table',
    alias = 'WALMART_FACT'
) }}

WITH department_data AS (

    SELECT
        TRY_TO_NUMBER(TO_VARCHAR(STORE)) AS STORE_ID,
        TRY_TO_NUMBER(TO_VARCHAR(DEPT)) AS DEPT_ID,
        TRY_TO_DATE(TO_VARCHAR(DATE)) AS STORE_DATE,
        TRY_TO_DOUBLE(TO_VARCHAR(WEEKLY_SALES)) AS STORE_WEEKLY_SALES

    FROM {{ source('walmart_raw', 'department') }}

),

fact_data AS (

    SELECT
        TRY_TO_NUMBER(TO_VARCHAR(STORE)) AS STORE_ID,
        TRY_TO_DATE(TO_VARCHAR(DATE)) AS STORE_DATE,

        TRY_TO_DOUBLE(TO_VARCHAR(FUEL_PRICE)) AS FUEL_PRICE,
        TRY_TO_DOUBLE(TO_VARCHAR(TEMPERATURE)) AS STORE_TEMPERATURE,

        TRY_TO_DOUBLE(TO_VARCHAR(UNEMPLOYMENT)) AS UNEMPLOYMENT,
        TRY_TO_DOUBLE(TO_VARCHAR(CPI)) AS CPI,

        TRY_TO_DOUBLE(TO_VARCHAR(MARKDOWN1)) AS MARKDOWN1,
        TRY_TO_DOUBLE(TO_VARCHAR(MARKDOWN2)) AS MARKDOWN2,
        TRY_TO_DOUBLE(TO_VARCHAR(MARKDOWN3)) AS MARKDOWN3,
        TRY_TO_DOUBLE(TO_VARCHAR(MARKDOWN4)) AS MARKDOWN4,
        TRY_TO_DOUBLE(TO_VARCHAR(MARKDOWN5)) AS MARKDOWN5

    FROM {{ source('walmart_raw', 'fact') }}

),

final AS (

    SELECT

        d.STORE_ID,
        d.DEPT_ID,

        dt.DATE_ID,

        d.STORE_WEEKLY_SALES,

        f.FUEL_PRICE,
        f.STORE_TEMPERATURE,
        f.UNEMPLOYMENT,
        f.CPI,

        f.MARKDOWN1,
        f.MARKDOWN2,
        f.MARKDOWN3,
        f.MARKDOWN4,
        f.MARKDOWN5,

        CURRENT_TIMESTAMP() AS INSERT_DATE,
        CURRENT_TIMESTAMP() AS UPDATE_DATE,

        CURRENT_DATE() AS VRSN_START_DATE,
        CAST(NULL AS DATE) AS VRSN_END_DATE

    FROM department_data d

    LEFT JOIN fact_data f
        ON d.STORE_ID = f.STORE_ID
        AND d.STORE_DATE = f.STORE_DATE

    INNER JOIN {{ ref('walmart_date') }} dt
        ON d.STORE_DATE = dt.STORE_DATE

    INNER JOIN {{ ref('walmart_store') }} ws
        ON d.STORE_ID = ws.STORE_ID
        AND d.DEPT_ID = ws.DEPT_ID

)

SELECT *
FROM final
