--Business Goal: Track daily customer acquisition trends from platform launch.
with first_purchase as(
select customer_code,
	   min(placed_at::date)as first_order_date
from orders
group by customer_code
order by first_order_date
)
select first_order_date,
	   count(*)as no_of_customers
from first_purchase
group by first_order_date
order by first_order_date;
