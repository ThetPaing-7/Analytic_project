/*
===============================================================================
Performance Analysis (Year-over-Year, Month-over-Month)
===============================================================================
Purpose:
    - To measure the performance of products, customers, or regions over time.
    - For benchmarking and identifying high-performing entities.
    - To track yearly trends and growth.

SQL Functions Used:
    - LAG(): Accesses data from previous rows.
    - AVG() OVER(): Computes average values within partitions.
    - CASE: Defines conditional logic for trend analysis.
===============================================================================
*/

/* Analyze the yearly performance of products by comparing their sales
to both the average sales performance of the product and the previous year's sales */

WITH yearly_product_sales as(
    SELECT TO_CHAR(f.order_date,'YYYY') as order_date, 
        SUM(f.sales_amount) as current_sales,
        p.product_name as product FROM
        gold.dim_products p
        LEFT JOIN gold.fact_sales f
        ON p.product_key = f.product_key
        WHERE f.order_date IS NOT NULL
        GROUP BY TO_CHAR(f.order_date,'YYYY'),product
)
SELECT 
    product,
    order_date,
    current_sales,
    ROUND(AVG(current_sales) OVER(PARTITION BY product )) as avg_sales,
    current_sales - ROUND(AVG(current_sales) OVER(PARTITION BY product )) as diff_avg,
    CASE 
        WHEN current_sales - ROUND(AVG(current_sales) OVER(PARTITION BY product )) > 0  THEN 'over_avg'  
        WHEN current_sales - ROUND(AVG(current_sales) OVER(PARTITION BY product )) < 0 THEN  'below_avg'
        ELSE 'average'  
    END as avg_change,
    LAG(current_sales) OVER (PARTITION BY product ORDER BY order_date) as py_sales,
    current_sales - LAG(current_sales) OVER (PARTITION BY product ORDER BY order_date) as diff_py,
    CASE  
        WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product ORDER BY order_date) > 0 THEN 'Increase'
        WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product ORDER BY order_date) < 0 THEN 'Decrease'
        ELSE 'No change'
    END as py_change
FROM yearly_product_sales;