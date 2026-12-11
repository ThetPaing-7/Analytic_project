/* Propotional analysis
Analyze which measure contribute to the whole part measure */

WITH category_sales as(

SELECT p.category, SUM(s.sales_amount) as total_sales
FROM gold.dim_products p
LEFT JOIN gold.fact_sales s ON
p.product_key = s.product_key
WHERE s.sales_amount IS NOT NULL
GROUP BY p.category
)
SELECT category, total_sales,
CONCAT(ROUND((total_sales / SUM(total_sales) OVER()) * 100,1),'%')
FROM category_sales



