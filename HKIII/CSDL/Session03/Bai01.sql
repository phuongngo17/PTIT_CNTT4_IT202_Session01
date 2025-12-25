CREATE database student;
USE student;

create table Students(
	student_id int primary key,
    full_name varchar(100) not null,
    date_of_birth date ,
    email varchar(100) not null unique
);
select * from Students;
insert into Students(student_id, full_name, date_of_birth, email)
values(1,'Nguyễn Văn A', '2002-09-20' , 'vana@gmail.com' ),
	(2, 'Ngô Phương', '2005-07-17', 'ngophuong74247@gmail.com'),
    (3, 'Trà My', '2006-08-05','tramy05@gmail.com');
	
select student_id, full_name from Students;