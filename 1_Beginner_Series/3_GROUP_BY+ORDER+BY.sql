-- GROUP BY groups together rows that have the same values in the specified columns being grouped on. Once those rows are grouped together, an aggregate function can be ran on those rows.
SELECT gender
FROM employee_demographics
GROUP BY gender; -- This same output can be gotten by doin SELECT DISTINCT genger. What GROUP BY does is it rolls up all the values into the rows in the output so that when aggregate function are ran on the query, they rolled up into the output rows.

SELECT first_name
FROM employee_demographics
GROUP BY gender; -- Won.t work because when you are selcting a column, they column in the SELECT and GROUP BY statements have to match., unless when using aggregate function like Average (AVG) etc.

SELECT first_name
FROM employee_demographics
GROUP BY first_name; -- Works this time.

SELECT *
FROM employee_demographics

-- Looking at the average ages or genders
SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender; -- Selecting gender and grouping by gender, and then performing the aggregate function of average (AVG) based on those grouped rows for gender

-- Performing other aggregate functions - MAX (Maximum - the highest value within each of those groupings), MIN (Mininum - shows the lowest value within each grouping)
SELECT gender, AVG(age), MAX(age), MIN(age)
FROM employee_demographics
GROUP BY gender; -- MAX shows the highest item in the gender column. MIN shows the lowest.

-- Performing the COUNT aggregate function (counts all the actual rows within the specified column. It tells how many values are in the specified column)
SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender;

-- Grouping on column with more items
SELECT occupation
FROM employee_salary
GROUP BY occupation; -- Grouping on occupation

-- Multiple columns can be grouped on
SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary; -- There are to rows for office manager because the items for both occupatiosn in the salary column are different. If they had both been the same figure, there'd only be one row in the occupation column for office manager.

-- ORDER BY - Sorts the result set in either ascending or descending order.
-- Sorting in ascending order (ASC). It is in ascending order by default.
SELECT *
FROM employee_demographics
ORDER BY first_name ASC;

-- Sorting in descending order (DESC).
SELECT *
FROM employee_demographics
ORDER BY first_name DESC;

-- Ordering on something like gender or age bacause they can be both done at the same time
SELECT *
FROM employee_demographics
ORDER BY gender, age; --  All the females are grouped together before the males becaues f comes before m in the alphabets, then by their ages in numerical order

-- Sorting age in descending order
SELECT *
FROM employee_demographics
ORDER BY gender, age DESC;  --  All the females are grouped together before the males becaues f comes before m in the alphabets, then by their ages in descending order

SELECT *
FROM employee_demographics
ORDER BY age, gender; -- Gender remains the same and isn't ordered bacuase there are no unique values in the age column

-- The column names don't have to be used. Column positions can be used - Not recommended
SELECT *
FROM employee_demographics
ORDER BY 5, 4; -- Gender is the 5th column, while age is the 4th. These are the positions of the column and not their names.