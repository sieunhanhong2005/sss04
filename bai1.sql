CREATE DATABASE OnlineLearningDB;
USE OnlineLearningDB;
CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(150) NOT NULL,
    Description TEXT,
    NumLessons INT NOT NULL CHECK (NumLessons > 0),
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);
CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    Email VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    EnrollDate DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    -- Ràng buộc không cho phép đăng ký trùng khóa học
    UNIQUE(StudentID, CourseID)
);
CREATE TABLE Result (
    ResultID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    CourseID INT,
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore >= 0 AND MidtermScore <= 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore >= 0 AND FinalScore <= 10),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    UNIQUE(StudentID, CourseID)
);
INSERT INTO Instructor (FullName, Email) VALUES 
('Nguyễn Văn A', 'anv@university.edu.vn'),
('Trần Thị B', 'btt@university.edu.vn'),
('Lê Quang C', 'clq@university.edu.vn'),
('Phạm Minh D', 'dpm@university.edu.vn'),
('Hoàng An E', 'eha@university.edu.vn');
INSERT INTO Course (CourseName, Description, NumLessons, InstructorID) VALUES 
('SQL Cơ Bản', 'Học về truy vấn dữ liệu', 12, 1),
('Lập trình Python', 'Cơ bản về Python', 15, 2),
('Web Front-end', 'HTML, CSS và JS', 20, 3),
('Data Science', 'Phân tích dữ liệu', 25, 1),
('Machine Learning', 'Học máy chuyên sâu', 30, 4);
INSERT INTO Student (FullName, BirthDate, Email) VALUES 
('Sinh Viên 1', '2004-01-01', 'sv1@gmail.com'),
('Sinh Viên 2', '2004-05-12', 'sv2@gmail.com'),
('Sinh Viên 3', '2003-11-20', 'sv3@gmail.com'),
('Sinh Viên 4', '2005-02-15', 'sv4@gmail.com'),
('Sinh Viên 5', '2004-09-30', 'sv5@gmail.com');
INSERT INTO Enrollment (StudentID, CourseID, EnrollDate) VALUES 
(1, 1, '2026-04-01'),
(1, 2, '2026-04-02'),
(2, 1, '2026-04-01'),
(3, 3, '2026-04-05'),
(4, 5, '2026-04-10');
INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore) VALUES 
(1, 1, 8.5, 9.0),
(2, 1, 7.0, 6.5),
(3, 3, 9.0, 8.0);
UPDATE Student SET Email = 'sv1_new@gmail.com' WHERE StudentID = 1;
UPDATE Course SET Description = 'Học SQL nâng cao và tối ưu' WHERE CourseID = 1;
UPDATE Result SET FinalScore = 9.5 WHERE StudentID = 1 AND CourseID = 1;
DELETE FROM Result WHERE StudentID = 4 AND CourseID = 5;
DELETE FROM Enrollment WHERE StudentID = 4 AND CourseID = 5;
SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT E.EnrollmentID, S.FullName AS StudentName, C.CourseName, E.EnrollDate
FROM Enrollment E
JOIN Student S ON E.StudentID = S.StudentID
JOIN Course C ON E.CourseID = C.CourseID;
SELECT R.ResultID, S.FullName, C.CourseName, R.MidtermScore, R.FinalScore
FROM Result R
JOIN Student S ON R.StudentID = S.StudentID
JOIN Course C ON R.CourseID = C.CourseID;