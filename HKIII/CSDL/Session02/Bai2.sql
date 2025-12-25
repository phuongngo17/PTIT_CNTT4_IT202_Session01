DROP database homework02;
CREATE database homwork02;
USE homework02;

CREATE Table Students(
	studentId int primary key unique,
    studentName varchar(10) not null
);
CREATE Table Subjects(
	subjectId int primary key unique,
    subjectName varchar(10) not null,
    so_tin_chi float check(so_tin_chi > 0)
);