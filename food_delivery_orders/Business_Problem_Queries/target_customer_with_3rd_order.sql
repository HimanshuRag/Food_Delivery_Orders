/* Q5: Growth team is planning to create a trigger that will target customers after their every
third order with a personalized communication and they have asked you to create a query for this.
*/
-- ROW_NUMBER() numbers each order 1, 2, 3, ... even when two orders share a timestamp,
-- whereas RANK() gives tied orders the same number and skips the next one.
-- Cancelled orders are excluded so they do not trigger loyalty milestones.
WITH order_number AS (
    SELECT
        customer_code, placed_at,
        ROW_NUMBER() OVER (PARTITION BY customer_code ORDER BY placed_at) AS every_third_order
    FROM orders
    WHERE order_status = 'Delivered'
)
SELECT
    customer_code, placed_at, every_third_order
FROM order_number
WHERE every_third_order % 3 = 0
AND Date(placed_at) = '2025-03-15';
-- AND Date(placed_at) = curdate();  -- For real time data, use this.
