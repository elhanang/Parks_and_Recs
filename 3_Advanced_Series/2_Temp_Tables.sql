-- Temporary Tables

-- Are tabbles that are visible to the sessions they are created in. So, if a table is created and the SQL is exited out of and reopened, the temp. table won't be there.
-- Two ways to create a temp table.
-- Least popular way. Created much like a regular table would be created.
CREATE TEMPORARY TABLE temp_table
(first_name VARCHAR(50), 
last_name VARCHAR(50),
favorite_movie VARCHAR(100)
);

SELECT *
FROM temp_table;
-- This will show an empty table with the columns that were created. 

-- Real data can be inserted into the temp table that'll go away once the session is closed.
INSERT INTO temp_table (first_name, last_name, favorite_movie)
VALUES ('El-hanana', 'Garba', 'Home Alone 2: Lost in New York');

SELECT *
FROM temp_table;

-- More popular way to create a temp table.
SELECT *
FROM employee_salary;

-- Data doesn't have to be inserted into the temp table, it can be created by selecting from another table.
CREATE TEMPORARY TABLE salary_over_50k AS
SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM salary_over_50k;
-- This is a much more popular way to create a temp table because it allows for the creation