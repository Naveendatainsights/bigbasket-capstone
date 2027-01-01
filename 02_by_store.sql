02_by_store
-- 02_by_store.sql: Each store's cancellation rate by period, splitting reliable (>= 20 orders) vs below-threshold
WITH periods AS (
    SELECT 'Period 1 (Aug-Sep)' AS period, '2026-08-01' AS start_d, '2026-09-30' AS end_d
    UNION ALL
    SELECT 'Period 2 (Oct-Nov)' AS period, '2026-10-01' AS start_d, '2026-11-30' AS end_d
),
store_period AS (
    SELECT
        p.period,
        s.store_code,
        s.store_name,
        s.city,
        s.store_type,
        COUNT(o.order_id) AS orders,
        SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled,
        CASE
            WHEN COUNT(o.order_id) = 0 THEN NULL
            ELSE ROUND(100.0 * SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(o.order_id), 1)
        END AS rate_pct,
        CASE
            WHEN COUNT(o.order_id) >= 20 THEN 'reliable'
            ELSE 'below_threshold'
        END AS reliability
    FROM stores s
    CROSS JOIN periods p
    LEFT JOIN orders o
        ON o.store_code = s.store_code
       AND o.order_date BETWEEN p.start_d AND p.end_d
    GROUP BY p.period, s.store_code, s.store_name, s.city, s.store_type
)
SELECT reliability, period, store_code, store_name, city, store_type, orders, cancelled, rate_pct
FROM store_period
ORDER BY CASE WHEN reliability = 'reliable' THEN 0 ELSE 1 END, period, rate_pct DESC, store_code;
