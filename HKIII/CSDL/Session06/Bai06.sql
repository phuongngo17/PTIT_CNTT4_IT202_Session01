use bai_01;
select pd.product_name,sum(oti.quantity) as total_quantity_sold, sum(oti.quantity * pd.price) as total_revenue, avg(pd.price) as avg_price
from Products pd
join Order_items oti on pd.product_id = oti.product_id
group by pd.product_id, pd.product_name
having sum(oti.quantity) >= 10
order by total_revenue desc
limit 5;
