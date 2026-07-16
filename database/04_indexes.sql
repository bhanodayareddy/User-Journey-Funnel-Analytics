-- ==========================================
-- Indexes for Performance Optimization
-- ==========================================

-- Users
CREATE INDEX idx_users_country
ON users(country);

CREATE INDEX idx_users_registration_date
ON users(registration_date);

-- Sessions
CREATE INDEX idx_sessions_user
ON sessions(user_id);

CREATE INDEX idx_sessions_device
ON sessions(device_type);

CREATE INDEX idx_sessions_source
ON sessions(traffic_source);

-- Events
CREATE INDEX idx_events_session
ON events(session_id);

CREATE INDEX idx_events_name
ON events(event_name);

CREATE INDEX idx_events_time
ON events(event_timestamp);

CREATE INDEX idx_events_product
ON events(product_id);

-- Orders
CREATE INDEX idx_orders_user
ON orders(user_id);

CREATE INDEX idx_orders_session
ON orders(session_id);

CREATE INDEX idx_orders_product
ON orders(product_id);

CREATE INDEX idx_orders_time
ON orders(purchase_time);

-- Products
CREATE INDEX idx_products_category
ON products(category);

CREATE INDEX idx_products_name
ON products(product_name);