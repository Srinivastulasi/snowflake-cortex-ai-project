-- Cortex AI Functions in SQL
-- Check current Snowflake documentation for exact function names in your region.

USE DATABASE CORTEX_CLAIMS_DEMO;
USE SCHEMA CLAIMS;

-- 1. Summarise claim notes
SELECT
    CLAIM_ID,
    CLAIM_STATUS,
    SNOWFLAKE.CORTEX.SUMMARIZE(CLAIM_NOTE) AS NOTE_SUMMARY
FROM CLAIMS;

-- 2. Classify denial reasons from free text
SELECT
    CLAIM_ID,
    CLAIM_NOTE,
    SNOWFLAKE.CORTEX.CLASSIFY_TEXT(
        CLAIM_NOTE,
        ['Duplicate claim','Missing documents','Not covered','Approved','Pending review']
    ) AS AI_CATEGORY
FROM CLAIMS;

-- 3. Ask an LLM a focused question on each row
SELECT
    CLAIM_ID,
    SNOWFLAKE.CORTEX.COMPLETE(
        'mistral-large2',
        'In one simple line, what is the next action for this claim? Note: ' || CLAIM_NOTE
    ) AS NEXT_ACTION
FROM CLAIMS
WHERE CLAIM_STATUS = 'DENIED';

-- 4. Sentiment of claim notes, useful for support quality checks
SELECT
    CLAIM_ID,
    SNOWFLAKE.CORTEX.SENTIMENT(CLAIM_NOTE) AS SENTIMENT_SCORE
FROM CLAIMS;

-- 5. Save enriched results for reporting
CREATE OR REPLACE TABLE CLAIMS_ENRICHED AS
SELECT
    *,
    SNOWFLAKE.CORTEX.SUMMARIZE(CLAIM_NOTE) AS NOTE_SUMMARY
FROM CLAIMS;
