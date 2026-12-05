-- ANALYSIS 3: Delivery performance

SELECT
    COUNT(*) AS delivered_orders,
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM
                (order_delivered_customer - order_purchase)
            ) / 86400
        )::numeric, 2
    ) AS avg_delivery_days,

    ROUND(
        AVG(
            EXTRACT(EPOCH FROM
                (order_estimated_delivery - order_delivered_customer)
            ) / 86400
        )::numeric, 2
    ) AS avg_days_before_estimate

FROM orders
WHERE order_status = 'delivered'
  AND order_purchase IS NOT NULL
  AND order_delivered_customer IS NOT NULL
  AND order_estimated_delivery IS NOT NULL;
  -- ANALYSIS 4: On-time versus late deliveries

SELECT
    COUNT(*) AS total_deliveries,

    COUNT(*) FILTER (
        WHERE order_delivered_customer <= order_estimated_delivery
    ) AS on_time_deliveries,

    COUNT(*) FILTER (
        WHERE order_delivered_customer > order_estimated_delivery
    ) AS late_deliveries,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE order_delivered_customer > order_estimated_delivery
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_percentage

FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer IS NOT NULL
  AND order_estimated_delivery IS NOT NULL;