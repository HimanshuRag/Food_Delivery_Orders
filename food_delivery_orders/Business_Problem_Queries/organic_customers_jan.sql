-- Q7: What percent of customers were organically acquired in Jan 2025. (Placed their first order without promo)

-- Find each customer's first order across all dates first, then keep only customers
-- whose first order falls in Jan 2025. Filtering to January before ranking would treat
-- customers acquired earlier (e.g. in 2024) who ordered again in Jan 2025 as new acquisitions.
-- Ordering by placed_at (not DATE(placed_at)) picks the true first order when a customer
-- placed more than one order on their first day.
WITH first_orders AS (
    SELECT customer_code, placed_at, promo_code_name,
        ROW_NUMBER() OVER(PARTITION BY customer_code ORDER BY placed_at) AS rn
    FROM orders
),
jan_acquisitions AS (
    SELECT customer_code, promo_code_name
    FROM first_orders
    WHERE rn = 1
      AND MONTH(placed_at) = 1 AND YEAR(placed_at) = 2025
)
SELECT
    ROUND((SELECT COUNT(*) FROM jan_acquisitions WHERE promo_code_name IS NULL) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM jan_acquisitions), 0), 2) AS organic_Customer_per;
