DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db;
USE ecommerce_db;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    city VARCHAR(80) NOT NULL,
    registration_date DATE NOT NULL
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category VARCHAR(60) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(20) NOT NULL
        CHECK (order_status IN ('PLACED','PROCESSING','SHIPPED','DELIVERED','CANCELLED')),
    total_amount DECIMAL(12,2) NOT NULL CHECK (total_amount >= 0),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATE,
    payment_mode VARCHAR(30),
    payment_status VARCHAR(20) NOT NULL
        CHECK (payment_status IN ('SUCCESS','FAILED','PENDING','REFUNDED')),
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
CREATE TABLE Delivery (
    delivery_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    delivery_date DATE,
    delivery_status VARCHAR(20) NOT NULL
        CHECK (delivery_status IN ('PENDING','SHIPPED','DELIVERED','RETURNED')),
    CONSTRAINT fk_delivery_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id)
        
	
);
INSERT INTO Customers (customer_id, customer_name, email, city, registration_date) VALUES
  (1, 'Customer 1', 'customer1@example.com', 'Chennai', '2025-01-02'),
  (2, 'Customer 2', 'customer2@example.com', 'Bengaluru', '2025-01-03'),
  (3, 'Customer 3', 'customer3@example.com', 'Hyderabad', '2025-01-04'),
  (4, 'Customer 4', 'customer4@example.com', 'Mumbai', '2025-01-05'),
  (5, 'Customer 5', 'customer5@example.com', 'Delhi', '2025-01-06'),
  (6, 'Customer 6', 'customer6@example.com', 'Pune', '2025-01-07'),
  (7, 'Customer 7', 'customer7@example.com', 'Kochi', '2025-01-08'),
  (8, 'Customer 8', 'customer8@example.com', 'Coimbatore', '2025-01-09'),
  (9, 'Customer 9', 'customer9@example.com', 'Chennai', '2025-01-10'),
  (10, 'Customer 10', NULL, 'Bengaluru', '2025-01-11');
  INSERT INTO Customers (customer_id, customer_name, email, city, registration_date) VALUES
  (11, 'Customer 11', 'customer11@example.com', 'Hyderabad', '2025-01-12'),
  (12, 'Customer 12', 'customer12@example.com', 'Mumbai', '2025-01-13'),
  (13, 'Customer 13', 'customer13@example.com', 'Delhi', '2025-01-14'),
  (14, 'Customer 14', 'customer14@example.com', 'Pune', '2025-01-15'),
  (15, 'Customer 15', 'customer15@example.com', 'Kochi', '2025-01-16'),
  (16, 'Customer 16', 'customer16@example.com', 'Coimbatore', '2025-01-17'),
  (17, 'Customer 17', 'customer17@example.com', 'Chennai', '2025-01-18'),
  (18, 'Customer 18', 'customer18@example.com', 'Bengaluru', '2025-01-19'),
  (19, 'Customer 19', 'customer19@example.com', 'Hyderabad', '2025-01-20'),
  (20, 'Customer 20', NULL, 'Mumbai', '2025-01-21');
  INSERT INTO Customers (customer_id, customer_name, email, city, registration_date) VALUES
  (21, 'Customer 21', 'customer21@example.com', 'Delhi', '2025-01-22'),
  (22, 'Customer 22', 'customer22@example.com', 'Pune', '2025-01-23'),
  (23, 'Customer 23', 'customer23@example.com', 'Kochi', '2025-01-24'),
  (24, 'Customer 24', 'customer24@example.com', 'Coimbatore', '2025-01-25'),
  (25, 'Customer 25', 'customer25@example.com', 'Chennai', '2025-01-26'),
  (26, 'Customer 26', 'customer26@example.com', 'Bengaluru', '2025-01-27'),
  (27, 'Customer 27', 'customer27@example.com', 'Hyderabad', '2025-01-28'),
  (28, 'Customer 28', 'customer28@example.com', 'Mumbai', '2025-01-29'),
  (29, 'Customer 29', 'customer29@example.com', 'Delhi', '2025-01-30'),
  (30, 'Customer 30', NULL, 'Pune', '2025-01-31');
INSERT INTO Customers (customer_id, customer_name, email, city, registration_date) VALUES
  (31, 'Customer 31', 'customer31@example.com', 'Kochi', '2025-02-01'),
  (32, 'Customer 32', 'customer32@example.com', 'Coimbatore', '2025-02-02'),
  (33, 'Customer 33', 'customer33@example.com', 'Chennai', '2025-02-03'),
  (34, 'Customer 34', 'customer34@example.com', 'Bengaluru', '2025-02-04'),
  (35, 'Customer 35', 'customer35@example.com', 'Hyderabad', '2025-02-05'),
  (36, 'Customer 36', 'customer36@example.com', 'Mumbai', '2025-02-06'),
  (37, 'Customer 37', 'customer37@example.com', 'Delhi', '2025-02-07'),
  (38, 'Customer 38', 'customer38@example.com', 'Pune', '2025-02-08'),
  (39, 'Customer 39', 'customer39@example.com', 'Kochi', '2025-02-09'),
  (40, 'Customer 40', NULL, 'Coimbatore', '2025-02-10');
  INSERT INTO Customers (customer_id, customer_name, email, city, registration_date) VALUES
  (41, 'Customer 41', 'customer41@example.com', 'Chennai', '2025-02-11'),
  (42, 'Customer 42', 'customer42@example.com', 'Bengaluru', '2025-02-12'),
  (43, 'Customer 43', 'customer43@example.com', 'Hyderabad', '2025-02-13'),
  (44, 'Customer 44', 'customer44@example.com', 'Mumbai', '2025-02-14'),
  (45, 'Customer 45', 'customer45@example.com', 'Delhi', '2025-02-15'),
  (46, 'Customer 46', 'customer46@example.com', 'Pune', '2025-02-16'),
  (47, 'Customer 47', 'customer47@example.com', 'Kochi', '2025-02-17'),
  (48, 'Customer 48', 'customer48@example.com', 'Coimbatore', '2025-02-18'),
  (49, 'Customer 49', 'customer49@example.com', 'Chennai', '2025-02-19'),
  (50, 'Customer 50', NULL, 'Bengaluru', '2025-02-20');
  
  2. PRODUCTS: 30 visible records

INSERT INTO Products (product_id, product_name, category, price, stock_quantity) VALUES
  (1, 'Product 1', 'Electronics', 125.00, 105),
  (2, 'Product 2', 'Fashion', 150.00, 110),
  (3, 'Product 3', 'Home', 175.00, 115),
  (4, 'Product 4', 'Books', 200.00, 120),
  (5, 'Product 5', 'Beauty', 225.00, 125),
  (6, 'Product 6', 'Sports', 250.00, 130),
  (7, 'Product 7', 'Electronics', 275.00, 135),
  (8, 'Product 8', 'Fashion', 300.00, 140),
  (9, 'Product 9', 'Home', 325.00, 145),
  (10, 'Product 10', 'Books', 350.00, 150);


INSERT INTO Products (product_id, product_name, category, price, stock_quantity) VALUES
  (11, 'Product 11', 'Beauty', 375.00, 155),
  (12, 'Product 12', 'Sports', 400.00, 160),
  (13, 'Product 13', 'Electronics', 425.00, 165),
  (14, 'Product 14', 'Fashion', 450.00, 170),
  (15, 'Product 15', 'Home', 475.00, 175),
  (16, 'Product 16', 'Books', 500.00, 180),
  (17, 'Product 17', 'Beauty', 525.00, 185),
  (18, 'Product 18', 'Sports', 550.00, 190),
  (19, 'Product 19', 'Electronics', 575.00, 195),
  (20, 'Product 20', 'Fashion', 600.00, 200);


