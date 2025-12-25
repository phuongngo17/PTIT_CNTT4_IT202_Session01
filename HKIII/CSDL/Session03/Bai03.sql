create database subjects;
use subjects;
create table Subjects(
	subject_id int primary key,
    subject_name varchar(100) not null,
    credit int check(credit > 0)
);
insert into Subjects(subject_id,subject_name,credit) values 
(1,'Hóa học', 6),
(2, 'Toán Rời Rạc', 4),
(3, 'Lý', 2);
update Subjects
set credit = 8 , subject_name = 'lập trình CSDL'
where subject_id = 1;
 select * from Subjects
