-- ANALYSIS 7: Top 10 product categories by sales value

SELECT
    COALESCE(
        pt.category_translation,
        p.product_category,
        'Unknown'
    ) AS category,

    COUNT(*) AS items_sold,

    ROUND(SUM(oi.price)::numeric, 2) AS total_sales,

    ROUND(AVG(oi.price)::numeric, 2) AS avg_item_price

FROM order_items oi

INNER JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN product_translation pt
    ON p.product_category = pt.category

GROUP BY 1
ORDER BY total_sales DESC
LIMIT 10;