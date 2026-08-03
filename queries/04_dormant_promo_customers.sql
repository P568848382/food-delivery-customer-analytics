-- Business Goal: Target dormant users with no orders in the last 7 days who were acquired $\ge 1$ month ago via a promo offer.
with ranked_orders as(
select customer_code,
	   placed_at,
	   promo_code_name,
	   max(placed_at)over(partition by customer_code )as last_order,
	   min(placed_at)over(partition by customer_code )as first_order,
	   row_number()over(partition by customer_code order by placed_at)as rn
from orders
),
dataset_max_date as(
select max(placed_at)::date as max_date from orders
)
select ro.*
from ranked_orders ro
cross join dataset_max_date dmd
where 	ro.rn=1 
	and ro.promo_code_name is not null
	and ro.last_order<dmd.max_date - interval '7 days'
	and ro.first_order <=dmd.max_date - interval '1 month';
