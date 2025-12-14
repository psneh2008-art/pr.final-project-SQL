CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Students VALUES
(1,'John','Doe','john.doe@email.com','2000-01-15','2022-08-01'),
(2,'Jane','Smith','jane.smith@email.com','1999-05-25','2021-08-01');

INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Mathematics');

INSERT INTO Courses VALUES
(101,'Introduction to SQL',1,3),
(102,'Data Structures',2,4);

INSERT INTO Instructors VALUES
(1,'Alice','Johnson','alice.johnson@univ.com',1),
(2,'Bob','Lee','bob.lee@univ.com',2);

INSERT INTO Enrollments VALUES
(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01');

INSERT INTO Students VALUES
(3,'Rahul','Patel','rahul@email.com','2001-02-10','2023-08-01');

UPDATE Students
SET Email='rahul123@email.com'
WHERE StudentID=3;

DELETE FROM Students
WHERE StudentID=3;

SELECT * FROM Students;

SELECT *
FROM Students
WHERE EnrollmentDate > '2022-01-01';

SELECT c.CourseName
FROM Courses c
JOIN Departments d ON c.DepartmentID=d.DepartmentID
WHERE d.DepartmentName='Mathematics'
LIMIT 5;

SELECT CourseID,COUNT(StudentID)
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID)>5;

SELECT StudentID
FROM Enrollments
WHERE CourseID IN (101,102)
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID)=2;

SELECT DISTINCT StudentID
FROM Enrollments
WHERE CourseID IN (101,102);

SELECT AVG(Credits)
FROM Courses;

SELECT d.DepartmentName,COUNT(e.StudentID)
FROM Departments d
JOIN Courses c ON d.DepartmentID=c.DepartmentID
JOIN Enrollments e ON c.CourseID=e.CourseID
GROUP BY d.DepartmentName;

SELECT s.FirstName,s.LastName,c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID=e.StudentID
INNER JOIN Courses c ON e.CourseID=c.CourseID;

SELECT s.FirstName,c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID=e.StudentID
LEFT JOIN Courses c ON e.CourseID=c.CourseID;

SELECT CourseName
FROM Courses
WHERE CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID)>10
);

SELECT StudentID,YEAR(EnrollmentDate)
FROM Students;

SELECT CONCAT(FirstName,' ',LastName)
FROM Instructors;

SELECT CourseID,
COUNT(StudentID) OVER(ORDER BY CourseID)
FROM Enrollments;

SELECT FirstName,
CASE
WHEN EnrollmentDate<=DATE_SUB(CURDATE(),INTERVAL 4 YEAR)
THEN 'Senior'
ELSE 'Junior'
END
FROM Students;
