-- UNIONS - UNION llow for rosw to be combined together. Not like JOINS that allow for the combination of columns but for rows from different or from the same table.
-- Done by taking one SELECT statement and using a UNION to combine it with another SELECT statement. Sholdn't be combined with different data types. All data should be the same.
SELECT first_name, last_name
FROM employee_demographics
UNION -- By default, UNION is DISTICNT (unique values are returned and duplicates are removed), so all the data isn't returned
SELECT first_name, last_name
FROM employee_salary;

-- To show everything without the DISTINCT, the UNION ALL is mad use of
SELECT first_name, last_name
FROM employee_demographics
UNION ALL -- By default, UNION is DISTICNT (unique values are returned and duplicates are removed), so all the data isn't returned. Make use of the UNION ALL to show all values
SELECT first_name, last_name
FROM employee_salary;

-- Identifying employees that are older than 40 labeled as Old and their gender is male labeled as Old Man, those older than 40 and gender female labeled as Old Lady, and those paid higher than 70000 labeled as Highly Paid Employee.
SELECT first_name, last_name, 'Old Man' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name, last_name, 'Old Lady' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name, 'Highly Paid Employee' AS Label
FROM employee_salary
WHERE salary > 70000
ORDER BY first_name, last_name; -- Some people meet multile criteria to see who meets more criteria.