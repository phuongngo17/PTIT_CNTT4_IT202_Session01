use bai_01;

insert into orders (order_id, customer_id, order_date, total_amount) values
(108, 1, '2024-06-01', 1500000),
(109, 2, '2024-06-02', 2500000),
(110, 3, '2024-06-03', 1000000),
(111, 1, '2024-06-04', 3500000),
(112, 4, '2024-06-05', 2000000);

select * from orders
where total_amount > (select avg(total_amount) from orders);
