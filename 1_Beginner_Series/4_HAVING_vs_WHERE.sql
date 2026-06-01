-- The differance between HAVING and WHERE
-- Having is used to filter oon aggregated columns.
SELECT gender, AVG(age)
FROM employee_demographics
WHERE AVG(age) > 40 -- Aggregate functions can't be perforemd in the WHERE clause
GROUP BY gender;

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40; -- Since aggregate functions can't be perforemd in the WHERE clause, HAVING is used after the GROUP BY clause.

-- Using both in a single query
SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 75000; -- The Having only works for aggregated function after the GROUP BY runs.