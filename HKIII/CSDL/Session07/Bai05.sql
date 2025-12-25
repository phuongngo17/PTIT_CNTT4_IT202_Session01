use bai_01;
insert into customers (customer_id, full_name, email) values
(1, 'Nguyễn Văn An', 'an@gmail.com'),
(2, 'Trần Thị Bình', 'binh@gmail.com'),
(3, 'Lê Văn Cường', 'cuong@gmail.com'),
(4, 'Phạm Thị Dung', 'dung@gmail.com'),
(5, 'Hoàng Văn Em', 'em@gmail.com');

insert into orders (id, customer_id, order_date, total_amount) values
(119, 1, '2025-01-05', 1500000),
(120, 1, '2025-01-10', 900000),
(121, 2, '2025-01-06', 2300000),
(122, 2, '2025-01-20', 1200000),
(123, 3, '2025-01-12', 3200000),
(124, 5, '2025-01-15', 1800000);

select *, (select sum( total_amount)from orders where customer_id = customers.customer_id) as total_money from customers 
where customer_id in (
	select customer_id from orders
    group by customer_id
    having sum(total_amount) = (
			select max(total_money) from (
			select sum(total_amount) as total_money from orders
			group by customer_id)t)
);