
-- Runing total by month
SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER(PARTITION BY order_date ORDER BY order_date) as running_total_sales
    FROM
(
SELECT TO_CHAR(DATE_TRUNC('month',order_date),'YYYY-MM-DD') AS order_date,
SUM(sales_amount) as total_sales
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATE_TRUNC('month',order_date)
ORDER BY DATE_TRUNC('month',order_date)
);



-- Running total by year
SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER(PARTITION BY order_date ORDER BY order_date) as running_total_sales
    FROM
(
SELECT TO_CHAR(DATE_TRUNC('year',order_date),'YYYY-MM-DD') AS order_date,
SUM(sales_amount) as total_sales
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATE_TRUNC('year',order_date)
ORDER BY DATE_TRUNC('year',order_date)
);


SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER(PARTITION BY order_date ORDER BY order_date) as running_total_sales,
    AVG(avg_sales) OVER(PARTITION BY order_date ORDER BY order_date) as moving_average
    FROM
(
SELECT TO_CHAR(DATE_TRUNC('year',order_date),'YYYY-MM-DD') AS order_date,
SUM(sales_amount) as total_sales,
ROUND(AVG(price),1) as avg_sales
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATE_TRUNC('year',order_date)
ORDER BY DATE_TRUNC('year',order_date)
)
