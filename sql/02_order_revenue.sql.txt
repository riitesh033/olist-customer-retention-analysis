
-- Project: Olist Customer Retention Analysis
-- Script: 02 - Order Revenue Analysis
-- Purpose: Calculate total payment value for each order.

CREATE OR REPLACE VIEW order_revenue AS

SELECT
    o.order_id,
    o.customer_id,
    o.customer_unique_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.delivery_performance,

    COALESCE(p.order_revenue, 0) AS order_revenue

FROM order_analysis o

LEFT JOIN (
    SELECT
        order_id,
        SUM(payment_value) AS order_revenue
    FROM order_payments
    GROUP BY order_id
) p
    ON o.order_id = p.order_id;
