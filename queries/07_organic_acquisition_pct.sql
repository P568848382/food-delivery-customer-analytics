-- Business Goal: Compute the proportion of January 2025 acquisitions who completed their first order without any promo incentive.
with jan_acquisition_cohort as(
select *,
	   row_number()over(partition by customer_code order by placed_at)as order_seq
from orders
where placed_at::date<='2025-01-31'
)
select count(distinct case when order_seq=1 and promo_code_name is null then customer_code end)*100.0/count(distinct customer_code) as pct_customers
from jan_acquisition_cohort;
