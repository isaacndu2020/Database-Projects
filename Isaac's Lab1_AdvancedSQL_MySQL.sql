-- Step 1: Create Database
CREATE DATABASE Lab1_AdvancedSQL;
USE Lab1_AdvancedSQL;

-- Step 3: Create Tables (DDL)
CREATE TABLE Departments(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    faculty VARCHAR(100)
);

CREATE TABLE Students(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    department_id INT,
    level INT CHECK(level IN(100,200,300,400)),
    FOREIGN KEY(department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Courses(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    department_id INT,
    credit_unit INT CHECK(credit_unit BETWEEN 1 AND 6),
    FOREIGN KEY(department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Lecturers(
    lecturer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    department_id INT,
    rank VARCHAR(50),
    FOREIGN KEY(department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Enrollments(
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade CHAR(1),
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(course_id) REFERENCES Courses(course_id)
);

CREATE TABLE CourseAssignments(
    assign_id INT PRIMARY KEY AUTO_INCREMENT,
    lecturer_id INT,
    course_id INT,
    session VARCHAR(20),
    FOREIGN KEY(lecturer_id) REFERENCES Lecturers(lecturer_id),
    FOREIGN KEY(course_id) REFERENCES Courses(course_id)
);

-- Step 4: Insert Test Data (DML)
INSERT INTO Departments(dept_name, faculty) VALUES 
('Computer Science','Science'), 
('Business Administration','Management'), 
('Electrical Engineering','Engineering');

INSERT INTO Students(name, department_id, level) VALUES 
('John Doe',1,300), 
('Mary Smith',2,200), 
('Ali Musa',3,400), 
('Jane Okoro',1,100);

INSERT INTO Lecturers(name, department_id, rank) VALUES 
('Dr. Adamu',1,'Senior Lecturer'), 
('Prof. Bello',3,'Professor'), 
('Dr. Grace',2,'Lecturer I');

INSERT INTO Courses(course_name, department_id, credit_unit) VALUES 
('Database Systems',1,3), 
('Organizational Behavior',2,2), 
('Circuit Analysis',3,4), 
('Artificial Intelligence',1,3);

INSERT INTO Enrollments(student_id, course_id, semester, grade) VALUES 
(1,1,'First','A'),
(1,4,'Second','B'), 
(2,2,'First','A'),
(3,3,'First','C'), 
(4,1,'First','B');

INSERT INTO CourseAssignments(lecturer_id, course_id, session) VALUES 
(1,1,'2024/2025'), 
(3,2,'2024/2025'), 
(2,3,'2024/2025'), 
(1,4,'2024/2025');

-- Step 5: Update and Delete
UPDATE Students SET level = 400 WHERE name = 'Mary Smith';
DELETE FROM Enrollments WHERE grade = 'C';

-- Step 6: Basic JOIN (INNER JOIN)
SELECT s.name AS Student, d.dept_name AS Department 
FROM Students s 
JOIN Departments d ON s.department_id = d.department_id;

-- Step 7: Multi-Table JOIN with Aggregates
SELECT d.dept_name, AVG(CASE e.grade WHEN 'A' THEN 5 WHEN 'B' THEN 4 END) AS Avg_GradePoint
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Departments d ON s.department_id = d.department_id
GROUP BY d.dept_name;

-- Step 8: LEFT and RIGHT JOIN Examples
-- LEFT JOIN: All courses with assigned lecturers
SELECT c.course_name, l.name AS Lecturer 
FROM Courses c 
LEFT JOIN CourseAssignments ca ON c.course_id = ca.course_id 
LEFT JOIN Lecturers l ON ca.lecturer_id = l.lecturer_id;

-- RIGHT JOIN: All lecturers with their courses
SELECT l.name AS Lecturer, c.course_name AS Course 
FROM Courses c 
RIGHT JOIN CourseAssignments ca ON c.course_id = ca.course_id 
RIGHT JOIN Lecturers l ON ca.lecturer_id = l.lecturer_id;

-- Step 9: Create View
CREATE VIEW vw_StudentPerformance AS
SELECT s.name AS Student, c.course_name AS Course, e.semester, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- Step 10: Advanced JOIN & Grouping Challenge
SELECT l.name AS Lecturer, 
       COUNT(DISTINCT ca.course_id) AS CoursesHandled, 
       COUNT(DISTINCT e.student_id) AS StudentsEnrolled 
FROM Lecturers l 
JOIN CourseAssignments ca ON l.lecturer_id = ca.lecturer_id 
LEFT JOIN Enrollments e ON ca.course_id = e.course_id 
GROUP BY l.name 
ORDER BY StudentsEnrolled DESC;