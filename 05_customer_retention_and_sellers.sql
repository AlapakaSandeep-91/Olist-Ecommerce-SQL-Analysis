-- 1. Customer Repeat Purchase Rate (One-Time vs. Repeat Buyers via customer_unique_id)
WITH customer_orders AS (
    SELECT 
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count,
        ROUND(SUM(oi.price + oi.freight_value), 2) AS total_spent
    FROM vw_clean_delivered_orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_unique_id
)
SELECT 
    CASE 
        WHEN order_count = 1 THEN 'One-Time Buyer'
        ELSE 'Repeat Buyer (2+ Orders)'
    END AS customer_segment,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS customer_share_pct,
    ROUND(SUM(total_spent), 2) AS segment_revenue,
    ROUND(AVG(total_spent), 2) AS avg_lifetime_value
FROM customer_orders
GROUP BY customer_segment;

-- 2. Top 2 Revenue-Generating Sellers per Top State (Window Function: RANK())
WITH seller_sales AS (
    SELECT 
        s.seller_state,
        s.seller_id,
        s.seller_city,
        COUNT(DISTINCT oi.order_id) AS total_orders,
        ROUND(SUM(oi.price), 2) AS total_revenue,
        RANK() OVER (PARTITION BY s.seller_state ORDER BY SUM(oi.price) DESC) AS state_rank
    FROM vw_clean_delivered_orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN sellers s ON oi.seller_id = s.seller_id
    WHERE s.seller_state IN ('SP', 'PR', 'MG', 'RJ', 'SC')
    GROUP BY s.seller_state, s.seller_id, s.seller_city
)
SELECT 
    seller_state,
    state_rank,
    seller_id,
    seller_city,
    total_orders,
    total_revenue
FROM seller_sales
WHERE state_rank <= 2
ORDER BY seller_state, state_rank;