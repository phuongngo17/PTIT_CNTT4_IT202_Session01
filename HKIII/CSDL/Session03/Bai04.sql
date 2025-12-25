use bai_04;
select * from student.Students;
select * from subjects.Subjects;

create table Enrollment(	
	student_id int,
    subject_id int,
    enroll_date date not null,
    primary key(student_id, subject_id),
    foreign key(student_id) references  student.Students(student_id),
    foreign key(subject_id) references subjects.Subjects(subject_id)
)ENGINE=InnoDB;
insert into Enrollment(student_id,subject_id, enroll_date) values
(1,1,'2025-02-13'),
(2,2,'2025-04-16'),
(3,3,'2025-08-05');

select * from Enrollment;
select student_id,subject_id from Enrollment;