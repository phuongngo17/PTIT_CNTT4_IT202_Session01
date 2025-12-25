drop database bai_01;
create database bai_01;
use bai_01;
create table Customer(
	customer_id int primary key,
    full_name varchar(255) not null,
    city varchar(255) not null
);
create table Orders(
	order_id int primary key ,
    customer_id int,
    order_date date,
    status enum('pending', 'completed', 'cancelled'),
    foreign key(customer_id) references Customer(customer_id)
);

insert into Customer (customer_id, full_name, city) values
(1, 'Nguyễn Văn An', 'Hà Nội'),
(2, 'Trần Thị Bình', 'Hải Phòng'),
(3, 'Lê Văn Cường', 'Đà Nẵng'),
(4, 'Phạm Thị Dung', 'TP HCM'),
(5, 'Hoàng Văn Em', 'Cần Thơ');


insert into Orders (order_id, customer_id, order_date, status) values
(101, 1, '2025-01-01', 'completed'),
(102, 1, '2025-01-05', 'pending'),
(103, 2, '2025-01-07', 'completed'),
(104, 3, '2025-01-10', 'cancelled'),
(105, 3, '2025-01-12', 'completed');

-- Hiển thị danh sách đơn hàng kèm tên khách hàng
select od.order_id,cs.full_name,od.order_date,od.status
from Orders od
join Customer cs on od.customer_id = cs.customer_id;

-- Hiển thị mỗi khách hàng đã đặt bao nhiêu đơn hàng
select cs.customer_id,cs.full_name,count(od.order_id) as 'Số đơn hàng'
from Customer cs
left join Orders od on cs.customer_id = od.customer_id
group by cs.customer_id, cs.full_name;

-- Chỉ hiển thị các khách hàng có ít nhất 1 đơn hàng
select cs.customer_id,cs.full_name,count(od.order_id) as 'Số đơn hàng'
from Customer cs
join Orders od on cs.customer_id = od.customer_id
group by cs.customer_id, cs.full_name
having count(od.order_id) >= 1;


