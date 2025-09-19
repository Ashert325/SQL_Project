WITH last_customer_purchase AS (
SELECT 
customerkey,
full_name,
orderdate,
row_number() over(PARTITION BY ca.customerkey  ORDER BY ca.orderdate DESC) AS rn,
first_purchase_date,
cohort_year
FROM cohort_analysis ca 
),
churned_customers as (
SELECT customerkey, full_name, orderdate AS last_purchase_date,
CASE
	WHEN orderdate < (SELECT MAX(orderdate) FROM sales) - INTERVAL '6 months' THEN 'Churned'
	ELSE 'Active'
END AS customer_status,
cohort_year
FROM last_customer_purchase ast
WHERE ast.rn = 1 AND ast.first_purchase_date < (SELECT MAX(orderdate) FROM sales) - INTERVAL '6 months'
)

SELECT cohort_year, customer_status, 
count(customer_status) AS num_customer,
SUM(count(customer_status)) OVER(PARTITION BY cohort_year) AS total_number,
round((count(customer_status)*100) / SUM(count(customer_status)) over(PARTITION BY cohort_year), 2) AS customer_percentage
FROM churned_customers 
GROUP BY customer_status,cohort_year