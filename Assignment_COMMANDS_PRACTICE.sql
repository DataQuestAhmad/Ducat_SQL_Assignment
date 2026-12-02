DROP DATABASE IF EXISTS interview_commands_practice;
CREATE DATABASE interview_commands_practice;
USE interview_commands_practice;

SET autocommit = 1;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(60) NOT NULL,
    department VARCHAR(30) NOT NULL,
    city VARCHAR(40),
    salary DECIMAL(10, 2) CHECK (salary > 0),
    employment_status ENUM('Active', 'Inactive') DEFAULT 'Active',
    phone VARCHAR(15) UNIQUE
) ENGINE = InnoDB;

INSERT INTO employees
    (employee_id, employee_name, department, city, salary, employment_status, phone)
VALUES
    (1, 'Rahul Sharma', 'IT', 'Delhi', 45000.00, 'Active', '9000000001'),
    (2, 'Priya Verma', 'HR', 'Mumbai', 42000.00, 'Active', '9000000002'),
    (3, 'Amit Patel', 'Sales', 'Ahmedabad', 38000.00, 'Inactive', '9000000003'),
    (4, 'Anjali Singh', 'IT', 'Kolkata', 50000.00, 'Active', '9000000004'),
    (5, 'Vijay Kumar', 'Finance', 'Bangalore', 55000.00, 'Active', '9000000005'),
    (6, 'Sanjay Reddy', 'Sales', 'Hyderabad', 36000.00, 'Active', '9000000006'),
    (7, 'Megha Iyer', 'IT', 'Chennai', 48000.00, 'Active', '9000000007'),
    (8, 'Neha Gupta', 'HR', 'Delhi', 32000.00, 'Inactive', '9000000008'),
    (9, 'Arjun Mehta', 'Finance', 'Pune', 52000.00, 'Active', '9000000009'),
    (10, 'Pooja Shah', 'Sales', 'Mumbai', 40000.00, 'Active', '9000000010');
select * from  employees;

-- 1 — Insert one employee
   -- Add Karan Malhotra with employee ID 11.
INSERT INTO employees
	(employee_id, employee_name, department, city, salary, employment_status, phone)
VALUES
	(11, 'Karan Malhotra', 'IT', 'Noida', 41000.00, 'Active', '9000000011');
             
-- 2 — Insert several employees
   -- Add Simran Kaur and Rohan Das using one INSERT statement.
INSERT INTO employees
	(employee_id, employee_name, department, city, salary, employment_status, phone)
VALUES
	(12, 'Simran Kaur', 'HR', 'Delhi', 35000.00, 'Active', '9000000012'),
	(13, 'Rohan Das', 'Sales', 'Pune', 33000.00, 'Inactive', '9000000013');
             
-- 3 — Update two values in one row
   -- Change Karan's city to Gurgaon and salary to ₹46,000.
UPDATE employees
SET city = 'Gurgaon',
    salary = 46000.00
where employee_id = 11;

-- 4 — Apply a salary increase
   -- Give employees 1, 4 and 7 a 10% salary increase.
UPDATE employees
SET salary = salary * 1.10
WHERE employee_id IN (1, 4, 7);

-- 5 — Delete selected employee records
   -- Delete employees 3, 8 and 13.
DELETE FROM employees
WHERE employee_id IN (3, 8, 13);

-- 6 — Add a new column
   -- Add an email column with VARCHAR(100) and allow NULL values.
ALTER TABLE employees
ADD COLUMN email VARCHAR(100) NULL;

-- 7 — Change the size of a column
   -- Change phone from VARCHAR(15) to VARCHAR(20).
ALTER TABLE employees
MODIFY COLUMN phone VARCHAR(20) NULL;

-- 8 — Rename a column
   -- Rename city to work_city, keeping VARCHAR(40).
ALTER TABLE employees
RENAME COLUMN city TO work_city;

-- 9 — Remove an unused column
   -- Remove the email column.
ALTER TABLE employees
DROP COLUMN email;

-- 10 — Rename the table
   -- Rename employees to staff.
RENAME TABLE employees TO staff;

-- 11 — Save changes with COMMIT
   -- Start a transaction, insert Nisha Rao, change employee 2's salary, and commit both changes.
   -- Then run ROLLBACK and check that the changes remain.
START TRANSACTION;
INSERT INTO staff
	(employee_id, employee_name, department, work_city, salary, employment_status, phone)
VALUES
	(14, 'Nisha Rao', 'IT', 'Noida', 44000.00, 'Active', '9000000014');
UPDATE staff
SET salary = 45000.00
WHERE employee_id = 2;
COMMIT;
ROLLBACK;

-- 12 — Undo changes with ROLLBACK
    -- Change employee 5's salary to ₹60,000 and delete employee 6, then undo both changes.
START TRANSACTION;
UPDATE staff
SET salary = 60000.00
WHERE employee_id = 5;
DELETE FROM staff
WHERE employee_id = 6;
ROLLBACK;
-- 13 — Undo part of a transaction with SAVEPOINT
    -- This question has several steps.
    
-- (A) — Start transaction and change salary
    START TRANSACTION;
	UPDATE staff
	SET salary = 47000.00 
	WHERE employee_id = 14;

-- (B) — Create first SAVEPOINT
	SAVEPOINT salary_saved;

-- (C) — Change work city 
	UPDATE staff
	SET work_city = 'Jaipur'
	WHERE employee_id = 14;

-- (D) — Create second SAVEPOINT
	SAVEPOINT city_saved;

-- (E) — Delete employee 14
	DELETE FROM staff 
	WHERE employee_id = 14;

-- (F) — Undo only the deletion
	ROLLBACK TO city_saved;

-- (G) — Undo the city change
	ROLLBACK TO salary_saved;

-- (H) — Save the remaining salary change
	COMMIT;
    
    
-- 14 — Remove all rows with TRUNCATE
    -- Start a transaction, truncate staff, then run ROLLBACK and observe what happens.
START TRANSACTION;
TRUNCATE TABLE staff;
ROLLBACK;

-- 15 — Remove the table and database with DROP
    -- Finally, remove the staff table and then remove the database.
DROP TABLE staff;
DROP DATABASE interview_commands_practice;