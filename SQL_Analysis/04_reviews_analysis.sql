-- ANALYSIS 5: Customer reviews and delivery delays

SELECT
    CASE
        WHEN o.order_delivered_customer > o.order_estimated_delivery
            THEN 'Late'
        ELSE 'On time'
    END AS delivery_status,

    COUNT(*) AS review_count,

    ROUND(
        AVG(r.review_score)::numeric,
        2
    ) AS average_review_score

FROM orders o

INNER JOIN order_reviews r
    ON o.order_id = r.order_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer IS NOT NULL
  AND o.order_estimated_delivery IS NOT NULL
  AND r.review_score IS NOT NULL

GROUP BY 1
ORDER BY 1;
