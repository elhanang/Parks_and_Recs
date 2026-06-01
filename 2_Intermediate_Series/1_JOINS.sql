-- JOINS - JOINS allow for two or more tales to be joined together if they have a common column. The column names don't have to be the exact same, but at least the data within it are similar that can be used.

-- Types of JOINS
-- INNER JOIN
-- OUTER JOIN - LEFT (LEFT OUTER) & RIGHT (RIGHT OUTER) JOINS
-- SELF JOINS

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

-- INNER JOIN - Most common and simpel join
-- It returns both rows that are the same in both columns from both tables. By default, writing just JOIN represents an inner join. It returns all of the columns in both tables, but not all the rows, only those that match.
SELECT *
FROM employee_demographics -- Selecting everything from employee_demographics and joining on employee_salary.
INNER JOIN employee_salary
    ON employee_demographics.employee_id = employee_salary.employee_id; -- Telling SQL what columns to join on. ON specifies that the demographics table is being joined on the salary table based on the two columns (employee_id)
-- Including the table.column doesn't make it ambigous if both columns have the same name.

-- In the ON clause, aliasing (AS) can be used in place of the original tbles names:
SELECT *
FROM employee_demographics AS dem -- Selecting everything from employee_demographics and joining on employee_salary as dem and sal
INNER JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;

-- Selecting columns in INNER JOIN
SELECT employee_id, age, occupation
FROM employee_demographics AS dem -- Selecting everything from employee_demographics and joining on employee_salary.
INNER JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;

-- OUTER JOINS - LEFT (LEFT OUTER) and RIGHT (RIGHT OUTER) JOIN
-- The LEFT JOIN takes all the items on the left table, but only returns what matches on the right table.The exact opposite is true for the RIGHT JOIN.
SELECT *
FROM employee_demographics AS dem 
LEFT JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;
-- The returned tables look the same (like an INNER JOIN) because everything exept for the second row from the second table matched.

-- RIGHT JOIN
SELECT *
FROM employee_demographics AS dem 
RIGHT JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;
-- This takes everything from the salary table (right table), but if there is no match from the demographics table (left table), it'll just have NULLS.

-- SELF JOIN - A tyoe of join where the table is tied to itself.
-- Why would this need to be done?
SELECT emp1.employee_id AS emp_santa,
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp_name,
emp2.first_name AS first_name_emp,
emp2.last_name AS last_name_emp
FROM employee_salary AS emp1
JOIN employee_salary AS emp2
    ON emp1.employee_id + 1 = emp2.employee_id
  -- Specifying where to pull from. from the left or right employee_salary table.

-- Joining multiple tables together - Not just one table to another table, but one table to another table, to another table.
--Joining in the third table in the database (parks_department)
SELECT *
FROM employee_demographics AS dem -- Selecting everything from employee_demographics and joining on employee_salary.
INNER JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;


SELECT *
FROM parks_departments; -- This called a reference table. There for referance and not necessarily to add a bumch of info. to. There is no repeating the the referance table.

-- The join has a dept_id which is form tha salary table. The dept_id will be joined on the dept_id from the park and recreation table.
SELECT *
FROM employee_demographics AS dem -- Selecting everything from employee_demographics and joining on employee_salary.
INNER JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id
INNER JOIN parks_departments AS pd
    ON sal.dept_id = pd.department_id; -- There is no matching table on the employee_demographics table but there is in the employee_slary table. So it has to be tied to that instead of the joined or employee_demographics table.