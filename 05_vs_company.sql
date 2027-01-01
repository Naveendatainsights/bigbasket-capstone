05_vs_company
-- 05_vs_company.sql: Reliable Period 2 stores above the cluster Period 2 rate (using CTEs)
WITH cluster_p2 AS (
    SELECT
        ROUND(100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*), 1) AS cluster_rate_pct
    FROM orders
    WHERE order_date BETWEEN '2026-10-01' AND '2026-11-30'
),
store_p2 AS (
    SELECT
        s.store_code,
        s.store_name,
        s.store_type,
        COUNT(*) AS orders,
        SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled,
        ROUND(100.0 * SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*), 1) AS store_rate_pct
    FROM orders o
    JOIN stores s ON o.store_code = s.store_code
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
    GROUP BY s.store_code, s.store_name, s.store_type
    HAVING COUNT(*) >= 20
)
SELECT
    sp.store_code,
    sp.store_name,
    sp.store_type,
    sp.orders,
    sp.cancelled,
    sp.store_rate_pct,
    cp.cluster_rate_pct,
    ROUND(sp.store_rate_pct - cp.cluster_rate_pct, 1) AS diff_pts
FROM store_p2 sp
CROSS JOIN cluster_p2 cp
WHERE sp.store_rate_pct > cp.cluster_rate_pct
ORDER BY sp.store_rate_pct DESC;
