-- CTEs (Common Table Exprassions) - Allow for the definition of a subquery block that can be referenced within the main query, like a query within a query except it'll be more standardized and more formatted tha using a subquery.

-- Basics of writing a CTE -- All that'll need to be done is to start with a WTIH which is a keyword to define a CTE.
WITH CTE_Example AS
(
SELECT gender, AVG(salary) AS avg_sal, MAX(salary) AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id
GROUP BY gender)
SELECT AVG(avg_sal)
FROM CTE_Example;
-- When a CTE is built, it can only be used immediately after. Can't be used right below it.
-- The purpose of the CTE is to be able to perform more advanced calculations, somethings that can't be easily done or can't be done at all within a query.

-- It's also easier for readability. The above query can be writtin with a subquery, it's just going to be harder to read.
SELECT AVG(avg_sal)
FROM
(SELECT gender, AVG(salary) AS avg_sal, MAX(salary) AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id
GROUP BY gender) AS example_subquery;

-- Other functionalities within CTEs. -- When a CTE is built, it can only be used immediately after. Can't be used right below it.
SELECT AVG(avg_sal)
FROM CTE_Example;
-- This won't run because a CTE (almost like a temporary table) is being created and not a permanent object.

-- Multiple CTE's can be created within just one
WITH CTE_Example AS
(
SELECT employee_id, gender, birth_date 
FROM employee_demographics
WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS
(
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM CTE_Example
JOIN CTE_Example2
    ON CTE_Example.employee_id = CTE_Example2.employee_id

-- The first query in this notebook was changed by doing an alias (AS), but they can actually be done by putting the wanted column names in parenthesis rigt after WITH CTE()
WITH CTE_Example (Gender, AVG_Sal, MAX_Sal, MIN_Sal, COUNT_Sal) AS
(
SELECT gender, AVG(salary) AS avg_sal, MAX(salary) AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id
GROUP BY gender)
SELECT *
FROM CTE_Example;