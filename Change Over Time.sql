-- Analyze sales performance over time
use DataWarehouseanalytics2
select 
month(order_date) as order_month,
year(order_date) as order_year,
sum(sales_amount) as total_sales,
count( distinct customer_key) as total_customers,
sum(quantity) as total_quantity
from [gold.fact_sales]
where order_date is not null
group by month(order_date), year(order_date)
order by month(order_date), year(order_date)
 
-- with datetrunc() function
select 
FORMAT(order_date, 'yyyy-MMM') as order_date,
sum(sales_amount) as total_sales,
count( distinct customer_key) as total_customers,
sum(quantity) as total_quantity
from [gold.fact_sales]
where order_date is not null
group by FORMAT(order_date, 'yyyy-MMM')
order by FORMAT(order_date, 'yyyy-MMM')