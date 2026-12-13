-- Business Goal: Target dormant users with no orders in the last 7 days who were acquired $\ge 1$ month ago via a promo offer.
--Sol 1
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
--Sol2:-
with first_and_last_orders as(
select 
  customer_code,
  min(placed_at::date) as first_order_date,
  max(placed_at::date)as last_order_date
from orders 
group by customer_code
)
select
  fl.*,
  o.Promo_code_Name as first_order_promo
from first_and_last_orders fl
join orders o
on fl.customer_code=o.customer_code and fl.first_order_date=o.placed_at::date  --to check first_order_date bought from promo or not
where last_order_date<(select max(placed_at::date) - interval '7 days' from orders) 
and first_order_date < (select max(placed_at::date) - interval '1 month' from orders)
and o.promo_code_name is not null;
