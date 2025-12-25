create database bai_06;
use bai_06;

create table Student (
    student_id int primary key,
    full_name varchar(100) not null,
    date_of_birth date,
    email varchar(100) unique not null
);
create table Subjectss (
    subject_id int primary key,
    subject_name varchar(100) not null,
    credit int check(credit > 0)
);
create table Enrollment (
    student_id int,
    subject_id int,
    enroll_date date not null,
    primary key (student_id, subject_id),
    foreign key (student_id) references Student(student_id),
    foreign key  (subject_id) references Subjectss(subject_id)
);
create table Score (
    student_id int,
    subject_id int,
    mid_score float check (mid_score >= 0 and mid_score <= 10),
    final_score float check (final_score >= 0 and  final_score <= 10),
    primary key (student_id, subject_id),
	foreign key (student_id) references Student(student_id),
    foreign key (subject_id) references Subjectss(subject_id)
);
insert into Student values
(1, 'Nguyễn Văn A', '2002-09-20', 'vana@gmail.com'),
(2, 'Ngô Phương', '2005-07-17', 'phuong@gmail.com'),
(3, 'Trà My', '2006-08-05', 'tramy@gmail.com');

insert into Subjectss values
(1, 'Toán rời rạc', 3),
(2, 'Cơ sở dữ liệu', 4),
(3, 'Lập trình C', 3);

insert into Student values 
(4, 'Phạm Minh An', '2004-06-15', 'minhan@gmail.com');

insert into Enrollment values
(4, 1, '2025-01-10'),
(4, 2, '2025-01-10');

insert into Score values
(4, 1, 7.5, 8.0),
(4, 2, 6.5, 7.0);

update Score
set final_score = 8.5
where student_id = 4 and subject_id = 2;

delete from Enrollment
where student_id = 4 and subject_id = 3;
