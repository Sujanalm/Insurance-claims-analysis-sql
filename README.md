Insurance Claims Analysis using SQL

1. Project Overview

This project focuses on analysing insurance claims data using MySQL to understand claim trends, approval rates, pending claims, rejected claims, policy performance, city-wise distribution and adjuster performance.

The objective is to use SQL queries to extract meaningful business insights and provide recommendations to improve the insurance claim-processing workflow.

2. Business Objectives

Analyse overall insurance claim performance.

Identify approval, pending and rejection trends.

Compare claim performance across different policy types.

Analyse city-wise claim distribution.

Evaluate adjuster-wise claim performance.

Identify monthly claim trends.

Perform data-quality and validation checks.

3. Dataset Description

The project uses an insurance_claims table containing 15 sample insurance claim records.

Column

Description

claim_id

Unique claim identifier

customer_name

Customer name

policy_type

Type of insurance policy

claim_amount

Claim amount

claim_status

Approved, Pending or Rejected

claim_date

Date of claim

city

Customer city

adjuster

Employee handling the claim

4. Tools and Technologies

MySQL

MySQL Workbench 8.0

SQL

5. SQL Concepts Applied

SELECT, WHERE and ORDER BY

GROUP BY and HAVING

Aggregate functions: COUNT, SUM, AVG, MIN and MAX

CASE WHEN statements

Conditional aggregation

Date functions: MONTH() and YEAR()

DISTINCT

Data validation using NULL checks

Duplicate record validation

WITH ROLLUP and COALESCE

6. Key Business Insights

Overall Claims Summary

Total claims: 15

Total claim amount: ₹7,65,000

Average claim amount: ₹51,000

Highest claim amount: ₹95,000

Lowest claim amount: ₹15,000

Claim Status Analysis

Status

Claims

Total Amount

Approved

8

₹4,57,000

Pending

4

₹2,15,000

Rejected

3

₹93,000

The approval rate is 53.33%, while 26.67% of claims are pending and 20% are rejected.

Policy Type Analysis

Policy

Claims

Total Amount

Approval Rate

Life

4

₹3,35,000

75%

Motor

5

₹2,47,000

40%

Health

6

₹1,83,000

50%

Life insurance recorded the highest total claim amount and approval rate. Motor insurance recorded the lowest approval rate.

City-wise Analysis

Bangalore recorded the highest number of claims (5) and 2 rejections.

Tumkur recorded the highest total claim amount of ₹2,55,000.

Mysore recorded ₹1,94,000 in claims.

Chitradurga recorded ₹1,83,000 in claims.

Adjuster Performance

Ravi handled 5 claims, with 4 approvals and ₹2,52,000 in approved claims.

Sneha handled 5 claims, with 2 approvals and 1 rejection.

Arun handled 5 claims, with 2 approvals and 2 rejections.

Monthly Analysis

July recorded the highest claim amount of ₹1,42,000.

August recorded the lowest claim amount of ₹38,000.

Claim volume remained relatively consistent, with two claims in most months.

7. Business Recommendations

Improve Motor Claim Approval Rates: Review policy communication, customer documentation requirements and internal validation processes.

Reduce Pending Claims: Investigate documentation delays, internal approval requirements and follow-up gaps.

Improve Hospital Coordination: Explore direct coordination with hospitals to simplify document collection and reduce customer inconvenience.

Improve Adjuster Performance: Identify effective practices, encourage knowledge sharing and provide refresher training wherever communication or process gaps are identified.

8. Data Quality Checks

The following validation checks were performed:

Duplicate claim ID validation.

Missing value validation.

Zero and negative claim amount validation.

Claim status validation.

Policy type validation.

Claim date range validation.

Reconciliation of claim counts and amounts across claim statuses.

The dataset contained 15 unique records, with no missing values or zero/negative claim amounts.

9. Conclusion

This project helped analyse insurance claim data using SQL and convert raw data into meaningful business insights.

The analysis highlighted differences in approval rates across policy types, city-wise claim distribution, adjuster performance and monthly claim trends.

It also demonstrated how SQL can support business decision-making by identifying potential process gaps and areas for improvement.

Note: This project uses a small sample dataset of 15 records for learning and portfolio demonstration. The findings are illustrative and should not be treated as conclusions about actual insurance operations.
