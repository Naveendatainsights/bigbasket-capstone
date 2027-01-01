07_high_spenders

-- 07_high_spenders.sql: Registered customers spending above average delivered spend (table subquery)
-- 1. Summary: average delivered spend and count of customers above average
SELECT
    COUNT(*) AS customers_with_delivered_order,
    ROUND(AVG(delivered_spend), 2) AS average_delivered_spend_inr,
    SUM(CASE WHEN delivered_spend > (
        SELECT AVG(delivered_spend)
        FROM (
            SELECT customer_id, SUM(order_value) AS delivered_spend
            FROM orders
            WHERE status = 'delivered' AND customer_id IS NOT NULL
            GROUP BY customer_id
        )
    ) THEN 1 ELSE 0 END) AS customers_above_average
FROM (
    SELECT customer_id, SUM(order_value) AS delivered_spend
    FROM orders
    WHERE status = 'delivered' AND customer_id IS NOT NULL
    GROUP BY customer_id
) AS cust_spend;

-- 2. Full list of customers above the average delivered spend
SELECT
    cs.customer_id,
    c.customer_name,
    c.sign_up_channel,
    cs.delivered_orders,
    cs.delivered_spend_inr
FROM (
    SELECT customer_id, COUNT(*) AS delivered_orders, SUM(order_value) AS delivered_spend_inr
    FROM orders
    WHERE status = 'delivered' AND customer_id IS NOT NULL
    GROUP BY customer_id
) AS cs
JOIN customers c ON c.customer_id = cs.customer_id
WHERE cs.delivered_spend_inr > (
    SELECT AVG(delivered_spend_inr)
    FROM (
        SELECT customer_id, SUM(order_value) AS delivered_spend_inr
        FROM orders
        WHERE status = 'delivered' AND customer_id IS NOT NULL
        GROUP BY customer_id
    )
)
ORDER BY cs.delivered_spend_inr DESC, cs.customer_id ASC;
