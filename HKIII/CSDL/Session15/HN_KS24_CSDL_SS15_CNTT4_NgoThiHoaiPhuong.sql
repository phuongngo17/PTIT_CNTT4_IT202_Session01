CREATE DATABASE StudentManagement;
USE StudentManagement;

-- Table: Students
CREATE TABLE Students (
    StudentID CHAR(5) PRIMARY KEY,
    FullName VARCHAR(50) NOT NULL,
    TotalDebt DECIMAL(10,2) DEFAULT 0
);

-- Table: Subjects
CREATE TABLE Subjects (
    SubjectID CHAR(5) PRIMARY KEY,
    SubjectName VARCHAR(50) NOT NULL,
    Credits INT CHECK (Credits > 0)
);

-- Table: Grades
CREATE TABLE Grades (
    StudentID CHAR(5),
    SubjectID CHAR(5),
    Score DECIMAL(4,2) CHECK (Score BETWEEN 0 AND 10),
    PRIMARY KEY (StudentID, SubjectID),
    CONSTRAINT FK_Grades_Students FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT FK_Grades_Subjects FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID)
);

-- Table: GradeLog
CREATE TABLE GradeLog (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID CHAR(5),
    OldScore DECIMAL(4,2),
    NewScore DECIMAL(4,2),
    ChangeDate DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Insert Students
INSERT INTO Students (StudentID, FullName, TotalDebt) VALUES 
('SV01', 'Ho Khanh Linh', 5000000),
('SV03', 'Tran Thi Khanh Huyen', 0);

-- Insert Subjects
INSERT INTO Subjects (SubjectID, SubjectName, Credits) VALUES 
('SB01', 'Co so du lieu', 3),
('SB02', 'Lap trinh Java', 4),
('SB03', 'Lap trinh C', 3);

-- Insert Grades
INSERT INTO Grades (StudentID, SubjectID, Score) VALUES 
('SV01', 'SB01', 8.5), -- Passed
('SV03', 'SB02', 3.0); -- Failed

-- Câu 1: 
delimiter $$
CREATE TRIGGER tg_CheckScore 
BEFORE INSERT ON Grades 
FOR EACH ROW
BEGIN
	IF NEW.Score < 0 THEN 
		SET NEW.score = 0;
	END IF ;
     IF NEW.Score > 10 THEN 
		SET NEW.Score = 10;
	END IF;
END $$
delimiter ;

-- Câu 2
delimiter $$ 
	START TRANSACTION;
	INSERT INTO Students(StudentID, FullName)
	VALUES ('SV02', 'Ha Bich Ngoc');

	UPDATE Students
	SET TotalDebt = 5000000
	WHERE StudentID = 'SV02';

	COMMIT;
delimiter ;

-- Câu 3
-- Yêu cầu: Khi điểm số thay đổi, hãy tự động chèn một dòng vào bảng GradeLog với
-- các thông tin: StudentID, OldScore (lấy từ OLD), NewScore (lấy từ NEW), và
-- ChangeDate là thời gian hiện tại (NOW())
delimiter $$
create trigger tg_LogGradeUpdate
after update on Grades
FOR EACH ROW
BEGIN
	INSERT INTO GradeLog (StudentID, OldScore, NewScore, ChangeDate)
    VALUES (OLD.StudentID, OLD.Score, NEW.Score, NOW());
end $$ 
delimiter ;

-- Câu 4
/* Viết một Stored Procedure đơn
giản tên sp_PayTuition thực hiện việc đóng học phí cho sinh viên 'SV01' với số tiền
2,000,000.
● Bắt đầu Transaction.
● Trừ 2,000,000 trong cột TotalDebt của bảng Students (StudentID = 'SV01').
● Kiểm tra logic: Nếu sau khi trừ, TotalDebt < 0, hãy ROLLBACK để hủy bỏ.
Ngược lại, hãy COMMIT */

delimiter $$
create procedure sp_PayTuition()
begin 
	declare check_totalDebt decimal(10,2);
    start transaction;
	update Students 
    set TotalDebt = TotalDebt - 2000000
    where StudentID = 'SV01';
    
    select TotalDebt into check_totalDebt from Students
    where StudentID = 'SV01';
    
    IF check_totalDebt < 0 THEN 
		rollback;
	else  
		commit;
	end if;
end $$
delimiter ;

-- Câu 5:

delimiter $$
create trigger tg_PreventPassUpdate
before update on Grades
for each row
begin
    if old.Score >= 4.0 then
        signal sqlstate '45000'
        SET MESSAGE_TEXT = 'Khong duoc phep sua diem vi sinh vien da qua mon';
    END IF;
END $$

delimiter ;

UPDATE Grades
SET Score = 5.0
WHERE StudentID = 'SV03' AND SubjectID = 'SB02';

