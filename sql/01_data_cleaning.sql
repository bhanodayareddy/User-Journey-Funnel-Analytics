/*==============================================================================
PROJECT      : USER JOURNEY & FUNNEL ANALYSIS
FILE         : 01_data_cleaning.sql
DATABASE     : PostgreSQL
AUTHOR       : Bhanodaya Reddy

DESCRIPTION
-----------
This script performs complete data quality validation before analysis.

Checks Included:
1. Total Record Count
2. Duplicate Records
3. NULL Value Check
4. Foreign Key Validation
5. Invalid Numeric Values
6. Invalid Dates
7. Invalid Session Duration
8. Invalid Event Sequence
9. Order Validation
10. Event Validation
11. Product Validation
12. Final Data Quality Summary
==============================================================================*/

-- =============================================================================
-- SECTION 1 : TOTAL RECORD COUNT
-- =============================================================================

SELECT 'users' AS table_name, COUNT(*) AS total_records
FROM users

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'sessions', COUNT(*)
FROM sessions

UNION ALL

SELECT 'events', COUNT(*)
FROM events

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders;

-- =============================================================================
-- SECTION 2 : DUPLICATE RECORD CHECK
-- =============================================================================

-- Users

SELECT
user_id,
COUNT(*) AS duplicate_count
FROM users
GROUP BY user_id
HAVING COUNT(*) > 1;

-- Products

SELECT
product_id,
COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

-- Sessions

SELECT
session_id,
COUNT(*) AS duplicate_count
FROM sessions
GROUP BY session_id
HAVING COUNT(*) > 1;

-- Events

SELECT
event_id,
COUNT(*) AS duplicate_count
FROM events
GROUP BY event_id
HAVING COUNT(*) > 1;

-- Orders

SELECT
order_id,
COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- =============================================================================
-- SECTION 3 : NULL VALUE CHECK
-- =============================================================================

-- Users

SELECT *
FROM users
WHERE
user_id IS NULL
OR first_name IS NULL
OR last_name IS NULL
OR email IS NULL
OR gender IS NULL
OR country IS NULL
OR registration_date IS NULL;

-- Products

SELECT *
FROM products
WHERE
product_id IS NULL
OR product_name IS NULL
OR category IS NULL
OR price IS NULL;

-- Sessions

SELECT *
FROM sessions
WHERE
session_id IS NULL
OR user_id IS NULL
OR session_start IS NULL
OR session_end IS NULL
OR session_duration_seconds IS NULL
OR device_type IS NULL
OR traffic_source IS NULL
OR country IS NULL
OR session_outcome IS NULL;

-- Events

SELECT *
FROM events
WHERE
event_id IS NULL
OR session_id IS NULL
OR user_id IS NULL
OR event_name IS NULL
OR page_name IS NULL
OR event_timestamp IS NULL
OR event_sequence IS NULL;

-- Orders

SELECT *
FROM orders
WHERE
order_id IS NULL
OR user_id IS NULL
OR session_id IS NULL
OR product_id IS NULL
OR quantity IS NULL
OR unit_price IS NULL
OR discount IS NULL
OR tax IS NULL
OR total_amount IS NULL
OR payment_method IS NULL
OR payment_status IS NULL
OR purchase_time IS NULL;

-- =============================================================================
-- SECTION 4 : FOREIGN KEY VALIDATION
-- =============================================================================

-- Sessions without Users

SELECT s.*
FROM sessions s
LEFT JOIN users u
ON s.user_id = u.user_id
WHERE u.user_id IS NULL;

-- Events without Sessions

SELECT e.*
FROM events e
LEFT JOIN sessions s
ON e.session_id = s.session_id
WHERE s.session_id IS NULL;

-- Events without Users

SELECT e.*
FROM events e
LEFT JOIN users u
ON e.user_id = u.user_id
WHERE u.user_id IS NULL;

-- Events with Invalid Products

SELECT e.*
FROM events e
LEFT JOIN products p
ON e.product_id = p.product_id
WHERE
e.product_id IS NOT NULL
AND p.product_id IS NULL;

-- Orders without Users

SELECT o.*
FROM orders o
LEFT JOIN users u
ON o.user_id = u.user_id
WHERE u.user_id IS NULL;

-- Orders without Sessions

SELECT o.*
FROM orders o
LEFT JOIN sessions s
ON o.session_id = s.session_id
WHERE s.session_id IS NULL;

-- Orders without Products

SELECT o.*
FROM orders o
LEFT JOIN products p
ON o.product_id = p.product_id
WHERE p.product_id IS NULL;

-- =============================================================================
-- SECTION 5 : PRODUCT VALIDATION
-- =============================================================================

SELECT *
FROM products
WHERE price <= 0;

SELECT *
FROM products
WHERE category = '';

SELECT *
FROM products
WHERE product_name = '';

-- =============================================================================
-- SECTION 6 : SESSION VALIDATION
-- =============================================================================

SELECT *
FROM sessions
WHERE session_duration_seconds <= 0;

SELECT *
FROM sessions
WHERE session_end < session_start;

-- =============================================================================
-- SECTION 7 : EVENT VALIDATION
-- =============================================================================

SELECT *
FROM events
WHERE event_sequence <= 0;

SELECT *
FROM events
WHERE time_on_page_seconds < 0;

SELECT DISTINCT event_name
FROM events;

-- =============================================================================
-- SECTION 8 : ORDER VALIDATION
-- =============================================================================

SELECT *
FROM orders
WHERE quantity <= 0;

SELECT *
FROM orders
WHERE unit_price <= 0;

SELECT *
FROM orders
WHERE discount < 0;

SELECT *
FROM orders
WHERE tax < 0;

SELECT *
FROM orders
WHERE total_amount <= 0;

SELECT *
FROM orders
WHERE payment_status NOT IN ('Success','Failed','Pending');

-- =============================================================================
-- SECTION 9 : DATE VALIDATION
-- =============================================================================

-- Future Registration Dates

SELECT *
FROM users
WHERE registration_date > CURRENT_DATE;

-- Future Sessions

SELECT *
FROM sessions
WHERE session_start > CURRENT_TIMESTAMP
OR session_end > CURRENT_TIMESTAMP;

-- Future Events

SELECT *
FROM events
WHERE event_timestamp > CURRENT_TIMESTAMP;

-- Future Orders

SELECT *
FROM orders
WHERE purchase_time > CURRENT_TIMESTAMP;

-- =============================================================================
-- SECTION 10 : DATA QUALITY SUMMARY
-- =============================================================================

SELECT
'DATA QUALITY CHECK COMPLETED SUCCESSFULLY' AS status,
CURRENT_TIMESTAMP AS execution_time;