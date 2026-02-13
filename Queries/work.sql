ALTER Table customers ADD City varchar(20);


SHOW DATABASES;
DROP DATABASE old_sales_db;

USE sales_analytics;

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_name = 'products';

USE businesscompany;
DROP TABLE products;

DROP DATABASE businesscompany;

USE sales_analytics;

CREATE TABLE products(
product_id INT PRIMARY KEY, 
product_name VARCHAR(100), 
category VARCHAR(50), 
price DECIMAL(10,2) 
); 

CREATE TABLE orders (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
status VARCHAR(20),
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(30),
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers VALUES
(1, 'John Doe', 'john@gmail.com', 'Rwanda', '2024-01-10'),
(2, 'Alice Smith', 'alice@gmail.com', 'Kenya', '2024-02-05'),
(3, 'Eric Mugisha', 'eric@gmail.com', 'Rwanda', '2023-11-20'),
(4, 'Maria Lopez', 'maria@gmail.com', 'Uganda', '2023-10-15'),
(5, 'David Brown', 'david@gmail.com', 'Tanzania', '2024-03-01'),
(6, 'Grace Uwase', 'grace@gmail.com', 'Rwanda', '2024-04-12');


INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 1200.00),
(2, 'Smartphone', 'Electronics', 800.00),
(3, 'Headphones', 'Accessories', 150.00),
(4, 'Office Chair', 'Furniture', 300.00),
(5, 'Desk', 'Furniture', 450.00),
(6, 'USB Cable', 'Accessories', 20.00);

INSERT INTO orders VALUES
(1, 1, '2024-03-10', 'completed'),
(2, 2, '2024-03-15', 'completed'),
(3, 1, '2024-04-01', 'pending'),
(4, 3, '2024-01-25', 'completed'),
(5, 4, '2024-02-10', 'cancelled'),
(6, 5, '2024-04-18', 'completed'),
(7, 6, '2024-04-20', 'completed');

INSERT INTO order_items VALUES
(1, 1, 1, 1),
(2, 1, 3, 2),
(3, 2, 2, 1),
(4, 2, 6, 3),
(5, 3, 4, 1),
(6, 4, 5, 1),
(7, 4, 6, 2),
(8, 6, 1, 1),
(9, 6, 3, 1),
(10, 7, 2, 1);

INSERT INTO payments VALUES
(1, 1, 'card', 1500.00, '2024-03-10'),
(2, 2, 'mobile_money', 860.00, '2024-03-15'),
(3, 4, 'cash', 490.00, '2024-01-25'),
(4, 6, 'mobile_money', 1350.00, '2024-04-18'),
(5, 7, 'card', 800.00, '2024-04-20');

--List all customers and their signup dates

SELECT * FROM customers;

SELECT full_name, signup_date FROM customers;

2. Show all orders with customer names
SELECT o.order_id, o.status, o.order_date, c.full_name
FROM orders o
JOIN customers c
ON o.customer_id = c. customer_id;

3. Find all products that cost more than 500
SELECT * FROM products;
SELECT product_name, price  FROM products
WHERE price >500; 

SELECT c.full_name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT * FROM orders;
SELECT* FROM customers;

---Total revenue generated per product 

SELECT* FROM products;
SELECT* FROM payments;
SELECT* FROM order_items;

SELECT* FROM orders;



