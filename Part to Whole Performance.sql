-- Which categories contribute the most to overall sales?

use DataWarehouseanalytics2;
WITH category_sales AS (
    SELECT
        category,
        SUM(sales_amount) AS total_sales
    FROM [gold.fact_sales] f
    LEFT JOIN [gold.dim_products] p
        ON p.product_key = f.product_key
    GROUP BY category
)

SELECT
    category,
    total_sales,
    sum(total_sales) over () overall_sales,
    concat(round((cast (total_sales as float) / sum(total_sales) over ()) * 100,2), '%') AS percentage_of_total
FROM category_sales
order by total_sales desc;