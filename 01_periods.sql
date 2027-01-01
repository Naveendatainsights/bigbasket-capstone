01_periods

-- 01_periods.sql: Orders, cancellations, rate, value lost, and delivered revenue by period
SELECT
    CASE
        WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1 (Aug-Sep)'
        WHEN order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 'Period 2 (Oct-Nov)'
    END AS period,
    COUNT(*) AS orders,
    SUM(CASE WHEN status = 'delivered' THEN 1 ELSE 0 END) AS delivered,
    SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled,
    ROUND(100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*), 1) AS rate_pct,
    SUM(CASE WHEN status = 'cancelled' THEN order_value ELSE 0 END) AS value_lost_inr,
    SUM(CASE WHEN status = 'delivered' THEN order_value ELSE 0 END) AS delivered_revenue_inr
FROM orders
GROUP BY period
ORDER BY period;
