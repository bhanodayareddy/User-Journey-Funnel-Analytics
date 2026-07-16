/*==============================================================================
PROJECT      : USER JOURNEY & FUNNEL ANALYSIS
FILE         : 03_funnel_analysis.sql
DATABASE     : PostgreSQL
AUTHOR       : Bhanodaya Reddy

DESCRIPTION
------------
Conversion Funnel Analysis

Business Questions Covered
--------------------------
1. Funnel Stage Counts
2. Overall Website Conversion Rate
3. Stage-wise Conversion Rate
4. Cart Abandonment Rate
5. Checkout Abandonment Rate
6. Funnel Drop-off Analysis
7. Device-wise Funnel
8. Traffic Source Funnel
9. Country-wise Funnel
10. Product Funnel
==============================================================================*/


/*==============================================================================
1. FUNNEL STAGE COUNTS
==============================================================================*/

WITH funnel AS (

SELECT

COUNT(DISTINCT CASE
WHEN event_name='website_visit'
THEN user_id END) visitors,

COUNT(DISTINCT CASE
WHEN event_name='login'
THEN user_id END) logins,

COUNT(DISTINCT CASE
WHEN event_name='search'
THEN user_id END) searches,

COUNT(DISTINCT CASE
WHEN event_name='product_view'
THEN user_id END) product_views,

COUNT(DISTINCT CASE
WHEN event_name='add_to_cart'
THEN user_id END) carts,

COUNT(DISTINCT CASE
WHEN event_name='checkout'
THEN user_id END) checkouts,

COUNT(DISTINCT CASE
WHEN event_name='purchase'
THEN user_id END) purchases

FROM events

)

SELECT *
FROM funnel;



/*==============================================================================
2. OVERALL WEBSITE CONVERSION RATE
==============================================================================*/

WITH conversion AS (

SELECT

COUNT(DISTINCT CASE
WHEN event_name='website_visit'
THEN user_id END) visitors,

COUNT(DISTINCT CASE
WHEN event_name='purchase'
THEN user_id END) buyers

FROM events

)

SELECT

visitors,

buyers,

ROUND(

buyers*100.0/visitors,

2

) AS website_conversion_rate

FROM conversion;



/*==============================================================================
3. STAGE WISE CONVERSION
==============================================================================*/

WITH funnel AS (

SELECT

COUNT(DISTINCT CASE WHEN event_name='website_visit' THEN user_id END) visitors,

COUNT(DISTINCT CASE WHEN event_name='login' THEN user_id END) logins,

COUNT(DISTINCT CASE WHEN event_name='search' THEN user_id END) searches,

COUNT(DISTINCT CASE WHEN event_name='product_view' THEN user_id END) views,

COUNT(DISTINCT CASE WHEN event_name='add_to_cart' THEN user_id END) carts,

COUNT(DISTINCT CASE WHEN event_name='checkout' THEN user_id END) checkouts,

COUNT(DISTINCT CASE WHEN event_name='purchase' THEN user_id END) purchases

FROM events

)

SELECT

ROUND(logins*100.0/visitors,2) login_conversion,

ROUND(searches*100.0/logins,2) search_conversion,

ROUND(views*100.0/searches,2) product_view_conversion,

ROUND(carts*100.0/views,2) cart_conversion,

ROUND(checkouts*100.0/carts,2) checkout_conversion,

ROUND(purchases*100.0/checkouts,2) purchase_conversion

FROM funnel;



/*==============================================================================
4. CART ABANDONMENT RATE
==============================================================================*/

WITH cart_users AS (

SELECT DISTINCT user_id
FROM events
WHERE event_name='add_to_cart'

),

buyers AS (

SELECT DISTINCT user_id
FROM events
WHERE event_name='purchase'

)

SELECT

COUNT(*) abandoned_cart_users,

ROUND(

COUNT(*)*100.0/

(SELECT COUNT(*) FROM cart_users),

2

) cart_abandonment_rate

FROM cart_users

WHERE user_id NOT IN

(

SELECT user_id
FROM buyers

);



/*==============================================================================
5. CHECKOUT ABANDONMENT RATE
==============================================================================*/

WITH checkout_users AS (

SELECT DISTINCT user_id
FROM events
WHERE event_name='checkout'

),

buyers AS (

SELECT DISTINCT user_id
FROM events
WHERE event_name='purchase'

)

SELECT

