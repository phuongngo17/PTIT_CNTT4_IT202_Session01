drop database bai_01;
create database bai_01;
use bai_01;
 create table customers (
	customer_id int primary key auto_increment,
    full_name varchar(255) not null,
    email varchar(255) not null 
);
create table orders(
	order_id int auto_increment,
    customer_id int,
    order_date date not null,
    total_amount varchar(255) not null,
    primary key(order_id,customer_id),
    foreign key(customer_id) references customers(customer_id)
);
insert into customers (customer_id, full_name, email) values
(1, 'Nguyễn Văn An', 'an@gmail.com'),
(2, 'Trần Thị Bình', 'binh@gmail.com'),
(3, 'Lê Văn Cường', 'cuong@gmail.com'),
(4, 'Phạm Thị Dung', 'dung@gmail.com'),
(5, 'Hoàng Văn Em', 'em@gmail.com'),
(6, 'Vũ Thị Hoa', 'hoa@gmail.com'),
(7, 'Đỗ Văn Khoa', 'khoa@gmail.com');

insert into orders (order_id, customer_id, order_date, total_amount) values
(101, 1, '2025-01-05', 1500000),
(102, 2, '2025-01-06', 2300000),
(103, 1, '2025-01-10', 900000),
(104, 3, '2025-01-12', 3200000),
(105, 5, '2025-01-15', 1800000),
(106, 6, '2025-01-18', 2500000),
(107, 2, '2025-01-20', 1200000);

select * from customers where customer_id in 
(select customer_id from orders);

-- mở rộng: đưa thêm thông tin tổng số đơn hàng của mỗi khách hàng
-- c1: join thông thường
select c.*, count(od.order_id) as 'tổng số đơn hàng' from customer c 
join orders od on c.customer_id = od.customer_id
group by c.customer_id;

-- truy vấn lồng
select * , (select count(order_id) from orders where customer_id = customers.customer_id)
