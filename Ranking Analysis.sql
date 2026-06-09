use DataWarehouseanalytics2
-- Which 5 products generate the highest revenue
SELECT TOP 5
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_products] p
    ON p.product_key = f.product_key
GROUP BY p.product_name
ORDER BY total_revenue DESC;


-- by Window function
SELECT * 
FROM( 
    select 
    p.product_name,
    SUM(f.sales_amount) AS total_revenue,
    row_number() over (order by sum(f.sales_amount) desc) as rank_products
    FROM [gold.fact_sales] f
    LEFT JOIN [gold.dim_products] p
    ON p.product_key = f.product_key
    GROUP BY p.product_name
    ) t
where rank_products <= 5

-- What are the 5 worst performing products in terms of sales?
SELECT TOP 5
    p.product_name,
    SUM(f.sales_amount) AS total_revenue
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_products] p
    ON p.product_key = f.product_key
GROUP BY p.product_name
ORDER BY total_revenue;

-- Find the top 10 customers who have generated the highest revenue

SELECT
    c.customer_key,
    c.first_name,
    c.last_name,
    SUM(f.sales_amount) AS total_revenue
FROM [gold.fact_sales] f
LEFT JOIN [gold.dim_customers] c
    ON c.customer_key = f.customer_key
GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY total_revenue DESC;