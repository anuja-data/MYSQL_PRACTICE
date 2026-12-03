-- Create Database
CREATE DATABASE hostel;
USE hostel;

-- Create Student Table
CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    room_no INT,
    city VARCHAR(50),
    fees INT
);

-- Insert Records
INSERT INTO student VALUES
(1, 'Rahul', 20, 'Male', 101, 'Pune', 5000),
(2, 'Priya', 21, 'Female', 102, 'Mumbai', 6000),
(3, 'Amit', 19, 'Male', 103, 'Delhi', 4500),
(4, 'Sneha', 22, 'Female', 104, 'Nashik', 5500),
(5, 'Rohan', 20, 'Male', 105, 'Pune', 5000);

-- Display All Students
SELECT * FROM student;

-- Display Student Names and Room Numbers
SELECT name, room_no FROM student;

-- Find Students Above 20
SELECT * FROM student WHERE age > 20;

-- Find Students from Pune
SELECT * FROM student WHERE city = 'Pune';

-- Find Students with Fees Above 5000
SELECT * FROM student WHERE fees > 5000;

-- Sort Students by Fees
SELECT * FROM student ORDER BY fees DESC;

-- Count Total Students
SELECT COUNT(*) FROM student;

-- Calculate Total Fees
SELECT SUM(fees) FROM student;

-- Find Average Fees
SELECT AVG(fees) FROM student;

-- Find Highest Fees
SELECT MAX(fees) FROM student;

-- Display Unique Cities
SELECT DISTINCT city FROM student;

-- Group Students by City
SELECT city, COUNT(*)
FROM student
GROUP BY city;

-- Update Student Fees
UPDATE student
SET fees = 6500
WHERE id = 1;

-- Update Room Number
UPDATE student
SET room_no = 110
WHERE id = 2;

-- Add New Column
ALTER TABLE student
ADD phone VARCHAR(15);

-- Delete Student Record
DELETE FROM student
WHERE id = 5;

-- Display Table Structure
DESC student;

-- Show All Tables
SHOW TABLES;