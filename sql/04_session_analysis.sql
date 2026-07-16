/*==============================================================================
PROJECT      : USER JOURNEY & FUNNEL ANALYSIS
FILE         : 04_session_analysis.sql
DATABASE     : PostgreSQL

DESCRIPTION
------------
Session Analytics
==============================================================================*/


/*==============================================================================
1. AVERAGE SESSION DURATION
==============================================================================*/

SELECT

ROUND(

AVG(session_duration_seconds),

2

) AS average_session_duration_seconds

FROM sessions;



/*==============================================================================
2. MINIMUM SESSION DURATION
==============================================================================*/

SELECT

MIN(session_duration_seconds) minimum_session_duration

FROM sessions;



/*==============================================================================
3. MAXIMUM SESSION DURATION
==============================================================================*/

SELECT

MAX(session_duration_seconds) maximum_session_duration

FROM sessions;



/*==============================================================================
4. AVERAGE LOGIN TO PURCHASE TIME
==============================================================================*/

WITH login_events AS (

SELECT

session_id,

MIN(event_timestamp) login_time

FROM events

WHERE event_name='login'

GROUP BY session_id

),

purchase_events AS (

SELECT

session_id,

MIN(event_timestamp) purchase_time

FROM events

WHERE event_name='purchase'

GROUP BY session_id

)

SELECT

ROUND(

AVG(

EXTRACT(EPOCH FROM

purchase_time-login_time)

),

2

) avg_login_to_purchase_seconds

FROM login_events l

JOIN purchase_events p

ON l.session_id=p.session_id;



/*==============================================================================
5. AVERAGE TIME ON EACH PAGE
==============================================================================*/

SELECT

page_name,

ROUND(

AVG(time_on_page_seconds),

2

) average_time_seconds

FROM events

GROUP BY page_name

ORDER BY average_time_seconds DESC;



/*==============================================================================
6. DAILY ACTIVE USERS
==============================================================================*/

SELECT

DATE(session_start) activity_date,

COUNT(DISTINCT user_id) daily_active_users

FROM sessions

GROUP BY DATE(session_start)

ORDER BY activity_date;



/*==============================================================================
7. WEEKLY ACTIVE USERS
==============================================================================*/

SELECT

    DATE_TRUNC('week', session_start) AS week_start,

    COUNT(DISTINCT user_id) AS weekly_active_users

FROM sessions

GROUP BY DATE_TRUNC('week', session_start)

ORDER BY DATE_TRUNC('week', session_start);


/*==============================================================================
8. MONTHLY ACTIVE USERS
==============================================================================*/

SELECT

    DATE_TRUNC('month', session_start) AS month_start,

    COUNT(DISTINCT user_id) AS monthly_active_users

FROM sessions

GROUP BY DATE_TRUNC('month', session_start)

ORDER BY DATE_TRUNC('month', session_start);

/*==============================================================================
9. PEAK TRAFFIC HOURS
==============================================================================*/

SELECT

    EXTRACT(HOUR FROM session_start) AS traffic_hour,

    COUNT(*) AS total_sessions

FROM sessions

GROUP BY EXTRACT(HOUR FROM session_start)

ORDER BY total_sessions DESC;

/*==============================================================================
10. PEAK PURCHASE HOURS
==============================================================================*/

SELECT

    EXTRACT(HOUR FROM purchase_time) AS purchase_hour,

    COUNT(*) AS purchases

FROM orders

GROUP BY EXTRACT(HOUR FROM purchase_time)

ORDER BY purchases DESC;


/*==============================================================================
11. SESSION OUTCOME DISTRIBUTION
==============================================================================*/

SELECT

session_outcome,

COUNT(*) total_sessions,

ROUND(

COUNT(*)*100.0/

SUM(COUNT(*)) OVER(),

2

) percentage

FROM sessions

GROUP BY session_outcome

ORDER BY total_sessions DESC;



/*==============================================================================
12. DEVICE WISE SESSION DURATION
==============================================================================*/

SELECT

device_type,

ROUND(

AVG(session_duration_seconds),

2

) average_duration

FROM sessions

GROUP BY device_type

ORDER BY average_duration DESC;



/*==============================================================================
13. COUNTRY WISE SESSION DURATION
==============================================================================*/

SELECT

country,

ROUND(

AVG(session_duration_seconds),

2

) average_duration

FROM sessions

GROUP BY country

ORDER BY average_duration DESC;



/*==============================================================================
14. TRAFFIC SOURCE SESSION DURATION
==============================================================================*/

SELECT

traffic_source,

ROUND(

AVG(session_duration_seconds),

2

) average_duration

FROM sessions

GROUP BY traffic_source

ORDER BY average_duration DESC;



/*==============================================================================
15. RETURNING USER SESSIONS
==============================================================================*/

SELECT

is_returning_user,

COUNT(*) total_sessions

FROM sessions

GROUP BY is_returning_user;



/*==============================================================================
16. USERS WITH MULTIPLE SESSIONS
==============================================================================*/

SELECT

user_id,

COUNT(*) total_sessions

FROM sessions

GROUP BY user_id

HAVING COUNT(*)>1

ORDER BY total_sessions DESC;



/*==============================================================================
17. BOUNCE RATE
==============================================================================*/

SELECT

ROUND(

COUNT(*) FILTER

(

WHERE session_outcome='bounce'

)

*100.0/

COUNT(*),

2

) bounce_rate

FROM sessions;



/*==============================================================================
18. EXIT PAGE ANALYSIS
==============================================================================*/

SELECT

page_name,

COUNT(*) exits

FROM

(

SELECT DISTINCT ON(session_id)

session_id,

page_name,

event_timestamp

FROM events

ORDER BY

session_id,

event_timestamp DESC

) exit_pages

GROUP BY page_name

ORDER BY exits DESC;



/*==============================================================================
19. AVERAGE EVENTS PER SESSION
==============================================================================*/

SELECT

ROUND(

AVG(event_count),

2

) average_events

FROM

(

SELECT

session_id,

COUNT(*) event_count

FROM events

GROUP BY session_id

)x;



/*==============================================================================
20. SESSION KPI SUMMARY
==============================================================================*/

SELECT

(SELECT COUNT(*) FROM sessions) total_sessions,

(SELECT ROUND(AVG(session_duration_seconds),2)
FROM sessions) average_duration,

(SELECT ROUND(

COUNT(*) FILTER

(

WHERE session_outcome='bounce'

)

*100.0/

COUNT(*),

2

)

FROM sessions) bounce_rate;