INSERT INTO Products (product_id, product_name, category, price, stock_quantity) VALUES
  (21, 'Product 21', 'Home', 625.00, 205),
  (22, 'Product 22', 'Books', 650.00, 210),
  (23, 'Product 23', 'Beauty', 675.00, 215),
  (24, 'Product 24', 'Sports', 700.00, 220),
  (25, 'Product 25', 'Electronics', 725.00, 225),
  (26, 'Product 26', 'Fashion', 750.00, 230),
  (27, 'Product 27', 'Home', 775.00, 235),
  (28, 'Product 28', 'Books', 800.00, 240),
  (29, 'Product 29', 'Beauty', 825.00, 245),
  (30, 'Product 30', 'Sports', 850.00, 250);

-- 3. ORDERS: 100 visible records; 4 orders per customer IDs 1-25

INSERT INTO Orders (order_id, customer_id, order_date, order_status, total_amount) VALUES
  (1, 1, '2026-01-01', 'PROCESSING', 275.00),
  (2, 2, '2026-01-02', 'SHIPPED', 325.00),
  (3, 3, '2026-01-03', 'DELIVERED', 375.00),
  (4, 4, '2026-01-04', 'CANCELLED', 425.00),
  (5, 5, '2026-01-05', 'PLACED', 475.00),
  (6, 6, '2026-01-06', 'PROCESSING', 525.00),
  (7, 7, '2026-01-07', 'SHIPPED', 575.00),
  (8, 8, '2026-01-08', 'DELIVERED', 625.00),
  (9, 9, '2026-01-09', 'CANCELLED', 675.00),
  (10, 10, '2026-01-10', 'PLACED', 725.00),
  (11, 11, '2026-01-11', 'PROCESSING', 775.00),
  (12, 12, '2026-01-12', 'SHIPPED', 825.00),
  (13, 13, '2026-01-13', 'DELIVERED', 875.00),
  (14, 14, '2026-01-14', 'CANCELLED', 925.00),
  (15, 15, '2026-01-15', 'PLACED', 975.00),
  (16, 16, '2026-01-16', 'PROCESSING', 1025.00),
  (17, 17, '2026-01-17', 'SHIPPED', 1075.00),
  (18, 18, '2026-01-18', 'DELIVERED', 1125.00),
  (19, 19, '2026-01-19', 'CANCELLED', 1175.00),
  (20, 20, '2026-01-20', 'PLACED', 1225.00);


INSERT INTO Orders (order_id, customer_id, order_date, order_status, total_amount) VALUES
  (21, 21, '2026-01-21', 'PROCESSING', 1275.00),
  (22, 22, '2026-01-22', 'SHIPPED', 1325.00),
  (23, 23, '2026-01-23', 'DELIVERED', 1375.00),
  (24, 24, '2026-01-24', 'CANCELLED', 1425.00),
  (25, 25, '2026-01-25', 'PLACED', 1475.00),
  (26, 1, '2026-01-26', 'PROCESSING', 1525.00),
  (27, 2, '2026-01-27', 'SHIPPED', 1575.00),
  (28, 3, '2026-01-28', 'DELIVERED', 1625.00),
  (29, 4, '2026-01-29', 'CANCELLED', 1675.00),
  (30, 5, '2026-01-30', 'PLACED', 975.00),
  (31, 6, '2026-01-31', 'PROCESSING', 275.00),
  (32, 7, '2026-02-01', 'SHIPPED', 325.00),
  (33, 8, '2026-02-02', 'DELIVERED', 375.00),
  (34, 9, '2026-02-03', 'CANCELLED', 425.00),
  (35, 10, '2026-02-04', 'PLACED', 475.00),
  (36, 11, '2026-02-05', 'PROCESSING', 525.00),
  (37, 12, '2026-02-06', 'SHIPPED', 575.00),
  (38, 13, '2026-02-07', 'DELIVERED', 625.00),
  (39, 14, '2026-02-08', 'CANCELLED', 675.00),
  (40, 15, '2026-02-09', 'PLACED', 725.00);


INSERT INTO Orders (order_id, customer_id, order_date, order_status, total_amount) VALUES
  (41, 16, '2026-02-10', 'PROCESSING', 775.00),
  (42, 17, '2026-02-11', 'SHIPPED', 825.00),
  (43, 18, '2026-02-12', 'DELIVERED', 875.00),
  (44, 19, '2026-02-13', 'CANCELLED', 925.00),
  (45, 20, '2026-02-14', 'PLACED', 975.00),
  (46, 21, '2026-02-15', 'PROCESSING', 1025.00),
  (47, 22, '2026-02-16', 'SHIPPED', 1075.00),
  (48, 23, '2026-02-17', 'DELIVERED', 1125.00),
  (49, 24, '2026-02-18', 'CANCELLED', 1175.00),
  (50, 25, '2026-02-19', 'PLACED', 1225.00),
  (51, 1, '2026-02-20', 'PROCESSING', 1275.00),
  (52, 2, '2026-02-21', 'SHIPPED', 1325.00),
  (53, 3, '2026-02-22', 'DELIVERED', 1375.00),
  (54, 4, '2026-02-23', 'CANCELLED', 1425.00),
  (55, 5, '2026-02-24', 'PLACED', 1475.00),
  (56, 6, '2026-02-25', 'PROCESSING', 1525.00),
  (57, 7, '2026-02-26', 'SHIPPED', 1575.00),
  (58, 8, '2026-02-27', 'DELIVERED', 1625.00),
  (59, 9, '2026-02-28', 'CANCELLED', 1675.00),
  (60, 10, '2026-03-01', 'PLACED', 975.00);


INSERT INTO Orders (order_id, customer_id, order_date, order_status, total_amount) VALUES
  (61, 11, '2026-03-02', 'PROCESSING', 275.00),
  (62, 12, '2026-03-03', 'SHIPPED', 325.00),
  (63, 13, '2026-03-04', 'DELIVERED', 375.00),
  (64, 14, '2026-03-05', 'CANCELLED', 425.00),
  (65, 15, '2026-03-06', 'PLACED', 475.00),
  (66, 16, '2026-03-07', 'PROCESSING', 525.00),
  (67, 17, '2026-03-08', 'SHIPPED', 575.00),
  (68, 18, '2026-03-09', 'DELIVERED', 625.00),
  (69, 19, '2026-03-10', 'CANCELLED', 675.00),
  (70, 20, '2026-03-11', 'PLACED', 725.00),
  (71, 21, '2026-03-12', 'PROCESSING', 775.00),
  (72, 22, '2026-03-13', 'SHIPPED', 825.00),
  (73, 23, '2026-03-14', 'DELIVERED', 875.00),
  (74, 24, '2026-03-15', 'CANCELLED', 925.00),
  (75, 25, '2026-03-16', 'PLACED', 975.00),
  (76, 1, '2026-03-17', 'PROCESSING', 1025.00),
  (77, 2, '2026-03-18', 'SHIPPED', 1075.00),
  (78, 3, '2026-03-19', 'DELIVERED', 1125.00),
  (79, 4, '2026-03-20', 'CANCELLED', 1175.00),
  (80, 5, '2026-03-21', 'PLACED', 1225.00);


