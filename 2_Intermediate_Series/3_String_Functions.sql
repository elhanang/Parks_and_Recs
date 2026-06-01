-- String Function within MySQL that helps to use and work with strings better.

-- LENGTH - Gives the length of how how a string is
SELECT LENGTH ('skyfall');

SELECT first_name, LENGTH(first_name) -- Gives the number of the items in the first_name column 
FROM employee_demographics
ORDER BY 2;

-- UPPER - Returns the items upper case
SELECT UPPER('sky')

SELECT first_name, UPPER(first_name) -- Returns the items in the first_name column as upper cases
FROM employee_demographics
ORDER BY 2;

-- LOWER - Returns the items LOWER case
SELECT LOWER('SKY')

SELECT first_name, LOWER(first_name) -- Returns the items in the first_name column as lower cases
FROM employee_demographics
ORDER BY 2;

-- TRIM - Multiple TRIMs
-- TRIM - Takes and gets rid of the white space(s) at the beginning and at the end
-- LEFT TRIM - Only removes the leading (beginning) white spaces
-- RIGHT TRIM - Removes the trailing (at the end) white spaces

-- TRIM (LTRIM)
SELECT TRIM('       sky       ')

-- LEFT TRIM
SELECT LTRIM('       sky       ')

-- RIGHT TRIM (RTRIM)
SELECT RTRIM('       sky       ')


-- Substring - Left and Right
-- LEFT Substring
SELECT first_name, LEFT(first_name, 4) -- Specifying how many characters from the left hand side to return
FROM employee_demographics;

-- RIGHT Substring
SELECT first_name, RIGHT(first_name, 4) -- Specifying how many characters from the right hand side to return
FROM employee_demographics;

--SUBSTRING
SELECT first_name,
first_name, LEFT(first_name, 4), -- Specifying how many characters from the left hand side to return
first_name, RIGHT(first_name, 4),
SUBSTRING(first_name,3,2), -- (column_name, position to start  at, how many characters to return from the position started at) Eg. 'Leslie'. Starts at s and return 2 from where it start at, s and l
birth_date,
SUBSTRING(birth_date,6,2)
FROM employee_demographics;
-- Cont. below

-- PostgreSQL's SUBSTRING() only works on text/varchar types — birth_date is a date type, so you need to cast it to text first.
SELECT first_name,
first_name, LEFT(first_name, 4), -- Specifying how many characters from the left hand side to return
first_name, RIGHT(first_name, 4),
SUBSTRING(first_name, 3, 2),
birth_date,
EXTRACT(MONTH FROM birth_date) AS birth_month -- extract month from date
FROM employee_demographics;

-- REPLACE - Replaces a specific characters with another character wanted. It takes three arguments: the column name, the string to be replaced, and the string to replace it with.
SELECT first_name, REPLACE(first_name, 'a', 'z') -- Where ever there's an a in the specifed column, it is replaced with a z in the new column in the output.
FROM employee_demographics;

-- LOCATE - Locates a specific item with a specified character
SELECT LOCATE('h','El-hanan') -- Locates h in El-hanan and shows where the position is as a number eg, 4;

SELECT first_name, LOCATE('An',first_name) -- Looks for AN in the first_name column and shows their location in the output. Items without An show as 0.
FROM employee_demographics;

-- CONCAT - Concatenation () of multiple columns into one single column
SELECT first_name, last_name, -- Looks for AN in the first_name column and shows their location in the output. Items without An show as 0.
CONCAT(first_name,' ',last_name) AS full_name -- Combines the items in the first_name and last_name column into one singlr column, Included a space in single quotes (' ') shows that there is a space between the items together. Eg, returne as Leslie Knope instead od LieslieKnope.
FROM employee_demographics;