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


