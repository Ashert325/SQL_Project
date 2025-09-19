# SQL code - Sales Analysis


## Overview
Analysis of customers in three ways: who brings the most value, how cohorts behave over time, and which customers are still active vs churned. This for an e-commerce company to help improve customer retention and maximize revenue.

## Business Questions
1. **Customer Segmentation:** Who are our most valuable customers?
2. **Cohort Analysis:** How different groups of customers generate revenue for the business?
3. **Customer Retention:** Which customers haven't purchased recently?

## Analysis Approach

### 1. Customer Segmentation
- Catergorised customers based on their total lifetime value
- Segmented customers into 3 groups based on their LTV; High, Mid and Low value
- Calculated the metrics like total revenue and total number of customers in each cohort.

Query:  [1_cust_segmentation.sql](/1_cust_segmentation.sql)

***Visualization:***

![Customer Segmentation](/images/output%20(1).png)

***Key Findings:***
- 25% of customers are High Value (producing about 66% of the total net revenue)
- 50% of customers are Mid Value (producing 32% of the total net revenue)
- 25% of customers are Low Value (producing 2% of the total net revenue)

***Business Insights:***
- Having a look at the number of customers within each segment, the main priority would be moving the mid value customers to High value because the mid and high value customers make up 98% of the total net revenue. 
- Additionaly, setting up marketing campaigns and price-sensitive promotions for our low value customers.

***Strategic Recommendations:***
- We should focus more on bringing the mid-value customers over to high value customers by bringing in personalised promotions or bring in "Most Popular" recommendations based on the high-value customers. 

- For the high value customers we should focus on customer retention as having even one customer leave could have a significant impact on net revenue.



### 2. Cohort Analysis
- Tracked revenue and customer count per cohort
- The cohorts were grouped by year of the customer's first purchase
- Analysed customer retention at a cohort level

Query: [2_cohort_analysis.sql](/2_cohort_analysis.sql)

***Visualization:***

![Cohort Analysis](/images/output.png)

***Key Findings:***
- This bar chart shows a decrease over time of the revenue per customer
    - 2022 to 2024 are showing a gradual decrease than earlier cohorts.
    - Although net revenue is increasing, this is possibly due to the growing customer base, which does not reflect each customer's value.


***Business Insights:***
- In 2022 we saw a drop in the number of customers acquired, which is a cause of concern as this has carried forward year after year.

- With both lowering LTV and decreasing customer acquisition, the company is facing a potential revenue decline. 

***Strategic Recommendations:*** 
- We should more closely monitor the lifetime value (LTV) of customers across cohorts to make sure that we don't confuse higher total revenue with lower quality customers long term.


### 3. Customer Retention
- Analysed the last few year's purchase patterns
- Looked at customers that were at risk of churning
- Calculated customer specific metrics

Query: [3_retention_analysis.sql](/3_retention_analysis.sql)

***Visualization:***

![Retention Analysis](/images/output%20(2).png)

***Key Findings:***

- Overall retention is low with roughly 9% Active and 91% Churned across 46,913 customers.

- The trend follows a fairly flat retention rate of (8~10%). However, there is a gentle improvement into 2021-2023 after the lows in 2020.

- Large cohorts like between 2018–2019 still have many churned customers (6.7k–7.1k) to win-back.

***Business Insights:***

- Retention being as low as 9-10%, growth is being primarily driven by acquisition rather than loyalty. This brings in risks of volatile revenue and CAC dependency.

- Looking at the bar chart, 2018 retains better than 2019 despite being bigger suggesting onboarding and acquisition quality matter.

***Strategic Recommendations:*** 

- Help re-engage high-value churned customers by focusing on targeted campaigns rather than taking on broad retention efforts, so that when we bring back our valuable users we would bring in a higher ROI.

- Start focusing on early and ongoing engagements and loyalty strategies, including onboarding incentives for the first 2 years, loyalty rewards/points and personalised offers to win back customers.




## Technical Details
- **Database:** PostgreSQL
- **Analysis Tools:** PostgreSQL, DBeaver, PGadmin
- **Visualization:** ChatGPT