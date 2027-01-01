-- 08_extra_facts.sql: Extra facts required for FACTS.md

-- 1. Website orders per reliable dark store (mean of the 4 reliable dark stores' counts, each period)
WITH ds_period AS (
    SELECT
        CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1 (Aug-Sep)'
            WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 'Period 2 (Oct-Nov)'
        END AS period,
        s.store_code,
        COUNT(*) AS total_orders,
        SUM(CASE WHEN c.sign_up_channel = 'website' THEN 1 ELSE 0 END) AS website_orders
    FROM orders o
    JOIN stores s ON o.store_code = s.store_code
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE s.store_type = 'Dark Store'
    GROUP BY period, s.store_code
    HAVING COUNT(*) >= 20
)
SELECT period, COUNT(*) AS reliable_dark_stores, SUM(website_orders) AS total_website_orders,
       ROUND(AVG(website_orders), 2) AS mean_website_orders_per_dark_store
FROM ds_period
GROUP BY period
ORDER BY period;

-- 2. Vijayawada Central: website orders vs. other orders (each period)
SELECT
    CASE
        WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1 (Aug-Sep)'
        WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 'Period 2 (Oct-Nov)'
    END AS period,
    CASE WHEN c.sign_up_channel = 'website' THEN 'website' ELSE 'other' END AS segment,
    COUNT(*) AS orders,
    SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled,
    ROUND(100.0 * SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*), 1) AS rate_pct
FROM orders o
JOIN stores s ON o.store_code = s.store_code
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE s.store_name = 'Vijayawada Central'
GROUP BY period, segment
ORDER BY period, segment;

-- 3 & 4. Period 2 dark-store website orders vs. Period 2 orders outside dark-store website (including value lost)
SELECT
    CASE
        WHEN s.store_type = 'Dark Store' AND c.sign_up_channel = 'website' THEN 'dark_store_website'
        ELSE 'outside_dark_store_website'
    END AS segment,
    COUNT(*) AS orders,
    SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled,
    ROUND(100.0 * SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*), 1) AS rate_pct,
    SUM(CASE WHEN o.status = 'cancelled' THEN o.order_value ELSE 0 END) AS value_lost_inr
FROM orders o
JOIN stores s ON o.store_code = s.store_code
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
GROUP BY segment
ORDER BY segment;

-- 5. Opening dates of the stores below the 20-order threshold
SELECT s.store_code, s.store_name, s.city, s.store_type, s.date_opened, COUNT(o.order_id) AS total_orders
FROM stores s
LEFT JOIN orders o ON o.store_code = s.store_code
GROUP BY s.store_code, s.store_name, s.city, s.store_type, s.date_opened
HAVING COUNT(o.order_id) < 20
ORDER BY s.store_code;

-- 6. Mean ratings per period over rated delivered orders
SELECT
    CASE
        WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1 (Aug-Sep)'
        WHEN order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 'Period 2 (Oct-Nov)'
    END AS period,
    COUNT(*) AS rated_delivered_orders,
    ROUND(AVG(rating), 2) AS mean_rating
FROM orders
WHERE status = 'delivered' AND rating IS NOT NULL
GROUP BY period
ORDER BY period;

-- 7. Cancelled orders with a delivery date
SELECT COUNT(*) AS cancelled_with_delivery_date
FROM orders
WHERE status = 'cancelled' AND delivery_date IS NOT NULL;

-- 8. Scope line
SELECT
    MIN(order_date) AS min_order_date,
    MAX(order_date) AS max_order_date,
    COUNT(*) AS clean_orders,
    (SELECT COUNT(*) FROM stores) AS total_stores,
    (SELECT COUNT(DISTINCT city) FROM stores) AS total_cities,
    (SELECT COUNT(*) FROM customers) AS total_customers
FROM orders;