INSERT INTO Orders (order_id, customer_id, order_date, order_status, total_amount) VALUES
  (81, 6, '2026-03-22', 'PROCESSING', 1275.00),
  (82, 7, '2026-03-23', 'SHIPPED', 1325.00),
  (83, 8, '2026-03-24', 'DELIVERED', 1375.00),
  (84, 9, '2026-03-25', 'CANCELLED', 1425.00),
  (85, 10, '2026-03-26', 'PLACED', 1475.00),
  (86, 11, '2026-03-27', 'PROCESSING', 1525.00),
  (87, 12, '2026-03-28', 'SHIPPED', 1575.00),
  (88, 13, '2026-03-29', 'DELIVERED', 1625.00),
  (89, 14, '2026-03-30', 'CANCELLED', 1675.00),
  (90, 15, '2026-03-31', 'PLACED', 975.00),
  (91, 16, '2026-04-01', 'PROCESSING', 275.00),
  (92, 17, '2026-04-02', 'SHIPPED', 325.00),
  (93, 18, '2026-04-03', 'DELIVERED', 375.00),
  (94, 19, '2026-04-04', 'CANCELLED', 425.00),
  (95, 20, '2026-04-05', 'PLACED', 475.00),
  (96, 21, '2026-04-06', 'PROCESSING', 525.00),
  (97, 22, '2026-04-07', 'SHIPPED', 575.00),
  (98, 23, '2026-04-08', 'DELIVERED', 625.00),
  (99, 24, '2026-04-09', 'CANCELLED', 675.00),
  (100, 25, '2026-04-10', 'PLACED', 725.00);

-- 4. ORDER_ITEMS: 200 visible records; two products per order

INSERT INTO Order_Items (item_id, order_id, product_id, quantity, unit_price) VALUES
  (1, 1, 1, 1, 125.00),
  (2, 1, 2, 1, 150.00),
  (3, 2, 2, 1, 150.00),
  (4, 2, 3, 1, 175.00),
  (5, 3, 3, 1, 175.00),
  (6, 3, 4, 1, 200.00),
  (7, 4, 4, 1, 200.00),
  (8, 4, 5, 1, 225.00),
  (9, 5, 5, 1, 225.00),
  (10, 5, 6, 1, 250.00),
  (11, 6, 6, 1, 250.00),
  (12, 6, 7, 1, 275.00),
  (13, 7, 7, 1, 275.00),
  (14, 7, 8, 1, 300.00),
  (15, 8, 8, 1, 300.00),
  (16, 8, 9, 1, 325.00),
  (17, 9, 9, 1, 325.00),
  (18, 9, 10, 1, 350.00),
  (19, 10, 10, 1, 350.00),
  (20, 10, 11, 1, 375.00),
  (21, 11, 11, 1, 375.00),
  (22, 11, 12, 1, 400.00),
  (23, 12, 12, 1, 400.00),
  (24, 12, 13, 1, 425.00),
  (25, 13, 13, 1, 425.00),
  (26, 13, 14, 1, 450.00),
  (27, 14, 14, 1, 450.00),
  (28, 14, 15, 1, 475.00),
  (29, 15, 15, 1, 475.00),
  (30, 15, 16, 1, 500.00),
  (31, 16, 16, 1, 500.00),
  (32, 16, 17, 1, 525.00),
  (33, 17, 17, 1, 525.00),
  (34, 17, 18, 1, 550.00),
  (35, 18, 18, 1, 550.00),
  (36, 18, 19, 1, 575.00),
  (37, 19, 19, 1, 575.00),
  (38, 19, 20, 1, 600.00),
  (39, 20, 20, 1, 600.00),
  (40, 20, 21, 1, 625.00);


INSERT INTO Order_Items (item_id, order_id, product_id, quantity, unit_price) VALUES
  (41, 21, 21, 1, 625.00),
  (42, 21, 22, 1, 650.00),
  (43, 22, 22, 1, 650.00),
  (44, 22, 23, 1, 675.00),
  (45, 23, 23, 1, 675.00),
  (46, 23, 24, 1, 700.00),
  (47, 24, 24, 1, 700.00),
  (48, 24, 25, 1, 725.00),
  (49, 25, 25, 1, 725.00),
  (50, 25, 26, 1, 750.00),
  (51, 26, 26, 1, 750.00),
  (52, 26, 27, 1, 775.00),
  (53, 27, 27, 1, 775.00),
  (54, 27, 28, 1, 800.00),
  (55, 28, 28, 1, 800.00),
  (56, 28, 29, 1, 825.00),
  (57, 29, 29, 1, 825.00),
  (58, 29, 30, 1, 850.00),
  (59, 30, 30, 1, 850.00),
  (60, 30, 1, 1, 125.00),
  (61, 31, 1, 1, 125.00),
  (62, 31, 2, 1, 150.00),
  (63, 32, 2, 1, 150.00),
  (64, 32, 3, 1, 175.00),
  (65, 33, 3, 1, 175.00),
  (66, 33, 4, 1, 200.00),
  (67, 34, 4, 1, 200.00),
  (68, 34, 5, 1, 225.00),
  (69, 35, 5, 1, 225.00),
  (70, 35, 6, 1, 250.00),
  (71, 36, 6, 1, 250.00),
  (72, 36, 7, 1, 275.00),
  (73, 37, 7, 1, 275.00),
  (74, 37, 8, 1, 300.00),
  (75, 38, 8, 1, 300.00),
  (76, 38, 9, 1, 325.00),
  (77, 39, 9, 1, 325.00),
  (78, 39, 10, 1, 350.00),
  (79, 40, 10, 1, 350.00),
  (80, 40, 11, 1, 375.00);


INSERT INTO Order_Items (item_id, order_id, product_id, quantity, unit_price) VALUES
  (81, 41, 11, 1, 375.00),
  (82, 41, 12, 1, 400.00),
  (83, 42, 12, 1, 400.00),
  (84, 42, 13, 1, 425.00),
  (85, 43, 13, 1, 425.00),
  (86, 43, 14, 1, 450.00),
  (87, 44, 14, 1, 450.00),
  (88, 44, 15, 1, 475.00),
  (89, 45, 15, 1, 475.00),
  (90, 45, 16, 1, 500.00),
  (91, 46, 16, 1, 500.00),
  (92, 46, 17, 1, 525.00),
  (93, 47, 17, 1, 525.00),
  (94, 47, 18, 1, 550.00),
  (95, 48, 18, 1, 550.00),
  (96, 48, 19, 1, 575.00),
  (97, 49, 19, 1, 575.00),
  (98, 49, 20, 1, 600.00),
  (99, 50, 20, 1, 600.00),
  (100, 50, 21, 1, 625.00),
  (101, 51, 21, 1, 625.00),
  (102, 51, 22, 1, 650.00),
  (103, 52, 22, 1, 650.00),
  (104, 52, 23, 1, 675.00),
  (105, 53, 23, 1, 675.00),
  (106, 53, 24, 1, 700.00),
  (107, 54, 24, 1, 700.00),
  (108, 54, 25, 1, 725.00),
  (109, 55, 25, 1, 725.00),
  (110, 55, 26, 1, 750.00),
  (111, 56, 26, 1, 750.00),
  (112, 56, 27, 1, 775.00),
  (113, 57, 27, 1, 775.00),
  (114, 57, 28, 1, 800.00),
  (115, 58, 28, 1, 800.00),
  (116, 58, 29, 1, 825.00),
  (117, 59, 29, 1, 825.00),
  (118, 59, 30, 1, 850.00),
  (119, 60, 30, 1, 850.00),
  (120, 60, 1, 1, 125.00);


