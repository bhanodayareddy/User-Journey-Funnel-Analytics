/*==============================================================================
PROJECT      : USER JOURNEY & FUNNEL ANALYSIS
FILE         : 07_advanced_analytics.sql
DATABASE     : PostgreSQL

DESCRIPTION
------------
Advanced SQL Analytics
Uses:
- CTE
- Window Functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()
- LEAD()
- Running Totals
- Rolling Metrics
==============================================================================*/


/*==============================================================================
1. DAILY REVENUE TREND
==============================================================================*/

SELECT

DATE(purchase_time) purchase_date,

ROUND(

SUM(total_amount),

2

) revenue

FROM orders

GROUP BY DATE(purchase_time)

ORDER BY purchase_date;



/*==============================================================================
2. RUNNING REVENUE
==============================================================================*/

SELECT

DATE(purchase_time) purchase_date,

SUM(total_amount) revenue,

SUM(SUM(total_amount))

OVER(

ORDER BY DATE(purchase_time)

) running_revenue

FROM orders

GROUP BY DATE(purchase_time)

ORDER BY purchase_date;



/*==============================================================================
3. DAILY REVENUE GROWTH
==============================================================================*/

WITH daily AS(

SELECT

DATE(purchase_time) purchase_date,

SUM(total_amount) revenue

FROM orders

GROUP BY DATE(purchase_time)

)

SELECT

purchase_date,

revenue,

LAG(revenue)

OVER(

ORDER BY purchase_date

) previous_day,

ROUND(

(revenue-

LAG(revenue)

OVER(

ORDER BY purchase_date

))

*100/

NULLIF(

LAG(revenue)

OVER(

ORDER BY purchase_date

),0),

2

) growth_percentage

FROM daily;



/*==============================================================================
4. ROW NUMBER CUSTOMER
==============================================================================*/

SELECT

user_id,

SUM(total_amount) revenue,

ROW_NUMBER()

OVER(

ORDER BY SUM(total_amount) DESC

) row_number

FROM orders

GROUP BY user_id;



/*==============================================================================
5. CUSTOMER RANK
==============================================================================*/

SELECT

user_id,

SUM(total_amount) revenue,

RANK()

OVER(

ORDER BY SUM(total_amount) DESC

) customer_rank

FROM orders

GROUP BY user_id;



/*==============================================================================
6. CUSTOMER DENSE RANK
==============================================================================*/

SELECT

user_id,

SUM(total_amount) revenue,

DENSE_RANK()

OVER(

ORDER BY SUM(total_amount) DESC

) dense_rank

FROM orders

GROUP BY user_id;



/*==============================================================================
7. TOP 10 REVENUE DAYS
==============================================================================*/

SELECT

DATE(purchase_time) purchase_date,

SUM(total_amount) revenue

FROM orders

GROUP BY DATE(purchase_time)

ORDER BY revenue DESC

LIMIT 10;



/*==============================================================================
8. REVENUE BY MONTH
==============================================================================*/

SELECT

    DATE_TRUNC('month', purchase_time) AS month_start,

    ROUND(SUM(total_amount), 2) AS revenue

FROM orders

GROUP BY DATE_TRUNC('month', purchase_time)

ORDER BY DATE_TRUNC('month', purchase_time);



/*==============================================================================
9. TOP REVENUE CUSTOMERS
==============================================================================*/

SELECT

user_id,

ROUND(

SUM(total_amount),

2

) revenue

FROM orders

GROUP BY user_id

ORDER BY revenue DESC

LIMIT 20;



/*==============================================================================
10. PRODUCT SALES RANK
==============================================================================*/

SELECT

product_id,

SUM(quantity) quantity,

RANK()

OVER(

ORDER BY SUM(quantity) DESC

) sales_rank

FROM orders

GROUP BY product_id;



/*==============================================================================
11. MOVING AVERAGE REVENUE
==============================================================================*/

WITH daily AS(

SELECT

DATE(purchase_time) purchase_date,

SUM(total_amount) revenue

FROM orders

GROUP BY DATE(purchase_time)

)

SELECT

purchase_date,

revenue,

ROUND(

AVG(revenue)

OVER(

ORDER BY purchase_date

ROWS BETWEEN 6 PRECEDING AND CURRENT ROW

),

2

) moving_average

FROM daily;



/*==============================================================================
12. FIRST PURCHASE OF EVERY CUSTOMER
==============================================================================*/

SELECT DISTINCT ON(user_id)

user_id,

purchase_time,

total_amount

FROM orders

ORDER BY

user_id,

purchase_time;



/*==============================================================================
13. LAST PURCHASE OF EVERY CUSTOMER
==============================================================================*/

SELECT DISTINCT ON(user_id)

user_id,

purchase_time,

total_amount

FROM orders

ORDER BY

user_id,

purchase_time DESC;



/*==============================================================================
14. CUSTOMER PURCHASE GAP
==============================================================================*/

SELECT

user_id,

purchase_time,

LAG(purchase_time)

OVER(

PARTITION BY user_id

ORDER BY purchase_time

) previous_purchase

FROM orders;



/*==============================================================================
15. ORDER VALUE CATEGORY
==============================================================================*/

SELECT

order_id,

total_amount,

CASE

WHEN total_amount>=10000 THEN 'High'

WHEN total_amount>=5000 THEN 'Medium'

ELSE 'Low'

END AS order_category

FROM orders;



/*==============================================================================
16. REVENUE CONTRIBUTION
==============================================================================*/

SELECT

user_id,

ROUND(

SUM(total_amount),

2

) revenue,

ROUND(

SUM(total_amount)

*100/

SUM(SUM(total_amount))

OVER(),

2

) contribution

FROM orders

GROUP BY user_id

ORDER BY contribution DESC;



/*==============================================================================
17. USER JOURNEY PATH
==============================================================================*/

SELECT

session_id,

STRING_AGG(

event_name,

' → '

ORDER BY event_sequence

) user_journey

FROM events

GROUP BY session_id;



/*==============================================================================
18. LONGEST SESSION
==============================================================================*/

SELECT *

FROM sessions

ORDER BY session_duration_seconds DESC

LIMIT 10;



/*==============================================================================
19. SHORTEST SESSION
==============================================================================*/

SELECT *

FROM sessions

ORDER BY session_duration_seconds

LIMIT 10;



/*==============================================================================
20. PROJECT KPI SUMMARY
==============================================================================*/

SELECT

(SELECT COUNT(*) FROM users) users,

(SELECT COUNT(*) FROM sessions) sessions,

(SELECT COUNT(*) FROM products) products,

(SELECT COUNT(*) FROM events) events,

(SELECT COUNT(*) FROM orders) orders,

(SELECT ROUND(SUM(total_amount),2) FROM orders) revenue;