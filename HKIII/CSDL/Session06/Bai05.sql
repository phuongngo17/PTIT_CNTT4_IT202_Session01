use bai_01;
select cs.customer_id,cs.full_name,
count(od.order_id) as total_orders,
sum(od.total_amount) as total_spent,
avg(od.total_amount) as avg_order_value
from Customer cs
join Orders od on cs.customer_id = od.customer_id
where od.status = 'completed'
group by cs.customer_id, cs.full_name
having count(od.order_id) >= 3 and sum(od.total_amount) > 10000000
order by total_spent desc;
