-- Snowflake Agent design
-- Agent combines Cortex Analyst for numbers and Cortex Search for policy evidence.

-- Agent name: CLAIMS_ASSISTANT
-- Tools:
--   1. Cortex Analyst on CLAIMS_ANALYTICS semantic model
--   2. Cortex Search service POLICY_SEARCH
--   3. Cortex AI Functions for summarise and classify

-- Example user question:
-- Why are duplicate claims increasing, and what does the policy say?
--
-- Expected agent flow:
-- Step 1: Analyst queries denied claims grouped by denial reason and provider.
-- Step 2: Search finds Duplicate Claim Policy document.
-- Step 3: Agent answers with numbers, policy evidence and next action.
--
-- Example answer shape:
-- Duplicate claims are the top denial reason by amount in the sample data.
-- Policy DOC001 says only the first valid claim is processed and providers
-- must check claim status before resubmitting.
-- Next action: add duplicate check before claim submission.

-- Governance:
-- Agent runs with CLAIMS_ANALYST role.
-- Only approved tables and policy documents are visible.
-- Sensitive member fields should be masked before real use.
