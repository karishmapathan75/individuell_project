SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);

SELECT *
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(*) > (SELECT AVG(order_count) FROM (SELECT COUNT(*) AS order_count FROM orders GROUP BY customer_id) AS avg_orders)
);

SELECT id, name, brand_id, price,
       ROW_NUMBER() OVER (PARTITION BY brand_id ORDER BY price DESC) AS price_rank
FROM products;

SELECT c.id, c.first_name, c.last_name,
       SUM(o.total_amount)AS total_spent,
       RANK() OVER (ORDER BY SUM (o.total_amount)DESC) AS rank
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.first_name, c.last_name;

SELECT id, name, price,        
     CASE    
        WHEN price < 1000 THEN 'Budget'
        WHEN price BETWEEN 1000 AND 5000 THEN 'Medium'
        ELSE 'Premium'
    END AS category_type
FROM products;

SELECT c.id, c.first_name, c.last_name,
       COUNT(o.id) AS total_orders,
       CASE
           WHEN COUNT(o.id) > 3 THEN 'VIP'
           WHEN COUNT(o.id) BETWEEN 2 AND 3 THEN 'Regular'
           ELSE 'New'
       END AS customer_type
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.first_name, c.last_name;