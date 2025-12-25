use bai_01;
-- bài 3
-- Tính tổng doanh thu theo từng ngày
select order_date, sum(total_amount) as total_revenue
from Orders
group by order_date;

-- Tính số lượng đơn hàng theo từng ngày
select order_date,count(order_id) as total_orders
from Orders
group by order_date;

-- Chỉ hiển thị các ngày có doanh thu > 10.000.000
select order_date,sum(total_amount) as total_revenue
from Orders
group by order_date
having sum(total_amount) > 10000000;
