04_store_type_channel
-- 04_store_type_channel.sql: Three-way grouping by period, store type, and sign-up channel
SELECT
    CASE
        WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1 (Aug-Sep)'
        WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 'Period 2 (Oct-Nov)'
    END AS period,
    s.store_type,
    COALESCE(c.sign_up_channel, 'unregistered') AS channel,
    COUNT(*) AS orders,
    SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled,
    ROUND(100.0 * SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*), 1) AS rate_pct,
    CASE
        WHEN c.sign_up_channel IS NULL THEN 'non_channel_unranked'
        WHEN COUNT(*) >= 20 THEN 'reliable'
        ELSE 'below_threshold'
    END AS reliability
FROM orders o
JOIN stores s ON o.store_code = s.store_code
LEFT JOIN customers c ON o.customer_id = c.customer_id
GROUP BY period, s.store_type, channel
ORDER BY period, s.store_type, CASE WHEN channel = 'unregistered' THEN 1 ELSE 0 END, rate_pct DESC;
