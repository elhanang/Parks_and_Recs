-- Case Statements - Allows for the addition of logic in the SELECT statement sort of like an IF/ELSE statement in Excel or programming languages.

-- How it's done - CASE is used to start the case statement. CASE WHEN signifies that if something meets a criteria (in this case less than or equal to 30), THEN signifies what will happen. END is uesd to end the CASE statement.
SELECT first_name,
last_name,
age,
CASE WHEN age <= 30 THEN 'Young'
End
FROM employee_demographics;

-- Multiple criteria can be added to CASE statements
SELECT first_name,
last_name,
age,
CASE
    WHEN age <= 30 THEN 'Young'
    WHEN age BETWEEN 31 and 50 THEN 'Old' -- BETWEEN just basicaly says between one item and another
    WHEN age >= 50 THEN 'Almost Dead'
End AS age_bracket -- The alias come at the end of the Case statement
FROM employee_demographics;

-- Getting Pay Increase and Bonus 
-- If they made < 50000 = 5% raise 
-- If their pay was > 50000 = 7% raise
-- If they worked if Finance, they get a 10% raise
SELECT first_name,
last_name, 
salary,
CASE 
    WHEN salary < 50000 THEN salary + (salary * 0.05) -- To calculate bonus to be added, the salary is adder to the salary multiplied by either 0.05 or 1.05 to signify 5% increase
    WHEN salary > 50000 THEN salary + (salary * 0.07) -- 0.07 or 1.07 to signify 7% increase
END AS end_salary,
CASE
    WHEN dept_id = 6 THEN salary * .10 -- The dept_id (6) for anyone is specied from the park_departments table, then bonus is calculated as salary * 0.10 or .10 to signify 10% increase
END AS bonus
FROM employee_salary;

SELECT *
FROM parks_departments;