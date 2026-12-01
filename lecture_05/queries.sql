-- Q1: All orders above $20, sorted highest to lowest
SELECT *
FROM orders
WHERE amount > 20
ORDER BY amount DESC;

-- Q2: All completed orders, sorted by order_date, most recent first
SELECT *
FROM orders
WHERE status = 'completed'
ORDER BY order_date DESC;

-- Q3: JOIN users, orders, products: customer name, product name, amount, completed orders only
SELECT users.name AS customer_name, products.name AS product_name, orders.amount
FROM users
JOIN orders ON users.id = orders.user_id
JOIN products ON orders.product_id = products.id
WHERE orders.status = 'completed';

-- Q4: LEFT JOIN users with orders so every user appears, even with zero orders
SELECT users.id, users.name, orders.id AS order_id, orders.amount, orders.status
FROM users
LEFT JOIN orders ON users.id = orders.user_id;

-- Q5: Total spent per user (completed only), highest spender first
SELECT users.name, SUM(orders.amount) AS total_spent
FROM users
JOIN orders ON users.id = orders.user_id
WHERE orders.status = 'completed'
GROUP BY users.id, users.name
ORDER BY total_spent DESC;

-- Q6: Order count per product category, HAVING count > 1
SELECT products.category, COUNT(orders.id) AS order_count
FROM products
JOIN orders ON products.id = orders.product_id
GROUP BY products.category
HAVING COUNT(orders.id) > 1;
