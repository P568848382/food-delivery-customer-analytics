-- Business Goal: Identify customers eligible for a personalized reward trigger on their every $3^{\text{rd}}$ order based on current-day activity.
with order_seq as(
select *,
	   row_number()over(partition by customer_code order by placed_at)as order_no
from orders 
)
select customer_code,
	   order_no
from order_seq
where order_no%3=0 and placed_at::date=(select max(placed_at)::date as current_date from orders);
