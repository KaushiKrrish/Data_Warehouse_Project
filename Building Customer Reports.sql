/*

=====================================================================

Customer Report

=====================================================================

Purpose:

    - This report consolidates key customer metrics and behaviors

Highlights:

1. Gathers essential fields such as names, ages, and transaction details.

2. Segments customers into categories (VIP, Regular, New) and age groups.

3. Aggregates customer-level metrics:
    - total orders
    - total sales
    - total quantity purchased
    - total products
    - lifespan (in months)

4. Calculates valuable KPIs:
    - recency (months since last order)
    - average order value
    - average monthly spend

=====================================================================
*/
create view [gold.report_customers] as
with base_query as
(
/* 1) Base Query: Retrieves core columns from tables */
select 
f.order_number, f.product_key, f.order_date, f.sales_amount, f.quantity,
c.customer_key, c.customer_number, c.first_name, c.last_name,
concat(c.first_name, ' ',c.last_name) as customer_name,
datediff(year, c.birthdate, getdate()) age
from [gold.fact_sales] f
left join [gold.dim_customers] c
ON c.customer_key = f.customer_key
where order_date is not null)

, customer_aggregation as (
SELECT
    customer_key,
    customer_number,
    customer_name,
    age,
    COUNT(DISTINCT order_number) AS total_orders,
    SUM(sales_amount) AS total_sales,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT product_key) AS total_products,
    MAX(order_date) AS last_order_date,
    DATEDIFF(month, MIN(order_date), MAX(order_date)) AS lifespan
from  base_query
group by customer_key,
    customer_number,
    customer_name,
    age
)
SELECT
    customer_key,
    customer_number,
    customer_name,
    age,

    CASE
        WHEN age < 20 THEN 'Under 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50 and above'
    END AS age_group,
    CASE
        WHEN lifespan >= 12 AND total_sales > 5000 THEN 'VIP'
        WHEN lifespan >= 12 AND total_sales <= 5000 THEN 'Regular'
        ELSE 'New'
    END as customer_segment,
        last_order_date,
        datediff(month, last_order_date, getdate()) as recency,
        total_orders,
        total_sales,
        total_quantity,
        total_products
        lifespan,
        case when total_sales = 0 then 0
            else total_sales/ total_orders 
            end as avg_order_value,

        case when lifespan = 0 then total_sales
        else total_sales/ total_orders 
        end as avg_monthly_spend
        from [customer_aggregation]

  select *
  from [gold.report_customers]
