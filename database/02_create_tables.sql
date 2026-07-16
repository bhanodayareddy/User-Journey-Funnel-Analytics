-- =====================================================
-- USER JOURNEY & FUNNEL ANALYSIS DATABASE
-- PostgreSQL 18
-- =====================================================

-- =====================================================
-- USERS
-- =====================================================

CREATE TABLE IF NOT EXISTS users (
    user_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender VARCHAR(10),
    country VARCHAR(50),
    registration_date DATE
);

-- =====================================================
-- PRODUCTS
-- =====================================================

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    price NUMERIC(10,2)
);

-- =====================================================
-- SESSIONS
-- =====================================================

CREATE TABLE IF NOT EXISTS sessions (
    session_id INT PRIMARY KEY,

    user_id INT NOT NULL,

    session_start TIMESTAMP,

    session_end TIMESTAMP,

    session_duration_seconds INT,

    device_type VARCHAR(20),

    traffic_source VARCHAR(50),

    country VARCHAR(50),

    is_returning_user BOOLEAN,

    session_outcome VARCHAR(30),

    CONSTRAINT fk_sessions_user
        FOREIGN KEY(user_id)
        REFERENCES users(user_id)
);

-- =====================================================
-- EVENTS
-- =====================================================

CREATE TABLE IF NOT EXISTS events (

    event_id BIGINT PRIMARY KEY,

    session_id INT NOT NULL,

    user_id INT NOT NULL,

    product_id INT,

    event_name VARCHAR(50),

    page_name VARCHAR(100),

    event_timestamp TIMESTAMP,

    event_sequence INT,

    time_on_page_seconds INT,

    search_keyword VARCHAR(100),

    referrer_page VARCHAR(100),

    CONSTRAINT fk_events_session
        FOREIGN KEY(session_id)
        REFERENCES sessions(session_id),

    CONSTRAINT fk_events_user
        FOREIGN KEY(user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_events_product
        FOREIGN KEY(product_id)
        REFERENCES products(product_id)
);

-- =====================================================
-- ORDERS
-- =====================================================

CREATE TABLE IF NOT EXISTS orders (

    order_id INT PRIMARY KEY,

    user_id INT NOT NULL,

    session_id INT NOT NULL,

    product_id INT NOT NULL,

    quantity INT,

    unit_price NUMERIC(10,2),

    discount NUMERIC(10,2),

    tax NUMERIC(10,2),

    total_amount NUMERIC(10,2),

    payment_method VARCHAR(30),

    payment_status VARCHAR(30),

    purchase_time TIMESTAMP,

    CONSTRAINT fk_orders_user
        FOREIGN KEY(user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_orders_session
        FOREIGN KEY(session_id)
        REFERENCES sessions(session_id),

    CONSTRAINT fk_orders_product
        FOREIGN KEY(product_id)
        REFERENCES products(product_id)
);