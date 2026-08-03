-- Business Goal: Identify churned single-order users acquired in January 2025 who never returned.
with one_time_jan_order as(
select customer_code,
	   date_trunc('month',placed_at)as order_month
from orders
where date_trunc('month',placed_at)::date='2025-01-01'
group by customer_code,
	   date_trunc('month',placed_at)
having count(*)=1
)
select count(customer_code) as users
from one_time_jan_order ot
where  not exists(select 1 from orders o where o.customer_code=ot.customer_code and  o.placed_at::date>'2025-01-31') 
/*
or using not in if customer_code is not null
select customer_code
from one_time_jan_order
where customer_code not in(select customer_code from orders where placed_at::date>'2025-01-31')
*/
