
-- 1. CREATE DATABASE
CREATE DATABASE CollegeDB;

-- 2. USE DATABASE
USE CollegeDB;

-- 3. CREATE STUDENT TABLE
CREATE TABLE Student (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    city VARCHAR(50),
    marks INT CHECK (marks >= 0),
    email VARCHAR(100) UNIQUE
);

-- 4. INSERT RECORDS
INSERT INTO Student VALUES
(1, 'Anuja', 20, 'Pune', 85, 'anuja@gmail.com'),
(2, 'Rahul', 21, 'Mumbai', 90, 'rahul@gmail.com'),
(3, 'Priya', 22, 'Nanded', 75, 'priya@gmail.com'),
(4, 'Amit', 20, 'Pune', 80, 'amit@gmail.com'),
(5, 'Sneha', 21, 'Nashik', 95, 'sneha@gmail.com');

-- 5. DISPLAY ALL RECORDS
SELECT * FROM Student;

-- 6. SELECT SPECIFIC COLUMNS
SELECT name, marks FROM Student;

-- 7. WHERE CONDITION
SELECT * FROM Student
WHERE marks > 80;

-- 8. AND, OR, NOT
SELECT * FROM Student
WHERE age > 20 AND marks > 75;

SELECT * FROM Student
WHERE city = 'Pune' OR city = 'Mumbai';

SELECT * FROM Student
WHERE NOT city = 'Pune';

-- 9. ORDER BY
SELECT * FROM Student
ORDER BY marks ASC;

SELECT * FROM Student
ORDER BY marks DESC;

-- 10. DISTINCT
SELECT DISTINCT city FROM Student;

-- 11. LIKE OPERATOR
SELECT * FROM Student
WHERE name LIKE 'A%';

-- 12. BETWEEN
SELECT * FROM Student
WHERE marks BETWEEN 70 AND 90;

-- 13. IN OPERATOR
SELECT * FROM Student
WHERE city IN ('Pune', 'Mumbai');

-- 14. AGGREGATE FUNCTIONS
SELECT COUNT(*) FROM Student;

SELECT SUM(marks) FROM Student;

SELECT AVG(marks) FROM Student;

SELECT MAX(marks) FROM Student;

SELECT MIN(marks) FROM Student;

-- 15. GROUP BY
SELECT city, COUNT(*)
FROM Student
GROUP BY city;

-- 16. HAVING
SELECT city, AVG(marks)
FROM Student
GROUP BY city
HAVING AVG(marks) > 75;

-- 17. UPDATE RECORD
UPDATE Student
SET marks = 95
WHERE id = 1;

-- 18. DELETE RECORD
DELETE FROM Student
WHERE id = 4;

-- 19. ALTER TABLE
ALTER TABLE Student
ADD phone VARCHAR(15);

-- 20. CREATE DEPARTMENT TABLE
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES Student(id)
);

-- 21. INSERT DEPARTMENT RECORDS
INSERT INTO Department VALUES
(101, 'Computer', 1),
(102, 'IT', 2),
(103, 'Management', 3);

-- 22. INNER JOIN
SELECT Student.name, Department.dept_name
FROM Student
INNER JOIN Department
ON Student.id = Department.student_id;

-- 23. LEFT JOIN
SELECT Student.name, Department.dept_name
FROM Student
LEFT JOIN Department
ON Student.id = Department.student_id;

-- 24. RIGHT JOIN
SELECT Student.name, Department.dept_name
FROM Student
RIGHT JOIN Department
ON Student.id = Department.student_id;

-- 25. CROSS JOIN
SELECT *
FROM Student
CROSS JOIN Department;

-- 26. SUBQUERY
SELECT * FROM Student
WHERE marks > (
    SELECT AVG(marks) FROM Student
);

-- 27. CREATE VIEW
CREATE VIEW StudentView AS
SELECT name, city, marks
FROM Student;

SELECT * FROM StudentView;

-- 28. CREATE INDEX
CREATE INDEX idx_name
ON Student(name);

-- 29. TRANSACTION
START TRANSACTION;

UPDATE Student
SET marks = 100
WHERE id = 2;

SAVEPOINT s1;

UPDATE Student
SET marks = 70
WHERE id = 3;

ROLLBACK TO s1;

COMMIT;

-- 30. DROP VIEW
DROP VIEW StudentView;

-- 31. DROP INDEX
DROP INDEX idx_name ON Student;

-- 32. DELETE ALL RECORDS
-- TRUNCATE TABLE Student;

-- 33. DELETE TABLE
-- DROP TABLE Department;
-- DROP TABLE Student;
