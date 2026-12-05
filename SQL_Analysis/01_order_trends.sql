-- ANALYSIS 1: Yearly order trends
SELECT
    EXTRACT(YEAR FROM order_purchase)::int AS year,
    COUNT(*) AS order_count
FROM orders
WHERE order_purchase IS NOT NULL
GROUP BY 1
ORDER BY 1;


-- ANALYSIS 2: Monthly order trends
SELECT
    DATE_TRUNC('month', order_purchase)::date AS month,
    COUNT(*) AS order_count
FROM orders
WHERE order_purchase IS NOT NULL
GROUP BY 1
ORDER BY 1;