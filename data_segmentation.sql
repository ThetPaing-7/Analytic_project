

/* Segmentation analysis 
Segment cost into range and compare by product 
*/


WITH price_range as(
    SELECT product_key,
    product_id, cost,
    CASE 
        WHEN cost < 100 THEN 'below 100'
        WHEN cost BETWEEN 100 AND 500 THEN '100-500'
        ELSE 'above 500'
    END cost_range
    FROM gold.dim_products
)
SELECT cost_range,
COUNT(product_key) FROM price_range
GROUP BY cost_range
ORDER BY cost_range;


/*Group customers into three segments based on their spending behavior:
    - VIP: Customers with at least 12 months of history and spending more than €5,000.
    - Regular: Customers with at least 12 months of history but spending €5,000 or less.
    - New: Customers with a lifespan less than 12 months.
And find the total number of customers by each group
*/


WITH customer_segmentation AS(
    SELECT customer_key,
    SUM(sales_amount) as total_sales,
MAX(order_date) as last_order_date,
MIN(order_date) as first_order_date,
(EXTRACT(YEAR FROM AGE(MAX(order_date),MIN(order_date)))) * 12 +
 EXTRACT(MONTH FROM AGE(MAX(order_date),MIN(order_date))) as month_history
FROM gold.fact_sales
GROUP BY customer_key
)
SELECT 
customer_type, count(customer_key) as coustomer_count
FROM
(
SELECT
customer_key,
CASE 
    WHEN total_sales >= 5000 AND month_history >= 12 THEN 'VIP'
    WHEN total_sales <= 5000 AND month_history >= 12 THEN 'Regular'
    ELSE  'New'
END as customer_type
FROM customer_segmentation
)
GROUP BY customer_type
ORDER BY customer_type 