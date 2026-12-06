-- 1. On-Time vs. Late Delivery Impact on Customer Review Score
SELECT 
    CASE 
        WHEN o.days_ahead_of_estimate >= 0 THEN 'On-Time / Early'
        ELSE 'Late Delivery'
    END AS delivery_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(COUNT(DISTINCT o.order_id) * 100.0 / SUM(COUNT(DISTINCT o.order_id)) OVER(), 2) AS order_share_pct,
    ROUND(AVG(o.actual_delivery_days), 1) AS avg_delivery_days,
    ROUND(AVG(r.review_score), 2) AS avg_review_score,
    ROUND(SUM(CASE WHEN r.review_score = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(r.review_id), 1) AS one_star_pct
FROM vw_clean_delivered_orders o
JOIN order_reviews r ON o.order_id = r.order_id
GROUP BY delivery_status;

-- 2. Top 10 States by Order Volume: Delivery Speed vs. Review Score
SELECT 
    c.customer_state AS state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(AVG(o.actual_delivery_days), 1) AS avg_delivery_days,
    ROUND(SUM(CASE WHEN o.days_ahead_of_estimate < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(o.order_id), 1) AS late_delivery_pct,
    ROUND(AVG(r.review_score), 2) AS avg_review_score
FROM vw_clean_delivered_orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_reviews r ON o.order_id = r.order_id
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 10;