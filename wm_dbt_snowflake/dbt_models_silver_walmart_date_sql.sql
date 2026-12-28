
{{ config(
    materialized = 'table',
    alias = 'WALMART_DATE'
) }}

WITH date_data AS (

    SELECT
        TRY_TO_DATE(TO_VARCHAR(DATE)) AS STORE_DATE,
        TRY_TO_BOOLEAN(TO_VARCHAR(ISHOLIDAY)) AS ISHOLIDAY
    FROM {{ source('walmart_raw', 'department') }}

    UNION ALL

    SELECT
        TRY_TO_DATE(TO_VARCHAR(DATE)) AS STORE_DATE,
        TRY_TO_BOOLEAN(TO_VARCHAR(ISHOLIDAY)) AS ISHOLIDAY
    FROM {{ source('walmart_raw', 'fact') }}

),

final AS (

    SELECT
        TO_NUMBER(TO_CHAR(STORE_DATE, 'YYYYMMDD')) AS DATE_ID,
        STORE_DATE,
        MAX(ISHOLIDAY::INTEGER)::BOOLEAN AS ISHOLIDAY,
        CURRENT_TIMESTAMP(10) AS UPDATE_DATE

    FROM date_data

    WHERE STORE_DATE IS NOT NULL

    GROUP BY STORE_DATE

)

SELECT *
FROM final
