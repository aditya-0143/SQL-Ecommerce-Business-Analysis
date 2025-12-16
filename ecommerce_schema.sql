CREATE DATABASE ecommers;
USE ecommers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);



INSERT INTO customers VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Pune'),
(2, 'Anjali Verma', 'anjali@gmail.com', 'Mumbai'),
(3, 'Amit Patil', 'amit@gmail.com', 'Nashik'),
(4, 'Sneha Kulkarni', 'sneha@gmail.com', 'Pune'),
(5, 'Rohit Deshmukh', 'rohit@gmail.com', 'Nagpur');


INSERT INTO products VALUES
(101, 'Laptop', 'Electronics'),
(102, 'Mobile Phone', 'Electronics'),
(103, 'Headphones', 'Electronics'),
(104, 'T-Shirt', 'Fashion'),
(105, 'Shoes', 'Fashion'),
(106, 'Office Chair', 'Furniture');


INSERT INTO orders VALUES
(1001, 1, '2024-01-15', 55000),
(1002, 2, '2024-01-20', 32000),
(1003, 3, '2024-02-05', 15000),
(1004, 1, '2024-02-18', 4500),
(1005, 4, '2024-03-10', 22000),
(1006, 5, '2024-03-25', 30000);



INSERT INTO order_items VALUES
(1, 1001, 101, 1, 50000),
(2, 1001, 103, 1, 5000),

(3, 1002, 102, 1, 30000),
(4, 1002, 105, 1, 2000),

(5, 1003, 106, 1, 15000),

(6, 1004, 104, 3, 1500),

(7, 1005, 102, 1, 20000),
(8, 1005, 103, 1, 2000),

(9, 1006, 101, 1, 28000),
(10, 1006, 105, 1, 2000);