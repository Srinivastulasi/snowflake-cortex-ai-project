-- Cortex Search on policy documents
-- Search returns evidence text, so answers can show the policy source.

USE DATABASE CORTEX_CLAIMS_DEMO;
USE SCHEMA CLAIMS;

CREATE OR REPLACE CORTEX SEARCH SERVICE POLICY_SEARCH
    ON CONTENT
    ATTRIBUTES TITLE
    WAREHOUSE = COMPUTE_WH
    TARGET_LAG = '1 hour'
AS (
    SELECT DOC_ID, TITLE, CONTENT
    FROM POLICY_DOCS
);

-- Example search call pattern. Check Snowflake docs for current syntax.
SELECT PARSE_JSON(
    SNOWFLAKE.CORTEX.SEARCH_PREVIEW(
        'CORTEX_CLAIMS_DEMO.CLAIMS.POLICY_SEARCH',
        '{"query": "duplicate claim policy", "columns": ["TITLE", "CONTENT"], "limit": 3}'
    )
) AS SEARCH_RESULT;
