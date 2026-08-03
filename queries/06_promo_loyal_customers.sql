-- Business Goal: Isolate repeat customers who place orders exclusively with promo codes (High Discount Sensitivity).
select customer_code,
	   count(*)as no_of_orders,
	   count(case when promo_code_name is null then 1 end)
from orders
group by customer_code
having count(*)>1 and count(case when promo_code_name is null then 1 end)=0; --Get customers with > 1 order who have exactly 0 orders where the promo code was NULL.
--or 
select customer_code,
	   count(*)as no_of_orders,
	   count(promo_code_name)as promo_orders
from orders
group by customer_code
having count(*)=count(promo_code_name) and count(*)>1;
