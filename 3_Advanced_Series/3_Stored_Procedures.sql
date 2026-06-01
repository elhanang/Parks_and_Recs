-- Stored Procedures - A way to save SQL code that can be reused over and over again.
-- When it's called, it'll execute all the code that is stored within the stored procedure.
-- It's helpful for storing complex code, simplifying repetitve code, and overall, enhancing performance.

SELECT *
FROM employee_salary
WHERE salary >= 50000;

-- Basic way to create a stored procedure - Not best example.
CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >= 50000;

-- Calling the stored procedure.
CALL large_salaries()

-- Changing the delimeter form the semicolon
CREATE PROCEDURE large_salaries2()
SELECT *
FROM employee_salary
WHERE salary >= 50000;
SELECT *
FROM employee_salary
WHERE salary >= 50000
;

DELIMITER $$
BEGIN
    CREATE PROCEDURE large_salaries3()
    SELECT *
    FROM employee_salary
    WHERE salary >= 50000;
    SELECT *
    FROM employee_salary
    WHERE salary >= 50000
END $$
DELIMITER ;

CALL large_salaries3();

-- Parameter - Are variables paassed as inputs into stored procedure, and they allow the stored procedures to accept input values and place them into the code
DELIMITER $$
BEGIN
    CREATE PROCEDURE large_salaries4(employee_id_param INT)
    SELECT salary
    FROM employee_salary
    WHERE employee_id = huggymuffin
    ;
END $$
DELIMITER ;

CALL large_salaries4(1);