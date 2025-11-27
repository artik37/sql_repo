-- 1. Create Database
CREATE DATABASE IF NOT EXISTS school_db;
USE school_db;

-- 2. Create Tables

-- Table for storing student details
CREATE TABLE IF NOT EXISTS Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    enrollment_year YEAR
);

-- Table for storing course details
CREATE TABLE IF NOT EXISTS Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits INT DEFAULT 3
);

-- Table for linking Students and Courses (Many-to-Many Relationship)
-- Includes 'grade' for performance analysis
CREATE TABLE IF NOT EXISTS Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    grade DECIMAL(5, 2), -- Stores marks out of 100
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 3. Insert Sample Data

INSERT INTO Students (first_name, last_name, email, enrollment_year) VALUES
('Ajay', 'Dubey', 'ajay.dubey@example.com', 2025),
('Rohan', 'Sharma', 'rohan.s@example.com', 2025),
('Priya', 'Singh', 'priya.singh@example.com', 2024),
('Amit', 'Verma', 'amit.v@example.com', 2025);

INSERT INTO Courses (course_name, credits) VALUES
('Database Management Systems', 4),
('Data Structures using C++', 4),
('Python Programming', 3);

-- Enroll students in courses
INSERT INTO Enrollments (student_id, course_id, grade) VALUES
(1, 1, 85.50), -- Ajay in DBMS
(1, 2, 78.00), -- Ajay in DSA
(2, 1, 65.00), -- Rohan in DBMS
(3, 3, 92.50), -- Priya in Python
(4, 2, 88.00); -- Amit in DSA

-- 4. Analytical Queries (As mentioned in Resume)

-- Query A: Performance Analysis - Calculate Average Grade per Course
SELECT 
    c.course_name, 
    AVG(e.grade) as average_score 
FROM Courses c
JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Query B: Top Scorer Identification - Find the student with the highest grade in any course
SELECT 
    s.first_name, 
    s.last_name, 
    c.course_name, 
    e.grade 
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON c.course_id = e.course_id
ORDER BY e.grade DESC
LIMIT 1;

-- Query C: Student Report Card (Demonstrating Joins)
SELECT 
    s.first_name, 
    c.course_name, 
    e.grade 
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON c.course_id = e.course_id
WHERE s.first_name = 'Ajay';


