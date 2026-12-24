
-- ==================================================
-- SQL FUNDAMENTALS: SELECT, FROM, WHERE
-- Database: sales_analysis
-- Task: Week 1 - Day 1
-- ==================================================

USE sales_analysis;

-- QUERY 1: Retrieve all sales records
SELECT *
FROM sales;

-- QUERY 2: Retrieve selected columns using WHERE
SELECT customer_name, city, amount
FROM sales
WHERE amount > 10000;

-- QUERY 3: AND operator
-- Electronics orders above Rs. 20000
SELECT *
FROM sales
WHERE category = 'Electronics'
AND amount > 20000;

-- QUERY 4: OR operator
-- Orders from Bengaluru or Mumbai
SELECT *
FROM sales
WHERE city = 'Bengaluru'
OR city = 'Mumbai';

-- QUERY 5: NOT operator
-- Exclude cash payments
SELECT *
FROM sales
WHERE NOT payment_method = 'Cash';

-- QUERY 6: LIKE operator
-- Customers whose names start with A
SELECT *
FROM sales
WHERE customer_name LIKE 'A%';

-- QUERY 7: IN operator
-- Orders from selected cities
SELECT *
FROM sales
WHERE city IN ('Bengaluru', 'Delhi', 'Chennai');

-- QUERY 8: BETWEEN operator
-- Orders between Rs. 5000 and Rs. 20000
SELECT *
FROM sales
WHERE amount BETWEEN 5000 AND 20000;

-- QUERY 9: IS NULL operator
-- Orders without a recorded discount
SELECT *
FROM sales
WHERE discount IS NULL;

-- QUERY 10: Combined filtering
SELECT customer_name, product_name, city, amount
FROM sales
WHERE category = 'Electronics'
AND amount BETWEEN 10000 AND 70000
AND payment_method IN ('UPI', 'Card');
