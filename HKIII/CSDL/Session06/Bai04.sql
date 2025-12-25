use bai_01;

create table Products (
	product_id int primary key,
    product_name varchar(255) not null,
    price decimal(10,2) not null
);
 create table Order_items (
	order_id int,
    product_id int,
    quantity int not null,
    primary key(order_id,product_id),
    foreign key(order_id) references Orders(order_id),
	foreign key(product_id ) references Products(product_id)
);

insert into Products (product_id, product_name, price) values
(1, 'Laptop Dell', 15000000),
(2, 'Chuột Logitech', 350000),
(3, 'Bàn phím cơ', 2200000),
(4, 'Màn hình Samsung', 4200000),
(5, 'Tai nghe Sony', 1800000);

insert into order_items (order_id, product_id, quantity) values
(101, 1, 1),
(101, 2, 2),
(103, 3, 4),
(105, 4, 6),
(105, 5, 2);

-- Hiển thị mỗi sản phẩm đã bán được bao nhiêu sản phẩm
select pd.product_id, pd.product_name,sum(oti.quantity) as total_sold
from Products pd
join Order_items oti on pd.product_id = oti.product_id
group by pd.product_id, pd.product_name;

-- Tính doanh thu của từng sản phẩm
select pd.product_id,pd.product_name,sum(oti.quantity * pd.price) as revenue
from Products pd
join Order_items oti on pd.product_id = oti.product_id
group by pd.product_id, pd.product_name;

-- Chỉ hiển thị các sản phẩm có doanh thu > 5.000.000
select pd.product_id, pd.product_name,sum(oti.quantity * pd.price) as revenue
from Products pd
join Order_items oti on pd.product_id = oti.product_id
group by pd.product_id, pd.product_name
having sum(oti.quantity * pd.price) > 5000000;
