/*==============================================================================
PROJECT      : USER JOURNEY & FUNNEL ANALYSIS
FILE         : 06_customer_analysis.sql
DATABASE     : PostgreSQL

DESCRIPTION
------------
Customer Analytics
==============================================================================*/


/*==============================================================================
1. TOTAL CUSTOMERS
==============================================================================*/

SELECT
COUNT(*) AS total_customers
FROM users;


/*==============================================================================
2. CUSTOMERS WITH MULTIPLE PURCHASES
==============================================================================*/

SELECT

user_id,

COUNT(order_id) total_orders

FROM orders

GROUP BY user_id

HAVING COUNT(order_id) > 1

ORDER BY total_orders DESC;


/*==============================================================================
3. TOP 20 CUSTOMERS BY REVENUE
==============================================================================*/

SELECT

u.user_id,

u.first_name,

u.last_name,

u.country,

ROUND(

SUM(o.total_amount),

2

) total_revenue

FROM users u

JOIN orders o

ON u.user_id=o.user_id

GROUP BY

u.user_id,
u.first_name,
u.last_name,
u.country

ORDER BY total_revenue DESC

LIMIT 20;


/*==============================================================================
4. CUSTOMER LIFETIME VALUE
==============================================================================*/

SELECT

u.user_id,

u.first_name,

ROUND(

SUM(o.total_amount),

2

) lifetime_value

FROM users u

JOIN orders o

ON u.user_id=o.user_id

GROUP BY

u.user_id,
u.first_name

ORDER BY lifetime_value DESC;


/*==============================================================================
5. AVERAGE CUSTOMER LIFETIME VALUE
==============================================================================*/

SELECT

ROUND(

AVG(customer_value),

2

) average_clv

FROM(

SELECT

SUM(total_amount) customer_value

FROM orders

GROUP BY user_id

)x;


/*==============================================================================
6. REPEAT PURCHASE RATE
==============================================================================*/

WITH repeat_users AS(

SELECT

user_id

FROM orders

GROUP BY user_id

HAVING COUNT(*)>1

)

SELECT

ROUND(

COUNT(*)*100.0/

(SELECT COUNT(DISTINCT user_id) FROM orders),

2

) repeat_purchase_rate

FROM repeat_users;


/*==============================================================================
7. NEW VS RETURNING USERS
==============================================================================*/

SELECT

is_returning_user,

COUNT(*) total_sessions

FROM sessions

GROUP BY is_returning_user;


/*==============================================================================
8. COUNTRY WISE REVENUE
==============================================================================*/

SELECT

u.country,

ROUND(

SUM(o.total_amount),

2

) revenue

FROM users u

JOIN orders o

ON u.user_id=o.user_id

GROUP BY u.country

ORDER BY revenue DESC;


/*==============================================================================
9. COUNTRY WISE CUSTOMERS
==============================================================================*/

SELECT

country,

COUNT(*) customers

FROM users

GROUP BY country

ORDER BY customers DESC;


/*==============================================================================
10. CUSTOMERS WITHOUT PURCHASE
==============================================================================*/

SELECT

u.user_id,

u.first_name,

u.last_name

FROM users u

LEFT JOIN orders o

ON u.user_id=o.user_id

WHERE o.order_id IS NULL;


/*==============================================================================
11. USERS WITH ABANDONED CART
==============================================================================*/

SELECT DISTINCT

e.user_id

FROM events e

WHERE e.event_name='add_to_cart'

AND e.user_id NOT IN

(

SELECT DISTINCT user_id

FROM events

WHERE event_name='purchase'

);


/*==============================================================================
12. USERS WITH ABANDONED CHECKOUT
==============================================================================*/

SELECT DISTINCT

e.user_id

FROM events e

WHERE e.event_name='checkout'

AND e.user_id NOT IN

(

SELECT DISTINCT user_id

FROM events

WHERE event_name='purchase'

);


/*==============================================================================
13. CUSTOMER ORDER FREQUENCY
==============================================================================*/

SELECT

user_id,

COUNT(*) orders

FROM orders

GROUP BY user_id

ORDER BY orders DESC;


/*==============================================================================
14. CUSTOMER AVERAGE ORDER VALUE
==============================================================================*/

SELECT

user_id,

ROUND(

AVG(total_amount),

2

) average_order_value

FROM orders

GROUP BY user_id

ORDER BY average_order_value DESC;


/*==============================================================================
15. HIGH VALUE CUSTOMERS
==============================================================================*/

SELECT

user_id,

ROUND(

SUM(total_amount),

2

) total_spent

FROM orders

GROUP BY user_id

HAVING SUM(total_amount)>

(

SELECT AVG(total_amount)

FROM orders

)

ORDER BY total_spent DESC;


/*==============================================================================
16. CUSTOMER RANKING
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
17. CUSTOMER REVENUE PERCENTAGE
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

) percentage

FROM orders

GROUP BY user_id

ORDER BY revenue DESC;


/*==============================================================================
18. TOP 10 COUNTRIES BY REVENUE
==============================================================================*/

SELECT

u.country,

ROUND(

SUM(o.total_amount),

2

) revenue

FROM users u

JOIN orders o

ON u.user_id=o.user_id

GROUP BY u.country

ORDER BY revenue DESC

LIMIT 10;


/*==============================================================================
19. CUSTOMER KPI SUMMARY
==============================================================================*/

SELECT

(SELECT COUNT(*) FROM users) total_customers,

(SELECT COUNT(DISTINCT user_id) FROM orders) purchasing_customers,

(SELECT ROUND(AVG(total_amount),2) FROM orders) average_order_value,

(SELECT ROUND(SUM(total_amount),2) FROM orders) total_revenue;


/*==============================================================================
20. CUSTOMER SEGMENTATION
==============================================================================*/

SELECT

user_id,

SUM(total_amount) total_spent,

CASE

WHEN SUM(total_amount)>=10000 THEN 'Premium'

WHEN SUM(total_amount)>=5000 THEN 'Gold'

WHEN SUM(total_amount)>=2000 THEN 'Silver'

ELSE 'Regular'

END customer_segment

FROM orders

GROUP BY user_id

ORDER BY total_spent DESC;