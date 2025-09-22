-- Part1 Database Design
CREATE DATABASE e-commerce ;

CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    password VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    description TEXT
);
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    price DECIMAL(10,2),
    stock INT,
    category_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Pending','Shipped','Delivered') DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
CREATE TABLE OrderItems (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
-- Part2 insert data
INSERT INTO Users (name, email, password) VALUES
('mohammad', 'mohammad@example.com', '1234'),
('anas', 'anas@example.com', '1234'),
('roaa', 'roaa@example.com', '1234'),
('kaled', 'kaled@example.com', '1234'),
(' Zaid', 'zaid@example.com', '1234');
INSERT INTO Categories (name, description) VALUES
('Electronics', 'Phones, Laptops, tablet'),
('Clothing', 'Men and Women Fashion'),
('Books', 'Educational and Entertainment Books');
INSERT INTO Products (name, description, price, stock, category_id) VALUES
('iPhone 14', 'Apple smartphone', 999.99, 10, 1),
('Samsung Galaxy S23', 'Samsung flagship phone', 899.99, 8, 1),
('Dell Laptop', 'Inspiron 15', 750.00, 5, 1),
('T-shirt', 'Cotton white t-shirt', 15.00, 30, 2),
('Jeans', 'Blue denim jeans', 40.00, 20, 2),
('Jacket', 'Leather jacket', 120.00, 10, 2),
('Novel Book', 'Romantic novel', 10.00, 50, 3),
('Science Book', 'Physics fundamentals', 25.00, 20, 3),
('Programming Book', 'Learn SQL', 30.00, 15, 3),
('Sneakers', 'Running shoes', 60.00, 12, 2);
INSERT INTO Orders (user_id, status) VALUES
(1, 'Pending'),
(2, 'Pending'),
(3, 'Shipped');
INSERT INTO OrderItems (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 999.99),
(1, 4, 2, 15.00),
(2, 2, 1, 899.99),
(2, 5, 1, 40.00),
(3, 3, 1, 750.00),
(3, 7, 3, 10.00);
-- Part3 basic queries
-- 1.Show all products with name, price, and stock
SELECT name, price, stock FROM Products;
--  2.Retrieve all orders by a specific user (user_id=1)
SELECT * FROM Orders WHERE user_id = 1;
-- 3. List all products in a specific category 
SELECT name FROM Products WHERE category_id = 1;
-- Part4 Intermediate Queries
-- 1. Show each order with user’s name and total amount spent.
SELECT o.order_id, u.name, SUM(oi.quantity * oi.price) AS total_amount
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
JOIN OrderItems oi ON o.order_id = oi.order_id
GROUP BY o.order_id, u.name;
-- 2.Find the top-selling product
SELECT p.name, SUM(oi.quantity) AS total_sold
FROM OrderItems oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id
ORDER BY total_sold DESC
LIMIT 1;
-- 3. Display number of orders per user

FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.name;
-- 4. Show all order details (order_id, product names, quantities, total price).
SELECT o.order_id, p.name AS product_name, oi.quantity, (oi.quantity * oi.price) AS total_price
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;
-- Part5: Updates and Deletions
-- 1. Update the stock quantity after a product is purchased.
-- example: product_id=1, bought 1 unit
UPDATE Products SET stock = stock - 1 WHERE product_id = 1;
-- 2. Change the status of an order from “Pending” to “Shipped”
UPDATE Orders SET status = 'Shipped' WHERE order_id = 1;
-- 3. Delete a product from the database. (example: product_id=5)
DELETE FROM Products WHERE product_id = 5;

