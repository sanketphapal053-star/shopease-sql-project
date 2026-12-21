# ShopEase – E-Commerce Database Management System

## 1. Project Overview

ShopEase is a MySQL-based E-Commerce Database Management System designed to manage customers, products, categories, orders, payments, and shipments.

The project demonstrates practical SQL skills through database design, data manipulation, complex queries, stored procedures, triggers, views, and transaction management.

## 2. Project Objectives

- Design a relational database for an e-commerce platform.
- Manage customer and product information.
- Maintain order, payment, and shipment records.
- Implement relationships using Primary Keys and Foreign Keys.
- Perform data analysis using SQL queries.
- Automate database operations using stored procedures and triggers.

## 3. Database Technologies

- Database: MySQL
- Database Tool: MySQL Workbench
- Language: SQL

## 4. Database Tables

The project contains seven base tables:

1. customers
2. categories
3. products
4. orders
5. order_items
6. payment
7. shipment

## 5. Database Views

- customer_order_summary
- customer_spending_report
- product_inventory_report

## 6. SQL Concepts Implemented

- CREATE, ALTER and DROP
- INSERT, UPDATE and DELETE
- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate Functions
- INNER JOIN and LEFT JOIN
- Subqueries and Correlated Subqueries
- EXISTS and NOT EXISTS
- Primary Keys and Foreign Keys
- Indexes
- Views
- Stored Procedures
- Triggers
- Transactions

## 7. Stored Procedures

- AddProduct
- GetCustomerOrders
- UpdateOrderStatus

## 8. Triggers

- check_product_stock – Validates product quantity and stock availability before inserting an order item.
- update_product_stock – Automatically updates product inventory after inserting an order item.

## 9. Project Structure

```text
ShopEase-Ecommerce-Database/
│
├── database/
├── screenshots/
├── documentation/
├── sql/
└── README.md
```

## 10. Database Backup

A SQL database backup is available in the `database` folder.

File: `ShopEase_Backup.sql`

## 11. Learning Outcomes

- Practical experience in relational database design.
- Understanding of database relationships and constraints.
- Ability to write SQL queries for data retrieval and analysis.
- Experience with database automation using procedures and triggers.
- Understanding of transaction management and data consistency.