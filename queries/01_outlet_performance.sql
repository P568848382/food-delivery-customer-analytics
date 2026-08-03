--Business Goal: Identify top-performing restaurant partners per cuisine without relying on standard LIMIT constraints (to retain tied rankings cleanly).

with cuisine_type as(
select cuisine,
	   restaurant_id,
	   count(order_id)as no_of_orders
from orders
group by cuisine,restaurant_id
)
select cuisine,
	    restaurant_id,
		no_of_orders
from(
select * ,	
	   dense_rank()over(partition by cuisine order by no_of_orders desc )as rnk
from cuisine_type
)
where rnk<=3;
--Key Insight:* BURGER99 (American) and PIZZA123 (Italian) lead as key revenue drivers in their respective categories.
