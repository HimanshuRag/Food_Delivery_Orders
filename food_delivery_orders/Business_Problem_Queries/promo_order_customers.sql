-- Q6: List customers who placed more than 1 order and all their orders on a promo only.

-- Cancelled orders are excluded so they are not treated as promo or non-promo purchases.
-- HAVING uses the aggregate expressions rather than SELECT aliases, which keeps the query portable.
SELECT
    customer_code,
    COUNT(*) AS total_orders,
    SUM(CASE
        WHEN promo_code_name IS NOT NULL THEN 1
        ELSE 0
    END) AS promo_orders,
    SUM(CASE
        WHEN promo_code_name IS NULL THEN 1
        ELSE 0
    END) AS non_promo_orders
FROM
    orders
WHERE order_status = 'Delivered'
GROUP BY customer_code
HAVING COUNT(*) > 1
   AND SUM(CASE WHEN promo_code_name IS NULL THEN 1 ELSE 0 END) = 0;
