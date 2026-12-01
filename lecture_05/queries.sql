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

SELECT
    users.name AS customer_name,
    products.name AS product_name,
    orders.amount
FROM users
JOIN orders
    ON users.id = orders.user_id
JOIN products
    ON orders.product_id = products.id
WHERE orders.status = 'completed';


-- Q4: LEFT JOIN users with orders so every user appears, even with zero orders

SELECT *
FROM users
LEFT JOIN orders
    ON users.id = orders.user_id;

