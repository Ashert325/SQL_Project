SELECT
	ca.cohort_year,
	count(DISTINCT ca.customerkey) AS total_customers,
	sum(ca.net_revenue) AS total_revenue,
	sum(ca.net_revenue)/ count(DISTINCT ca.customerkey) AS customer_revenue
FROM
	cohort_analysis ca
WHERE
	ca.orderdate = ca.first_purchase_date
GROUP BY
	cohort_year
	
	
