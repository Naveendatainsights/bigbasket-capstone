-- 06_never_ordered.sql: Registered customers who never placed an order
-- Why NOT IN returns 0: orders.customer_id contains 54 NULL values (unregistered buyers).
-- In SQL three-valued logic, `customer_id NOT IN (..., NULL)` evaluates to UNKNOWN for every row,
-- so 0 customers are returned. NOT EXISTS handles NULLs safely and gives the true count.

-- 1. Naive NOT IN query (returns 0 due to NULL trap)
SELECT COUNT(*) AS not_in_count
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- 2. Corrected NOT EXISTS query (returns 47)
SELECT COUNT(*) AS corrected_never_ordered_count
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);
