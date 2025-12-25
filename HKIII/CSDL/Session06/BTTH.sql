-- Câu 1.
-- Liệt kê danh sách các đơn hàng kèm theo tên khách hàng đã đặt đơn.
select od.order_id, cs.customer_name, od.order_date
from orders od
join customers cs on os.customer_id = cs.customer_id;

-- Câu 2.
-- Cho biết mỗi đơn hàng gồm những sản phẩm nào, kèm theo số lượng của từng sản phẩm.
select od.order_id, pd.product_name, oti.quantity
from orders od
join order_items oti on od.order_id = oti.order_id
join products pd on oti.product_id = pd.product_id
order by od.order_id;

-- Câu 3.
-- Tính tổng số đơn hàng hiện có trong hệ thống.
select count(*) as total_orders
from orders;

-- Câu 4.
-- Tính tổng doanh thu của toàn bộ hệ thống.
select sum(quantity * unit_price) as total_revenue
from order_items;

-- Câu 5.
-- Cho biết tổng tiền của mỗi đơn hàng.
select od.order_id, sum(oti.quantity * oti.unit_price) as order_total
from orders od
join order_items oti on od.order_id = oti.order_id
group by od.order_id;

-- Câu 6.
-- Cho biết tổng số tiền mà mỗi khách hàng đã chi tiêu.
select cs.customer_id, cs.customer_name, sum(oti.quantity * oti.unit_price) as total_spent
from customers cs
join orders od on cs.customer_id = od.customer_id
join order_items oti on od.order_id = oti.order_id
group by cs.customer_id, cs.customer_name;

-- Câu 7.
-- Tính doanh thu theo từng sản phẩm.
select pd.product_id, pd.product_name, sum(oti.quantity * oti.unit_price) as product_revenue
from products pd
join order_items oti on pd.product_id = oti.product_id
group by pd.product_id, pd.product_name;

-- Câu 8.
-- Liệt kê các khách hàng có tổng chi tiêu lớn hơn 5.000.000.
select cs.customer_id, cs.customer_name, sum(oti.quantity * oti.unit_price) as total_spent
from customers cs
join orders od on cs.customer_id = od.customer_id
join order_items oti on od.order_id = oti.order_id
group by cs.customer_id, cs.customer_name
having sum(oti.quantity * oti.unit_price) > 5000000;

-- Câu 9.
-- Liệt kê các sản phẩm có tổng số lượng bán ra lớn hơn 100.
select pd.product_id, pd.product_name, sum(oti.quantity) as total_quantity
from products pd
join order_items oti on pd.product_id = oti.product_id
group by pd.product_id, pd.product_name
having sum(oti.quantity) > 100;

-- Câu 10.
-- Cho biết các thành phố có số lượng đơn hàng lớn hơn 5.
select cs.city, COUNT(od.order_id) as total_orders
from customers cs
join orders od on cs.customer_id = od.customer_id
group by cs.city
having count(od.order_id) > 5;
