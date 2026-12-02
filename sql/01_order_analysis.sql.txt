
-- =====================================================
-- Project: Olist Customer Retention Analysis
-- Script: 01 - Order Analysis
-- Purpose:
-- 1. Combine order and customer information.
-- 2. Calculate delivery delay in days.
-- 3. Validate delivery timelines.
-- 4. Classify delivery performance using calendar dates.
-- =====================================================

CREATE OR REPLACE VIEW order_analysis AS

SELECT
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    -- Calculate delivery delay in days
    CASE
        WHEN o.order_delivered_customer_date IS NOT NULL
         AND o.order_estimated_delivery_date IS NOT NULL
        THEN EXTRACT(
            EPOCH FROM (
                o.order_delivered_customer_date
                - o.order_estimated_delivery_date
            )
        ) / 86400.0
        ELSE NULL
    END AS delivery_delay_days,

    -- Validate delivery timeline
    CASE
        WHEN o.order_delivered_customer_date IS NULL
          OR o.order_estimated_delivery_date IS NULL
            THEN 'Missing delivery date'

        WHEN o.order_delivered_customer_date
             < o.order_purchase_timestamp
            THEN 'Invalid: Before purchase'

        WHEN o.order_approved_at IS NOT NULL
         AND o.order_delivered_customer_date
             < o.order_approved_at
            THEN 'Flagged: Before approval'

        ELSE 'Valid delivery timeline'
    END AS delivery_timeline_status,

    -- Classify delivery using calendar dates
    CASE
        WHEN o.order_delivered_customer_date IS NULL
          OR o.order_estimated_delivery_date IS NULL
            THEN 'Unknown'

        WHEN o.order_delivered_customer_date::date
             < o.order_estimated_delivery_date::date
            THEN 'Early'

        WHEN o.order_delivered_customer_date::date
             = o.order_estimated_delivery_date::date
            THEN 'On time'

        ELSE 'Late'
    END AS delivery_performance

FROM orders o

LEFT JOIN customers c
    ON o.customer_id = c.customer_id;
