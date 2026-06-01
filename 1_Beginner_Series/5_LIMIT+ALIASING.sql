-- LIMIT and Aliasing - LIMIT just specifies how many rows to return in the output
SELECT *
FROM employee_demographics
LIMIT 3; -- Only the the top 3 rows are returned in the output

-- Can be combined with ORDER BY
SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3; -- Only the oldest three employees are returned in the output in descending order.

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2, 1; -- this starts at position two and returns one row after it.


-- Aliasing - A way to chnge the name of the colmun
SELECT gender, AVG(age) AS avg_age -- AS is used for having
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40;