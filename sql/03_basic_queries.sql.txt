USE ecommerc_database;

-- =========================================
-- 1. SELECT: Display all customers
-- =========================================

SELECT * FROM customers;


-- =========================================
-- 2. WHERE: Find customers from Pune
-- =========================================

SELECT *
FROM customers
WHERE City = 'Pune';


-- =========================================
-- 3. ORDER BY: Display products by price
-- =========================================

SELECT *
FROM products
ORDER BY price DESC;


-- =========================================
-- 4. DISTINCT: Display unique cities
-- =========================================

SELECT DISTINCT City
FROM customers;


-- =========================================
-- 5. LIMIT: Display top 5 expensive products
-- =========================================

SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;


-- =========================================
-- 6. BETWEEN: Find products within a price range
-- =========================================

SELECT *
FROM products
WHERE price BETWEEN 1000 AND 5000;


-- =========================================
-- 7. LIKE: Find customers whose names start with R
-- =========================================

SELECT *
FROM customers
WHERE Name LIKE 'R%';


-- =========================================
-- 8. IN: Find orders with selected statuses
-- =========================================

SELECT *
FROM orders
WHERE order_status IN ('Delivered', 'Shipped');


-- =========================================
-- 9. UPDATE: Change an order status
-- =========================================

UPDATE orders
SET order_status = 'Shipped'
WHERE order_id = 1010;


-- =========================================
-- 10. DELETE: Delete a specific customer
-- =========================================

-- Example only. Do not execute without checking
-- whether the customer has related orders.

-- DELETE FROM customers
-- WHERE customer_id = 10;