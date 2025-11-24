SELECT id, name, brand_id, sku, release_year, price, warranty_months, category, stock_quantity, created_at
FROM products
ORDER BY name ASC;

SELECT id, name, brand_id, price, category, stock_quantity
FROM products
WHERE price > 5000
ORDER BY price DESC;

SELECT id, customer_id, order_date,total_amount, status, shipping_city
FROM orders
WHERE EXTRACT(YEAR FROM order_date)=2024
ORDER BY order_date;

SELECT id, customer_id, order_date, total_amount, shipping_city
FROM orders
WHERE LOWER(status) = 'pending'
ORDER BY order_date DESC;

SELECT p.id AS product_id, p.name AS product_name, b.id AS brand_id, b.name AS brand_name, p.category, p.price
FROM products p
JOIN brands b ON p.brand_id = b.id
ORDER BY b.name, p.name;

SELECT o.id AS order_id, o.order_date, o.total_amount, o.status, (c.first_name || ' ' || c.last_name) AS customer_name, c.email, o.shipping_city
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

SELECT c.id AS customer_id, (c.first_name || ' ' || c.last_name) AS customer_name, o.id AS order_id, o.order_date, p.id AS product_id, p.name AS product_name, oi.quantity, oi.unit_price
FROM customers c
JOIN orders o ON o.customer_id = c.id
JOIN order_items oi ON oi.order_id = o.id
JOIN products p ON p.id = oi.product_id
ORDER BY c.last_name, c.first_name, o.order_date DESC;

SELECT c.id AS customer_id, (c.first_name || ' ' || c.last_name) AS customer_name, COALESCE(SUM(o.total_amount),0) AS total_spent, COUNT(o.id) AS completed_orders_count
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id AND LOWER(o.status)='completed'
GROUP BY c.id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 10;

SELECT p.id AS product_id, p.name AS product_name, ROUND(AVG(r.rating)::numeric,2) AS avg_rating, COUNT(r.id) AS review_count
FROM products p
JOIN reviews r ON r.product_id = p.id
GROUP BY p.id, p.name
HAVING COUNT(r.id)>0
ORDER BY avg_rating DESC, review_count DESC;