-- Triggers & Events 
-- Triggers are blocks of code that execute automatically when an event takes place on a specific table.
-- For example, when a new employee is hired, they may be put into salary table and mistakenly not in the demographics table. What's wanted is when a new employee table is put into the salary table, they are also needed to be put into the demographics table.
-- A trigger will be written so that when a new employee is entered onto the salary table, it'll also be updated in the demographics.

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

DELIMITER $$
CREATE TRIGGER employee_insert
    AFTER INSERT ON employee
    FOR EACH ROW
BEGIN
    INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES ('13', 'Jean-Ralphio', 'Saperstien', 'Entertainment 720 CEO', '1000000', NULL);

-- Events - An event takes place when it's scheduled.
--  Automatially retiring people over the age of 60
SELECT *
FROM employee_demographics;

DELIMITER $$
CREATE EVENT delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
    DELETE
    FROM employee_demographics
    WHERE age >= 60;
END $$
DELIMITER ;

SELECT *
FROM employee_demographics;

-- If the above query doesn't work
SHOW VARIABLES LIKE 'event%'