
{{ config(
    materialized = 'table',
    alias = 'WALMART_STORE'
) }}

WITH store_data AS (

    SELECT
        TRY_TO_NUMBER(TO_VARCHAR(STORE)) AS STORE_ID,
        UPPER(TRIM(TYPE)) AS STORE_TYPE,
        TRY_TO_NUMBER(TO_VARCHAR(SIZE)) AS STORE_SIZE

    FROM {{ source('walmart_raw', 'stores') }}

),

department_data AS (

    SELECT DISTINCT
        TRY_TO_NUMBER(TO_VARCHAR(STORE)) AS STORE_ID,
        TRY_TO_NUMBER(TO_VARCHAR(DEPT)) AS DEPT_ID

    FROM {{ source('walmart_raw', 'department') }}

),

final AS (

    SELECT
        d.STORE_ID,
        d.DEPT_ID,
        s.STORE_TYPE,
        s.STORE_SIZE,
        CURRENT_TIMESTAMP() AS INSERT_DATE,
        CURRENT_TIMESTAMP() AS UPDATE_DATE

    FROM department_data d

    INNER JOIN store_data s
        ON d.STORE_ID = s.STORE_ID

)

SELECT *
FROM final
