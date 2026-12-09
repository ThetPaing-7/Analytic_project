
-- total sales by order date
SELECT order_date,
SUM(sales_amount) as total_Sales FROM
gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY order_date
ORDER BY order_date;


-- total sales by Year
SELECT 
DATE_PART('year',order_date) as order_year,
SUM(sales_amount) as total_Sales FROM
gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY order_year
ORDER BY order_year;


-- Total sales by years and month with customers and total_quantity
SELECT 
DATE_PART('year',order_date) as order_year,
TO_CHAR(order_date, 'Mon') as order_month,
SUM(sales_amount) as total_Sales,
COUNT(DISTINCT customer_key) as total_customer,
SUM(quantity) as total_quantity FROM
gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY order_year,order_month
ORDER BY order_year,order_month DESC;


-- Total sales by years and month with customers and total_quantity
SELECT 
DATE_TRUNC('month', order_date) as order_date,
SUM(sales_amount) as total_Sales,
COUNT(DISTINCT customer_key) as total_customer,
SUM(quantity) as total_quantity FROM
gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY DATE_TRUNC('month', order_date) DESC;


-- Total sales by years and month with customers and total_quantity
SELECT 
DATE_TRUNC('year', order_date) as order_date,
SUM(sales_amount) as total_Sales,
COUNT(DISTINCT customer_key) as total_customer,
SUM(quantity) as total_quantity FROM
gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATE_TRUNC('year', order_date)
ORDER BY DATE_TRUNC('year', order_date) DESC;

-- With custom format

SELECT 
TO_CHAR(order_date,'yyyy-MM') as order_date,
SUM(sales_amount) as total_Sales,
COUNT(DISTINCT customer_key) as total_customer,
SUM(quantity) as total_quantity FROM
gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY TO_CHAR(order_date,'yyyy-MM')
ORDER BY TO_CHAR(order_date,'yyyy-MM') DESC;
