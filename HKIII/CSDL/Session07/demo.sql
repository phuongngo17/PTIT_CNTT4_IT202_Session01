-- c1 làm thông thường
-- join 2 bảng với nhau, nhóm lại theo mã lớp, đếm số sinh viên
-- select c.class_id, c.class_name, count(s.stu_id) as 'total student'
-- from classes c join student s on c.class_id = s.class_id
-- group by c.class_id

-- c2 truy vấn lồng
-- select class_id, class_name,(select count(stu_id) from students where class_id = classes.class_id) as ' ttotal student' from classes

-- yêu cầu 2: hiển thị thông tin các lớp học chưa có sinh viên?
-- select class_id,class_name from classes where 


-- hiển thị số sinh viên của mỗi lớp học, thông tin gồm:
-- mã lớp, tên lớp, số sinh viên
-- c1: truy vấn join thông thường
select c.class_id, c.class_name, count(s.stu_id) as 'total studnets'
from classes c join students s on c.class_id = s.class_id
group by c.class_id;

-- c2:truy vấn lồng
select class_id,class_name, (select count(stu_id) from students
where class_id = classes.class_id) as 'total students' from classes;

select * from orders where total_amount > (select avg );

-- bài4
select id , name,email,(select count(id)from orders where customer_id = customers.id)
from customers;
-- bài 5
select *, (select sum( total_amount)from orders where customer_id = customers.id) as 'total money' from customers 
where id in (
	select customer_id from orders
    group by customer_id
    having sum(total_amount) = (
			select max(total_money) from (
			select sum(total_amount) as 'total money' from orders
			group by customer_id)t)
);
-- c2: đơn giản , hay làm
-- với yêu cầu:lấy thông tin khách hàng có tổng số tiền mua hàng nhiều nhất

select c.*, sum(od.total_amount) as ' total money'
from customers c join orders od on c.id = od.customer_id
group by c.id
having sum(od.total_amount) = (
	select sum(total_amount) from orders
    group by customer_id
    order by sum(total_amount) desc
    limit 1
);

-- bài 6
select * from customers where id in (
	select customer_id from orders 
    group by customer_id
    having sum(total_amount) > (select avg(total_amount) from orders)
)