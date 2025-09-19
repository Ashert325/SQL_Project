WITH customer_ltv AS (
	SELECT
		customerkey,
		full_name,
		sum(net_revenue) AS total_cust_ltv
	FROM
		cohort_analysis ca
	GROUP BY
		customerkey,
		full_name
),
customer_segments AS (
	SELECT
		PERCENTILE_CONT(0.25) WITHIN GROUP(ORDER BY total_cust_ltv) AS percentile_25th_ltv,
		PERCENTILE_CONT(0.75) WITHIN GROUP(ORDER BY total_cust_ltv) AS percentile_75th_ltv
	FROM
		customer_ltv
),
segment_values AS (
	SELECT
		c.*,
		CASE
			WHEN c.total_cust_ltv < cs.percentile_25th_ltv THEN 'Low-Value'
			WHEN c.total_cust_ltv <= cs.percentile_75th_ltv THEN 'Mid-Value'
			ELSE 'High-Value'
		END AS customer_segment
	FROM
		customer_ltv c,
		customer_segments cs
)

SELECT customer_segment, count(customer_segment)
FROM segment_values
GROUP BY customer_segment