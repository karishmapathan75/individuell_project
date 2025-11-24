
INSERT INTO brands (name, country, founded_year, description)
VALUES
('Apple', 'USA', 1976, 'High-end electronics and smartphones'),
('Samsung', 'South Korea', 1938, 'Global electronics and appliances'),
('Lenovo', 'China', 1984, 'Computers, laptops, tablets');

INSERT INTO products (name, brand_id, sku, release_year, price, warranty_months, category, stock_quantity)
VALUES
('iPhone 14', 1, 'APL-IP14', 2022, 10999, 24, 'Smartphones', 50),
('MacBook Air M2', 1, 'APL-MBA-M2', 2022, 18999, 24, 'Laptops', 30),
('iPad Pro 11', 1, 'APL-IPAD11', 2022, 8999, 12, 'Tablets', 20),
('Galaxy S23', 2, 'SMS-S23', 2023, 9999, 24, 'Smartphones', 40),
('Galaxy Tab S8', 2, 'SMS-TAB-S8', 2022, 7499, 12, 'Tablets', 25),
('Galaxy Buds Pro', 2, 'SMS-BUDS-PRO', 2022, 1999, 12, 'Accessories', 100),
('Lenovo ThinkPad X1', 3, 'LNV-X1', 2021, 15999, 36, 'Laptops', 20),
('Lenovo Yoga 9i', 3, 'LNV-Y9', 2023, 13999, 24, 'Laptops', 15),
('Lenovo Tab P11', 3, 'LNV-TAB-P11', 2021, 4499, 12, 'Tablets', 20),
('Apple Watch Series 8', 1, 'APL-AW8', 2022, 4999, 12, 'Wearables', 60);


INSERT INTO customers (first_name, last_name, email, phone, city)
VALUES
('Alice', 'Johnson', 'alice@example.com', '0701234567', 'Stockholm'),
('Bob', 'Andersson', 'bob@example.com', '0702345678', 'Gothenburg'),
('Carla', 'Nilsson', 'carla@example.com', '0703456789', 'Malmö'),
('David', 'Svensson', 'david@example.com', '0704567890', 'Uppsala'),
('Eva', 'Karlsson', 'eva@example.com', '0705678901', 'Västerås');

INSERT INTO orders (customer_id, order_date, total_amount, status, shipping_city)
VALUES
(1, '2024-01-15', 10999, 'completed', 'Stockholm'),
(2, '2024-02-20', 18999, 'completed', 'Gothenburg'),
(3, '2024-03-10', 9999, 'pending', 'Malmö'),
(4, '2024-03-12', 7499, 'completed', 'Uppsala'),
(5, '2024-04-05', 15999, 'pending', 'Västerås'),
(1, '2024-04-15', 8999, 'completed', 'Stockholm'),
(2, '2024-04-20', 1999, 'completed', 'Gothenburg'),
(3, '2024-05-01', 4999, 'pending', 'Malmö'),
(4, '2024-05-05', 13999, 'completed', 'Uppsala'),
(5, '2024-05-10', 4499, 'pending', 'Västerås');

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 10999),
(2, 2, 1, 18999),
(3, 4, 1, 9999),
(4, 5, 1, 7499),
(5, 7, 1, 15999),
(6, 3, 1, 8999),
(7, 6, 1, 1999),
(8, 9, 1, 4499),
(9, 8, 1, 13999),
(10, 10, 1, 4999);

INSERT INTO reviews (product_id, customer_id, rating, comment, review_date)
VALUES
(1, 1, 5, 'Excellent phone, very fast!', '2024-01-20'),
(2, 2, 4, 'Great laptop but a bit expensive', '2024-02-25'),
(3, 1, 5, 'iPad works perfectly', '2024-04-16'),
(4, 3, 4, 'Nice phone, good battery life', '2024-03-15'),
(5, 4, 3, 'Tablet is okay, not amazing', '2024-03-18'),
(6, 2, 4, 'Buds sound great', '2024-04-22'),
(7, 1, 5, 'Love this laptop, highly recommended!', '2024-04-10'),
(8, 4, 5, 'Watch is fantastic', '2024-05-06'),
(9, 5, 3, 'Tablet is okay, could be better', '2024-05-11'),
(10, 3, 5, 'Excellent wearable, very useful', '2024-05-08');

