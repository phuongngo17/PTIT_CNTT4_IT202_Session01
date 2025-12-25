use bai_01;

insert into customers (customer_id, full_name, email) values
(1, 'Nguyễn Văn An', 'an@gmail.com'),
(2, 'Trần Thị Bình', 'binh@gmail.com'),
(3, 'Lê Văn Cường', 'cuong@gmail.com'),
(4, 'Phạm Thị Dung', 'dung@gmail.com'),
(5, 'Hoàng Văn Em', 'em@gmail.com');

insert into orders (order_id, customer_id, order_date, total_amount) values
(113, 1, '2025-01-05', 1500000),
(114, 1, '2025-01-10', 900000),
(115, 2, '2025-01-06', 2300000),
(116, 3, '2025-01-12', 3200000),
(117, 5, '2025-01-15', 1800000),
(118, 2, '2025-01-20', 1200000);

select customer_id , full_name,email,(select count(customer_id) from orders where customer_id = customers.customer_id)
from customers;