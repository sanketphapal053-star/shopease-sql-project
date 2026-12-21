CREATE DATABASE IF NOT EXISTS ecommerc_database;

USE ecommerc_database;

-- 1. Customers
CREATE TABLE customers (
    customer_id INT NOT NULL AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Sirname VARCHAR(50) DEFAULT NULL,
    Email VARCHAR(100) NOT NULL,
    Phone_No VARCHAR(15) DEFAULT NULL,
    City VARCHAR(50) DEFAULT NULL,
    Pin_code VARCHAR(30) DEFAULT NULL,
    created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id),
    UNIQUE KEY Email (Email)
) ENGINE=InnoDB;

-- 2. Categories
CREATE TABLE categories (
    category_id INT NOT NULL AUTO_INCREMENT,
    category VARCHAR(100) NOT NULL,
    description VARCHAR(255) DEFAULT NULL,
    PRIMARY KEY (category_id),
    UNIQUE KEY category (category)
) ENGINE=InnoDB;

-- 3. Products
CREATE TABLE products (
    product_id INT NOT NULL AUTO_INCREMENT,
    product VARCHAR(100) NOT NULL,
    category_id INT DEFAULT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT DEFAULT 0,
    PRIMARY KEY (product_id),
    KEY category_id (category_id),
    CONSTRAINT products_ibfk_1
        FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
) ENGINE=InnoDB;

-- 4. Orders
CREATE TABLE orders (
    order_id INT NOT NULL AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'Pending',
    total_amount DECIMAL(10,2) DEFAULT NULL,
    PRIMARY KEY (order_id),
    KEY idx_orders_customer_id (customer_id),
    CONSTRAINT orders_ibfk_1
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
) ENGINE=InnoDB;

-- 5. Order Items
CREATE TABLE order_items (
    orderitem_id INT NOT NULL AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (orderitem_id),
    KEY order_id (order_id),
    KEY idx_orderitems_product_id (product_id),
    CONSTRAINT order_items_ibfk_1
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    CONSTRAINT order_items_ibfk_2
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
) ENGINE=InnoDB;

-- 6. Payment
CREATE TABLE payment (
    payment_id INT NOT NULL AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_date TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(30) DEFAULT NULL,
    payment_status VARCHAR(30) DEFAULT NULL,
    amount DECIMAL(10,2) DEFAULT NULL,
    PRIMARY KEY (payment_id),
    UNIQUE KEY order_id (order_id),
    CONSTRAINT payment_ibfk_1
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
) ENGINE=InnoDB;

-- 7. Shipment
CREATE TABLE shipment (
    shipment_id INT NOT NULL AUTO_INCREMENT,
    order_id INT NOT NULL,
    shipping_address VARCHAR(255) DEFAULT NULL,
    shipment_status VARCHAR(30) DEFAULT NULL,
    shipped_date DATE DEFAULT NULL,
    delivery_date DATE DEFAULT NULL,
    PRIMARY KEY (shipment_id),
    UNIQUE KEY order_id (order_id),
    CONSTRAINT shipment_ibfk_1
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
) ENGINE=InnoDB;