COUNT(*) checkout_abandonment_users,

ROUND(

COUNT(*)*100.0/

(SELECT COUNT(*) FROM checkout_users),

2

) checkout_abandonment_rate

FROM checkout_users

WHERE user_id NOT IN

(

SELECT user_id
FROM buyers

);



/*==============================================================================
6. FUNNEL DROP OFF
==============================================================================*/

WITH funnel AS (

SELECT

COUNT(DISTINCT CASE WHEN event_name='website_visit' THEN user_id END) visitors,

COUNT(DISTINCT CASE WHEN event_name='login' THEN user_id END) logins,

COUNT(DISTINCT CASE WHEN event_name='search' THEN user_id END) searches,

COUNT(DISTINCT CASE WHEN event_name='product_view' THEN user_id END) product_views,

COUNT(DISTINCT CASE WHEN event_name='add_to_cart' THEN user_id END) carts,

COUNT(DISTINCT CASE WHEN event_name='checkout' THEN user_id END) checkouts,

COUNT(DISTINCT CASE WHEN event_name='purchase' THEN user_id END) purchases

FROM events

)

SELECT

visitors-logins AS login_drop,

logins-searches AS search_drop,

searches-product_views AS product_drop,

product_views-carts AS cart_drop,

carts-checkouts AS checkout_drop,

checkouts-purchases AS purchase_drop

FROM funnel;



/*==============================================================================
7. DEVICE WISE CONVERSION
==============================================================================*/

SELECT

s.device_type,

COUNT(DISTINCT CASE
WHEN e.event_name='website_visit'
THEN e.user_id END) visitors,

COUNT(DISTINCT CASE
WHEN e.event_name='purchase'
THEN e.user_id END) buyers,

ROUND(

COUNT(DISTINCT CASE
WHEN e.event_name='purchase'
THEN e.user_id END)

*100.0/

COUNT(DISTINCT CASE
WHEN e.event_name='website_visit'
THEN e.user_id END),

2

) conversion_rate

FROM sessions s

JOIN events e

ON s.session_id=e.session_id

GROUP BY s.device_type

ORDER BY conversion_rate DESC;



/*==============================================================================
8. TRAFFIC SOURCE CONVERSION
==============================================================================*/

SELECT

s.traffic_source,

COUNT(DISTINCT CASE
WHEN e.event_name='website_visit'
THEN e.user_id END) visitors,

COUNT(DISTINCT CASE
WHEN e.event_name='purchase'
THEN e.user_id END) buyers,

ROUND(

COUNT(DISTINCT CASE
WHEN e.event_name='purchase'
THEN e.user_id END)

*100.0/

COUNT(DISTINCT CASE
WHEN e.event_name='website_visit'
THEN e.user_id END),

2

) conversion_rate

FROM sessions s

JOIN events e

ON s.session_id=e.session_id

GROUP BY s.traffic_source

ORDER BY conversion_rate DESC;



/*==============================================================================
9. COUNTRY WISE CONVERSION
==============================================================================*/

SELECT

s.country,

COUNT(DISTINCT CASE
WHEN e.event_name='website_visit'
THEN e.user_id END) visitors,

COUNT(DISTINCT CASE
WHEN e.event_name='purchase'
THEN e.user_id END) buyers,

ROUND(

COUNT(DISTINCT CASE
WHEN e.event_name='purchase'
THEN e.user_id END)

*100.0/

COUNT(DISTINCT CASE
WHEN e.event_name='website_visit'
THEN e.user_id END),

2

) conversion_rate

FROM sessions s

JOIN events e

ON s.session_id=e.session_id

GROUP BY s.country

ORDER BY conversion_rate DESC;



/*==============================================================================
10. PRODUCT PURCHASE FUNNEL
==============================================================================*/

SELECT

p.product_name,

COUNT(DISTINCT CASE
WHEN e.event_name='product_view'
THEN e.user_id END) product_views,

COUNT(DISTINCT CASE
WHEN e.event_name='purchase'
THEN e.user_id END) purchases,

ROUND(

COUNT(DISTINCT CASE
WHEN e.event_name='purchase'
THEN e.user_id END)

*100.0/

COUNT(DISTINCT CASE
WHEN e.event_name='product_view'
THEN e.user_id END),

2

) conversion_rate

FROM products p

JOIN events e

ON p.product_id=e.product_id

GROUP BY p.product_name

ORDER BY conversion_rate DESC;