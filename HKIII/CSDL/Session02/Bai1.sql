DROP database Homwork01;
CREATE database Homwork01;
USE Homwork01;

CREATE TABLE Class (
	classId int primary key,
    class_name varchar(10) NOT NULL,
    class_years varchar(9) NOT NULL
);

CREATE TABLE Student(
	studentId int primary key,
    studnet_name varchar(10) NOT NULL,
    date_birthday date NOT NULL,
    classId int NOT NULL,
    constraint FK_Student_Class
    foreign key (classId) references Class(classId)
);