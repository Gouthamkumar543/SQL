CREATE DATABASE  ecommerce_db;

USE ecommerce_db;

CREATE TABLE Customers(
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
	cutomer_name VARCHAR(20),
    email VARCHAR(20) UNIQUE,
    city VARCHAR(20)
);


CREATE TABLE Categories(
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(20)
);

SHOW TABLES;

CREATE TABLE Products(
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(20),
    price DECIMAL(10,2),
    stock INT,
    category_id int,
    FOREIGN KEY (category_id) 
    REFERENCES Categories(category_id)
);

CREATE TABLE Orders(
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items(
	order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
 );

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);

ALTER TABLE customers
RENAME COLUMN cutomer_name TO customer_name;

INSERT INTO Customers
(customer_name, email, city)
VALUES
('Rahul', 'rahul@gmail.com', 'Hyderabad'),
('Priya', 'priya@gmail.com', 'Bangalore'),
('Arjun', 'arjun@gmail.com', 'Chennai'),
('Sneha', 'sneha@gmail.com', 'Hyderabad'),
('Kiran', 'kiran@gmail.com', 'Mumbai');

INSERT INTO Categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Furniture');

INSERT INTO Products (product_name, price, stock, category_id)
VALUES
('Laptop', 55000, 10, 1),
('Mobile', 25000, 15, 1),
('Headphones', 2000, 30, 1),
('T-Shirt', 800, 50, 2),
('Jeans', 1500, 25, 2),
('SQL Book', 600, 40, 3),
('Python Book', 750, 35, 3),
('Office Chair', 5000, 12, 4);

INSERT INTO Orders (customer_id, order_date, total_amount, status)
VALUES
(1, '2026-11-20', 57000, 'Delivered'),
(2, '2026-11-21', 25000, 'Pending'),
(3, '2026-11-22', 2300, 'Delivered'),
(1, '2026-11-23', 1500, 'Shipped'),
(4, '2026-11-24', 5000, 'Delivered'),
(5, '2026-11-25', 25750, 'Pending');

INSERT INTO Order_Items (order_id, product_id, quantity, price)
VALUES
(1, 1, 1, 55000),
(1, 3, 1, 2000),
(2, 2, 1, 25000),
(3, 4, 1, 800),
(3, 6, 1, 600),
(3, 7, 1, 750),
(4, 5, 1, 1500),
(5, 8, 1, 5000),
(6, 2, 1, 25000),
(6, 7, 1, 750);

INSERT INTO Payments (order_id, payment_date, amount, payment_method)
VALUES
(1, '2026-11-20', 57000, 'UPI'),
(2, '2026-11-21', 25000, 'Card'),
(3, '2026-11-22', 2300, 'Cash'),
(4, '2026-11-23', 1500, 'UPI'),
(5, '2026-11-24', 5000, 'Card'),
(6, '2026-11-25', 25750, 'UPI');

SELECT * FROM categories;
SELECT * FROM customers;
SELECT * FROM ordet_items;
SELECT * FROM orders;
SELECT * FROM payments;
SELECT * FROM products;
