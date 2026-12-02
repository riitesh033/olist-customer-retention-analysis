
-- Project: Olist Customer Retention Analysis
-- Script: 05 - Customer Segmentation
-- Purpose: Segment customers based on their
--          total number of orders.

WITH customer_order_counts AS (
    SELECT
        customer_unique_id,
        COUNT(DISTINCT order_id) AS total_orders
    FROM order_analysis
    WHERE customer_unique_id IS NOT NULL
    GROUP BY customer_unique_id
),

customer_segments AS (
    SELECT
        customer_unique_id,
        total_orders,

        CASE
            WHEN total_orders = 1 THEN 'One-Time Customer'
            ELSE 'Repeat Customer'
        END AS customer_segment

    FROM customer_order_counts
)

SELECT
    customer_segment,
    COUNT(*) AS total_customers

FROM customer_segments

GROUP BY customer_segment
ORDER BY customer_segment;
