-- Insurance Claims Analysis using SQL
-- File 3: Data quality and validation queries
-- Run this file after insurance_claims has been created and populated.

-- 1. Check total records, unique claim IDs and duplicate count
SELECT
    COUNT(claim_id) AS total_records,
    COUNT(DISTINCT claim_id) AS unique_claim_ids,
    COUNT(claim_id) - COUNT(DISTINCT claim_id) AS duplicate_records
FROM insurance_claims;

-- 2. Check missing (NULL) values in important columns
SELECT
    SUM(CASE WHEN customer_name IS NULL THEN 1 ELSE 0 END) AS missing_customer_name,
    SUM(CASE WHEN policy_type IS NULL THEN 1 ELSE 0 END) AS missing_policy_type,
    SUM(CASE WHEN claim_amount IS NULL THEN 1 ELSE 0 END) AS missing_claim_amount,
    SUM(CASE WHEN claim_status IS NULL THEN 1 ELSE 0 END) AS missing_claim_status,
    SUM(CASE WHEN claim_date IS NULL THEN 1 ELSE 0 END) AS missing_claim_date,
    SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS missing_city,
    SUM(CASE WHEN adjuster IS NULL THEN 1 ELSE 0 END) AS missing_adjuster
FROM insurance_claims;

-- 3. Validate zero, negative and positive claim amounts
SELECT
    SUM(CASE WHEN claim_amount = 0 THEN 1 ELSE 0 END) AS zero_amount_claims,
    SUM(CASE WHEN claim_amount < 0 THEN 1 ELSE 0 END) AS negative_amount_claims,
    SUM(CASE WHEN claim_amount > 0 THEN 1 ELSE 0 END) AS positive_amount_claims
FROM insurance_claims;

-- 4. Check the records and counts for each claim status
SELECT
    claim_status,
    COUNT(*) AS total_records
FROM insurance_claims
GROUP BY claim_status
ORDER BY claim_status;

-- 5. Check the records and counts for each policy type
SELECT
    policy_type,
    COUNT(*) AS total_records
FROM insurance_claims
GROUP BY policy_type
ORDER BY policy_type;

-- 6. Check the earliest and latest claim dates and total records
SELECT
    MIN(claim_date) AS earliest_claim_date,
    MAX(claim_date) AS latest_claim_date,
    COUNT(*) AS total_claims
FROM insurance_claims;

-- 7. Reconcile claim counts and amounts by status against the overall totals
SELECT
    claim_status,
    COUNT(claim_id) AS total_claims,
    SUM(claim_amount) AS total_claim_amount
FROM insurance_claims
GROUP BY claim_status WITH ROLLUP;

-- 8. Check for blank text values (different from NULL)
SELECT
    SUM(CASE WHEN TRIM(customer_name) = '' THEN 1 ELSE 0 END) AS blank_customer_names,
    SUM(CASE WHEN TRIM(policy_type) = '' THEN 1 ELSE 0 END) AS blank_policy_types,
    SUM(CASE WHEN TRIM(claim_status) = '' THEN 1 ELSE 0 END) AS blank_claim_statuses,
    SUM(CASE WHEN TRIM(city) = '' THEN 1 ELSE 0 END) AS blank_cities,
    SUM(CASE WHEN TRIM(adjuster) = '' THEN 1 ELSE 0 END) AS blank_adjusters
FROM insurance_claims;

-- 9. Check for unexpected claim statuses
SELECT DISTINCT claim_status
FROM insurance_claims
ORDER BY claim_status;

-- 10. Check for unexpected policy types
SELECT DISTINCT policy_type
FROM insurance_claims
ORDER BY policy_type;
