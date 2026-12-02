
-- Project: Olist Customer Retention Analysis
-- Script: 03 - Customer Review Analysis
-- Purpose: Analyse customer review scores by
--          delivery performance.

WITH order_reviews_summary AS (
    SELECT
        order_id,
        AVG(review_score) AS average_review_score
    FROM order_reviews
    GROUP BY order_id
),

delivery_review_analysis AS (
    SELECT
        o.delivery_performance,
        COUNT(*) AS reviewed_orders,

        ROUND(
            AVG(r.average_review_score),
            2
        ) AS average_review_score,

        COUNT(*) FILTER (
            WHERE r.average_review_score <= 2
        ) AS negative_review_orders,

        COUNT(*) FILTER (
            WHERE r.average_review_score >= 4
        ) AS positive_review_orders

    FROM order_analysis o

    INNER JOIN order_reviews_summary r
        ON o.order_id = r.order_id

    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL

    GROUP BY o.delivery_performance
)

SELECT
    delivery_performance,
    reviewed_orders,
    average_review_score,
    negative_review_orders,

    ROUND(
        100.0 * negative_review_orders / reviewed_orders,
        2
    ) AS negative_review_percentage,

    positive_review_orders

FROM delivery_review_analysis
ORDER BY delivery_performance;
