-- Insurance Claims Analysis using SQL
-- File 1: Create the project table and insert the sample data
-- NOTE: This script drops and recreates insurance_claims if you run it.
-- Do not run it if you want to preserve changes in your existing table.

DROP TABLE IF EXISTS insurance_claims;

CREATE TABLE insurance_claims (
    claim_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    policy_type VARCHAR(30),
    claim_amount DECIMAL(10,2),
    claim_status VARCHAR(20),
    claim_date DATE,
    city VARCHAR(50),
    adjuster VARCHAR(50)
);

INSERT INTO insurance_claims
    (claim_id, customer_name, policy_type, claim_amount, claim_status, claim_date, city, adjuster)
VALUES
    (101, 'Anu', 'Health', 25000, 'Approved', '2025-01-15', 'Bangalore', 'Ravi'),
    (102, 'Ravi', 'Motor', 45000, 'Pending', '2025-01-20', 'Mysore', 'Sneha'),
    (103, 'Meena', 'Health', 35000, 'Rejected', '2025-02-10', 'Bangalore', 'Arun'),
    (104, 'Kiran', 'Life', 80000, 'Approved', '2025-02-18', 'Chitradurga', 'Ravi'),
    (105, 'Priya', 'Motor', 55000, 'Approved', '2025-03-05', 'Mysore', 'Sneha'),
    (106, 'Arun', 'Health', 15000, 'Pending', '2025-03-12', 'Bangalore', 'Arun'),
    (107, 'Sneha', 'Life', 95000, 'Approved', '2025-04-08', 'Tumkur', 'Ravi'),
    (108, 'Rahul', 'Motor', 30000, 'Rejected', '2025-04-15', 'Bangalore', 'Sneha'),
    (109, 'Divya', 'Health', 42000, 'Approved', '2025-05-11', 'Mysore', 'Arun'),
    (110, 'Manu', 'Motor', 65000, 'Pending', '2025-05-22', 'Chitradurga', 'Ravi'),
    (111, 'Asha', 'Life', 70000, 'Approved', '2025-06-09', 'Tumkur', 'Sneha'),
    (112, 'Vijay', 'Health', 28000, 'Rejected', '2025-06-17', 'Bangalore', 'Arun'),
    (113, 'Nisha', 'Motor', 52000, 'Approved', '2025-07-04', 'Mysore', 'Ravi'),
    (114, 'Ajay', 'Life', 90000, 'Pending', '2025-07-19', 'Tumkur', 'Sneha'),
    (115, 'Pooja', 'Health', 38000, 'Approved', '2025-08-13', 'Chitradurga', 'Arun');

-- Verify the inserted records
SELECT COUNT(*) AS total_records
FROM insurance_claims;
