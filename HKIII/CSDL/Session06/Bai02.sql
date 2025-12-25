use bai_01;
-- bài 2
-- Bổ sung cột tổng tiền vào bảng đơn hàng (orders)
alter table Orders add total_amount decimal(10,2);
-- Sửa lại thông tin dữ liệu trong bảng thêm dữ liệu 
update Orders
set total_amount = 
    case order_id
        when 101 then 2500000
        when 102 then 1800000
        when 103 then 3200000
        when 104 then 1500000
        when 105 then 4200000
    end
    where order_id in (101, 102, 103, 104, 105);

-- Hiển thị tổng tiền mà mỗi khách hàng đã chi tiêu
select cs.customer_id,cs.full_name,sum(od.total_amount) as total_spent
from Customer cs
join Orders od on cs.customer_id = od.customer_id
where od.status = 'completed'
group by cs.customer_id, cs.full_name;

-- Hiển thị giá trị đơn hàng cao nhất của từng khách
select cs.customer_id, cs.full_name,max(od.total_amount) as max_order_value
from Customer cs
join Orders od on cs.customer_id = od.customer_id
where od.status = 'completed'
group by cs.customer_id , cs.full_name;

-- Sắp xếp danh sách khách hàng theo tổng tiền giảm dần
select cs.customer_id, cs.full_name,sum(od.total_amount) as total_spent
from Customer cs
join Orders od on cs.customer_id = od.customer_id
where od.status = 'completed'
group by cs.customer_id, cs.full_name
order by total_spent desc;