
-- Project: Olist Customer Retention Analysis
-- Script: 04 - 90-Day Retention Analysis
-- Purpose: Measure repeat purchases within 90 days
--          of each customer's first delivered order.

CREATE OR REPLACE VIEW repeat_purchase_90d_by_delivery AS

WITH first_delivered_order AS (
    SELECT DISTINCT ON (customer_unique_id)
        customer_unique_id,
        order_id,
        order_purchase_timestamp,

        CASE
            WHEN order_delivered_customer_date::date
                 < order_estimated_delivery_date::date
                THEN 'Early'

            WHEN order_delivered_customer_date::date
                 = order_estimated_delivery_date::date
                THEN 'On time'

            ELSE 'Late'
        END AS delivery_performance

    FROM order_analysis

    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL

    ORDER BY
        customer_unique_id,
        order_purchase_timestamp,
        order_id
),

eligible_customers AS (
    SELECT *
    FROM first_delivered_order

    WHERE order_purchase_timestamp <= (
        SELECT MAX(order_purchase_timestamp)
        FROM orders
    ) - INTERVAL '90 days'
),

repeat_analysis AS (
    SELECT
        f.customer_unique_id,
        f.delivery_performance,

        COUNT(DISTINCT o.order_id) AS repeat_orders

    FROM eligible_customers f

    LEFT JOIN order_analysis o
        ON f.customer_unique_id = o.customer_unique_id
        AND o.order_status = 'delivered'
        AND o.order_purchase_timestamp
            > f.order_purchase_timestamp
        AND o.order_purchase_timestamp
            < f.order_purchase_timestamp + INTERVAL '90 days'

    GROUP BY
        f.customer_unique_id,
        f.delivery_performance
)

SELECT
    delivery_performance,

    COUNT(*) AS eligible_customers,

    COUNT(*) FILTER (
        WHERE repeat_orders > 0
    ) AS repeat_customers,

    COUNT(*) FILTER (
        WHERE repeat_orders = 0
    ) AS one_time_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE repeat_orders > 0
        ) / COUNT(*),
        2
    ) AS repeat_purchase_rate

FROM repeat_analysis

GROUP BY delivery_performance;
