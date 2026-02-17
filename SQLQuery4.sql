USE master;
GO
IF DB_ID('Academy') IS NOT NULL
    DROP DATABASE Academy;
GO
CREATE DATABASE Academy;
GO
USE Academy;
GO
CREATE TABLE Faculties
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Departments
(
    Id INT IDENTITY PRIMARY KEY,
    Building INT NOT NULL CHECK (Building BETWEEN 1 AND 5),
    Financing MONEY NOT NULL DEFAULT 0 CHECK (Financing >= 0),
    Name NVARCHAR(100) NOT NULL UNIQUE,
    FacultyId INT NOT NULL,
    FOREIGN KEY (FacultyId) REFERENCES Faculties(Id)
);
CREATE TABLE Curators
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL,
    Surname NVARCHAR(MAX) NOT NULL
);
CREATE TABLE Groups
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(10) NOT NULL UNIQUE,
    Year INT NOT NULL CHECK (Year BETWEEN 1 AND 5),
    DepartmentId INT NOT NULL,
    FOREIGN KEY (DepartmentId) REFERENCES Departments(Id)
);
CREATE TABLE GroupsCurators
(
    Id INT IDENTITY PRIMARY KEY,
    CuratorId INT NOT NULL,
    GroupId INT NOT NULL,
    FOREIGN KEY (CuratorId) REFERENCES Curators(Id),
    FOREIGN KEY (GroupId) REFERENCES Groups(Id)
);
CREATE TABLE Students
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL,
    Rating INT NOT NULL CHECK (Rating BETWEEN 0 AND 5),
    Surname NVARCHAR(MAX) NOT NULL
);
CREATE TABLE GroupsStudents
(
    Id INT IDENTITY PRIMARY KEY,
    GroupId INT NOT NULL,
    StudentId INT NOT NULL,
    FOREIGN KEY (GroupId) REFERENCES Groups(Id),
    FOREIGN KEY (StudentId) REFERENCES Students(Id)
);
CREATE TABLE Subjects
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Teachers
(
    Id INT IDENTITY PRIMARY KEY,
    IsProfessor BIT NOT NULL DEFAULT 0,
    Name NVARCHAR(MAX) NOT NULL,
    Salary MONEY NOT NULL CHECK (Salary > 0),
    Surname NVARCHAR(MAX) NOT NULL
);
CREATE TABLE Lectures
(
    Id INT IDENTITY PRIMARY KEY,
    Date DATE NOT NULL CHECK (Date <= GETDATE()),
    SubjectId INT NOT NULL,
    TeacherId INT NOT NULL,
    FOREIGN KEY (SubjectId) REFERENCES Subjects(Id),
    FOREIGN KEY (TeacherId) REFERENCES Teachers(Id)
);
CREATE TABLE GroupsLectures
(
    Id INT IDENTITY PRIMARY KEY,
    GroupId INT NOT NULL,
    LectureId INT NOT NULL,
    FOREIGN KEY (GroupId) REFERENCES Groups(Id),
    FOREIGN KEY (LectureId) REFERENCES Lectures(Id)
);
INSERT INTO Faculties (Name) VALUES 
('Computer Science'),
('Mathematics'),
('Physics');
INSERT INTO Curators (Name, Surname) VALUES 
('John', 'Smith'),
('Emma', 'Watson'),
('Michael', 'Brown'),
('Sarah', 'Johnson');
INSERT INTO Departments (Building, Financing, Name, FacultyId) VALUES 
(1, 150000, 'Software Development', 1),
(2, 80000, 'Computer Engineering', 1),
(3, 120000, 'Applied Mathematics', 2),
(1, 90000, 'Theoretical Physics', 3),
(4, 60000, 'Information Security', 1);
INSERT INTO Groups (Name, Year, DepartmentId) VALUES 
('D221', 2, 1),
('CS-101', 1, 1),
('CS-102', 2, 1),
('CS-201', 3, 1),
('MATH-101', 1, 3),
('MATH-201', 2, 3),
('PHY-101', 1, 4),
('IS-101', 1, 5),
('SE-501', 5, 1),
('SE-502', 5, 1);
INSERT INTO Students (Name, Surname, Rating) VALUES 
('Alice', 'Johnson', 4),
('Bob', 'Williams', 3),
('Charlie', 'Brown', 5),
('Diana', 'Miller', 4),
('Eve', 'Davis', 3),
('Frank', 'Garcia', 4),
('Grace', 'Rodriguez', 5),
('Henry', 'Wilson', 2),
('Ivy', 'Martinez', 4),
('Jack', 'Anderson', 3);
INSERT INTO GroupsStudents (GroupId, StudentId) VALUES 
(1, 1), (1, 2), (1, 3),
(2, 4), (2, 5),
(3, 6), (3, 7),
(4, 8), (4, 9), (4, 10),
(5, 1), (5, 4),
(6, 2), (6, 5), (6, 7),
(7, 3), (7, 6), (7, 8),
(8, 9), (8, 10),
(9, 1), (9, 2), (9, 3), (9, 4),
(10, 5), (10, 6), (10, 7);
INSERT INTO GroupsCurators (GroupId, CuratorId) VALUES 
(1, 1), (2, 1), (3, 2), (4, 2), (5, 3), (6, 3), (7, 4), (8, 4), (9, 1), (9, 2), (10, 3);
INSERT INTO Subjects (Name) VALUES 
('C#'),
('Databases'),
('Algorithms'),
('Algebra'),
('Calculus'),
('Quantum Mechanics'),
('Network Security'),
('Operating Systems'),
('Data Structures'),
('Physics');
INSERT INTO Teachers (IsProfessor, Name, Surname, Salary) VALUES 
(1, 'Dave', 'McQueen', 5000),
(0, 'Jack', 'Underhill', 3500),
(0, 'Anna', 'Smith', 2800),
(1, 'Robert', 'Johnson', 6000),
(1, 'Maria', 'Garcia', 5500),
(0, 'James', 'Brown', 3200);
INSERT INTO Lectures (Date, SubjectId, TeacherId) VALUES 
('2026-02-10', 1, 1),
('2026-02-10', 2, 1),
('2026-02-11', 2, 2),
('2026-02-11', 3, 1),
('2026-02-12', 3, 2),
('2026-02-12', 4, 4),
('2026-02-13', 4, 4),
('2026-02-13', 5, 5),
('2026-02-14', 5, 5),
('2026-02-14', 6, 4),
('2026-02-15', 7, 3),
('2026-02-15', 8, 3),
('2026-02-16', 9, 1),
('2026-02-16', 10, 6);
INSERT INTO GroupsLectures (GroupId, LectureId) VALUES 
(1, 1), (2, 1), (3, 1), (4, 1),
(1, 2), (2, 2), (3, 2),
(4, 3), (5, 3), (6, 3),
(7, 4), (8, 4), (9, 4), (10, 4),
(1, 5), (3, 5), (5, 5),
(2, 6), (4, 6), (6, 6),
(7, 7), (8, 7), (9, 7),
(10, 8), (1, 8), (2, 8),
(3, 9), (4, 9), (5, 9),
(6, 10), (7, 10), (8, 10),
(9, 11), (10, 11),
(1, 12), (2, 12),
(3, 13), (4, 13), (5, 13),
(6, 14), (7, 14);
SELECT Building
FROM Departments
GROUP BY Building
HAVING SUM(Financing) > 100000;
SELECT g.Name
FROM Groups g
JOIN Departments d ON d.Id = g.DepartmentId
JOIN GroupsLectures gl ON gl.GroupId = g.Id
JOIN Lectures l ON l.Id = gl.LectureId
WHERE d.Name = 'Software Development' AND g.Year = 5
GROUP BY g.Id, g.Name
HAVING COUNT(gl.LectureId) > 10;
WITH GroupRating AS (
    SELECT g.Id, g.Name, AVG(CAST(s.Rating AS FLOAT)) AS AvgRating
    FROM Groups g
    JOIN GroupsStudents gs ON gs.GroupId = g.Id
    JOIN Students s ON s.Id = gs.StudentId
    GROUP BY g.Id, g.Name
)
SELECT Name
FROM GroupRating
WHERE AvgRating > (SELECT AvgRating FROM GroupRating WHERE Name = 'D221');
SELECT Surname, Name
FROM Teachers
WHERE IsProfessor = 1 AND Salary > (SELECT AVG(Salary) FROM Teachers WHERE IsProfessor = 1);
SELECT g.Name
FROM Groups g
JOIN GroupsCurators gc ON gc.GroupId = g.Id
GROUP BY g.Id, g.Name
HAVING COUNT(gc.CuratorId) > 1;
WITH GroupRating AS (
    SELECT g.Id, g.Name, g.Year, AVG(CAST(s.Rating AS FLOAT)) AS AvgRating
    FROM Groups g
    JOIN GroupsStudents gs ON gs.GroupId = g.Id
    JOIN Students s ON s.Id = gs.StudentId
    GROUP BY g.Id, g.Name, g.Year
)
SELECT Name
FROM GroupRating
WHERE AvgRating < (SELECT MIN(AvgRating) FROM GroupRating WHERE Year = 5);
SELECT f.Name
FROM Faculties f
JOIN Departments d ON d.FacultyId = f.Id
GROUP BY f.Id, f.Name
HAVING SUM(d.Financing) > (
    SELECT SUM(d2.Financing)
    FROM Faculties f2
    JOIN Departments d2 ON d2.FacultyId = f2.Id
    WHERE f2.Name = 'Computer Science'
);
WITH SubjectTeacherLectures AS (
    SELECT s.Name AS SubjectName, t.Name + ' ' + t.Surname AS TeacherFullName, COUNT(*) AS LecturesCount
    FROM Lectures l
    JOIN Subjects s ON s.Id = l.SubjectId
    JOIN Teachers t ON t.Id = l.TeacherId
    GROUP BY s.Id, s.Name, t.Id, t.Name, t.Surname
),
MaxLecturesPerSubject AS (
    SELECT SubjectName, MAX(LecturesCount) AS MaxCount
    FROM SubjectTeacherLectures
    GROUP BY SubjectName
)
SELECT stl.SubjectName, stl.TeacherFullName
FROM SubjectTeacherLectures stl
JOIN MaxLecturesPerSubject mls ON stl.SubjectName = mls.SubjectName AND stl.LecturesCount = mls.MaxCount
ORDER BY stl.SubjectName;
WITH SubjectLecturesCount AS (
    SELECT s.Id, s.Name, COUNT(l.Id) AS LecturesCount
    FROM Subjects s
    LEFT JOIN Lectures l ON l.SubjectId = s.Id
    GROUP BY s.Id, s.Name
)
SELECT TOP 1 WITH TIES Name
FROM SubjectLecturesCount
ORDER BY LecturesCount ASC;
SELECT 
    (SELECT COUNT(DISTINCT s.Id) 
     FROM Students s
     JOIN GroupsStudents gs ON gs.StudentId = s.Id
     JOIN Groups g ON g.Id = gs.GroupId
     JOIN Departments d ON d.Id = g.DepartmentId
     WHERE d.Name = 'Software Development') AS StudentsCount,
    (SELECT COUNT(DISTINCT sub.Id)
     FROM Subjects sub
     JOIN Lectures l ON l.SubjectId = sub.Id
     JOIN Teachers t ON t.Id = l.TeacherId
     JOIN Departments d ON d.Id = t.DepartmentId
     WHERE d.Name = 'Software Development') AS SubjectsCount;