# University Course Management System (SQL Final Project)

## Project Overview
This project implements a University Course Management System using SQL. It demonstrates database creation, table design, CRUD operations, joins, subqueries, aggregate functions, window functions, date functions, and CASE expressions.

This project is prepared as a Final SQL Practical / Exam Project and strictly follows the given rules.

## Database Used
UniversityDB

## Tables Included

1. Students
- StudentID
- FirstName
- LastName
- Email
- BirthDate
- EnrollmentDate

2. Departments
- DepartmentID
- DepartmentName

3. Courses
- CourseID
- CourseName
- DepartmentID
- Credits

4. Instructors
- InstructorID
- FirstName
- LastName
- Email
- DepartmentID

5. Enrollments
- EnrollmentID
- StudentID
- CourseID
- EnrollmentDate

## SQL Concepts Covered
- Database creation
- Table creation with constraints
- Primary and Foreign Keys
- CRUD operations
- INNER JOIN and LEFT JOIN
- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- Date functions
- String functions
- Window functions
- CASE expression

## Queries Implemented
- Retrieve students enrolled after 2022
- Retrieve courses from Mathematics department
- Count students per course
- Students enrolled in both SQL and Data Structures
- Students enrolled in either SQL or Data Structures
- Average credits of courses
- Students per department
- Student and course details using joins
- Subquery based filtering
- Year extraction from EnrollmentDate
- Instructor name concatenation
- Running total of enrollments
- Senior / Junior classification using CASE

## How to Run
1. Open SQL editor
2. Run the complete SQL script
3. Verify tables and query outputs

## Use Case
- SQL Final Practical Exam
- College Assignment
- Mini Project Submission

## Note
This project uses sample data for learning and demonstration purposes.
