/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'DataWarehouseAnalytics' after checking if it already exists.
    If the database exists, it is dropped and recreated. Additionally, this script creates a schema called gold

WARNING:
    Running this script will drop the entire 'DataWarehouseAnalytics' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.

Note:
    The BULK INSERT paths point to 'C:\sql\sql-data-analytics-project\01_datasets\csv-files\'.
    Change them to the folder where you saved the CSV files.
*/

-- Create Schema
CREATE SCHEMA gold;

-- Create Tables (using PostgreSQL data types)
CREATE TABLE gold.dim_customers(
    customer_key int,
    customer_id int,
    customer_number varchar(50),
    first_name varchar(50),
    last_name varchar(50),
    country varchar(50),
    marital_status varchar(50),
    gender varchar(50),
    birthdate date,
    create_date date
);

CREATE TABLE gold.dim_products(
    product_key int,
    product_id int,
    product_number varchar(50),
    product_name varchar(50),
    category_id varchar(50),
    category varchar(50),
    subcategory varchar(50),
    maintenance varchar(50),
    cost int,
    product_line varchar(50),
    start_date date
);

CREATE TABLE gold.fact_sales(
    order_number varchar(50),
    product_key int,
    customer_key int,
    order_date date,
    shipping_date date,
    due_date date,
    sales_amount int,
    quantity smallint,
    price int
);

-- Load Data 
TRUNCATE TABLE gold.dim_customers;
COPY gold.dim_customers 
FROM '/home/haydar/dataProject/Analytic_project/dataset/gold.dim_customers.csv' 
DELIMITER ',' 
CSV HEADER;

TRUNCATE TABLE gold.dim_products;
COPY gold.dim_products 
FROM '/home/haydar/dataProject/Analytic_project/dataset/gold.dim_products.csv' 
DELIMITER ',' 
CSV HEADER;

TRUNCATE TABLE gold.fact_sales;
COPY gold.fact_sales 
FROM '/home/haydar/dataProject/Analytic_project/dataset/gold.fact_sales.csv' 
DELIMITER ',' 
CSV HEADER;


