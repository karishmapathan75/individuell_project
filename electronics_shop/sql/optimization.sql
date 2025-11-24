CREATE INDEX idx_products_brand_id ON products (brand_id);

CREATE INDEX idx_products_category ON products (category);

CREATE INDEX idx_customers_city ON customers (city);

CREATE INDEX idx_orders_customer_id ON orders (customer_id);

CREATE INDEX idx_orders_status ON orders (status);

CREATE INDEX idx_orders_order_date ON orders (order_date);

CREATE INDEX idx_order_items_order_id ON order_items (order_id);

CREATE INDEX idx_order_items_product_id ON order_items (product_id);

CREATE INDEX idx_reviews_product_id ON reviews (product_id);

CREATE INDEX idx_reviews_customer_id ON reviews (customer_id);

CREATE INDEX idx_reviews_rating ON reviews (rating);

ALTER TABLE brands
ADD CONSTRAINT unique_brand_name UNIQUE (name);

ALTER TABLE products
ADD CONSTRAINT unique_sku UNIQUE (sku);

ALTER TABLE customers
ADD CONSTRAINT unique_email UNIQUE (email);

ALTER TABLE customers
ADD CONSTRAINT unique_phone UNIQUE (phone);

ALTER TABLE orders
ADD CONSTRAINT chk_total_amount CHECK (total_amount >= 0);

ALTER TABLE products
ADD CONSTRAINT chk_price CHECK (price >= 0);

ALTER TABLE products
ADD CONSTRAINT chk_stock CHECK (stock_quantity >= 0);

ALTER TABLE reviews
ADD CONSTRAINT chk_rating CHECK (rating BETWEEN 1 AND 5);
