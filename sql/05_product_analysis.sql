/*==============================================================================
PROJECT      : USER JOURNEY & FUNNEL ANALYSIS
FILE         : 05_product_analysis.sql
DATABASE     : PostgreSQL

DESCRIPTION
------------
Product Performance Analysis
==============================================================================*/


/*==============================================================================
1. MOST VIEWED PRODUCTS
==============================================================================*/

SELECT

p.product_id,
p.product_name,
p.category,

COUNT(*) total_views

FROM events e

JOIN products p
ON e.product_id=p.product_id

WHERE event_name='product_view'

GROUP BY

p.product_id,
p.product_name,
p.category

ORDER BY total_views DESC;



/*==============================================================================
2. BEST SELLING PRODUCTS
==============================================================================*/

SELECT

p.product_id,
p.product_name,
p.category,

SUM(o.quantity) total_quantity

FROM orders o

JOIN products p

ON o.product_id=p.product_id

GROUP BY

p.product_id,
p.product_name,
p.category

ORDER BY total_quantity DESC;



/*==============================================================================
3. PRODUCT REVENUE
==============================================================================*/

SELECT

p.product_name,

ROUND(

SUM(o.total_amount),

2

) revenue

FROM orders o

JOIN products p

ON o.product_id=p.product_id

GROUP BY p.product_name

ORDER BY revenue DESC;



/*==============================================================================
4. TOP 10 PRODUCTS BY REVENUE
==============================================================================*/

SELECT

p.product_name,

ROUND(

SUM(o.total_amount),

2

) revenue

FROM orders o

JOIN products p

ON o.product_id=p.product_id

GROUP BY p.product_name

ORDER BY revenue DESC

LIMIT 10;



/*==============================================================================
5. CATEGORY REVENUE
==============================================================================*/

SELECT

p.category,

ROUND(

SUM(o.total_amount),

2

) revenue

FROM orders o

JOIN products p

ON o.product_id=p.product_id

GROUP BY p.category

ORDER BY revenue DESC;



/*==============================================================================
6. CATEGORY SALES
==============================================================================*/

SELECT

p.category,

SUM(o.quantity) quantity_sold

FROM orders o

JOIN products p

ON o.product_id=p.product_id

GROUP BY p.category

ORDER BY quantity_sold DESC;



/*==============================================================================
7. PRODUCT CONVERSION RATE
==============================================================================*/

WITH views AS(

SELECT

product_id,

COUNT(*) views

FROM events

WHERE event_name='product_view'

GROUP BY product_id

),

purchases AS(

SELECT

product_id,

COUNT(*) purchases

FROM orders

GROUP BY product_id

)

SELECT

p.product_name,

COALESCE(v.views,0) views,

COALESCE(pr.purchases,0) purchases,

ROUND(

COALESCE(pr.purchases,0)*100.0/

NULLIF(v.views,0),

2

) conversion_rate

FROM products p

LEFT JOIN views v

ON p.product_id=v.product_id

LEFT JOIN purchases pr

ON p.product_id=pr.product_id

ORDER BY conversion_rate DESC NULLS LAST;



/*==============================================================================
8. PRODUCTS NEVER PURCHASED
==============================================================================*/

SELECT

p.product_name

FROM products p

LEFT JOIN orders o

ON p.product_id=o.product_id

WHERE o.product_id IS NULL;



/*==============================================================================
9. PRODUCTS NEVER VIEWED
==============================================================================*/

SELECT

p.product_name

FROM products p

LEFT JOIN events e

ON p.product_id=e.product_id

AND e.event_name='product_view'

WHERE e.product_id IS NULL;



/*==============================================================================
10. AVERAGE PRODUCT PRICE
==============================================================================*/

SELECT

ROUND(

AVG(price),

2

) average_price

FROM products;



/*==============================================================================
11. MINIMUM PRODUCT PRICE
==============================================================================*/

SELECT

MIN(price) minimum_price

FROM products;



/*==============================================================================
12. MAXIMUM PRODUCT PRICE
==============================================================================*/

SELECT

MAX(price) maximum_price

FROM products;



/*==============================================================================
13. CATEGORY WISE PRODUCT COUNT
==============================================================================*/

SELECT

category,

COUNT(*) total_products

FROM products

GROUP BY category

ORDER BY total_products DESC;



/*==============================================================================
14. TOP PRODUCTS BY CART ADDITIONS
==============================================================================*/

SELECT

p.product_name,

COUNT(*) cart_additions

FROM events e

JOIN products p

ON e.product_id=p.product_id

WHERE event_name='add_to_cart'

GROUP BY p.product_name

ORDER BY cart_additions DESC;



/*==============================================================================
15. TOP PRODUCTS BY CHECKOUT
==============================================================================*/

SELECT

p.product_name,

COUNT(*) checkouts

FROM events e

JOIN products p

ON e.product_id=p.product_id

WHERE event_name='checkout'

GROUP BY p.product_name

ORDER BY checkouts DESC;



/*==============================================================================
16. PRODUCT PURCHASE RANK
==============================================================================*/

SELECT

p.product_name,

SUM(o.quantity) quantity,

RANK()

OVER(

ORDER BY SUM(o.quantity) DESC

) purchase_rank

FROM orders o

JOIN products p

ON o.product_id=p.product_id

GROUP BY p.product_name;



/*==============================================================================
17. CATEGORY REVENUE RANK
==============================================================================*/

SELECT

category,

SUM(total_amount) revenue,

DENSE_RANK()

OVER(

ORDER BY SUM(total_amount) DESC

) revenue_rank

FROM orders o

JOIN products p

ON o.product_id=p.product_id

GROUP BY category;



/*==============================================================================
18. PRODUCT SALES PERCENTAGE
==============================================================================*/

SELECT

p.product_name,

ROUND(

SUM(o.total_amount),

2

) revenue,

ROUND(

SUM(o.total_amount)

*100/

SUM(SUM(o.total_amount))

OVER(),

2

) percentage

FROM orders o

JOIN products p

ON o.product_id=p.product_id

GROUP BY p.product_name

ORDER BY revenue DESC;



/*==============================================================================
19. HIGHEST REVENUE PRODUCT
==============================================================================*/

SELECT

p.product_name,

SUM(o.total_amount) revenue

FROM orders o

JOIN products p

ON o.product_id=p.product_id

GROUP BY p.product_name

ORDER BY revenue DESC

LIMIT 1;



/*==============================================================================
20. PRODUCT KPI SUMMARY
==============================================================================*/

SELECT

(SELECT COUNT(*) FROM products) total_products,

(SELECT COUNT(DISTINCT product_id) FROM orders) sold_products,

(SELECT ROUND(SUM(total_amount),2) FROM orders) total_revenue,

(SELECT ROUND(AVG(price),2) FROM products) average_price;