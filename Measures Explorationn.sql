
-- Find the Total Sales
SELECT SUM(sales_amount) AS total_quantity
FROM [gold.fact_sales];

-- Find how many items are sold
SELECT SUM(quantity) AS total_quantity
FROM [gold.fact_sales];

-- Find the average selling price
SELECT AVG(price) AS avg_price
FROM [gold.fact_sales];

-- Find the Total number of Orders
SELECT COUNT(order_number) AS total_orders
FROM [gold.fact_sales];

SELECT COUNT(DISTINCT order_number) AS total_orders
FROM [gold.fact_sales];

-- Find the total number of products
SELECT COUNT(product_name) AS total_products
FROM [gold.dim_products];

SELECT COUNT(DISTINCT product_name) AS total_products
FROM [gold.dim_products];

-- Find the total number of customers
select count(customer_key) as total_customers from [gold.dim_customers]

-- Find the total number of customers that has placed an order
select count(distinct customer_key) as total_customers from [gold.fact_sales]


-- Generate a report that shows all metrics of the business
SELECT 'Total Sales' AS measure_name,
       SUM(sales_amount) AS measure_value
FROM [gold.fact_sales]
UNION ALL
SELECT 'Total Quantity', SUM(quantity)
FROM [gold.fact_sales]

UNION ALL
SELECT 'Average Price', AVG(price)
FROM [gold.fact_sales]

UNION ALL
SELECT 'Total Nr. Orders', COUNT(DISTINCT order_number)
FROM [gold.fact_sales]

UNION ALL
SELECT 'Total Nr. Products', COUNT(product_name)
FROM [gold.dim_products]

UNION ALL
SELECT 'Total Nr. Customers', COUNT(customer_key)
FROM [gold.dim_customers] 