-- The SELECT clause is used to work with columns and to specify what columns to use whesee in the output.
SELECT *
FROM employee_demographics;

-- A single or specific columns can be selected by just specifying the columns name(s)
SELECT first_name
FROM employee_demographics;

-- Multiple columns can be selected with a commas (,), same goes for tables in the WHERE clause
SELECT first_name, 
last_name, 
birth_date
FROM employee_demographics;

-- Calculations can be done for columns. Best use case is for when column names are broken down by lines.
SELECT first_name, 
last_name, 
birth_date,
age,
age + 10 -- column called 'age + 10'
FROM employee_demographics;

-- Calculations follow the rule of PEMDAS (Parenthesis, Exponent, Multiplication, Division, Addition, and Substraction) - The order of execution for arithmetic or math
SELECT first_name, 
last_name, 
birth_date,
age,
(age + 10) * 10 -- age + 10, then multiplied by 10. The parenthesis executes first, then the +, followed by any other in the query.
FROM employee_demographics;

-- DISTINCT - Only selects the unique within a column. Which means any value that appears twice in the couln only appears once in the output.
SELECT DISTINCT first_name -- Nothing happens because all the names in the 'first_name' column appear once.
FROM employee_demographics;

SELECT DISTINCT gender -- Male and Female appear once in the output.
FROM employee_demographics;

-- DISTINCT on multiple columns
SELECT DISTINCT 
first_name, 
gender -- The combination of first_name and gender are no longer unique
FROM employee_demographics;