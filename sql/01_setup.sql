-- Snowflake Cortex AI Healthcare Claims Assistant
-- Demo setup with sample data only. No real patient data.

CREATE DATABASE IF NOT EXISTS CORTEX_CLAIMS_DEMO;
CREATE SCHEMA IF NOT EXISTS CORTEX_CLAIMS_DEMO.CLAIMS;
USE DATABASE CORTEX_CLAIMS_DEMO;
USE SCHEMA CLAIMS;

CREATE OR REPLACE TABLE CLAIMS (
    CLAIM_ID STRING,
    MEMBER_ID STRING,
    PROVIDER_NAME STRING,
    SERVICE_DATE DATE,
    CLAIM_AMOUNT NUMBER(12,2),
    CLAIM_STATUS STRING,
    DENIAL_REASON STRING,
    CLAIM_NOTE STRING
);

INSERT INTO CLAIMS VALUES
('CLM1001','MEM001','City Care Hospital','2026-12-01',12500,'DENIED','Duplicate claim','Same claim submitted twice by provider with same service date and amount. Member called twice for status.'),
('CLM1002','MEM002','Apollo Clinic','2026-12-02',8400,'APPROVED',NULL,'Claim approved after document verification. Discharge summary matched billed amount.'),
('CLM1003','MEM003','Metro Diagnostics','2026-12-03',3200,'DENIED','Missing documents','Lab report missing. Provider uploaded bill but no doctor prescription attached.'),
('CLM1004','MEM004','City Care Hospital','2026-12-04',21000,'DENIED','Duplicate claim','Duplicate entry found in batch file. Original claim already paid last week.'),
('CLM1005','MEM005','Sunrise Hospital','2026-12-05',15600,'PENDING',NULL,'Waiting for medical records review. Surgery notes requested from provider.'),
('CLM1006','MEM006','Metro Diagnostics','2026-12-06',5400,'DENIED','Not covered','Cosmetic procedure not covered under member policy. Member informed by support team.'),
('CLM1007','MEM007','Apollo Clinic','2026-12-07',9800,'APPROVED',NULL,'Approved. All documents clear and amount within policy limit.'),
('CLM1008','MEM008','Sunrise Hospital','2026-12-08',18700,'DENIED','Missing documents','Discharge summary missing. Claim cannot be processed without final bill breakup.');

CREATE OR REPLACE TABLE POLICY_DOCS (
    DOC_ID STRING,
    TITLE STRING,
    CONTENT STRING
);

INSERT INTO POLICY_DOCS VALUES
('DOC001','Duplicate Claim Policy','If the same claim is submitted more than once for the same member, provider, service date and amount, only the first valid claim is processed. Duplicate claims are denied and the provider must check claim status before resubmitting.'),
('DOC002','Missing Documents Policy','A claim needs bill, discharge summary and prescription where applicable. If documents are missing, the claim is denied or kept pending until the provider uploads the correct documents.'),
('DOC003','Coverage Policy','Procedures not covered under the member policy, including cosmetic procedures without medical necessity, are denied. The member should check policy coverage before treatment.'),
('DOC004','Claim Approval Policy','Claims with complete documents, valid provider details and amount within policy limit are approved for payment after verification.');

-- Governance example
CREATE ROLE IF NOT EXISTS CLAIMS_ANALYST;
GRANT USAGE ON DATABASE CORTEX_CLAIMS_DEMO TO ROLE CLAIMS_ANALYST;
GRANT USAGE ON SCHEMA CORTEX_CLAIMS_DEMO.CLAIMS TO ROLE CLAIMS_ANALYST;
GRANT SELECT ON ALL TABLES IN SCHEMA CORTEX_CLAIMS_DEMO.CLAIMS TO ROLE CLAIMS_ANALYST;