INSERT INTO Order_Items (item_id, order_id, product_id, quantity, unit_price) VALUES
  (121, 61, 1, 1, 125.00),
  (122, 61, 2, 1, 150.00),
  (123, 62, 2, 1, 150.00),
  (124, 62, 3, 1, 175.00),
  (125, 63, 3, 1, 175.00),
  (126, 63, 4, 1, 200.00),
  (127, 64, 4, 1, 200.00),
  (128, 64, 5, 1, 225.00),
  (129, 65, 5, 1, 225.00),
  (130, 65, 6, 1, 250.00),
  (131, 66, 6, 1, 250.00),
  (132, 66, 7, 1, 275.00),
  (133, 67, 7, 1, 275.00),
  (134, 67, 8, 1, 300.00),
  (135, 68, 8, 1, 300.00),
  (136, 68, 9, 1, 325.00),
  (137, 69, 9, 1, 325.00),
  (138, 69, 10, 1, 350.00),
  (139, 70, 10, 1, 350.00),
  (140, 70, 11, 1, 375.00),
  (141, 71, 11, 1, 375.00),
  (142, 71, 12, 1, 400.00),
  (143, 72, 12, 1, 400.00),
  (144, 72, 13, 1, 425.00),
  (145, 73, 13, 1, 425.00),
  (146, 73, 14, 1, 450.00),
  (147, 74, 14, 1, 450.00),
  (148, 74, 15, 1, 475.00),
  (149, 75, 15, 1, 475.00),
  (150, 75, 16, 1, 500.00),
  (151, 76, 16, 1, 500.00),
  (152, 76, 17, 1, 525.00),
  (153, 77, 17, 1, 525.00),
  (154, 77, 18, 1, 550.00),
  (155, 78, 18, 1, 550.00),
  (156, 78, 19, 1, 575.00),
  (157, 79, 19, 1, 575.00),
  (158, 79, 20, 1, 600.00),
  (159, 80, 20, 1, 600.00),
  (160, 80, 21, 1, 625.00);


INSERT INTO Order_Items (item_id, order_id, product_id, quantity, unit_price) VALUES
  (161, 81, 21, 1, 625.00),
  (162, 81, 22, 1, 650.00),
  (163, 82, 22, 1, 650.00),
  (164, 82, 23, 1, 675.00),
  (165, 83, 23, 1, 675.00),
  (166, 83, 24, 1, 700.00),
  (167, 84, 24, 1, 700.00),
  (168, 84, 25, 1, 725.00),
  (169, 85, 25, 1, 725.00),
  (170, 85, 26, 1, 750.00),
  (171, 86, 26, 1, 750.00),
  (172, 86, 27, 1, 775.00),
  (173, 87, 27, 1, 775.00),
  (174, 87, 28, 1, 800.00),
  (175, 88, 28, 1, 800.00),
  (176, 88, 29, 1, 825.00),
  (177, 89, 29, 1, 825.00),
  (178, 89, 30, 1, 850.00),
  (179, 90, 30, 1, 850.00),
  (180, 90, 1, 1, 125.00),
  (181, 91, 1, 1, 125.00),
  (182, 91, 2, 1, 150.00),
  (183, 92, 2, 1, 150.00),
  (184, 92, 3, 1, 175.00),
  (185, 93, 3, 1, 175.00),
  (186, 93, 4, 1, 200.00),
  (187, 94, 4, 1, 200.00),
  (188, 94, 5, 1, 225.00),
  (189, 95, 5, 1, 225.00),
  (190, 95, 6, 1, 250.00),
  (191, 96, 6, 1, 250.00),
  (192, 96, 7, 1, 275.00),
  (193, 97, 7, 1, 275.00),
  (194, 97, 8, 1, 300.00),
  (195, 98, 8, 1, 300.00),
  (196, 98, 9, 1, 325.00),
  (197, 99, 9, 1, 325.00),
  (198, 99, 10, 1, 350.00),
  (199, 100, 10, 1, 350.00),
  (200, 100, 11, 1, 375.00);

-- 5. PAYMENTS: 100 visible records

INSERT INTO Payments (payment_id, order_id, payment_date, payment_mode, payment_status) VALUES
  (1, 1, '2026-01-02', 'UPI', 'SUCCESS'),
  (2, 2, '2026-01-03', 'CARD', 'SUCCESS'),
  (3, 3, '2026-01-04', 'NET_BANKING', 'SUCCESS'),
  (4, 4, '2026-01-05', 'COD', 'SUCCESS'),
  (5, 5, '2026-01-06', 'UPI', 'SUCCESS'),
  (6, 6, '2026-01-07', 'CARD', 'SUCCESS'),
  (7, 7, '2026-01-08', 'NET_BANKING', 'SUCCESS'),
  (8, 8, '2026-01-09', 'COD', 'SUCCESS'),
  (9, 9, '2026-01-10', 'UPI', 'SUCCESS'),
  (10, 10, '2026-01-11', 'CARD', 'FAILED'),
  (11, 11, '2026-01-12', 'NET_BANKING', 'SUCCESS'),
  (12, 12, '2026-01-13', 'COD', 'SUCCESS'),
  (13, 13, '2026-01-14', 'UPI', 'SUCCESS'),
  (14, 14, '2026-01-15', 'CARD', 'SUCCESS'),
  (15, 15, '2026-01-16', 'NET_BANKING', 'PENDING'),
  (16, 16, '2026-01-17', 'COD', 'SUCCESS'),
  (17, 17, '2026-01-18', 'UPI', 'SUCCESS'),
  (18, 18, '2026-01-19', 'CARD', 'SUCCESS'),
  (19, 19, '2026-01-20', 'NET_BANKING', 'SUCCESS'),
  (20, 20, '2026-01-21', 'COD', 'FAILED');


INSERT INTO Payments (payment_id, order_id, payment_date, payment_mode, payment_status) VALUES
  (21, 21, '2026-01-22', 'UPI', 'SUCCESS'),
  (22, 22, '2026-01-23', 'CARD', 'SUCCESS'),
  (23, 23, '2026-01-24', 'NET_BANKING', 'SUCCESS'),
  (24, 24, '2026-01-25', 'COD', 'SUCCESS'),
  (25, 25, '2026-01-26', 'UPI', 'SUCCESS'),
  (26, 26, '2026-01-27', 'CARD', 'SUCCESS'),
  (27, 27, '2026-01-28', 'NET_BANKING', 'SUCCESS'),
  (28, 28, '2026-01-29', 'COD', 'SUCCESS'),
  (29, 29, '2026-01-30', 'UPI', 'SUCCESS'),
  (30, 30, '2026-01-31', 'CARD', 'FAILED'),
  (31, 31, '2026-02-01', 'NET_BANKING', 'SUCCESS'),
  (32, 32, '2026-02-02', 'COD', 'SUCCESS'),
  (33, 33, '2026-02-03', 'UPI', 'SUCCESS'),
  (34, 34, '2026-02-04', 'CARD', 'SUCCESS'),
  (35, 35, '2026-02-05', 'NET_BANKING', 'SUCCESS'),
  (36, 36, '2026-02-06', 'COD', 'SUCCESS'),
  (37, 37, '2026-02-07', 'UPI', 'SUCCESS'),
  (38, 38, '2026-02-08', 'CARD', 'SUCCESS'),
  (39, 39, '2026-02-09', 'NET_BANKING', 'SUCCESS'),
  (40, 40, '2026-02-10', 'COD', 'FAILED');


