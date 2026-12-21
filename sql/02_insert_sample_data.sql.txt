USE ecommerc_database;

-- =========================================
-- 1. INSERT CUSTOMERS
-- =========================================

INSERT INTO customers
(customer_id, Name, Sirname, Email, Phone_No, City, Pin_code)
VALUES
(1, 'Rahul', 'Sharma', 'rahul.sharma@gmail.com', '9876543210', 'Pune', '411001'),
(2, 'Amit', 'Patil', 'amit.patil@gmail.com', '9876543211', 'Mumbai', '400001'),
(3, 'Priya', 'Deshmukh', 'priya.deshmukh@gmail.com', '9876543212', 'Kolhapur', '416001'),
(4, 'Sneha', 'Joshi', 'sneha.joshi@gmail.com', '9876543213', 'Nagar', '414001'),
(5, 'Akash', 'More', 'akash.more@gmail.com', '9876543214', 'Latur', '413512'),
(6, 'Neha', 'Kulkarni', 'neha.kulkarni@gmail.com', '9876543215', 'Pune', '411002'),
(7, 'Rohit', 'Jadhav', 'rohit.jadhav@gmail.com', '9876543216', 'Nashik', '422001'),
(8, 'Pooja', 'Shinde', 'pooja.shinde@gmail.com', '9876543217', 'Satara', '415001'),
(9, 'Sanket', 'Phapal', 'sanket.phapal@gmail.com', '9876543218', 'Beed', '431122'),
(10, 'Snehal', 'Pawar', 'snehal.pawar@gmail.com', '9876543219', 'Sangli', '416416');


-- =========================================
-- 2. INSERT CATEGORIES
-- =========================================

INSERT INTO categories
(category_id, category, description)
VALUES
(1, 'Mobiles', 'Smartphones and mobile accessories'),
(2, 'Electronics', 'Electronic gadgets and devices'),
(3, 'Fashion', 'Clothing and fashion products'),
(4, 'Furniture', 'Home and office furniture'),
(5, 'Books', 'Educational and programming books');


-- =========================================
-- 3. INSERT PRODUCTS
-- =========================================

INSERT INTO products
(product_id, product, category_id, price, quantity)
VALUES
(101, 'Samsung Galaxy S25', 1, 75000.00, 17),
(102, 'iPhone 16', 1, 80000.00, 15),
(103, 'OnePlus 13', 1, 65000.00, 25),
(104, 'Samsung Charger', 1, 1200.00, 50),
(105, 'Mobile Cover', 1, 500.00, 100),
(106, 'HP Laptop', 2, 55000.00, 10),
(107, 'Wireless Mouse', 2, 800.00, 60),
(108, 'Wireless Earbuds', 2, 2500.00, 40),
(109, 'Smart Watch', 2, 4500.00, 30),
(110, 'Bluetooth Speaker', 2, 3000.00, 25),
(111, 'Mens T-Shirt', 3, 799.00, 100),
(112, 'Mens Jeans', 3, 1499.00, 50),
(113, 'Office Chair', 4, 4500.00, 12),
(114, 'Computer Table', 4, 3500.00, 8),
(115, 'Java Programming Book', 5, 650.00, 30),
(116, 'Men T-shirt', 3, 550.00, 50);


-- =========================================
-- 4. INSERT ORDERS
-- =========================================

INSERT INTO orders
(order_id, customer_id, order_date, order_status, total_amount)
VALUES
(1001, 1, '2026-12-01 10:00:00', 'Delivered', 75500.00),
(1002, 2, '2026-12-02 11:00:00', 'Shipped', 80000.00),
(1003, 3, '2026-12-03 12:00:00', 'Delivered', 65000.00),
(1004, 4, '2026-12-04 13:00:00', 'Pending', 1200.00),
(1005, 5, '2026-12-05 14:00:00', 'Processing', 500.00),
(1006, 6, '2026-12-06 15:00:00', 'Delivered', 55000.00),
(1007, 7, '2026-12-07 16:00:00', 'Shipped', 3300.00),
(1008, 8, '2026-12-08 17:00:00', 'Shipped', 1300.00),
(1009, 9, '2026-12-09 18:00:00', 'Delivered', 24500.00),
(1010, 10, '2026-12-10 19:00:00', 'Pending', 4500.00),
(1011, 1, '2026-12-11 10:00:00', 'Delivered', 5500.00),
(1012, 3, '2026-12-12 11:00:00', 'Processing', 650.00);


