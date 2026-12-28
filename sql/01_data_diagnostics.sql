-- ============================================================
-- PROJECT: Brazilian E-Commerce Analysis (Olist)
-- FILE: 01_data_diagnostics.sql
-- PURPOSE: Inspect database structure and imported data
-- DATABASE: SQLite
-- ============================================================


-- 1. LIST ALL TABLES IN THE DATABASE

SELECT
name AS table_name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;


-- 2. CHECK THE NUMBER OF RECORDS IN EACH TABLE

SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL
SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'category_translation', COUNT(*) FROM category_translation;


-- 3. INSPECT CUSTOMERS TABLE

PRAGMA table_info(customers);

SELECT *
FROM customers
LIMIT 5;


-- 4. INSPECT ORDERS TABLE

PRAGMA table_info(orders);

SELECT *
FROM orders
LIMIT 5;


-- 5. INSPECT ORDER ITEMS TABLE

PRAGMA table_info(order_items);

SELECT *
FROM order_items
LIMIT 5;


-- 6. INSPECT ORDER PAYMENTS TABLE

PRAGMA table_info(order_payments);

SELECT *
FROM order_payments
LIMIT 5;


-- 7. INSPECT ORDER REVIEWS TABLE

PRAGMA table_info(order_reviews);

SELECT *
FROM order_reviews
LIMIT 5;


-- 8. INSPECT SELLERS TABLE

PRAGMA table_info(sellers);

SELECT *
FROM sellers
LIMIT 5;


-- 9. INSPECT CATEGORY TRANSLATION TABLE

PRAGMA table_info(product_category_name_translation);

SELECT *
FROM olist_product_category_name_translation
LIMIT 5;


-- ============================================================
-- END OF DIAGNOSTIC
-- ============================================================
