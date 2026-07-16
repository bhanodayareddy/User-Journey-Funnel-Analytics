/*==============================================================================
PROJECT      : USER JOURNEY & FUNNEL ANALYSIS
FILE         : 02_basic_analysis.sql
DATABASE     : PostgreSQL
AUTHOR       : Bhanodaya Reddy

DESCRIPTION
-----------
Basic Business KPI Analysis

Business Questions Covered
--------------------------
1. Total Website Visitors
2. Total Registered Users
3. Total Product Views
4. Total Cart Additions
5. Total Checkouts
6. Total Completed Purchases
7. Total Revenue
8. Average Order Value
9. Total Sessions
10. Average Products per Order
11. Device Distribution
12. Traffic Source Distribution
13. Country Distribution
==============================================================================*/


/*==============================================================================
1. TOTAL WEBSITE VISITORS
==============================================================================*/

SELECT
COUNT(DISTINCT user_id) AS total_website_visitors
FROM events
WHERE event_name='website_visit';



/*==============================================================================
2. TOTAL REGISTERED USERS
==============================================================================*/

SELECT
COUNT(*) AS total_registered_users
FROM users;



/*==============================================================================
3. TOTAL PRODUCT VIEWS
==============================================================================*/

SELECT
COUNT(*) AS total_product_views
FROM events
WHERE event_name='product_view';



/*==============================================================================
4. TOTAL CART ADDITIONS
==============================================================================*/

SELECT
COUNT(*) AS total_cart_additions
FROM events
WHERE event_name='add_to_cart';



/*==============================================================================
5. TOTAL CHECKOUTS
==============================================================================*/

SELECT
COUNT(*) AS total_checkouts
FROM events
WHERE event_name='checkout';



/*==============================================================================
6. TOTAL COMPLETED PURCHASES
==============================================================================*/

SELECT
COUNT(*) AS total_completed_purchases
FROM events
WHERE event_name='purchase';



/*==============================================================================
7. TOTAL REVENUE
==============================================================================*/

SELECT

ROUND(

SUM(total_amount),

2

) AS total_revenue

FROM orders;



/*==============================================================================
8. AVERAGE ORDER VALUE
==============================================================================*/

SELECT

ROUND(

AVG(total_amount),

2

) AS average_order_value

FROM orders;



/*==============================================================================
9. TOTAL SESSIONS
==============================================================================*/

SELECT

COUNT(*) AS total_sessions

FROM sessions;



/*==============================================================================
10. AVERAGE PRODUCTS PER ORDER
==============================================================================*/

SELECT

ROUND(

AVG(quantity),

2

) AS average_products_per_order

FROM orders;



/*==============================================================================
11. DEVICE DISTRIBUTION
==============================================================================*/

SELECT

device_type,

COUNT(*) total_sessions,

ROUND(

COUNT(*)*100.0/

SUM(COUNT(*)) OVER(),

2

) percentage

FROM sessions

GROUP BY device_type

ORDER BY total_sessions DESC;



/*==============================================================================
12. TRAFFIC SOURCE DISTRIBUTION
==============================================================================*/

SELECT

traffic_source,

COUNT(*) total_sessions,

ROUND(

COUNT(*)*100.0/

SUM(COUNT(*)) OVER(),

2

) percentage

FROM sessions

GROUP BY traffic_source

ORDER BY total_sessions DESC;



/*==============================================================================
13. COUNTRY DISTRIBUTION
==============================================================================*/

SELECT

country,

COUNT(*) total_users,

ROUND(

COUNT(*)*100.0/

SUM(COUNT(*)) OVER(),

2

) percentage

FROM users

GROUP BY country

ORDER BY total_users DESC;



/*==============================================================================
14. PURCHASED VS NON-PURCHASED SESSIONS
==============================================================================*/

SELECT

session_outcome,

COUNT(*) total_sessions

FROM sessions

GROUP BY session_outcome

ORDER BY total_sessions DESC;



/*==============================================================================
15. PAYMENT METHOD DISTRIBUTION
==============================================================================*/

SELECT

payment_method,

COUNT(*) total_orders,

ROUND(

COUNT(*)*100.0/

SUM(COUNT(*)) OVER(),

2

) percentage

FROM orders

GROUP BY payment_method

ORDER BY total_orders DESC;



/*==============================================================================
16. PAYMENT STATUS
==============================================================================*/

SELECT

payment_status,

COUNT(*) total_orders

FROM orders

GROUP BY payment_status;



/*==============================================================================
17. AVERAGE SESSION DURATION
==============================================================================*/

SELECT

ROUND(

AVG(session_duration_seconds),

2

) average_session_duration_seconds

FROM sessions;



/*==============================================================================
18. TOTAL PRODUCTS
==============================================================================*/

SELECT

COUNT(*) total_products

FROM products;



/*==============================================================================
19. TOTAL ORDERS
==============================================================================*/

SELECT

COUNT(*) total_orders

FROM orders;



/*==============================================================================
20. BASIC KPI SUMMARY
==============================================================================*/

SELECT

(SELECT COUNT(*) FROM users) AS users,

(SELECT COUNT(*) FROM sessions) AS sessions,

(SELECT COUNT(*) FROM products) AS products,

(SELECT COUNT(*) FROM orders) AS orders,

(SELECT ROUND(SUM(total_amount),2) FROM orders) revenue;