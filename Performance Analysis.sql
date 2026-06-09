/* Analyze the yearly performance of the products by comparing each product's sales
to both it's average sales performance and previous year sales */

use DataWarehouseanalytics2;

with yearly_product_sales as
(
select 
	year(f.order_date) as order_year,
	p.product_name,
	sum(f.sales_amount) as current_sales
from [gold.fact_sales] f
left join [gold.dim_products] P
ON f.product_key = p.product_key
where f.order_date is not null
group by year(f.order_date), p.product_name
)

SELECT
    order_year,
    product_name,
    current_sales,
    AVG(current_sales) OVER (PARTITION BY product_name) AS avg_sales,
    current_sales - AVG(current_sales) OVER (PARTITION BY product_name) AS diff_avg,
    CASE
        WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) > 0
        THEN 'Above Avg'
        WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) < 0
        THEN 'Below Avg'
        ELSE 'Avg'
    END AS avg_change,
-- Year-over-year Analysis (YOY)
    lag(current_sales) over (partition by product_name order by order_year) py_sales,
    current_sales - lag(current_sales) over (partition by product_name order by order_year) as diff_py,
    CASE
        WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) > 0
        THEN 'Increase'
        WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) < 0
        THEN 'Decrease'
        ELSE 'No Change'
    END AS py_change
FROM yearly_product_sales
ORDER BY product_name, order_year;