INSERT INTO Payments (payment_id, order_id, payment_date, payment_mode, payment_status) VALUES
  (41, 41, '2026-02-11', 'UPI', 'SUCCESS'),
  (42, 42, '2026-02-12', 'CARD', 'SUCCESS'),
  (43, 43, '2026-02-13', 'NET_BANKING', 'SUCCESS'),
  (44, 44, '2026-02-14', 'COD', 'SUCCESS'),
  (45, 45, '2026-02-15', 'UPI', 'PENDING'),
  (46, 46, '2026-02-16', 'CARD', 'SUCCESS'),
  (47, 47, '2026-02-17', 'NET_BANKING', 'SUCCESS'),
  (48, 48, '2026-02-18', 'COD', 'SUCCESS'),
  (49, 49, '2026-02-19', 'UPI', 'SUCCESS'),
  (50, 50, '2026-02-20', 'CARD', 'FAILED'),
  (51, 51, '2026-02-21', 'NET_BANKING', 'SUCCESS'),
  (52, 52, '2026-02-22', 'COD', 'SUCCESS'),
  (53, 53, '2026-02-23', 'UPI', 'SUCCESS'),
  (54, 54, '2026-02-24', 'CARD', 'SUCCESS'),
  (55, 55, '2026-02-25', 'NET_BANKING', 'SUCCESS'),
  (56, 56, '2026-02-26', 'COD', 'SUCCESS'),
  (57, 57, '2026-02-27', 'UPI', 'SUCCESS'),
  (58, 58, '2026-02-28', 'CARD', 'SUCCESS'),
  (59, 59, '2026-03-01', 'NET_BANKING', 'SUCCESS'),
  (60, 60, '2026-03-02', 'COD', 'FAILED');


INSERT INTO Payments (payment_id, order_id, payment_date, payment_mode, payment_status) VALUES
  (61, 61, '2026-03-03', 'UPI', 'SUCCESS'),
  (62, 62, '2026-03-04', 'CARD', 'SUCCESS'),
  (63, 63, '2026-03-05', 'NET_BANKING', 'SUCCESS'),
  (64, 64, '2026-03-06', 'COD', 'SUCCESS'),
  (65, 65, '2026-03-07', 'UPI', 'SUCCESS'),
  (66, 66, '2026-03-08', 'CARD', 'SUCCESS'),
  (67, 67, '2026-03-09', 'NET_BANKING', 'SUCCESS'),
  (68, 68, '2026-03-10', 'COD', 'SUCCESS'),
  (69, 69, '2026-03-11', 'UPI', 'SUCCESS'),
  (70, 70, '2026-03-12', 'CARD', 'FAILED'),
  (71, 71, '2026-03-13', 'NET_BANKING', 'SUCCESS'),
  (72, 72, '2026-03-14', 'COD', 'SUCCESS'),
  (73, 73, '2026-03-15', 'UPI', 'SUCCESS'),
  (74, 74, '2026-03-16', 'CARD', 'SUCCESS'),
  (75, 75, '2026-03-17', 'NET_BANKING', 'PENDING'),
  (76, 76, '2026-03-18', 'COD', 'SUCCESS'),
  (77, 77, '2026-03-19', 'UPI', 'SUCCESS'),
  (78, 78, '2026-03-20', 'CARD', 'SUCCESS'),
  (79, 79, '2026-03-21', 'NET_BANKING', 'SUCCESS'),
  (80, 80, '2026-03-22', 'COD', 'FAILED');


INSERT INTO Payments (payment_id, order_id, payment_date, payment_mode, payment_status) VALUES
  (81, 81, '2026-03-23', 'UPI', 'SUCCESS'),
  (82, 82, '2026-03-24', 'CARD', 'SUCCESS'),
  (83, 83, '2026-03-25', 'NET_BANKING', 'SUCCESS'),
  (84, 84, '2026-03-26', 'COD', 'SUCCESS'),
  (85, 85, '2026-03-27', 'UPI', 'SUCCESS'),
  (86, 86, '2026-03-28', 'CARD', 'SUCCESS'),
  (87, 87, '2026-03-29', 'NET_BANKING', 'SUCCESS'),
  (88, 88, '2026-03-30', 'COD', 'SUCCESS'),
  (89, 89, '2026-03-31', 'UPI', 'SUCCESS'),
  (90, 90, '2026-04-01', 'CARD', 'FAILED'),
  (91, 91, '2026-04-02', 'NET_BANKING', 'SUCCESS'),
  (92, 92, '2026-04-03', 'COD', 'SUCCESS'),
  (93, 93, '2026-04-04', 'UPI', 'SUCCESS'),
  (94, 94, '2026-04-05', 'CARD', 'SUCCESS'),
  (95, 95, '2026-04-06', 'NET_BANKING', 'SUCCESS'),
  (96, 96, '2026-04-07', 'COD', 'SUCCESS'),
  (97, 97, '2026-04-08', 'UPI', 'SUCCESS'),
  (98, 98, '2026-04-09', 'CARD', 'SUCCESS'),
  (99, 99, '2026-04-10', 'NET_BANKING', 'SUCCESS'),
  (100, 100, '2026-04-11', 'COD', 'FAILED');

-- 6. DELIVERY: 100 visible records; every 7th delivery date is NULL

INSERT INTO Delivery (delivery_id, order_id, delivery_date, delivery_status) VALUES
  (1, 1, '2026-01-04', 'SHIPPED'),
  (2, 2, '2026-01-05', 'PENDING'),
  (3, 3, '2026-01-06', 'PENDING'),
  (4, 4, '2026-01-07', 'PENDING'),
  (5, 5, '2026-01-08', 'DELIVERED'),
  (6, 6, '2026-01-09', 'SHIPPED'),
  (7, 7, NULL, 'PENDING'),
  (8, 8, '2026-01-11', 'PENDING'),
  (9, 9, '2026-01-12', 'PENDING'),
  (10, 10, '2026-01-13', 'DELIVERED'),
  (11, 11, '2026-01-14', 'SHIPPED'),
  (12, 12, '2026-01-15', 'PENDING'),
  (13, 13, '2026-01-16', 'PENDING'),
  (14, 14, NULL, 'PENDING'),
  (15, 15, '2026-01-18', 'DELIVERED'),
  (16, 16, '2026-01-19', 'SHIPPED'),
  (17, 17, '2026-01-20', 'PENDING'),
  (18, 18, '2026-01-21', 'PENDING'),
  (19, 19, '2026-01-22', 'PENDING'),
  (20, 20, '2026-01-23', 'DELIVERED');


