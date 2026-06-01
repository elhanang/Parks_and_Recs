-- Subqueries - Basically a query within another query. Can be done in a few different ways.

-- Subquery in the WHERE clause -- Only want to slect the employess that worked in the actual park and recs department
SELECT * -- The outer query
FROM employee_demographics -- The column (employee_id) in the table (employee_demofraphics) being queried 
WHERE employee_id IN (
                SELECT employee_id -- Only one column can be selected in the subquery
                FROM employee_salary
                WHERE dept_id = 1
)
ORDER BY employee_id; -- The subquery in the parentheses()
-- What's basically happening is everything from the employee_demographics table is being selected where the employee_id in the employee_demographics table matches or is IN the employee_id from the emloyee_salary table in the subquery where the dept_id is equal to 1.


-- Subquery in the SELECT statement
-- Wanting to look at all the salaries, but also having a column next to it that compares it to the average salary for everyone
SELECT first_name, last_name,
(SELECT AVG(salary)
FROM employee_salary)
FROM employee_salary;

-- Subquery in the WHERE statement
-- Wanting to average of the oldest age and the smallest age, or what the average count of males and females
SELECT AVG(max_age)
FROM
(SELECT gender, 
AVG(age) AS avg_age,
MAX(age) AS max_age,
MIN(age) AS min_age,
COUNT(age)
FROM employee_demographics
GROUP BY gender) AS agg_table; -- Each table must have an alias
