CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    name TEXT,
    country TEXT,
    signup_date TEXT
);

CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name TEXT,
    category TEXT,
    price REAL
);

CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    user_id INTEGER,
    product_id INTEGER,
    amount REAL,
    status TEXT,
    order_date TEXT
);

INSERT INTO users (id, name, country, signup_date)
VALUES
    (1, 'Amara', 'UAE', '2024-01-15'),
    (2, 'Farid', 'Qatar', '2024-02-20'),
    (3, 'Lina', 'UAE', '2024-03-01');

INSERT INTO products (id, name, category, price)
VALUES
    (1, 'Wireless Mouse', 'Electronics', 25.00),
    (2, 'Desk Lamp', 'Home', 18.50),
    (3, 'Mechanical KB', 'Electronics', 65.00),
    (4, 'Water Bottle', 'Home', 12.00);

INSERT INTO orders (id, user_id, product_id, amount, status, order_date)
VALUES
    (1, 1, 1, 25.00, 'completed', '2024-04-01'),
    (2, 1, 3, 65.00, 'completed', '2024-04-10'),
    (3, 2, 2, 18.50, 'pending', '2024-04-12'),
    (4, 3, 4, 12.00, 'completed', '2024-04-15');


