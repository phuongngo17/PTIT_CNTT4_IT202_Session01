drop database homework;

create database homework;
use homework;

create table Students(
	studentId int primary key,
    useName varchar(100) not null,
    email varchar(100) unique not null
);
create table Subjects(
	subjectId int primary key ,
    subjectName varchar(100) not null,
    credit int check(credit > 0)
);
 create table Enrollments (
    studentId int,
    subjectId int,
    enrollDate date not null,
    primary key(studentId, subjectId),
    foreign key (studentId) references Students(studentId),
    foreign key(subjectId) references Subjects(subjectId)
);
create table Score (
    studentId int,
    subjectId int,
    processScore decimal(4,2) check (processScore >= 0 and processScore <= 10),
    finalScore decimal(4,2) check (finalScore >= 0 and finalScore <= 10),
    primary key (studentId, subjectId),
    foreign key(studentId, subjectId) references Enrollments(studentId, subjectId)
);


insert into Students (studentId, useName, email) values
(01,'Ngô phương', 'ngophuong74247@gmail.com'),
(02, 'Trà My','tramy05@gmail.com'),
(03,'Ngô Dũng','dungng67@gmail.com');


insert into Subjects (subjectId, subjectName, credit) values
(01,'Toán', 6),
(02, 'Lý',7),
(03,'Hóa',6);


insert into Enrollments (studentId,subjectId, enrollDate) values 
(01,01,'2025-03-14'),
(02,02,'2025-03-15'),
(03,03,'2025-03-16');


insert into Score (studentId ,subjectId,processScore,finalScore) values
(01,01,9,6),
(02,02,8,7),
(03,03,8,9);

update Score
set processScore = 6 , finalScore = 9
where studentId = 01 and subjectId = 01;

delete from Score 
where studentId = 03;
delete from Enrollments
where studentId = 03;
delete from Students
where studentId = 03;


select * from Students;
select * from Subjects;
select * from Enrollments;
select * from Score;