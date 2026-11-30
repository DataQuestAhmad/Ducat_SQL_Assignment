CREATE DATABASE join_database;
USE join_database;

CREATE TABLE table1 (
    id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50),
    phone_number VARCHAR(15)
);

CREATE TABLE table2 (
    id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50),
    salary DECIMAL(10, 2),
    address VARCHAR(100)
);

INSERT INTO table1 
         (id, first_name, last_name, city, phone_number)
VALUES
       (1, 'Rahul', 'Sharma', 'Delhi', '9876543210'),
       (2, 'Priya', 'Verma', 'Mumbai', '8765432109'),
	   (3, 'Amit', 'Patel', 'Ahmedabad', '7654321098'),
       (4, 'Anjali', 'Singh', 'Kolkata', '6543210987'),
       (5, 'Vijay', 'Kumar', 'Bangalore', '5432109876');

INSERT INTO table2
     (id, first_name, last_name, city, salary, address) 
VALUES
	(3, 'Amit', 'Patel', 'Ahmedabad', 75000.00, 'Street 21, Ahmedabad, Gujarat'),
	(4, 'Anjali', 'Singh', 'Kolkata', 82000.00, 'Park Street, Kolkata, West Bengal'),
    (5, 'Vijay', 'Kumar', 'Bangalore', 92000.00, 'MG Road, Bangalore, Karnataka'),
    (6, 'Sanjay', 'Reddy', 'Hyderabad', 70000.00, 'Banjara Hills, Hyderabad, Telangana'),
    (7, 'Megha', 'Iyer', 'Chennai', 88000.00, 'Anna Nagar, Chennai, Tamil Nadu');

CREATE TABLE employees_selfjoin (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100),
    manager_id INT
);

INSERT INTO employees_selfjoin 
    (employee_id, name, manager_id) 
VALUES
    (1, 'Alice', NULL), 
    (2, 'Bob', 1),
    (3, 'Charlie', 1),
    (4, 'David', 2),
    (5, 'Eve', 2);
    
-- MySQL JOIN Practice Questions...
-- 1. INNER JOIN with a salary filter
	-- Find people whose IDs appear in both table1 and table2.
    -- Use WHERE to keep only people whose salary is greater than 75000.
    -- Display ID, first name, city, phone number and salary. Show the highest salary first.
    
SELECT 
    table1.id,
    table1.first_name,
    table1.city,
    table1.phone_number,
    table2.salary
FROM table1
INNER JOIN table2
    ON table1.id = table2.id
WHERE table2.salary > 75000
ORDER BY table2.salary DESC;


-- 2. LEFT JOIN with a city filter
   -- Use a LEFT JOIN to show people from table1 whose city is Delhi, Kolkata or Bangalore.
   -- Display ID, first name and city from table1, along with salary and address from table2. 
   -- Keep people even when they have no match in table2. Sort by table1 ID in ascending order.

SELECT 
    table1.id,
    table1.first_name,
    table1.city,
    table2.salary,
    table2.address
FROM table1
LEFT JOIN table2
    ON table1.id = table2.id
WHERE table1.city IN ('Delhi', 'Kolkata', 'Bangalore')
ORDER BY table1.id ASC;

-- 3. RIGHT JOIN with sorting and a row limit
   -- Use a RIGHT JOIN to show people from table2 whose salary is at least 80000. 
   -- Include them even if they have no match in table1. Display ID and first name from table2, salary and phone number from table1. 
   -- Sort salary from highest to lowest and show only the first 2 rows.

SELECT 
    table2.id,
    table2.first_name,
    table2.salary,
    table1.phone_number
FROM table1
RIGHT JOIN table2
    ON table1.id = table2.id
WHERE table2.salary >= 80000
ORDER BY table2.salary DESC
LIMIT 2;


-- 4. FULL OUTER JOIN result
   -- Write a MySQL-compatible query that returns all people from both tables,
   -- including people found in only one table. Show matching IDs once. Display one combined ID, first name, phone number and salary.
   -- Combine outer-join results and sort the final result by ID in ascending order.

SELECT 
    table1.id,
    table1.first_name,
    table1.phone_number,
    table2.salary
FROM table1
LEFT JOIN table2
    ON table1.id = table2.id

UNION