INSERT INTO Delivery (delivery_id, order_id, delivery_date, delivery_status) VALUES
  (21, 21, NULL, 'PENDING'),
  (22, 22, '2026-01-25', 'PENDING'),
  (23, 23, '2026-01-26', 'PENDING'),
  (24, 24, '2026-01-27', 'PENDING'),
  (25, 25, '2026-01-28', 'DELIVERED'),
  (26, 26, '2026-01-29', 'SHIPPED'),
  (27, 27, '2026-01-30', 'PENDING'),
  (28, 28, NULL, 'PENDING'),
  (29, 29, '2026-02-01', 'PENDING'),
  (30, 30, '2026-02-02', 'DELIVERED'),
  (31, 31, '2026-02-03', 'SHIPPED'),
  (32, 32, '2026-02-04', 'PENDING'),
  (33, 33, '2026-02-05', 'PENDING'),
  (34, 34, '2026-02-06', 'PENDING'),
  (35, 35, NULL, 'PENDING'),
  (36, 36, '2026-02-08', 'SHIPPED'),
  (37, 37, '2026-02-09', 'PENDING'),
  (38, 38, '2026-02-10', 'PENDING'),
  (39, 39, '2026-02-11', 'PENDING'),
  (40, 40, '2026-02-12', 'DELIVERED');


INSERT INTO Delivery (delivery_id, order_id, delivery_date, delivery_status) VALUES
  (41, 41, '2026-02-13', 'SHIPPED'),
  (42, 42, NULL, 'PENDING'),
  (43, 43, '2026-02-15', 'PENDING'),
  (44, 44, '2026-02-16', 'PENDING'),
  (45, 45, '2026-02-17', 'DELIVERED'),
  (46, 46, '2026-02-18', 'SHIPPED'),
  (47, 47, '2026-02-19', 'PENDING'),
  (48, 48, '2026-02-20', 'PENDING'),
  (49, 49, NULL, 'PENDING'),
  (50, 50, '2026-02-22', 'DELIVERED'),
  (51, 51, '2026-02-23', 'SHIPPED'),
  (52, 52, '2026-02-24', 'PENDING'),
  (53, 53, '2026-02-25', 'PENDING'),
  (54, 54, '2026-02-26', 'PENDING'),
  (55, 55, '2026-02-27', 'DELIVERED'),
  (56, 56, NULL, 'PENDING'),
  (57, 57, '2026-03-01', 'PENDING'),
  (58, 58, '2026-03-02', 'PENDING'),
  (59, 59, '2026-03-03', 'PENDING'),
  (60, 60, '2026-03-04', 'DELIVERED');


INSERT INTO Delivery (delivery_id, order_id, delivery_date, delivery_status) VALUES
  (61, 61, '2026-03-05', 'SHIPPED'),
  (62, 62, '2026-03-06', 'PENDING'),
  (63, 63, NULL, 'PENDING'),
  (64, 64, '2026-03-08', 'PENDING'),
  (65, 65, '2026-03-09', 'DELIVERED'),
  (66, 66, '2026-03-10', 'SHIPPED'),
  (67, 67, '2026-03-11', 'PENDING'),
  (68, 68, '2026-03-12', 'PENDING'),
  (69, 69, '2026-03-13', 'PENDING'),
  (70, 70, NULL, 'PENDING'),
  (71, 71, '2026-03-15', 'SHIPPED'),
  (72, 72, '2026-03-16', 'PENDING'),
  (73, 73, '2026-03-17', 'PENDING'),
  (74, 74, '2026-03-18', 'PENDING'),
  (75, 75, '2026-03-19', 'DELIVERED'),
  (76, 76, '2026-03-20', 'SHIPPED'),
  (77, 77, NULL, 'PENDING'),
  (78, 78, '2026-03-22', 'PENDING'),
  (79, 79, '2026-03-23', 'PENDING'),
  (80, 80, '2026-03-24', 'DELIVERED');


INSERT INTO Delivery (delivery_id, order_id, delivery_date, delivery_status) VALUES
  (81, 81, '2026-03-25', 'SHIPPED'),
  (82, 82, '2026-03-26', 'PENDING'),
  (83, 83, '2026-03-27', 'PENDING'),
  (84, 84, NULL, 'PENDING'),
  (85, 85, '2026-03-29', 'DELIVERED'),
  (86, 86, '2026-03-30', 'SHIPPED'),
  (87, 87, '2026-03-31', 'PENDING'),
  (88, 88, '2026-04-01', 'PENDING'),
  (89, 89, '2026-04-02', 'PENDING'),
  (90, 90, '2026-04-03', 'DELIVERED'),
  (91, 91, NULL, 'PENDING'),
  (92, 92, '2026-04-05', 'PENDING'),
  (93, 93, '2026-04-06', 'PENDING'),
  (94, 94, '2026-04-07', 'PENDING'),
  (95, 95, '2026-04-08', 'DELIVERED'),
  (96, 96, '2026-04-09', 'SHIPPED'),
  (97, 97, '2026-04-10', 'PENDING'),
  (98, 98, NULL, 'PENDING'),
  (99, 99, '2026-04-12', 'PENDING'),
  (100, 100, '2026-04-13', 'DELIVERED');

-- 7. VERIFY RECORD COUNTS: expected 50, 30, 100, 200, 100, 100
SELECT 'Customers' AS table_name, COUNT(*) AS total_records FROM Customers
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL SELECT 'Delivery', COUNT(*) FROM Delivery;

-- View all input records after insertion:
SELECT * FROM Customers ORDER BY customer_id;
SELECT * FROM Products ORDER BY product_id;
SELECT * FROM Orders ORDER BY order_id;
SELECT * FROM Order_Items ORDER BY item_id;
SELECT * FROM Payments ORDER BY payment_id;
SELECT * FROM Delivery ORDER BY delivery_id;

CREATE TABLE stg_customers (
    source_customer_id INT,
    customer_name VARCHAR(100),
    email VARCHAR(150),
    city VARCHAR(80),
    registration_date DATE
);

INSERT INTO stg_customers VALUES
(501,'Imported Customer A','duplicate@example.com','Chennai','2026-02-01'),
(502,'Imported Customer B','duplicate@example.com','Pune','2026-02-02'),
(503,'Imported Customer C',NULL,'Delhi','2026-02-03'),
(504,'Imported Customer D','valid@example.com','Kochi','2026-02-04');

orders
CREATE TABLE stg_orders (
    source_order_id INT,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(20),
    total_amount DECIMAL(12,2)
);

INSERT INTO stg_orders VALUES
(9001,1,'2026-02-01','PLACED',500.00),
(9002,9999,'2026-02-02','PLACED',700.00), -- invalid customer ID
(9003,2,'2026-02-03','PLACED',999.00);    -- deliberately incorrect total

CREATE TABLE stg_products (
    source_product_id INT,
    product_name VARCHAR(120),
    stock_quantity INT
);

INSERT INTO stg_products VALUES
(701,'Bad Stock Product',-5),
(702,'Normal Stock Product',20);

CREATE TABLE stg_payment_gaps (
    order_id INT,
    issue_description VARCHAR(100)
);
INSERT INTO stg_payment_gaps VALUES
(9001,'No payment row received from source');

-- TASK 3: DATA CLEANING & VALIDATION

-- 3.1 Identify duplicate customer email addresses in imported source data.
SELECT email, COUNT(*) AS duplicate_count
FROM stg_customers
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;
-- Expected: duplicate@example.com | 2

-- 3.2 Identify orders without valid customer records.
SELECT so.*
FROM stg_orders so
LEFT JOIN Customers c ON so.customer_id=c.customer_id
WHERE c.customer_id IS NULL;
-- Expected: source_order_id 9002, customer_id 9999.

-- 3.3 Find orders with missing payment details.
SELECT o.order_id
FROM Orders o
LEFT JOIN Payments p ON o.order_id=p.order_id
WHERE p.payment_id IS NULL;
-- Expected for clean generated dataset: no rows.
-- Staging issue example:
SELECT * FROM stg_payment_gaps;

