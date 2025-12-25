DROP database homework06;
CREATE database homework06;
USE homework06;
CREATE Table Classer(
	classId int primary key ,
    className varchar(50) UNIQUE NOT NULL
);
CREATE Table Studentss(
	studentId int primary key NOT NULL,
    useName varchar(100) NOT NULL,
    email varchar(100) UNIQUE NOT NULL,
    classId int,
    foreign key(classId) references Classer(classId)
);
CREATE Table Teachers(
	teacherId int primary key NOT NULL,
    fullName varchar(100) NOT NULL,
    email varchar(100) UNIQUE NOT NULL
);
CREATE Table Subjectss(
	subjectId int primary key NOT NULL,
    subjectName varchar(100) NOT NULL,
    credit int check(credit > 0),
    teacherId int,
    foreign key(teacherId) references Teachers(teacherId)
);
CREATE TABLE Enrollments (
    studentId int,
    subjectId int,
    enrollDate DATE NOT NULL,
    primary key(studentId, subjectId),
    foreign key (studentId) references Studentss(studentId),
    foreign key(subjectId) references Subjectss(subjectId)
);
CREATE TABLE Score (
    studentId int,
    subjectId int,
    processScore DECIMAL(4,2) CHECK (processScore >= 0 AND processScore <= 10),
    finalScore DECIMAL(4,2) CHECK (finalScore >= 0 AND finalScore <= 10),
    primary key (studentId, subjectId),
    foreign key(studentId, subjectId) references Enrollments(studentId, subjectId)
);

