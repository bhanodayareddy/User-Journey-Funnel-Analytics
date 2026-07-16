-- ==========================================
-- LOAD USERS
-- ==========================================

COPY users
FROM 'C:/Users/bunny/User Journey Funnel Analysis/data/raw/users.csv'
DELIMITER ','
CSV HEADER;

-- ==========================================
-- LOAD PRODUCTS
-- ==========================================

COPY products
FROM 'C:/Users/bunny/User Journey Funnel Analysis/data/raw/products.csv'
DELIMITER ','
CSV HEADER;

-- ==========================================
-- LOAD SESSIONS
-- ==========================================

COPY sessions
FROM 'C:/Users/bunny/User Journey Funnel Analysis/data/raw/sessions.csv'
DELIMITER ','
CSV HEADER;

-- ==========================================
-- LOAD EVENTS
-- ==========================================

COPY events
FROM 'C:/Users/bunny/User Journey Funnel Analysis/data/raw/events.csv'
DELIMITER ','
CSV HEADER;

-- ==========================================
-- LOAD ORDERS
-- ==========================================

COPY orders
FROM 'C:/Users/bunny/User Journey Funnel Analysis/data/raw/orders.csv'
DELIMITER ','
CSV HEADER;