-- 3.4 Identify products with negative stock quantities.
SELECT * FROM stg_products WHERE stock_quantity < 0;
-- Expected: product 701, stock -5.

-- 3.5 Find orders with incorrect total amounts (main database).
SELECT o.order_id, o.total_amount AS stored_total,
       COALESCE(SUM(oi.quantity*oi.unit_price),0) AS calculated_total
FROM Orders o
LEFT JOIN Order_Items oi ON o.order_id=oi.order_id
GROUP BY o.order_id,o.total_amount
HAVING o.total_amount <> COALESCE(SUM(oi.quantity*oi.unit_price),0);
-- Expected for generated main data: no rows.

-- Matching staged order lines let us validate imported totals independently.
CREATE TABLE stg_order_items (
    source_item_id INT,
    source_order_id INT,
    product_description VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2)
);
INSERT INTO stg_order_items VALUES
(1,9001,'Sample item A',1,200.00),
(2,9001,'Sample item B',1,300.00),
(3,9002,'Sample item C',2,350.00),
(4,9003,'Sample item D',2,400.00);

SELECT so.source_order_id, so.total_amount AS stored_total,
       COALESCE(SUM(soi.quantity*soi.unit_price),0) AS calculated_total
FROM stg_orders so
LEFT JOIN stg_order_items soi ON so.source_order_id=soi.source_order_id
GROUP BY so.source_order_id,so.total_amount
HAVING so.total_amount <> COALESCE(SUM(soi.quantity*soi.unit_price),0);
-- Expected: order 9003, stored_total 999.00, calculated_total 800.00.

-- 3.6 Identify customers with missing email addresses.
SELECT customer_id, customer_name, city
FROM Customers
WHERE email IS NULL OR TRIM(email)='';
-- Expected: customer IDs 10,20,30,40,50.

SELECT c.customer_id,c.customer_name,
       COALESCE(SUM(o.total_amount),0) AS total_purchase_amount
FROM Customers c
LEFT JOIN Orders o ON c.customer_id=o.customer_id
GROUP BY c.customer_id,c.customer_name
ORDER BY c.customer_id;

WITH customer_totals AS (
    SELECT c.customer_id,c.customer_name,
           COALESCE(SUM(o.total_amount),0) AS purchase_total
    FROM Customers c
    LEFT JOIN Orders o ON c.customer_id=o.customer_id
    GROUP BY c.customer_id,c.customer_name
)
SELECT customer_id,customer_name,purchase_total,
       CASE
         WHEN purchase_total >= 10000 THEN 'HIGH VALUE'
         WHEN purchase_total >= 5000 THEN 'MEDIUM VALUE'
         WHEN purchase_total > 0 THEN 'LOW VALUE'
         ELSE 'NO PURCHASE'
       END AS customer_category
FROM customer_totals
ORDER BY customer_id;
SELECT DATE_FORMAT(order_date,'%Y-%m') AS sales_month,
       SUM(total_amount) AS monthly_sales
FROM Orders
WHERE order_status <> 'CANCELLED'
GROUP BY DATE_FORMAT(order_date,'%Y-%m')
ORDER BY sales_month;
SELECT p.product_id,p.product_name,SUM(oi.quantity) AS units_sold
FROM Products p
JOIN Order_Items oi ON p.product_id=oi.product_id
JOIN Orders o ON oi.order_id=o.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY p.product_id,p.product_name
ORDER BY units_sold DESC,p.product_id
LIMIT 5;
SELECT p.product_id,p.product_name,
       SUM(oi.quantity*oi.unit_price) AS product_revenue
FROM Products p
JOIN Order_Items oi ON p.product_id=oi.product_id
JOIN Orders o ON oi.order_id=o.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY p.product_id,p.product_name
ORDER BY product_revenue DESC;
SELECT c.customer_id,c.customer_name
FROM Customers c
LEFT JOIN Orders o ON c.customer_id=o.customer_id
WHERE o.order_id IS NULL;
SELECT c.customer_id,c.customer_name,COUNT(o.order_id) AS order_count
FROM Customers c
JOIN Orders o ON c.customer_id=o.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(o.order_id)>3
ORDER BY order_count DESC,c.customer_id;
SELECT ROUND(AVG(total_amount),2) AS average_order_value
FROM Orders
WHERE order_status <> 'CANCELLED';

5.Advanced SQL
5.1: customer purchase summary
WITH customer_summary AS (
    SELECT c.customer_id,c.customer_name,
           COUNT(o.order_id) AS total_orders,
           COALESCE(SUM(o.total_amount),0) AS total_spend,
           COALESCE(AVG(o.total_amount),0) AS average_order_value
    FROM Customers c
    LEFT JOIN Orders o ON c.customer_id=o.customer_id
    GROUP BY c.customer_id,c.customer_name
)
SELECT * FROM customer_summary ORDER BY total_spend DESC;
5.2: Recursive CTE: generate a date sequence (example: 7 days)
WITH RECURSIVE date_series AS (
    SELECT DATE('2026-01-01') AS calendar_date
    UNION ALL
    SELECT DATE_ADD(calendar_date,INTERVAL 1 DAY)
    FROM date_series
    WHERE calendar_date < '2026-01-07'
)
SELECT calendar_date FROM date_series;
-- 5.3 Window function: rank products based on revenue.
WITH product_revenue AS (
    SELECT p.product_id,p.product_name,
           SUM(oi.quantity*oi.unit_price) AS revenue
    FROM Products p
    JOIN Order_Items oi ON p.product_id=oi.product_id
    GROUP BY p.product_id,p.product_name
)
SELECT product_id,product_name,revenue,
       RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM product_revenue
ORDER BY revenue_rank,product_id;
-- 5.4 CASE WHEN: categorize orders.
WITH product_revenue AS (
    SELECT p.product_id,p.product_name,
           SUM(oi.quantity*oi.unit_price) AS revenue
    FROM Products p
    JOIN Order_Items oi ON p.product_id=oi.product_id
    GROUP BY p.product_id,p.product_name
)
SELECT product_id,product_name,revenue,
       RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM product_revenue
ORDER BY revenue_rank,product_id;
SELECT order_id,total_amount,order_status,
       CASE
         WHEN order_status='CANCELLED' THEN 'CANCELLED ORDER'
         WHEN total_amount >= 1000 THEN 'HIGH VALUE ORDER'
         WHEN total_amount >= 500 THEN 'MEDIUM VALUE ORDER'
         ELSE 'LOW VALUE ORDER'
       END AS order_category
FROM Orders
ORDER BY order_id;

