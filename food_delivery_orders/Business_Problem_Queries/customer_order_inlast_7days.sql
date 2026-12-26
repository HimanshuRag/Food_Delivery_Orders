-- Q4: List all customers with no order in last 7 days but were acquired one month ago with their first order on promo.

-- The first order is identified by ROW_NUMBER() on the exact placed_at timestamp, so a customer
-- who placed several orders on their first day appears once and the promo flag comes from the
-- earliest order only.
WITH ranked_orders AS (
    SELECT
        customer_code,
        placed_at,
        promo_code_name,
        ROW_NUMBER() OVER (PARTITION BY customer_code ORDER BY placed_at) AS rn
    FROM orders
),
customer_order AS (
    SELECT
        customer_code,
        MIN(DATE(placed_at)) AS first_order,
        MAX(DATE(placed_at)) AS last_order
    FROM orders
    GROUP BY customer_code
)
SELECT
    co.*,
    o.promo_code_name
FROM customer_order co
INNER JOIN ranked_orders o
    ON o.customer_code = co.customer_code
    AND o.rn = 1
WHERE
    co.last_order < DATE_SUB(CURDATE(), INTERVAL 7 DAY)  -- CURDATE() suits live data. On the static 2025 sample, replacing CURDATE() with a reference date (e.g. '2025-03-15') evaluates the sample as of that date.
    AND co.first_order < DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
    AND o.promo_code_name IS NOT NULL;