-- =========================================
-- 5. INSERT ORDER ITEMS
-- =========================================

INSERT INTO order_items
(orderitem_id, order_id, product_id, quantity, price)
VALUES
(1, 1001, 101, 1, 75000.00),
(2, 1001, 104, 1, 1200.00),
(3, 1001, 105, 1, 500.00),
(4, 1002, 102, 1, 80000.00),
(5, 1003, 103, 1, 65000.00),
(6, 1004, 104, 1, 1200.00),
(7, 1005, 105, 1, 500.00),
(8, 1006, 106, 1, 55000.00),
(9, 1007, 108, 1, 2500.00),
(10, 1007, 107, 1, 800.00),
(11, 1008, 104, 1, 1200.00),
(12, 1008, 105, 1, 100.00),
(13, 1009, 109, 2, 4500.00),
(14, 1009, 110, 2, 3000.00),
(15, 1009, 108, 2, 2500.00),
(16, 1010, 109, 1, 4500.00),
(17, 1011, 113, 1, 4500.00),
(18, 1011, 107, 1, 800.00),
(19, 1011, 115, 1, 200.00),
(20, 1012, 115, 1, 650.00);


-- =========================================
-- 6. INSERT PAYMENTS
-- =========================================

INSERT INTO payment
(payment_id, order_id, payment_date, payment_method, payment_status, amount)
VALUES
(1, 1001, '2026-12-01 10:05:00', 'UPI', 'Paid', 75500.00),
(2, 1002, '2026-12-02 11:05:00', 'Card', 'Paid', 80000.00),
(3, 1003, '2026-12-03 12:05:00', 'UPI', 'Paid', 65000.00),
(4, 1004, '2026-12-04 13:05:00', 'COD', 'Pending', 1200.00),
(5, 1005, '2026-12-05 14:05:00', 'UPI', 'Paid', 500.00),
(6, 1006, '2026-12-06 15:05:00', 'Card', 'Paid', 55000.00),
(7, 1007, '2026-12-07 16:05:00', 'UPI', 'Paid', 3300.00),
(8, 1008, '2026-12-08 17:05:00', 'COD', 'Pending', 1300.00),
(9, 1009, '2026-12-09 18:05:00', 'Card', 'Paid', 24500.00),
(10, 1010, '2026-12-10 19:05:00', 'UPI', 'Paid', 4500.00),
(11, 1011, '2026-12-11 10:05:00', 'Card', 'Paid', 5500.00),
(12, 1012, '2026-12-12 11:05:00', 'UPI', 'Paid', 650.00);


-- =========================================
-- 7. INSERT SHIPMENTS
-- =========================================

INSERT INTO shipment
(shipment_id, order_id, shipping_address, shipment_status, shipped_date, delivery_date)
VALUES
(1, 1001, 'Pune, Maharashtra', 'Delivered', '2026-12-02', '2026-12-04'),
(2, 1002, 'Mumbai, Maharashtra', 'Shipped', '2026-12-03', NULL),
(3, 1003, 'Kolhapur, Maharashtra', 'Delivered', '2026-12-04', '2026-12-06'),
(4, 1004, 'Nagar, Maharashtra', 'Pending', NULL, NULL),
(5, 1005, 'Latur, Maharashtra', 'Processing', NULL, NULL),
(6, 1006, 'Pune, Maharashtra', 'Delivered', '2026-12-07', '2026-12-09'),
(7, 1007, 'Nashik, Maharashtra', 'Shipped', '2026-12-08', NULL),
(8, 1008, 'Satara, Maharashtra', 'Shipped', '2026-12-09', NULL),
(9, 1009, 'Beed, Maharashtra', 'Delivered', '2026-12-10', '2026-12-12'),
(10, 1011, 'Pune, Maharashtra', 'Delivered', '2026-12-12', '2026-12-14'),
(11, 1012, 'Kolhapur, Maharashtra', 'Processing', NULL, NULL);