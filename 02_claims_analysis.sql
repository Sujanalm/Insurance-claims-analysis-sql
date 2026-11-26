-- Insurance Claims Analysis using SQL
-- File 2: Business analysis queries
-- Run this file after insurance_claims has been created and populated.

-- 1. Overall claims summary
SELECT
    COUNT(claim_id) AS total_claims,
    SUM(claim_amount) AS total_claim_amount,
    ROUND(AVG(claim_amount), 2) AS average_claim_amount,
    MAX(claim_amount) AS highest_claim_amount,
    MIN(claim_amount) AS lowest_claim_amount
FROM insurance_claims;

-- 2. Claim status analysis
SELECT
    claim_status,
    COUNT(*) AS total_claims,
    SUM(claim_amount) AS total_claim_amount,
    ROUND(AVG(claim_amount), 2) AS average_claim_amount,
    MAX(claim_amount) AS highest_claim_amount
FROM insurance_claims
GROUP BY claim_status
ORDER BY total_claim_amount DESC;

-- 3. Policy type analysis
SELECT
    policy_type,
    COUNT(*) AS total_claims,
    SUM(claim_amount) AS total_claim_amount,
    ROUND(AVG(claim_amount), 2) AS average_claim_amount,
    MAX(claim_amount) AS highest_claim_amount,
    MIN(claim_amount) AS lowest_claim_amount
FROM insurance_claims
GROUP BY policy_type
ORDER BY total_claim_amount DESC;

-- 4. City-wise claims analysis
SELECT
    city,
    COUNT(*) AS total_claims,
    SUM(claim_amount) AS total_claim_amount,
    ROUND(AVG(claim_amount), 2) AS average_claim_amount,
    SUM(CASE WHEN claim_status = 'Approved' THEN 1 ELSE 0 END) AS approved_claims,
    SUM(CASE WHEN claim_status = 'Pending' THEN 1 ELSE 0 END) AS pending_claims,
    SUM(CASE WHEN claim_status = 'Rejected' THEN 1 ELSE 0 END) AS rejected_claims
FROM insurance_claims
GROUP BY city
ORDER BY total_claim_amount DESC;

-- 5. Adjuster-wise performance
SELECT
    adjuster,
    COUNT(*) AS total_claims,
    SUM(claim_amount) AS total_claim_amount,
    ROUND(AVG(claim_amount), 2) AS average_claim_amount,
    SUM(CASE WHEN claim_status = 'Approved' THEN 1 ELSE 0 END) AS approved_claims,
    SUM(CASE WHEN claim_status = 'Pending' THEN 1 ELSE 0 END) AS pending_claims,
    SUM(CASE WHEN claim_status = 'Rejected' THEN 1 ELSE 0 END) AS rejected_claims,
    SUM(CASE WHEN claim_status = 'Approved' THEN claim_amount ELSE 0 END) AS approved_claim_amount
FROM insurance_claims
GROUP BY adjuster
ORDER BY approved_claim_amount DESC;

-- 6. Approved claims by policy type
SELECT
    policy_type,
    COUNT(*) AS approved_claims,
    SUM(claim_amount) AS total_approved_claim_amount,
    ROUND(AVG(claim_amount), 2) AS average_approved_claim_amount
FROM insurance_claims
WHERE claim_status = 'Approved'
GROUP BY policy_type
ORDER BY total_approved_claim_amount DESC;

-- 7. Monthly claims analysis for 2025
SELECT
    MONTH(claim_date) AS claim_month,
    COUNT(*) AS total_claims,
    SUM(claim_amount) AS total_claim_amount,
    ROUND(AVG(claim_amount), 2) AS average_claim_amount,
    SUM(CASE WHEN claim_status = 'Approved' THEN 1 ELSE 0 END) AS approved_claims,
    SUM(CASE WHEN claim_status = 'Pending' THEN 1 ELSE 0 END) AS pending_claims,
    SUM(CASE WHEN claim_status = 'Rejected' THEN 1 ELSE 0 END) AS rejected_claims
FROM insurance_claims
WHERE YEAR(claim_date) = 2025
GROUP BY MONTH(claim_date)
ORDER BY total_claim_amount DESC;

-- 8. Approval rate by policy type
SELECT
    policy_type,
    COUNT(*) AS total_claims,
    SUM(CASE WHEN claim_status = 'Approved' THEN 1 ELSE 0 END) AS approved_claims,
    ROUND(
        SUM(CASE WHEN claim_status = 'Approved' THEN 1 ELSE 0 END)
        / COUNT(*) * 100, 2
    ) AS approval_percentage
FROM insurance_claims
GROUP BY policy_type
ORDER BY approval_percentage DESC;

-- 9. Overall claim status distribution
SELECT
    COUNT(*) AS total_claims,
    SUM(CASE WHEN claim_status = 'Approved' THEN 1 ELSE 0 END) AS approved_claims,
    SUM(CASE WHEN claim_status = 'Pending' THEN 1 ELSE 0 END) AS pending_claims,
    SUM(CASE WHEN claim_status = 'Rejected' THEN 1 ELSE 0 END) AS rejected_claims,
    ROUND(SUM(CASE WHEN claim_status = 'Approved' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS approval_percentage,
    ROUND(SUM(CASE WHEN claim_status = 'Pending' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS pending_percentage,
    ROUND(SUM(CASE WHEN claim_status = 'Rejected' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS rejection_percentage
FROM insurance_claims;

-- 10. Adjuster-wise claim status and approval rate
SELECT
    adjuster,
    COUNT(*) AS total_claims,
    SUM(CASE WHEN claim_status = 'Approved' THEN 1 ELSE 0 END) AS approved_claims,
    SUM(CASE WHEN claim_status = 'Pending' THEN 1 ELSE 0 END) AS pending_claims,
    SUM(CASE WHEN claim_status = 'Rejected' THEN 1 ELSE 0 END) AS rejected_claims,
    ROUND(SUM(CASE WHEN claim_status = 'Approved' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS approval_percentage,
    SUM(CASE WHEN claim_status = 'Rejected' THEN claim_amount ELSE 0 END) AS rejected_claim_amount,
    ROUND(AVG(claim_amount), 2) AS average_claim_amount
FROM insurance_claims
GROUP BY adjuster
ORDER BY approval_percentage DESC, adjuster;

-- 11. City-wise approved and rejected claim amounts
SELECT
    city,
    COUNT(*) AS total_claims,
    SUM(claim_amount) AS total_claim_amount,
    SUM(CASE WHEN claim_status = 'Approved' THEN claim_amount ELSE 0 END) AS approved_claim_amount,
    SUM(CASE WHEN claim_status = 'Pending' THEN claim_amount ELSE 0 END) AS pending_claim_amount,
    SUM(CASE WHEN claim_status = 'Rejected' THEN claim_amount ELSE 0 END) AS rejected_claim_amount,
    ROUND(
        SUM(CASE WHEN claim_status = 'Approved' THEN claim_amount ELSE 0 END)
        / SUM(claim_amount) * 100, 2
    ) AS approved_amount_percentage
FROM insurance_claims
GROUP BY city
ORDER BY approved_amount_percentage DESC;

-- 12. Grand total by claim status using WITH ROLLUP
SELECT
    COALESCE(claim_status, 'Grand Total') AS claim_status,
    COUNT(claim_id) AS total_claims,
    SUM(claim_amount) AS total_claim_amount
FROM insurance_claims
GROUP BY claim_status WITH ROLLUP;
