USE homework03;
CREATE Table Teacher(
	teacherId int primary key,
    fullName varchar(100) NOT NULL,
    email varchar(100) UNIQUE NOT NULL
);
ALTER Table Subjects
ADD teacherId int NOT NULL;
ALTER Table Subjects
ADD constraint FK_subject_teacher foreign key (teacherId) references Teacher(teacherId);
