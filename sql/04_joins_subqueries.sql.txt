USE ecommerc_database;

-- =========================================
-- 1. INNER JOIN
-- Display customers and their orders
-- =========================================

SELECT
    c.Name,
    c.Sirname,
    o.order_id,
    o.order_status,
    o.total_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;


-- =========================================
-- 2. LEFT JOIN
-- Display all customers, including those
-- who have not placed orders
-- =========================================

SELECT
    c.customer_id,
    c.Name,
    o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;


-- =========================================
-- 3. RIGHT JOIN
-- Display all orders with customer details
-- =========================================

SELECT
    c.Name,
    o.order_id,
    o.order_status
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;


-- =========================================
-- 4. MULTIPLE JOIN
-- Display customer, order and product details
-- =========================================

SELECT
    c.Name,
    o.order_id,
    p.product,
    oi.quantity,
    oi.price
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_items oi
ON o.order_id = oi.order_id
INNER JOIN products p
ON oi.product_id = p.product_id;


-- =========================================
-- 5. SUBQUERY
-- Find products costing more than average price
-- =========================================

SELECT product, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


-- =========================================
-- 6. SUBQUERY WITH IN
-- Find customers who have placed orders
-- =========================================

SELECT Name, Sirname
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);


-- =========================================
-- 7. NOT IN
-- Find customers who have not placed orders
-- =========================================

SELECT Name, Sirname
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);


-- =========================================
-- 8. EXISTS
-- Find customers who have placed orders
-- =========================================

SELECT c.Name, c.Sirname
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);


-- =========================================
-- 9. NOT EXISTS
-- Find customers without orders
-- =========================================

SELECT c.Name, c.Sirname
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);


-- =========================================
-- 10. CORRELATED SUBQUERY
-- Find products priced above their category average
-- =========================================

SELECT
    p.product,
    p.category_id,
    p.price
FROM products p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category_id = p.category_id
);