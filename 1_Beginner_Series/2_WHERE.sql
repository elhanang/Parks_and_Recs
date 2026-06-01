-- The WHERE clause is used to filter the records or rows fo data, whereas the SELECT is used to filter or select the columns. It returns the rows that fulfill a specific condition.
SELECT *
FROM employee_salary
WHERE 
first_name = 'Leslie'; -- The first_name column meets the condition and returns where it is Leslie. The = is a comparison operator.

-- Comparison operators
-- Greater than operator (>)
SELECT *
FROM employee_salary
WHERE 
salary > 50000; -- Returns anything greater than 50000

-- Greater than operator (>) and Eqaul to (=)
SELECT *
FROM employee_salary
WHERE 
salary >= 50000; -- Returns anything greater than and eqaul to 50000

-- Less than operator (<)
SELECT *
FROM employee_salary
WHERE 
salary < 50000; -- Returns anything less than 50000

-- Less than operator (>) and Eqaul to (=)
SELECT *
FROM employee_salary
WHERE 
salary <= 50000; -- Returns anything less than and eqaul to 50000

-- Not Equal to !=
SELECT *
FROM employee_demographics
WHERE gender = 'Female'; -- returns all rows in the gender column that are equals to female.

-- Returns where the gender is Not Equal to !=
SELECT *
FROM employee_demographics
WHERE gender != 'Female'; -- returns all rows in the gender column that are not equals to female.

-- The WHERE clause can also be filtered on birth dates or dates
-- The standard date format is Year, Month, Day (YYYY-MM-DD)
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01' -- returns all rows and in the birth_date column that are greater than 1985-01-01.

-- Logical operators (AND, OR, and NOT) - They allow for the use of different logic.
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01' 
AND gender = 'Male'
-- returns all rows and in the birth_date column that are greater than 1985-01-01 and gender is equal to Male.

-- OR
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01' 
OR gender = 'Male'
-- returns all rows where either first condition has to be true or the second has to be true in order for it to be returned

-- OR NOT
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01' 
OR NOT gender = 'Male' -- returns all rows where the birth date could be greater than 1985-01-01 or could not be equal to male which is female. Example, Leslie Knope was burn before 1985-01-01 but because she is female, she is in the output.

-- PEMDAS applies to logical operators
SELECT *
FROM employee_demographics
WHERE first_name = 'Leslie' AND age  = 44

-- Returning the condition met in the isolated conditional statement (in parenthesis) as well as that of the other conditional statement.
SELECT *
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age  = 44) OR age > 55

-- LIKE Statement - Used to for specific for a pattern and not necessarily an exct match
-- % (means anything) or _ (a specific value)
SELECT *
FROM employee_demographics
WHERE first_name = 'Jerry' -- exact match of Jerry

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'Jer%' -- Jer% specifies that it has anything like Jer at the beginning and the % signs shows that it has anything after, doesn't matter what it is.

SELECT *
FROM employee_demographics
WHERE first_name LIKE '%er%'; -- %er% specifies that anything with er is returned in the output

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__'; -- include two underscore specifies that it starts with an a and has just two characters sfter the a

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___'; -- include three underscore specifies that it starts with an a and has just two characters sfter the a

-- The _ and % can be combined 
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___%'; -- it starts with an a, has 3 characters and then anything after it. 

-- Can be done with birth dates
SELECT *
FROM employee_demographics
WHERE birth_date LIKE '1989%'; -- where the birth_date starts with 1989 and anything after it. So, it returns all the birth dates in 1989.

-- The LIKE statement looks for a specific sequence within a column to search for so it doesn't have to be an exact match, just have the specified sequence put into any withing= that cell or that column.