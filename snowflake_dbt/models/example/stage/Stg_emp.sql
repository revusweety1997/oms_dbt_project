

{{
    config(
        materialized='incremental',
        unique_key='EMP_ID',
        incremental_strategy='merge'
    )
}}

SELECT
    EMP_ID,
    EMP_NAME,
    DEPARTMENT,
    SALARY,
    UPDATED_AT

FROM RAW_DB.PUBLIC.EMPLOYEE

{% if is_incremental() %}

WHERE UPDATED_AT >= (
    SELECT COALESCE(
        MAX(UPDATED_AT),
        '1900-01-01'::TIMESTAMP_NTZ
    )
    FROM {{ this }}
)

{% endif %}