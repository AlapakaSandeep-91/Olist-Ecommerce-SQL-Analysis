USE olist_ecommerce;

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'category_translation', COUNT(*) FROM category_translation
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'geolocation', COUNT(*) FROM geolocation;

-- 1. Check missing (NULL) values in products
SELECT 
    COUNT(*) AS total_products,
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS missing_category,
    SUM(CASE WHEN product_weight_g IS NULL THEN 1 ELSE 0 END) AS missing_weight
FROM products;

-- 2. Check categories in products that have NO English translation
SELECT DISTINCT p.product_category_name
FROM products p
LEFT JOIN category_translation ct 
    ON p.product_category_name = ct.product_category_name
WHERE p.product_category_name IS NOT NULL 
  AND ct.product_category_name_english IS NULL;

-- 3. Check duplicate zip codes in geolocation
SELECT 
    COUNT(*) AS total_geo_rows,
    COUNT(DISTINCT geolocation_zip_code_prefix) AS unique_zip_codes
FROM geolocation;

-- 4. Check order_status breakdown & missing delivery dates
SELECT 
    order_status,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS missing_delivery_date
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

SET SQL_SAFE_UPDATES = 0;

-- 1. Add missing English category translations + 'uncategorized' fallback
INSERT IGNORE INTO category_translation (product_category_name, product_category_name_english)
VALUES 
    ('pc_gamer', 'pc_gamer'),
    ('portateis_cozinha_e_preparadores_de_alimentos', 'small_kitchen_appliances'),
    ('uncategorized', 'uncategorized');

-- 2. Replace NULL product categories with 'uncategorized' (fixes 610 products)
UPDATE products
SET product_category_name = 'uncategorized'
WHERE product_category_name IS NULL;

-- 3. Create a deduplicated geolocation lookup table (19,015 unique zip codes instead of 1,000,163 rows)
DROP TABLE IF EXISTS geolocation_clean;
CREATE TABLE geolocation_clean AS
SELECT 
    geolocation_zip_code_prefix AS zip_code_prefix,
    ROUND(AVG(geolocation_lat), 6) AS avg_lat,
    ROUND(AVG(geolocation_lng), 6) AS avg_lng,
    MIN(LOWER(TRIM(geolocation_city))) AS city,
    MIN(UPPER(TRIM(geolocation_state))) AS state
FROM geolocation
GROUP BY geolocation_zip_code_prefix;

ALTER TABLE geolocation_clean ADD PRIMARY KEY (zip_code_prefix);

-- 4. Standardize city and state casing in customers & sellers
UPDATE customers
SET 
    customer_city = LOWER(TRIM(customer_city)),
    customer_state = UPPER(TRIM(customer_state));

UPDATE sellers
SET 
    seller_city = LOWER(TRIM(seller_city)),
    seller_state = UPPER(TRIM(seller_state));

-- 5. Create a clean orders view excluding the 8 delivered orders with NULL delivery dates
CREATE OR REPLACE VIEW vw_clean_delivered_orders AS
SELECT 
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) AS actual_delivery_days,
    DATEDIFF(order_estimated_delivery_date, order_delivered_customer_date) AS days_ahead_of_estimate
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;