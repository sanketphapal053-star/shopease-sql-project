USE ecommerc_database;

-- =========================================
-- 1. AGGREGATE FUNCTIONS
-- =========================================

-- Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Average product price
SELECT AVG(price) AS average_price
FROM products;

-- Total product stock
SELECT SUM(quantity) AS total_stock
FROM products;

-- Highest product price
SELECT MAX(price) AS highest_price
FROM products;

-- Lowest product price
SELECT MIN(price) AS lowest_price
FROM products;


-- =========================================
-- 2. GROUP BY
-- =========================================

-- Count products in each category
SELECT
    category_id,
    COUNT(*) AS total_products
FROM products
GROUP BY category_id;


-- =========================================
-- 3. HAVING
-- =========================================

-- Categories having more than 2 products
SELECT
    category_id,
    COUNT(*) AS total_products
FROM products
GROUP BY category_id
HAVING COUNT(*) > 2;


-- =========================================
-- 4. VIEW
-- =========================================

CREATE OR REPLACE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.Name,
    c.Sirname,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.Name,
    c.Sirname;


-- =========================================
-- 5. INDEX
-- =========================================

-- Create index if it does not already exist.
-- Your database already has this index.

-- CREATE INDEX idx_orders_customer_id
-- ON orders(customer_id);

-- Check index
SHOW INDEX FROM orders;


-- =========================================
-- 6. STORED PROCEDURE
-- =========================================

DELIMITER //

CREATE PROCEDURE GetCustomerOrders(
    IN p_customer_id INT
)
BEGIN
    SELECT *
    FROM orders
    WHERE customer_id = p_customer_id;
END //

DELIMITER ;


-- =========================================
-- 7. STORED PROCEDURE
-- =========================================

DELIMITER //

CREATE PROCEDURE UpdateOrderStatus(
    IN p_order_id INT,
    IN p_new_status VARCHAR(30)
)
BEGIN
    UPDATE orders
    SET order_status = p_new_status
    WHERE order_id = p_order_id;
END //

DELIMITER ;


-- =========================================
-- 8. TRIGGER: UPDATE PRODUCT STOCK
-- =========================================

DELIMITER //

CREATE TRIGGER update_product_stock
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE products
    SET quantity = quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

DELIMITER ;


-- =========================================
-- 9. TRIGGER: CHECK PRODUCT STOCK
-- =========================================

DELIMITER //

CREATE TRIGGER check_product_stock
BEFORE INSERT ON order_items
FOR EACH ROW
BEGIN
    IF NEW.quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';

    ELSEIF NEW.quantity > (
        SELECT quantity
        FROM products
        WHERE product_id = NEW.product_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';
    END IF;
END //

DELIMITER ;


-- =========================================
-- 10. TRANSACTION
-- =========================================

START TRANSACTION;

UPDATE products
SET quantity = quantity + 1
WHERE product_id = 101;

-- Check the updated stock
SELECT *
FROM products
WHERE product_id = 101;

-- Save changes permanently
-- COMMIT;

-- Or cancel changes
-- ROLLBACK;