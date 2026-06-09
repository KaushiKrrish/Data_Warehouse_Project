use DataWarehouseanalytics2;

-- Dimension Exploration
-- Explore all countries our customers come from.
select distinct country
from [gold.dim_customers];

-- Explore all categories "The Major divisons"
SELECT DISTINCT category, subcategory
from [gold.dim_products]

-- Date Exploration
-- Identify the earliest and latest dates of orders(timespan boundaries)
select 
min(order_date) as first_order_date,
max(order_date) as last_order_date
from [gold.fact_sales];

-- How many years of sales are available
select 
min(order_date) as first_order_date,
max(order_date) as last_order_date,
datediff(month, min(order_date), max(order_date)) as order_range_months
from [gold.fact_sales]

-- Find the yougest and oldest customer
select
min(birthdate) as oldest,
DATEDIFF(year, min(birthdate),getdate()) as oldest_age,
max(birthdate) as youngest,
DATEDIFF(year, max(birthdate),getdate()) as youngest_age
from [gold.dim_customers];
