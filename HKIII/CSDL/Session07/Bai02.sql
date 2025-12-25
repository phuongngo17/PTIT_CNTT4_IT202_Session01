use bai_01;
create table products(
	id int primary key,
    product_name varchar(255) not null,
    price decimal(10,2) not null
);

create table order_items(
	order_id int,
    product_id int,
    quantity int not null,
    primary key(order_id,product_id),
	foreign key(order_id) references orders(order_id),
    foreign key(product_id) references products(product_id)
);

insert into products (product_id,product_name, price) values	
(1, 'Laptop Dell', 15000000),
(2, 'Chuột Logitech', 350000),
(3, 'Bàn phím cơ', 2200000),
(4, 'Màn hình Samsung', 4200000),
(5, 'Tai nghe Sony', 1800000),
(6, 'Webcam Logitech', 950000),
(7, 'USB 64GB', 250000);

insert into order_items (order_id, product_id, quantity) values
(101, 1, 1),
(101, 2, 2),
(102, 3, 1),
(103, 1, 4),
(104, 5, 3),
(105, 6, 2);

select * from products
where product_id in (select product_id from order_items);