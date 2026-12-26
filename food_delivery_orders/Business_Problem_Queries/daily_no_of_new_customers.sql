-- Q2: Find the daily new customer count from the launch date (everyday how many new customers are we acquiring?).

-- A customer is new on the date of their first order. Taking MIN(DATE(placed_at)) per customer
-- counts each customer once, even if they placed several orders on their first day.

-- Approach 1

WITH first_order AS (
    SELECT
        customer_code,
        MIN(DATE(placed_at)) AS first_order_date
    FROM orders
    GROUP BY customer_code
)
SELECT
    first_order_date AS date_of_order,
    COUNT(customer_code) AS new_customer_count
FROM first_order
GROUP BY first_order_date
ORDER BY date_of_order;

-- Approach 2

WITH first_order AS (
    SELECT
        customer_code,
        MIN(DATE(placed_at)) AS first_order_date
    FROM orders
    GROUP BY customer_code
)
SELECT DISTINCT
    first_order_date AS date_of_order,
    COUNT(customer_code) OVER (PARTITION BY first_order_date) AS new_customer_count
FROM first_order
ORDER BY date_of_order;
