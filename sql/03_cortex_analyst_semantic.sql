-- Cortex Analyst semantic model example
-- Analyst uses this business meaning to convert English questions to SQL.

USE DATABASE CORTEX_CLAIMS_DEMO;
USE SCHEMA CLAIMS;

-- Business view with clear names for Analyst
CREATE OR REPLACE VIEW CLAIMS_ANALYTICS AS
SELECT
    CLAIM_ID,
    MEMBER_ID,
    PROVIDER_NAME,
    SERVICE_DATE,
    CLAIM_AMOUNT,
    CLAIM_STATUS,
    COALESCE(DENIAL_REASON, 'None') AS DENIAL_REASON
FROM CLAIMS;

-- Example questions for Cortex Analyst:
-- 1. Which denial reason has the highest total claim amount?
-- 2. How many denied claims per provider?
-- 3. What is the total approved amount this month?
-- 4. Show claim count by status.

-- Equivalent SQL Analyst should generate for question 1:
SELECT
    DENIAL_REASON,
    COUNT(*) AS CLAIM_COUNT,
    SUM(CLAIM_AMOUNT) AS TOTAL_AMOUNT
FROM CLAIMS_ANALYTICS
WHERE CLAIM_STATUS = 'DENIED'
GROUP BY DENIAL_REASON
ORDER BY TOTAL_AMOUNT DESC;

-- Semantic model notes:
-- Table: CLAIMS_ANALYTICS
-- Dimensions: PROVIDER_NAME, CLAIM_STATUS, DENIAL_REASON, SERVICE_DATE
-- Measures: CLAIM_COUNT = COUNT(CLAIM_ID), TOTAL_AMOUNT = SUM(CLAIM_AMOUNT)
-- Synonyms: denial reason = rejection reason, provider = hospital
