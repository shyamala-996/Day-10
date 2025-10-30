-- Basic Employee Management System
CREATE DATABASE If NOT EXISTS Emp_Details;
USE Emp_Details;
-- Create a table: employees with id, name, department, and salary
CREATE TABLE Info (
					Emp_ID INT PRIMARY KEY,
                    Emp_Name VARCHAR(20),
                    Emp_Dept VARCHAR(20),
                    Emp_Salary INT
                    );
SHOW TABLES;
SELECT * FROM Info;
-- Insert data into Info 
INSERT INTO Info (Emp_ID, Emp_Name, Emp_Dept, Emp_Salary) VALUES
(1, 'Alice', 'Engineering', 70000),
(2, 'Bob', 'Marketing', 60000),
(3, 'Aparna', 'IT', 75000),
(4, 'Shyam', 'HR', 40000),
(5, 'Yuvi', 'Logistics', 50000),
(6, 'Sasi', 'Engineering', 45000),
(7, 'Bala', 'Sales', 50000);
SELECT * FROM Info;

-- Update salary for Alice 
UPDATE Info SET Emp_Salary = 75000 WHERE Emp_ID =1;
SELECT * FROM Info;

-- Remove Bob as he left the company            
DELETE FROM Info WHERE Emp_ID = 2; 
SELECT * FROM Info;              


