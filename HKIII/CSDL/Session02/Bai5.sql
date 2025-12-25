USE homework03;

CREATE Table Score(
	studentID int,
    subjectId int ,
    primary key (studentId, subjectId),
    processScore decimal(4,2) check(processScore >= 0 and processScore <=10),
    finalScore decimal(4,2) check(finalScore >= 0 and finalScore <= 10),
    foreign key (studentId) references Students(studentId),
    foreign key (subjectId) references Subjects (subjectId)
);