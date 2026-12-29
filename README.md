# Snowflake Cortex AI Healthcare Claims Assistant

A truthful demo project by **Tulasi Srinivas Kollipara**, Data Engineer and Backend Engineer.

This project shows how Snowflake Cortex AI can help a healthcare claims team ask questions in simple English, summarise claim notes, classify denial reasons, search policy documents, and get answers with evidence from governed data inside Snowflake.

It is a learning and portfolio demo built with sample data. It does not use real patient data and it does not claim production deployment at any company.

## What this project covers

1. **Cortex AI Functions in SQL**
   - Summarise claim notes
   - Classify denial reasons
   - Extract key fields from text
   - Sentiment and language checks

2. **Cortex Analyst**
   - Ask business questions in English
   - Example: Which denial reason has the highest claim amount this month?
   - Analyst converts the question to SQL using a semantic model

3. **Cortex Search**
   - Search policy and claim guideline documents
   - Find the right rule for a denial reason
   - Return evidence text with the answer

4. **Snowflake Agent**
   - Combines Analyst for numbers and Search for documents
   - Example: Why are duplicate claims increasing, and what does the policy say?
   - Agent chooses the right tool and answers with evidence

5. **Governance**
   - Role based access control
   - Masking for sensitive columns
   - Audit friendly design

## Architecture

![Architecture](docs/architecture.svg)

Flow:

Sample claims data and policy documents go into Snowflake. Cortex AI Functions enrich claim notes. Cortex Analyst answers number questions from tables. Cortex Search finds policy evidence from documents. A Snowflake Agent combines both and gives one clear answer.

## Project structure

```text
snowflake-cortex-ai-project/
  README.md
  sql/
    01_setup.sql
    02_cortex_functions.sql
    03_cortex_analyst_semantic.sql
    04_cortex_search.sql
    05_agent.sql
  data/
    sample_claims.csv
    sample_policy_docs.csv
  docs/
    architecture.svg
```

## How to run

1. Open Snowflake worksheet.
2. Run `sql/01_setup.sql` to create database, schema, tables and sample data.
3. Run `sql/02_cortex_functions.sql` for AI functions in SQL.
4. Run `sql/03_cortex_analyst_semantic.sql` to create the semantic view for Analyst.
5. Run `sql/04_cortex_search.sql` to create the search service on policy documents.
6. Run `sql/05_agent.sql` for the agent design and example questions.

Note: Cortex features need a Snowflake account with Cortex enabled in a supported region. Function names can change by Snowflake release, so check Snowflake documentation before running in a real account.

## Example questions

- Which denial reason has the highest total amount?
- Summarise this claim note in two lines.
- Classify these denial notes into clear categories.
- What does the policy say about duplicate claims?
- Why did denied claims increase, and which policy rule applies?

## Skills shown

Snowflake, Cortex AI, Cortex Analyst, Cortex Search, Snowflake Agents, SQL, data modelling, RBAC, healthcare claims domain, Python and Java backend thinking.

## Author

Tulasi Srinivas Kollipara
Portfolio: https://srinivastulasi.github.io/
Blog: https://srinivastulasi.github.io/blog/snowflake-cortex-ai.html