-- 5.5 Stored procedure: insert a new order and its order item.
DELIMITER $$
CREATE PROCEDURE sp_insert_order(
    IN p_order_id INT,
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_total DECIMAL(12,2);

    SELECT price INTO v_price
    FROM Products
    WHERE product_id=p_product_id;

    IF v_price IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Product does not exist';
    END IF;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Quantity must be greater than zero';
    END IF;

    SET v_total = v_price*p_quantity;

    INSERT INTO Orders(order_id,customer_id,order_date,order_status,total_amount)
    VALUES(p_order_id,p_customer_id,CURDATE(),'PLACED',v_total);

    INSERT INTO Order_Items(item_id,order_id,product_id,quantity,unit_price)
    VALUES((SELECT COALESCE(MAX(item_id),0)+1 FROM Order_Items),
           p_order_id,p_product_id,p_quantity,v_price);
END$$

CREATE PROCEDURE sp_update_order_status(
    IN p_order_id INT,
    IN p_new_status VARCHAR(20)
)
BEGIN
    UPDATE Orders
    SET order_status=p_new_status
    WHERE order_id=p_order_id;
END$$
DELIMITER ;
-- Example procedure calls (use a new order ID not already present).
-- CALL sp_insert_order(101,1,1,2);
-- CALL sp_update_order_status(101,'PROCESSING');
-- SELECT * FROM Orders WHERE order_id=101;
-- SELECT * FROM Order_Items WHERE order_id=101;

-- 5.6 Trigger: reduce product stock after a new order item is inserted.
DELIMITER $$
CREATE TRIGGER trg_reduce_stock_after_item
AFTER INSERT ON Order_Items
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock_quantity=stock_quantity-NEW.quantity
    WHERE product_id=NEW.product_id
      AND stock_quantity >= NEW.quantity;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Insufficient stock or product does not exist';
    END IF;
END$$
DELIMITER ;
-- Trigger is created after initial sample loading, so initial stock values
-- are not reduced retrospectively. It applies to new Order_Items inserts.

-- 5.7 Transactions: create an order and payment as one unit of work.
-- Example transaction. Run after the trigger has been created.
-- Replace IDs if 101 or 1010 already exists.
-- START TRANSACTION;
-- INSERT INTO Orders VALUES (101,1,CURDATE(),'PLACED',125.00);
-- INSERT INTO Order_Items VALUES (201,101,1,1,125.00);
-- INSERT INTO Payments VALUES (1010,101,CURDATE(),'UPI','SUCCESS');
-- COMMIT;
-- If any step fails, execute ROLLBACK instead of COMMIT.
-- SELECT * FROM Orders WHERE order_id=101;
-- SELECT * FROM Payments WHERE order_id=101;

-- 5.8 Indexes to improve query performance.
CREATE INDEX idx_orders_customer_date ON Orders(customer_id,order_date);
CREATE INDEX idx_orders_status ON Orders(order_status);
CREATE INDEX idx_order_items_product ON Order_Items(product_id);
CREATE INDEX idx_payments_status ON Payments(payment_status);
CREATE INDEX idx_delivery_status_date ON Delivery(delivery_status,delivery_date);

-- 5.9 EXPLAIN: analyze query execution plan.
EXPLAIN
SELECT o.order_id,o.order_date,o.total_amount
FROM Orders o
WHERE o.customer_id=10
  AND o.order_date >= '2026-01-01';

-- =========================================================
-- TASK 6: DATA ENGINEERING SCENARIOS
-- =========================================================

-- 6.1 Customer placed an order but payment failed.
SELECT o.order_id,o.customer_id,o.total_amount,p.payment_status
FROM Orders o
JOIN Payments p ON o.order_id=p.order_id
WHERE p.payment_status='FAILED';

-- 6.2 Order cancelled after payment: identify refund-related records.
SELECT o.order_id,o.order_status,p.payment_id,p.payment_status,p.payment_date
FROM Orders o
JOIN Payments p ON o.order_id=p.order_id
WHERE o.order_status='CANCELLED'
  AND p.payment_status IN ('SUCCESS','REFUNDED');

-- 6.3 Find negative stock in source and correct it.
SELECT * FROM stg_products WHERE stock_quantity<0;
-- Example correction policy: quarantine and set to zero only after approval.
UPDATE stg_products
SET stock_quantity=0
WHERE stock_quantity<0;
SELECT * FROM stg_products;

-- 6.4 Order total does not match order items.
SELECT o.order_id,o.total_amount,
       COALESCE(SUM(oi.quantity*oi.unit_price),0) AS item_total,
       o.total_amount-COALESCE(SUM(oi.quantity*oi.unit_price),0) AS difference
FROM Orders o
LEFT JOIN Order_Items oi ON o.order_id=oi.order_id
GROUP BY o.order_id,o.total_amount
HAVING o.total_amount<>COALESCE(SUM(oi.quantity*oi.unit_price),0);

-- 6.5 Identify duplicate customer email records from staging.
SELECT email,COUNT(*) AS occurrences
FROM stg_customers
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*)>1;

-- 6.6 Delivery pending for more than 5 days.
-- CURDATE() is evaluated when you run the query. This sample dataset is dated 2026.
SELECT delivery_id,order_id,delivery_date,delivery_status,
       DATEDIFF(CURDATE(),COALESCE(delivery_date,
                   (SELECT order_date FROM Orders o WHERE o.order_id=Delivery.order_id)))
                   AS days_since_reference_date
FROM Delivery
WHERE delivery_status='PENDING'
  AND DATEDIFF(CURDATE(),
       COALESCE(delivery_date,
          (SELECT order_date FROM Orders o WHERE o.order_id=Delivery.order_id)))>5;

-- 6.7 Orders without corresponding order items.
SELECT o.order_id,o.customer_id,o.order_date
FROM Orders o
LEFT JOIN Order_Items oi ON o.order_id=oi.order_id
WHERE oi.item_id IS NULL;

-- 6.8 Identify incomplete transactions.
-- Orders with no payment, no delivery, or no order items.
SELECT o.order_id,
       CASE WHEN p.payment_id IS NULL THEN 'MISSING PAYMENT' ELSE 'PAYMENT PRESENT' END AS payment_check,
       CASE WHEN d.delivery_id IS NULL THEN 'MISSING DELIVERY' ELSE 'DELIVERY PRESENT' END AS delivery_check,
       CASE WHEN oi.item_id IS NULL THEN 'MISSING ORDER ITEMS' ELSE 'ITEMS PRESENT' END AS item_check
FROM Orders o
LEFT JOIN Payments p ON o.order_id=p.order_id
LEFT JOIN Delivery d ON o.order_id=d.order_id
LEFT JOIN Order_Items oi ON o.order_id=oi.order_id
WHERE p.payment_id IS NULL OR d.delivery_id IS NULL OR oi.item_id IS NULL;

-- =========================================================
-- FINAL BUSINESS ANALYSIS QUERIES
-- =========================================================

-- A. Total revenue from non-cancelled orders.
SELECT SUM(total_amount) AS total_revenue
FROM Orders
WHERE order_status<>'CANCELLED';

-- B. Order count by status.
SELECT order_status,COUNT(*) AS order_count
FROM Orders
GROUP BY order_status
ORDER BY order_count DESC;

-- C. Payment status summary.
SELECT payment_status,COUNT(*) AS payment_count
FROM Payments
GROUP BY payment_status
ORDER BY payment_count DESC;

-- D. Revenue by product category.
SELECT p.category,SUM(oi.quantity*oi.unit_price) AS category_revenue
FROM Products p
JOIN Order_Items oi ON p.product_id=oi.product_id
JOIN Orders o ON oi.order_id=o.order_id
WHERE o.order_status<>'CANCELLED'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- E. Customers with highest total spending (top 10).
SELECT c.customer_id,c.customer_name,SUM(o.total_amount) AS total_spending
FROM Customers c
JOIN Orders o ON c.customer_id=o.customer_id
WHERE o.order_status<>'CANCELLED'
GROUP BY c.customer_id,c.customer_name
ORDER BY total_spending DESC
LIMIT 10;

-- F. Current product inventory.
SELECT product_id,product_name,stock_quantity
FROM Products
ORDER BY stock_quantity ASC;






  