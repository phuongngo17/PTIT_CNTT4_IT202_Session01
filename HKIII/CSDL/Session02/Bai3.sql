CREATE database homework03;
USE homework03;

CREATE Table Students(
	studentId int primary key unique,
    studentName varchar(100) not null
);
CREATE Table Subjects(
	subjectId int primary key unique,
    subjectName varchar(100) not null,
    so_tin_chi int check(so_tin_chi > 0)
);
CREATE Table Enrollment(
	 registerDate date,
     primary key(student_id, subject_id),
	foreign key (studentId) references Students(studentId),
    foreign key (subjectId) references Subjects(subjectId)
);