SELECT 
    table2.id,
    table2.first_name,
    table1.phone_number,
    table2.salary
FROM table1
RIGHT JOIN table2
    ON table1.id = table2.id

ORDER BY id ASC;

-- Note: MySQL does not directly support FULL OUTER JOIN, so we use LEFT JOIN and RIGHT JOIN with UNION.

-- 5. CROSS JOIN with a row limit
   -- Create every possible pair between a person from table1 and a person from table2 using CROSS JOIN. 
   -- Display both IDs and both first names. Use aliases so the output columns are easy to identify. 
   -- Sort first by table1 ID and then by table2 ID, both ascending. Use LIMIT to display the first 10 pairs. 
   -- How many pairs exist before LIMIT is applied?
   
SELECT 
    table1.id AS table1_id,
    table1.first_name AS table1_name,
    table2.id AS table2_id,
    table2.first_name AS table2_name
FROM table1
CROSS JOIN table2
ORDER BY table1.id ASC, table2.id ASC
LIMIT 10;

-- Total number of pairs:
-- 5 × 5 = 25 pairs

-- 6. LEFT JOIN to find people missing from table2
   -- Find people who exist in table1 but have no matching ID in table2. 
   -- Use LEFT JOIN and WHERE with IS NULL. Display only the columns from table1. 
   -- Sort the result by first name in alphabetical order.

SELECT table1.*
FROM table1
LEFT JOIN table2
    ON table1.id = table2.id
WHERE table2.id IS NULL
ORDER BY table1.first_name ASC;


-- 7. RIGHT JOIN to find people missing from table1
   -- Find people who exist in table2 but have no matching ID in table1.
   -- Use RIGHT JOIN. In WHERE, check for the missing match and keep only people whose salary is greater than 75000.
   -- Display only the columns from table2 and sort by salary from highest to lowest.

SELECT table2.*
FROM table1
RIGHT JOIN table2
    ON table1.id = table2.id
WHERE table1.id IS NULL
  AND table2.salary > 75000
ORDER BY table2.salary DESC;


-- 8. Unmatched people from both tables
   -- Find people whose IDs appear in only one of the two tables. 
   -- Exclude IDs that appear in both tables. Use outer joins and WHERE to select unmatched rows, then combine the two results. 
   -- Display ID, first name and a source_table column containing 'table1' or 'table2'. 
   -- Sort by first name, then ID, both ascending, and use LIMIT to show the first 3 rows.

SELECT 
    table1.id,
    table1.first_name,
    'table1' AS source_table
FROM table1
LEFT JOIN table2
    ON table1.id = table2.id
WHERE table2.id IS NULL

UNION ALL

SELECT 
    table2.id,
    table2.first_name,
    'table2' AS source_table
FROM table1
RIGHT JOIN table2
    ON table1.id = table2.id
WHERE table1.id IS NULL

ORDER BY first_name ASC, id ASC
LIMIT 3;


-- 9. INNER JOIN to find the two highest salaries
   -- Find people whose IDs appear in both tables and whose salary is greater than 70000.
   -- Display first name, last name, city, phone number and salary. Use WHERE for the salary filter. 
   -- Sort by salary descending and then ID ascending. Use LIMIT to return the 2 highest-paid people from the matching records.

SELECT 
    table1.first_name,
    table1.last_name,
    table1.city,
    table1.phone_number,
    table2.salary
FROM table1
INNER JOIN table2
    ON table1.id = table2.id
WHERE table2.salary > 70000
ORDER BY table2.salary DESC, table1.id ASC
LIMIT 2;


-- 10. SELF JOIN to find employees managed by Bob
    -- Use employees_selfjoin twice, with the aliases e for employees and m for managers. 
    -- Match each employee to their manager. Use WHERE to keep only employees whose manager's name is Bob. 
    -- Display employee ID, employee name and manager name with clear column aliases. 
    -- Sort by employee ID from highest to lowest and use LIMIT to return only the first employee.

SELECT 
    e.employee_id AS employee_id,
    e.name AS employee_name,
    m.name AS manager_name
FROM employees_selfjoin AS e
JOIN employees_selfjoin AS m
    ON e.manager_id = m.employee_id
WHERE m.name = 'Bob'
ORDER BY e.employee_id DESC
LIMIT 1;
