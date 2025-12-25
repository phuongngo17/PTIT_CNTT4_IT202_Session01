use bai_01;

insert into orders (order_id, customer_id, order_date, total_amount) values
(1, 1, '2025-01-05', 1500000),
(2, 1, '2025-01-10', 900000),
(3, 2, '2025-01-06', 2300000),
(4, 2, '2025-01-20', 1200000),
(5, 3, '2025-01-12', 3200000),
(6, 4, '2025-01-15', 1800000);

select * from customers
where customer_id in (
    select customer_id from orders
    group by customer_id
    having sum(total_amount) > (
        select avg(total_customer)
        from (
            select sum(total_amount) as total_customer
            from orders
            group by customer_id
        ) t
    )
);
