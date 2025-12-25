use student;
update Student
set email = 'tramy@gmail.com'
where student_id = 3;

update Student 
set date_of_birth = '2004-06-17'
where student_id = 2;

delete from Student 
where student_id = 5;

select * from Student;